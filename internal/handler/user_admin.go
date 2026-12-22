package handler

import (
	"errors"
	"net/http"

	"context"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgtype"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

func (h *UserHandler) identity(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:get", "biz:user:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	item, err := h.q.GetUserIdentityByUserID(c.Request.Context(), id)
	if err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(http.StatusOK, nil)
			return
		}
		dbError(c, err, "实名信息不存在", "")
		return
	}
	c.JSON(http.StatusOK, toIdentityDTO(item))
}

func (h *UserHandler) companies(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:get", "biz:user:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	items, err := h.q.ListUserCompanies(c.Request.Context(), id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]companyDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toCompanyDTO(item))
	}
	c.JSON(http.StatusOK, out)
}

type auditReq struct {
	AuthStatus  string  `json:"auth_status" binding:"required,oneof=approved rejected_resubmit rejected_locked_show rejected_locked_hide"`
	AuditRemark *string `json:"audit_remark" binding:"omitempty,max=255"`
}

func (h *UserHandler) auditCompany(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:audit") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	cid, ok := parseNamedUUID(c, "cid")
	if !ok {
		return
	}
	var req auditReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	company, err := h.q.GetUserCompany(ctx, cid)
	if err != nil {
		dbError(c, err, "企业信息不存在", "")
		return
	}
	if company.UserID.Bytes != id.Bytes {
		c.JSON(http.StatusNotFound, gin.H{"error": "企业信息不存在"})
		return
	}
	item, err := h.q.AuditUserCompany(ctx, sqlc.AuditUserCompanyParams{
		ID:          cid,
		AuthStatus:  sqlc.CompanyAuthStatus(req.AuthStatus),
		AuditRemark: optionalText(req.AuditRemark),
		AuditorID:   currentUserID(c),
	})
	if err != nil {
		dbError(c, err, "企业信息不存在", "")
		return
	}
	c.JSON(http.StatusOK, toCompanyDTO(item))
}

func (h *UserHandler) restricts(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:get", "biz:user:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	items, err := h.q.ListUserRestricts(c.Request.Context(), id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]restrictDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toRestrictDTO(item))
	}
	c.JSON(http.StatusOK, out)
}

type restrictReq struct {
	Status string  `json:"status" binding:"required,oneof=forbid_withdraw forbid_promote forbid_login forbid_recruit blacklist no_ops"`
	Reason *string `json:"reason" binding:"omitempty,max=255"`
}

type releaseReq struct {
	ReleaseReason *string `json:"release_reason" binding:"omitempty,max=255"`
}

func (h *UserHandler) addRestrict(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:restrict") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req restrictReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	if _, err := h.q.GetUser(ctx, id); err != nil {
		dbError(c, err, "用户不存在", "")
		return
	}

	existing, err := h.q.ListUserRestricts(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	for _, item := range existing {
		if string(item.Status) != req.Status {
			continue
		}
		if !item.ReleaseTime.Valid {
			c.JSON(http.StatusConflict, gin.H{"error": "该限制已生效"})
			return
		}
		if err := h.softDeleteRestrict(ctx, item.ID); err != nil {
			dbError(c, err, "", "")
			return
		}
	}

	item, err := h.q.CreateUserRestrict(ctx, sqlc.CreateUserRestrictParams{
		UserID:     id,
		Status:     sqlc.UserRestrictKind(req.Status),
		OperatorID: currentUserID(c),
		Reason:     optionalText(req.Reason),
	})
	if err != nil {
		dbError(c, err, "", "该限制已存在")
		return
	}
	c.JSON(http.StatusCreated, restrictDTO{
		ID:         uuidToString(item.ID),
		UserID:     uuidToString(item.UserID),
		Status:     string(item.Status),
		OperatorID: uuidToString(item.OperatorID),
		Reason:     textOrNil(item.Reason),
		AddTime:    timeOrNil(item.AddTime),
		ModTime:    timeOrNil(item.ModTime),
	})
}

func (h *UserHandler) releaseRestrict(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:release") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	rid, ok := parseNamedUUID(c, "rid")
	if !ok {
		return
	}
	var req releaseReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	current, err := h.q.GetUserRestrict(ctx, rid)
	if err != nil {
		dbError(c, err, "限制记录不存在", "")
		return
	}
	if current.UserID.Bytes != id.Bytes {
		c.JSON(http.StatusNotFound, gin.H{"error": "限制记录不存在"})
		return
	}
	item, err := h.q.ReleaseUserRestrict(ctx, sqlc.ReleaseUserRestrictParams{
		ID:            rid,
		ReleaserID:    currentUserID(c),
		ReleaseReason: optionalText(req.ReleaseReason),
	})
	if err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(http.StatusConflict, gin.H{"error": "限制不存在或已解除"})
			return
		}
		dbError(c, err, "限制记录不存在", "")
		return
	}
	c.JSON(http.StatusOK, restrictDTO{
		ID:            uuidToString(item.ID),
		UserID:        uuidToString(item.UserID),
		Status:        string(item.Status),
		OperatorID:    uuidToString(item.OperatorID),
		Reason:        textOrNil(item.Reason),
		ReleaserID:    uuidOrNil(item.ReleaserID),
		ReleaseReason: textOrNil(item.ReleaseReason),
		ReleaseTime:   timeOrNil(item.ReleaseTime),
		AddTime:       timeOrNil(item.AddTime),
		ModTime:       timeOrNil(item.ModTime),
	})
}

func (h *UserHandler) softDeleteRestrict(ctx context.Context, id pgtype.UUID) error {
	_, err := h.pool.Exec(ctx, `
UPDATE t_user_restrict
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted`, id)
	return err
}
