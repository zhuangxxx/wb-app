package handler

import (
	"context"
	"errors"
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgtype"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/zhuangxxx/wb-app/internal/auth"
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

var errNotFound = errors.New("记录不存在")

type SysUserHandler struct {
	q    sqlc.Querier
	pool *pgxpool.Pool
}

func NewSysUserHandler(q sqlc.Querier, pool *pgxpool.Pool) *SysUserHandler {
	return &SysUserHandler{q: q, pool: pool}
}

func (h *SysUserHandler) Register(g *gin.RouterGroup) {
	g.GET("", h.list)
	g.GET("/:id", h.get)
	g.POST("", h.create)
	g.PUT("/:id", h.update)
	g.DELETE("/:id", h.delete)
	g.PUT("/:id/roles", h.assignRoles)
	g.PUT("/:id/password", h.resetPassword)
}

type sysUserCreateReq struct {
	DeptID   string   `json:"dept_id" binding:"required"`
	Username string   `json:"username" binding:"required,min=3,max=64"`
	Password string   `json:"password" binding:"required,min=8,max=72"`
	RealName string   `json:"real_name" binding:"required,max=64"`
	NickName *string  `json:"nick_name" binding:"omitempty,max=64"`
	Phone    *string  `json:"phone" binding:"omitempty,len=11"`
	Email    *string  `json:"email" binding:"omitempty,email,max=128"`
	HeadImg  *string  `json:"head_img" binding:"omitempty,max=512"`
	Status   string   `json:"status" binding:"omitempty,oneof=active disabled resigned"`
	Remark   *string  `json:"remark" binding:"omitempty,max=255"`
	RoleIDs  []string `json:"role_ids"`
}

type sysUserUpdateReq struct {
	DeptID   string  `json:"dept_id" binding:"required"`
	RealName string  `json:"real_name" binding:"required,max=64"`
	NickName *string `json:"nick_name" binding:"omitempty,max=64"`
	Phone    *string `json:"phone" binding:"omitempty,len=11"`
	Email    *string `json:"email" binding:"omitempty,email,max=128"`
	HeadImg  *string `json:"head_img" binding:"omitempty,max=512"`
	Status   string  `json:"status" binding:"required,oneof=active disabled resigned"`
	Remark   *string `json:"remark" binding:"omitempty,max=255"`
}

type passwordReq struct {
	Password string `json:"password" binding:"required,min=8,max=72"`
}

func (h *SysUserHandler) list(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:list") {
		return
	}
	var q struct {
		pageQuery
		Keyword string `form:"keyword"`
		Status  string `form:"status" binding:"omitempty,oneof=active disabled resigned"`
		DeptID  string `form:"dept_id"`
	}
	if err := c.ShouldBindQuery(&q); err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	scopeAll, selfID, deptIDs, err := resolveDataScope(ctx, h.q, currentUserID(c))
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	params := sqlc.ListSysUsersParams{
		Keyword:     optionalTextValue(q.Keyword),
		ScopeAll:    scopeAll,
		SelfID:      selfID,
		DeptIds:     deptIDs,
		OffsetCount: q.Offset,
		LimitCount:  q.Limit,
	}
	if q.Status != "" {
		params.Status = sqlc.NullSysUserStatus{SysUserStatus: sqlc.SysUserStatus(q.Status), Valid: true}
	}
	if q.DeptID != "" {
		deptID, err := parseUUID(q.DeptID)
		if err != nil {
			badRequest(c, err)
			return
		}
		params.DeptID = deptID
	}
	items, err := h.q.ListSysUsers(ctx, params)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	total, err := h.q.CountSysUsers(ctx, sqlc.CountSysUsersParams{
		Keyword:  params.Keyword,
		Status:   params.Status,
		DeptID:   params.DeptID,
		ScopeAll: params.ScopeAll,
		SelfID:   params.SelfID,
		DeptIds:  params.DeptIds,
	})
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]sysUserDTO, 0, len(items))
	for _, item := range items {
		dto := toSysUserRowDTO(item)
		roleIDs, err := h.q.ListSysUserRoleIDs(ctx, item.ID)
		if err != nil {
			dbError(c, err, "", "")
			return
		}
		dto.RoleIDs = uuidStrings(roleIDs)
		out = append(out, dto)
	}
	c.JSON(http.StatusOK, gin.H{"items": out, "total": total})
}

