package handler

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/redis/go-redis/v9"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type UserHandler struct {
	q    sqlc.Querier
	pool *pgxpool.Pool
	rdb  *redis.Client
	ttl  time.Duration
}

func NewUserHandler(q sqlc.Querier, pool *pgxpool.Pool, rdb *redis.Client, ttl time.Duration) *UserHandler {
	return &UserHandler{q: q, pool: pool, rdb: rdb, ttl: ttl}
}

func (h *UserHandler) Register(g *gin.RouterGroup) {
	g.POST("", h.create)
	g.GET("", h.list)
	g.GET("/:id", h.get)
	g.PUT("/:id", h.update)
	g.DELETE("/:id", h.delete)
	g.GET("/:id/identity", h.identity)
	g.GET("/:id/companies", h.companies)
	g.PUT("/:id/companies/:cid/audit", h.auditCompany)
	g.GET("/:id/restricts", h.restricts)
	g.POST("/:id/restricts", h.addRestrict)
	g.POST("/:id/restricts/:rid/release", h.releaseRestrict)
}

type userReq struct {
	ShareID      *string `json:"share_id"`
	Phone        string  `json:"phone" binding:"required,len=11"`
	NickName     *string `json:"nick_name" binding:"omitempty,max=64"`
	HeadImg      *string `json:"head_img" binding:"omitempty,max=512"`
	UserLevel    string  `json:"user_level" binding:"omitempty,oneof=l1 l2 l3 l4 l5"`
	AccountLevel string  `json:"account_level" binding:"omitempty,oneof=normal advanced enterprise"`
	Remark       *string `json:"remark" binding:"omitempty,max=255"`
}

type userUpdateReq struct {
	ShareID      *string `json:"share_id"`
	NickName     *string `json:"nick_name" binding:"omitempty,max=64"`
	HeadImg      *string `json:"head_img" binding:"omitempty,max=512"`
	UserLevel    string  `json:"user_level" binding:"required,oneof=l1 l2 l3 l4 l5"`
	AccountLevel string  `json:"account_level" binding:"required,oneof=normal advanced enterprise"`
	Remark       *string `json:"remark" binding:"omitempty,max=255"`
}

func cacheKey(id string) string { return fmt.Sprintf("user:%s", id) }

func (h *UserHandler) create(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:create") {
		return
	}
	var req userReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	shareID, err := parseOptionalUUID(req.ShareID)
	if err != nil {
		badRequest(c, err)
		return
	}
	userLevel := sqlc.UserLevelL1
	if req.UserLevel != "" {
		userLevel = sqlc.UserLevel(req.UserLevel)
	}
	accountLevel := sqlc.AccountLevelNormal
	if req.AccountLevel != "" {
		accountLevel = sqlc.AccountLevel(req.AccountLevel)
	}
	u, err := h.q.CreateUser(c.Request.Context(), sqlc.CreateUserParams{
		ShareID:      shareID,
		Phone:        req.Phone,
		NickName:     optionalText(req.NickName),
		HeadImg:      optionalText(req.HeadImg),
		UserLevel:    userLevel,
		AccountLevel: accountLevel,
		Remark:       optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "", "手机号已存在")
		return
	}
	c.JSON(http.StatusCreated, toUserDTO(u))
}

func (h *UserHandler) get(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:get", "biz:user:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	idStr := uuidToString(id)

	if raw, err := h.rdb.Get(ctx, cacheKey(idStr)).Bytes(); err == nil {
		var u userDTO
		if err := json.Unmarshal(raw, &u); err == nil {
			c.Header("X-Cache", "HIT")
			c.JSON(http.StatusOK, u)
			return
		}
	} else if !errors.Is(err, redis.Nil) {
		slog.WarnContext(ctx, "cache get failed", slog.Any("error", err))
	}

	u, err := h.q.GetUser(ctx, id)
	if err != nil {
		dbError(c, err, "用户不存在", "")
		return
	}
	dto := toUserDTO(u)
	h.cacheSet(ctx, dto)
	c.Header("X-Cache", "MISS")
	c.JSON(http.StatusOK, dto)
}

func (h *UserHandler) list(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:list") {
		return
	}
	var q struct {
		pageQuery
		Keyword      string `form:"keyword"`
		UserLevel    string `form:"user_level" binding:"omitempty,oneof=l1 l2 l3 l4 l5"`
		AccountLevel string `form:"account_level" binding:"omitempty,oneof=normal advanced enterprise"`
	}
	if err := c.ShouldBindQuery(&q); err != nil {
		badRequest(c, err)
		return
	}
	params := sqlc.ListUsersParams{
		Keyword:     optionalTextValue(q.Keyword),
		OffsetCount: q.Offset,
		LimitCount:  q.Limit,
	}
	countParams := sqlc.CountUsersParams{Keyword: params.Keyword}
	if q.UserLevel != "" {
		params.UserLevel = sqlc.NullUserLevel{UserLevel: sqlc.UserLevel(q.UserLevel), Valid: true}
		countParams.UserLevel = params.UserLevel
	}
	if q.AccountLevel != "" {
		params.AccountLevel = sqlc.NullAccountLevel{AccountLevel: sqlc.AccountLevel(q.AccountLevel), Valid: true}
		countParams.AccountLevel = params.AccountLevel
	}
	ctx := c.Request.Context()
	users, err := h.q.ListUsers(ctx, params)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	total, err := h.q.CountUsers(ctx, countParams)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	items := make([]userDTO, 0, len(users))
	for _, u := range users {
		items = append(items, toUserDTO(u))
	}
	c.JSON(http.StatusOK, gin.H{"items": items, "total": total})
}

func (h *UserHandler) update(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:update") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req userUpdateReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	shareID, err := parseOptionalUUID(req.ShareID)
	if err != nil {
		badRequest(c, err)
		return
	}
	ctx := c.Request.Context()
	u, err := h.q.UpdateUser(ctx, sqlc.UpdateUserParams{
		ID:           id,
		ShareID:      shareID,
		NickName:     optionalText(req.NickName),
		HeadImg:      optionalText(req.HeadImg),
		UserLevel:    sqlc.UserLevel(req.UserLevel),
		AccountLevel: sqlc.AccountLevel(req.AccountLevel),
		Remark:       optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "用户不存在", "")
		return
	}
	h.cacheDel(ctx, uuidToString(id))
	c.JSON(http.StatusOK, toUserDTO(u))
}

func (h *UserHandler) delete(c *gin.Context) {
	if !requireAnyPerm(c, "biz:user:delete") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	n, err := h.q.SoftDeleteUser(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if n == 0 {
		c.JSON(http.StatusNotFound, gin.H{"error": "用户不存在"})
		return
	}
	h.cacheDel(ctx, uuidToString(id))
	c.Status(http.StatusNoContent)
}

func (h *UserHandler) cacheSet(ctx context.Context, u userDTO) {
	raw, err := json.Marshal(u)
	if err != nil {
		return
	}
	if err := h.rdb.Set(ctx, cacheKey(u.ID), raw, h.ttl).Err(); err != nil {
		slog.WarnContext(ctx, "cache set failed", slog.Any("error", err))
	}
}

func (h *UserHandler) cacheDel(ctx context.Context, id string) {
	if err := h.rdb.Del(ctx, cacheKey(id)).Err(); err != nil {
		slog.WarnContext(ctx, "cache delete failed", slog.Any("error", err))
	}
}
