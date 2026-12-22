package handler

import (
	"net/http"

	"github.com/gin-gonic/gin"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type MenuHandler struct {
	q sqlc.Querier
}

func NewMenuHandler(q sqlc.Querier) *MenuHandler {
	return &MenuHandler{q: q}
}

func (h *MenuHandler) Register(g *gin.RouterGroup) {
	g.GET("/tree", h.tree)
	g.GET("", h.list)
	g.GET("/:id", h.get)
	g.POST("", h.create)
	g.PUT("/:id", h.update)
	g.DELETE("/:id", h.delete)
}

type menuReq struct {
	ParentID  *string `json:"parent_id"`
	Name      string  `json:"name" binding:"required,max=64"`
	Type      string  `json:"type" binding:"required,oneof=catalog menu button"`
	Path      *string `json:"path" binding:"omitempty,max=255"`
	Component *string `json:"component" binding:"omitempty,max=255"`
	Perm      *string `json:"perm" binding:"omitempty,max=64"`
	Icon      *string `json:"icon" binding:"omitempty,max=64"`
	Sort      int32   `json:"sort"`
	Visible   *bool   `json:"visible"`
	KeepAlive *bool   `json:"keep_alive"`
	Status    string  `json:"status" binding:"omitempty,oneof=enabled disabled"`
	Remark    *string `json:"remark" binding:"omitempty,max=255"`
}

func (h *MenuHandler) tree(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:list", "sys:role:perm") {
		return
	}
	items, err := h.q.ListMenus(c.Request.Context())
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	c.JSON(http.StatusOK, buildMenuTree(items, false))
}

func (h *MenuHandler) list(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:list") {
		return
	}
	items, err := h.q.ListMenus(c.Request.Context())
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]menuDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toMenuDTO(item))
	}
	c.JSON(http.StatusOK, out)
}

func (h *MenuHandler) get(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	item, err := h.q.GetMenu(c.Request.Context(), id)
	if err != nil {
		dbError(c, err, "菜单不存在", "")
		return
	}
	c.JSON(http.StatusOK, toMenuDTO(item))
}

func (h *MenuHandler) create(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:create") {
		return
	}
	var req menuReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	params, err := menuParamsFromReq(req)
	if err != nil {
		badRequest(c, err)
		return
	}
	item, err := h.q.CreateMenu(c.Request.Context(), params)
	if err != nil {
		dbError(c, err, "", "权限标识已存在")
		return
	}
	c.JSON(http.StatusCreated, toMenuDTO(item))
}

func (h *MenuHandler) update(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:update") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req menuReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	create, err := menuParamsFromReq(req)
	if err != nil {
		badRequest(c, err)
		return
	}
	if create.ParentID.Valid && create.ParentID.Bytes == id.Bytes {
		c.JSON(http.StatusBadRequest, gin.H{"error": "上级菜单不能是自身"})
		return
	}
	item, err := h.q.UpdateMenu(c.Request.Context(), sqlc.UpdateMenuParams{
		ID:        id,
		ParentID:  create.ParentID,
		Name:      create.Name,
		Type:      create.Type,
		Path:      create.Path,
		Component: create.Component,
		Perm:      create.Perm,
		Icon:      create.Icon,
		Sort:      create.Sort,
		Visible:   create.Visible,
		KeepAlive: create.KeepAlive,
		Status:    create.Status,
		Remark:    create.Remark,
	})
	if err != nil {
		dbError(c, err, "菜单不存在", "权限标识已存在")
		return
	}
	c.JSON(http.StatusOK, toMenuDTO(item))
}

func (h *MenuHandler) delete(c *gin.Context) {
	if !requireAnyPerm(c, "sys:menu:delete") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	children, err := h.q.CountChildMenus(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if children > 0 {
		c.JSON(http.StatusConflict, gin.H{"error": "请先删除下级菜单或按钮"})
		return
	}
	n, err := h.q.SoftDeleteMenu(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if n == 0 {
		c.JSON(http.StatusNotFound, gin.H{"error": "菜单不存在"})
		return
	}
	c.Status(http.StatusNoContent)
}

func menuParamsFromReq(req menuReq) (sqlc.CreateMenuParams, error) {
	parentID, err := parseOptionalUUID(req.ParentID)
	if err != nil {
		return sqlc.CreateMenuParams{}, err
	}
	visible := true
	if req.Visible != nil {
		visible = *req.Visible
	} else if req.Type == "button" {
		visible = false
	}
	keepAlive := true
	if req.KeepAlive != nil {
		keepAlive = *req.KeepAlive
	}
	return sqlc.CreateMenuParams{
		ParentID:  parentID,
		Name:      req.Name,
		Type:      sqlc.MenuType(req.Type),
		Path:      optionalText(req.Path),
		Component: optionalText(req.Component),
		Perm:      optionalText(req.Perm),
		Icon:      optionalText(req.Icon),
		Sort:      req.Sort,
		Visible:   visible,
		KeepAlive: keepAlive,
		Status:    enableOrDefault(req.Status),
		Remark:    optionalText(req.Remark),
	}, nil
}
