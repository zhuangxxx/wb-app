package handler

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type RoleHandler struct {
	q    sqlc.Querier
	pool *pgxpool.Pool
}

func NewRoleHandler(q sqlc.Querier, pool *pgxpool.Pool) *RoleHandler {
	return &RoleHandler{q: q, pool: pool}
}

func (h *RoleHandler) Register(g *gin.RouterGroup) {
	g.GET("/options", h.options)
	g.GET("", h.list)
	g.GET("/:id", h.get)
	g.POST("", h.create)
	g.PUT("/:id", h.update)
	g.DELETE("/:id", h.delete)
	g.PUT("/:id/menus", h.assignMenus)
	g.PUT("/:id/depts", h.assignDepts)
}

type roleReq struct {
	Name      string  `json:"name" binding:"required,max=64"`
	Code      string  `json:"code" binding:"required,max=64"`
	DataScope string  `json:"data_scope" binding:"omitempty,oneof=all dept dept_and_child custom self"`
	Status    string  `json:"status" binding:"omitempty,oneof=enabled disabled"`
	Remark    *string `json:"remark" binding:"omitempty,max=255"`
}

type idListReq struct {
	IDs []string `json:"ids"`
}

func (h *RoleHandler) options(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:list", "sys:user:role", "sys:user:list") {
		return
	}
	items, err := h.q.ListEnabledRoles(c.Request.Context())
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]roleDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toRoleDTO(item))
	}
	c.JSON(http.StatusOK, out)
}

func (h *RoleHandler) list(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:list") {
		return
	}
	var q struct {
		pageQuery
		Keyword string `form:"keyword"`
		Status  string `form:"status" binding:"omitempty,oneof=enabled disabled"`
	}
	if err := c.ShouldBindQuery(&q); err != nil {
		badRequest(c, err)
		return
	}
	params := sqlc.ListRolesParams{
		Keyword:     optionalTextValue(q.Keyword),
		OffsetCount: q.Offset,
		LimitCount:  q.Limit,
	}
	countParams := sqlc.CountRolesParams{Keyword: params.Keyword}
	if q.Status != "" {
		params.Status = sqlc.NullEnableState{EnableState: sqlc.EnableState(q.Status), Valid: true}
		countParams.Status = params.Status
	}
	ctx := c.Request.Context()
	items, err := h.q.ListRoles(ctx, params)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	total, err := h.q.CountRoles(ctx, countParams)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]roleDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toRoleDTO(item))
	}
	c.JSON(http.StatusOK, gin.H{"items": out, "total": total})
}

func (h *RoleHandler) get(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:list", "sys:role:perm", "sys:role:data") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	item, err := h.q.GetRole(ctx, id)
	if err != nil {
		dbError(c, err, "角色不存在", "")
		return
	}
	menuIDs, err := h.q.ListRoleMenuIDs(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	deptIDs, err := h.q.ListRoleDeptIDs(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	dto := toRoleDTO(item)
	dto.MenuIDs = uuidStrings(menuIDs)
	dto.DeptIDs = uuidStrings(deptIDs)
	c.JSON(http.StatusOK, dto)
}

func (h *RoleHandler) create(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:create") {
		return
	}
	var req roleReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	scope := sqlc.DataScopeSelf
	if req.DataScope != "" {
		scope = sqlc.DataScope(req.DataScope)
	}
	item, err := h.q.CreateRole(c.Request.Context(), sqlc.CreateRoleParams{
		Name:      req.Name,
		Code:      req.Code,
		DataScope: scope,
		Status:    enableOrDefault(req.Status),
		Remark:    optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "", "角色编码已存在")
		return
	}
	c.JSON(http.StatusCreated, toRoleDTO(item))
}

func (h *RoleHandler) update(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:update") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req roleReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	current, err := h.q.GetRole(c.Request.Context(), id)
	if err != nil {
		dbError(c, err, "角色不存在", "")
		return
	}
	if current.Code == superAdminRoleCode && req.Code != superAdminRoleCode {
		c.JSON(http.StatusConflict, gin.H{"error": "超级管理员角色编码不可修改"})
		return
	}
	scope := current.DataScope
	if req.DataScope != "" {
		scope = sqlc.DataScope(req.DataScope)
	}
	item, err := h.q.UpdateRole(c.Request.Context(), sqlc.UpdateRoleParams{
		ID:        id,
		Name:      req.Name,
		Code:      req.Code,
		DataScope: scope,
		Status:    enableOrDefault(req.Status),
		Remark:    optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "角色不存在", "角色编码已存在")
		return
	}
	c.JSON(http.StatusOK, toRoleDTO(item))
}

func (h *RoleHandler) delete(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:delete") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	item, err := h.q.GetRole(ctx, id)
	if err != nil {
		dbError(c, err, "角色不存在", "")
		return
	}
	if item.Code == superAdminRoleCode {
		c.JSON(http.StatusConflict, gin.H{"error": "超级管理员角色不可删除"})
		return
	}
	nUsers, err := h.q.CountRoleUsers(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if nUsers > 0 {
		c.JSON(http.StatusConflict, gin.H{"error": "角色仍绑定系统用户"})
		return
	}
	err = withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		if err := q.SoftDeleteRoleMenus(ctx, id); err != nil {
			return err
		}
		if err := q.SoftDeleteRoleDepts(ctx, id); err != nil {
			return err
		}
		n, err := q.SoftDeleteRole(ctx, id)
		if err != nil {
			return err
		}
		if n == 0 {
			return errNotFound
		}
		return nil
	})
	if err == errNotFound {
		c.JSON(http.StatusNotFound, gin.H{"error": "角色不存在"})
		return
	}
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	c.Status(http.StatusNoContent)
}

func (h *RoleHandler) assignMenus(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:perm") {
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
	ids, err := parseUUIDList(req.IDs)
	if err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	if _, err := h.q.GetRole(ctx, id); err != nil {
		dbError(c, err, "角色不存在", "")
		return
	}
	err = withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		if err := q.SoftDeleteRoleMenus(ctx, id); err != nil {
			return err
		}
		for _, menuID := range ids {
			if _, err := q.CreateRoleMenu(ctx, sqlc.CreateRoleMenuParams{RoleID: id, MenuID: menuID}); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		dbError(c, err, "", "菜单关联冲突")
		return
	}
	c.JSON(http.StatusOK, gin.H{"menu_ids": req.IDs})
}

func (h *RoleHandler) assignDepts(c *gin.Context) {
	if !requireAnyPerm(c, "sys:role:data") {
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
	ids, err := parseUUIDList(req.IDs)
	if err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	role, err := h.q.GetRole(ctx, id)
	if err != nil {
		dbError(c, err, "角色不存在", "")
		return
	}
	if role.DataScope != sqlc.DataScopeCustom {
		c.JSON(http.StatusBadRequest, gin.H{"error": "仅自定义数据范围需要绑定部门"})
		return
	}
	err = withTx(ctx, h.pool, func(q *sqlc.Queries) error {
		if err := q.SoftDeleteRoleDepts(ctx, id); err != nil {
			return err
		}
		for _, deptID := range ids {
			if _, err := q.CreateRoleDept(ctx, sqlc.CreateRoleDeptParams{RoleID: id, DeptID: deptID}); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		dbError(c, err, "", "部门关联冲突")
		return
	}
	c.JSON(http.StatusOK, gin.H{"dept_ids": req.IDs})
}
