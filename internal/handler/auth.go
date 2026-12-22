package handler

import (
	"net/http"
	"strings"
	"time"

	"github.com/gin-gonic/gin"

	"github.com/zhuangxxx/wb-app/internal/auth"
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type AuthHandler struct {
	q         sqlc.Querier
	jwtSecret string
	jwtTTL    time.Duration
}

func NewAuthHandler(q sqlc.Querier, jwtSecret string, jwtTTL time.Duration) *AuthHandler {
	return &AuthHandler{q: q, jwtSecret: jwtSecret, jwtTTL: jwtTTL}
}

func (h *AuthHandler) RegisterPublic(g *gin.RouterGroup) {
	g.POST("/login", h.login)
}

func (h *AuthHandler) Register(g *gin.RouterGroup) {
	g.GET("/me", h.me)
	g.POST("/logout", h.logout)
}

type loginReq struct {
	Username string `json:"username" binding:"required,min=1,max=64"`
	Password string `json:"password" binding:"required,min=1,max=72"`
}

func (h *AuthHandler) login(c *gin.Context) {
	var req loginReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	u, err := h.q.GetSysUserByUsername(c.Request.Context(), strings.TrimSpace(req.Username))
	if err != nil {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "用户名或密码错误"})
		return
	}
	if u.Status != sqlc.SysUserStatusActive {
		c.JSON(http.StatusForbidden, gin.H{"error": "账号已停用或离职"})
		return
	}
	if !auth.CheckPassword(u.Password, req.Password) {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "用户名或密码错误"})
		return
	}
	token, err := auth.IssueToken(h.jwtSecret, uuidToString(u.ID), h.jwtTTL)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "服务器内部错误"})
		return
	}
	c.JSON(http.StatusOK, gin.H{
		"token":      token,
		"expires_in": int(h.jwtTTL.Seconds()),
		"user":       toSysUserDTO(u),
	})
}

func (h *AuthHandler) me(c *gin.Context) {
	uid := currentUserID(c)
	ctx := c.Request.Context()
	u, err := h.q.GetSysUser(ctx, uid)
	if err != nil {
		dbError(c, err, "用户不存在", "")
		return
	}
	roles, err := h.q.ListSysUserRoles(ctx, uid)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	super, err := h.q.HasSuperAdminRole(ctx, uid)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	var menus []sqlc.Menu
	perms := []string{}
	if super {
		menus, err = h.q.ListMenus(ctx)
		if err != nil {
			dbError(c, err, "", "")
			return
		}
		for _, m := range menus {
			if m.Perm.Valid && m.Perm.String != "" && m.Status == sqlc.EnableStateEnabled {
				perms = append(perms, m.Perm.String)
			}
		}
	} else {
		menus, err = h.q.ListMenusBySysUser(ctx, uid)
		if err != nil {
			dbError(c, err, "", "")
			return
		}
		raw, err := h.q.ListPermsBySysUser(ctx, uid)
		if err != nil {
			dbError(c, err, "", "")
			return
		}
		for _, p := range raw {
			if p.Valid && p.String != "" {
				perms = append(perms, p.String)
			}
		}
	}
	roleDTOs := make([]roleDTO, 0, len(roles))
	for _, r := range roles {
		roleDTOs = append(roleDTOs, toRoleDTO(r))
	}
	c.JSON(http.StatusOK, gin.H{
		"user":        toSysUserDTO(u),
		"roles":       roleDTOs,
		"perms":       perms,
		"menus":       buildMenuTree(menus, true),
		"super_admin": super,
	})
}

func (h *AuthHandler) logout(c *gin.Context) {
	c.Status(http.StatusNoContent)
}