func (h *SysUserHandler) get(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	u, err := h.q.GetSysUser(ctx, id)
	if err != nil {
		dbError(c, err, "系统用户不存在", "")
		return
	}
	dto := toSysUserDTO(u)
	if dept, err := h.q.GetDept(ctx, u.DeptID); err == nil {
		dto.DeptName = dept.Name
	}
	roles, err := h.q.ListSysUserRoles(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	dto.Roles = make([]roleDTO, 0, len(roles))
	dto.RoleIDs = make([]string, 0, len(roles))
	for _, r := range roles {
		dto.Roles = append(dto.Roles, toRoleDTO(r))
		dto.RoleIDs = append(dto.RoleIDs, uuidToString(r.ID))
	}
	c.JSON(http.StatusOK, dto)
}

func (h *SysUserHandler) create(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:create") {
		return
	}
	var req sysUserCreateReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	deptID, err := parseUUID(req.DeptID)
	if err != nil {
		badRequest(c, err)
		return
	}
	roleIDs, err := parseUUIDList(req.RoleIDs)
	if err != nil {
		badRequest(c, err)
		return
	}
	hash, err := auth.HashPassword(req.Password)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
		return
	}
	status := sqlc.SysUserStatusActive
	if req.Status != "" {
		status = sqlc.SysUserStatus(req.Status)
	}
	ctx := c.Request.Context()
	var created sqlc.SysUser
	err = withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		u, err := q.CreateSysUser(ctx, sqlc.CreateSysUserParams{
			DeptID:   deptID,
			Username: req.Username,
			Password: hash,
			RealName: req.RealName,
			NickName: optionalText(req.NickName),
			Phone:    optionalText(req.Phone),
			Email:    optionalText(req.Email),
			HeadImg:  optionalText(req.HeadImg),
			Status:   status,
			Remark:   optionalText(req.Remark),
		})
		if err != nil {
			return err
		}
		created = u
		for _, roleID := range roleIDs {
			if _, err := q.CreateSysUserRole(ctx, sqlc.CreateSysUserRoleParams{SysUserID: u.ID, RoleID: roleID}); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		dbError(c, err, "", "用户名或手机号已存在")
		return
	}
	c.JSON(http.StatusCreated, toSysUserDTO(created))
}

func (h *SysUserHandler) update(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:update") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req sysUserUpdateReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	deptID, err := parseUUID(req.DeptID)
	if err != nil {
		badRequest(c, err)
		return
	}
	if id.Bytes == currentUserID(c).Bytes && req.Status != string(sqlc.SysUserStatusActive) {
		c.JSON(http.StatusConflict, gin.H{"error": "不能停用当前登录账号"})
		return
	}
	u, err := h.q.UpdateSysUser(c.Request.Context(), sqlc.UpdateSysUserParams{
		ID:       id,
		DeptID:   deptID,
		RealName: req.RealName,
		NickName: optionalText(req.NickName),
		Phone:    optionalText(req.Phone),
		Email:    optionalText(req.Email),
		HeadImg:  optionalText(req.HeadImg),
		Status:   sqlc.SysUserStatus(req.Status),
		Remark:   optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "系统用户不存在", "手机号已存在")
		return
	}
	c.JSON(http.StatusOK, toSysUserDTO(u))
}

