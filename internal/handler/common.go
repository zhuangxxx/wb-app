package handler

import (
	"context"
	"errors"
	"fmt"
	"log/slog"
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgtype"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

const (
	pgUniqueViolation  = "23505"
	ctxSysUserID       = "sys_user_id"
	ctxSysUser         = "sys_user"
	ctxPerms           = "perms"
	ctxSuperAdmin      = "super_admin"
	superAdminRoleCode = "super_admin"
)

type pageQuery struct {
	Limit  int32 `form:"limit,default=20" binding:"min=1,max=100"`
	Offset int32 `form:"offset,default=0" binding:"min=0"`
}

func parseUUIDParam(c *gin.Context) (pgtype.UUID, bool) {
	return parseNamedUUID(c, "id")
}

func parseNamedUUID(c *gin.Context, name string) (pgtype.UUID, bool) {
	id, err := uuid.Parse(c.Param(name))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "无效的编号"})
		return pgtype.UUID{}, false
	}
	return pgtype.UUID{Bytes: id, Valid: true}, true
}

func parseUUID(raw string) (pgtype.UUID, error) {
	id, err := uuid.Parse(raw)
	if err != nil {
		return pgtype.UUID{}, fmt.Errorf("编号格式不正确")
	}
	return pgtype.UUID{Bytes: id, Valid: true}, nil
}

func parseOptionalUUID(raw *string) (pgtype.UUID, error) {
	if raw == nil || *raw == "" {
		return pgtype.UUID{}, nil
	}
	id, err := uuid.Parse(*raw)
	if err != nil {
		return pgtype.UUID{}, fmt.Errorf("编号格式不正确")
	}
	return pgtype.UUID{Bytes: id, Valid: true}, nil
}

func parseUUIDList(raw []string) ([]pgtype.UUID, error) {
	out := make([]pgtype.UUID, 0, len(raw))
	for _, item := range raw {
		id, err := parseUUID(item)
		if err != nil {
			return nil, err
		}
		out = append(out, id)
	}
	return out, nil
}

func optionalText(raw *string) pgtype.Text {
	if raw == nil {
		return pgtype.Text{}
	}
	return pgtype.Text{String: *raw, Valid: true}
}

func optionalTextValue(raw string) pgtype.Text {
	if raw == "" {
		return pgtype.Text{}
	}
	return pgtype.Text{String: raw, Valid: true}
}

func uuidToString(id pgtype.UUID) string {
	if !id.Valid {
		return ""
	}
	return uuid.UUID(id.Bytes).String()
}

func uuidStrings(ids []pgtype.UUID) []string {
	out := make([]string, 0, len(ids))
	for _, id := range ids {
		if id.Valid {
			out = append(out, uuidToString(id))
		}
	}
	return out
}

func textOrNil(v pgtype.Text) *string {
	if !v.Valid {
		return nil
	}
	s := v.String
	return &s
}

func timeOrNil(v pgtype.Timestamptz) *string {
	if !v.Valid {
		return nil
	}
	s := v.Time.Format("2006-01-02T15:04:05.999999999Z07:00")
	return &s
}

func dateOrNil(v pgtype.Date) *string {
	if !v.Valid {
		return nil
	}
	s := v.Time.Format("2006-01-02")
	return &s
}

func uuidOrNil(v pgtype.UUID) *string {
	if !v.Valid {
		return nil
	}
	s := uuidToString(v)
	return &s
}

func badRequest(c *gin.Context, err error) {
	c.JSON(http.StatusBadRequest, gin.H{"error": bindErrorMessage(err)})
}

func dbError(c *gin.Context, err error, notFound, conflict string) {
	var pgErr *pgconn.PgError
	switch {
	case errors.Is(err, pgx.ErrNoRows):
		if notFound == "" {
			notFound = "记录不存在"
		}
		c.JSON(http.StatusNotFound, gin.H{"error": notFound})
	case errors.As(err, &pgErr) && pgErr.Code == pgUniqueViolation:
		if conflict == "" {
			conflict = "记录已存在"
		}
		c.JSON(http.StatusConflict, gin.H{"error": conflict})
	default:
		slog.ErrorContext(c.Request.Context(), "database error", slog.Any("error", err))
		c.JSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
	}
}

func currentUserID(c *gin.Context) pgtype.UUID {
	v, _ := c.Get(ctxSysUserID)
	id, _ := v.(pgtype.UUID)
	return id
}

func hasPerm(c *gin.Context, perm string) bool {
	if super, ok := c.Get(ctxSuperAdmin); ok {
		if b, _ := super.(bool); b {
			return true
		}
	}
	raw, ok := c.Get(ctxPerms)
	if !ok {
		return false
	}
	perms, _ := raw.(map[string]struct{})
	_, ok = perms[perm]
	return ok
}

func requireAnyPerm(c *gin.Context, perms ...string) bool {
	for _, p := range perms {
		if hasPerm(c, p) {
			return true
		}
	}
	c.JSON(http.StatusForbidden, gin.H{"error": "没有操作权限"})
	return false
}

func withTx(ctx context.Context, pool *pgxpool.Pool, fn func(*sqlc.Queries) error) error {
	tx, err := pool.Begin(ctx)
	if err != nil {
		return err
	}
	defer tx.Rollback(ctx)
	if err := fn(sqlc.New(tx)); err != nil {
		return err
	}
	return tx.Commit(ctx)
}

func enableOrDefault(v string) sqlc.EnableState {
	if v == "" {
		return sqlc.EnableStateEnabled
	}
	return sqlc.EnableState(v)
}
