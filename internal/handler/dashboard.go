package handler

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgtype"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type DashboardHandler struct {
	q sqlc.Querier
}

func NewDashboardHandler(q sqlc.Querier) *DashboardHandler {
	return &DashboardHandler{q: q}
}

func (h *DashboardHandler) Register(g *gin.RouterGroup) {
	g.GET("/stats", h.stats)
}

func (h *DashboardHandler) stats(c *gin.Context) {
	if !requireAnyPerm(c, "dashboard:view") {
		return
	}
	ctx := c.Request.Context()
	userTotal, err := h.q.CountUsersTotal(ctx)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	pending, err := h.q.CountPendingCompanies(ctx)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	restricts, err := h.q.CountActiveRestricts(ctx)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	sysUsers, err := h.q.CountSysUsers(ctx, sqlc.CountSysUsersParams{
		ScopeAll: true,
		DeptIds:  []pgtype.UUID{},
	})
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	levels, err := h.q.CountUsersByLevel(ctx)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	levelMap := map[string]int64{}
	for _, row := range levels {
		levelMap[string(row.UserLevel)] = row.Total
	}
	c.JSON(http.StatusOK, gin.H{
		"user_total":        userTotal,
		"sys_user_total":    sysUsers,
		"pending_companies": pending,
		"active_restricts":  restricts,
		"user_level_counts": levelMap,
	})
}