func (h *SysUserHandler) delete(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:delete") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	if id.Bytes == currentUserID(c).Bytes {
		c.JSON(http.StatusConflict, gin.H{"error": "不能删除当前登录账号"})
		return
	}
	ctx := c.Request.Context()
	err := withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		if err := q.SoftDeleteSysUserRoles(ctx, id); err != nil {
			return err
		}
		n, err := q.SoftDeleteSysUser(ctx, id)
		if err != nil {
			return err
		}
		if n == 0 {
			return errNotFound
		}
		return nil
	})
	if err == errNotFound {
		c.JSON(http.StatusNotFound, gin.H{"error": "系统用户不存在"})
		return
	}
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	c.Status(http.StatusNoContent)
}

func (h *SysUserHandler) assignRoles(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:role") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req idListReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	roleIDs, err := parseUUIDList(req.IDs)
	if err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	if _, err := h.q.GetSysUser(ctx, id); err != nil {
		dbError(c, err, "系统用户不存在", "")
		return
	}
	err = withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		if err := q.SoftDeleteSysUserRoles(ctx, id); err != nil {
			return err
		}
		for _, roleID := range roleIDs {
			if _, err := q.CreateSysUserRole(ctx, sqlc.CreateSysUserRoleParams{SysUserID: id, RoleID: roleID}); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		dbError(c, err, "", "角色关联冲突")
		return
	}
	c.JSON(http.StatusOK, gin.H{"role_ids": req.IDs})
}

func (h *SysUserHandler) resetPassword(c *gin.Context) {
	if !requireAnyPerm(c, "sys:user:password") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req passwordReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	hash, err := auth.HashPassword(req.Password)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
		return
	}
	n, err := h.q.UpdateSysUserPassword(c.Request.Context(), sqlc.UpdateSysUserPasswordParams{ID: id, Password: hash})
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if n == 0 {
		c.JSON(http.StatusNotFound, gin.H{"error": "系统用户不存在"})
		return
	}
	c.Status(http.StatusNoContent)
}

func resolveDataScope(ctx context.Context, q sqlc.Querier, userID pgtype.UUID) (bool, pgtype.UUID, []pgtype.UUID, error) {
	deptIDs := []pgtype.UUID{}
	super, err := q.HasSuperAdminRole(ctx, userID)
	if err != nil {
		return false, pgtype.UUID{}, deptIDs, err
	}
	if super {
		return true, pgtype.UUID{}, deptIDs, nil
	}
	user, err := q.GetSysUser(ctx, userID)
	if err != nil {
		return false, pgtype.UUID{}, deptIDs, err
	}
	roles, err := q.ListSysUserRoles(ctx, userID)
	if err != nil {
		return false, pgtype.UUID{}, deptIDs, err
	}
	var selfID pgtype.UUID
	seen := map[string]struct{}{}
	addDept := func(id pgtype.UUID) {
		if !id.Valid {
			return
		}
		key := uuidToString(id)
		if _, ok := seen[key]; ok {
			return
		}
		seen[key] = struct{}{}
		deptIDs = append(deptIDs, id)
	}
	for _, role := range roles {
		switch role.DataScope {
		case sqlc.DataScopeAll:
			return true, pgtype.UUID{}, []pgtype.UUID{}, nil
		case sqlc.DataScopeSelf:
			selfID = userID
		case sqlc.DataScopeDept:
			addDept(user.DeptID)
		case sqlc.DataScopeDeptAndChild:
			ids, err := q.ListDescendantDeptIDs(ctx, user.DeptID)
			if err != nil {
				return false, pgtype.UUID{}, deptIDs, err
			}
			for _, id := range ids {
				addDept(id)
			}
		case sqlc.DataScopeCustom:
			ids, err := q.ListRoleDeptIDs(ctx, role.ID)
			if err != nil {
				return false, pgtype.UUID{}, deptIDs, err
			}
			for _, id := range ids {
				addDept(id)
			}
		}
	}
	return false, selfID, deptIDs, nil
}
