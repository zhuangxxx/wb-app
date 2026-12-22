package server

import (
	"net/http"
	"strings"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
	"github.com/jackc/pgx/v5/pgtype"

	"github.com/zhuangxxx/wb-app/internal/auth"
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

func cors() gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Header("Access-Control-Allow-Origin", "*")
		c.Header("Access-Control-Allow-Headers", "Authorization, Content-Type")
		c.Header("Access-Control-Allow-Methods", "GET,POST,PUT,PATCH,DELETE,OPTIONS")
		if c.Request.Method == http.MethodOptions {
			c.AbortWithStatus(http.StatusNoContent)
			return
		}
		c.Next()
	}
}

func authenticate(secret string, q sqlc.Querier) gin.HandlerFunc {
	return func(c *gin.Context) {
		header := c.GetHeader("Authorization")
		raw := strings.TrimPrefix(header, "Bearer ")
		if raw == "" || raw == header {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "未登录"})
			return
		}
		claims, err := auth.ParseToken(secret, raw)
		if err != nil {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "登录已失效"})
			return
		}
		id, err := uuid.Parse(claims.UserID)
		if err != nil {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "登录已失效"})
			return
		}
		uid := pgtype.UUID{Bytes: id, Valid: true}
		user, err := q.GetSysUser(c.Request.Context(), uid)
		if err != nil || user.Status != sqlc.SysUserStatusActive {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "账号不可用"})
			return
		}
		super, err := q.HasSuperAdminRole(c.Request.Context(), uid)
		if err != nil {
			c.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
			return
		}
		perms := map[string]struct{}{}
		if !super {
			rawPerms, err := q.ListPermsBySysUser(c.Request.Context(), uid)
			if err != nil {
				c.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
				return
			}
			for _, p := range rawPerms {
				if p.Valid && p.String != "" {
					perms[p.String] = struct{}{}
				}
			}
		}
		c.Set("sys_user_id", uid)
		c.Set("sys_user", user)
		c.Set("perms", perms)
		c.Set("super_admin", super)
		c.Next()
	}
}
