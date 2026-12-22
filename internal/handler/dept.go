package handler

import (
	"net/http"

	"github.com/gin-gonic/gin"

	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type DeptHandler struct {
	q sqlc.Querier
}

func NewDeptHandler(q sqlc.Querier) *DeptHandler {
	return &DeptHandler{q: q}
}

func (h *DeptHandler) Register(g *gin.RouterGroup) {
	g.GET("/tree", h.tree)
	g.GET("", h.list)
	g.GET("/:id", h.get)
	g.POST("", h.create)
	g.PUT("/:id", h.update)
	g.DELETE("/:id", h.delete)
}

type deptReq struct {
	ParentID *string `json:"parent_id"`
	Name     string  `json:"name" binding:"required,max=64"`
	Sort     int32   `json:"sort"`
	Status   string  `json:"status" binding:"omitempty,oneof=enabled disabled"`
	Remark   *string `json:"remark" binding:"omitempty,max=255"`
}

func (h *DeptHandler) tree(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:list", "sys:user:list", "sys:role:data") {
		return
	}
	items, err := h.q.ListDepts(c.Request.Context())
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	c.JSON(http.StatusOK, buildDeptTree(items))
}

func (h *DeptHandler) list(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:list") {
		return
	}
	items, err := h.q.ListDepts(c.Request.Context())
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	out := make([]deptDTO, 0, len(items))
	for _, item := range items {
		out = append(out, toDeptDTO(item))
	}
	c.JSON(http.StatusOK, out)
}

func (h *DeptHandler) get(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:list") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	item, err := h.q.GetDept(c.Request.Context(), id)
	if err != nil {
		dbError(c, err, "部门不存在", "")
		return
	}
	c.JSON(http.StatusOK, toDeptDTO(item))
}

func (h *DeptHandler) create(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:create") {
		return
	}
	var req deptReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	parentID, err := parseOptionalUUID(req.ParentID)
	if err != nil {
		badRequest(c, err)
		return
	}
	item, err := h.q.CreateDept(c.Request.Context(), sqlc.CreateDeptParams{
		ParentID: parentID,
		Name:     req.Name,
		Sort:     req.Sort,
		Status:   enableOrDefault(req.Status),
		Remark:   optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "", "同级部门名称已存在")
		return
	}
	c.JSON(http.StatusCreated, toDeptDTO(item))
}

func (h *DeptHandler) update(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:update") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	var req deptReq
	if err := c.ShouldBindJSON(&req); err != nil {
		badRequest(c, err)
		return
	}
	parentID, err := parseOptionalUUID(req.ParentID)
	if err != nil {
		badRequest(c, err)
		return
	}
	if parentID.Valid && parentID.Bytes == id.Bytes {
		c.JSON(http.StatusBadRequest, gin.H{"error": "上级部门不能是自身"})
		return
	}
	item, err := h.q.UpdateDept(c.Request.Context(), sqlc.UpdateDeptParams{
		ID:       id,
		ParentID: parentID,
		Name:     req.Name,
		Sort:     req.Sort,
		Status:   enableOrDefault(req.Status),
		Remark:   optionalText(req.Remark),
	})
	if err != nil {
		dbError(c, err, "部门不存在", "同级部门名称已存在")
		return
	}
	c.JSON(http.StatusOK, toDeptDTO(item))
}

func (h *DeptHandler) delete(c *gin.Context) {
	if !requireAnyPerm(c, "sys:dept:delete") {
		return
	}
	id, ok := parseUUIDParam(c)
	if !ok {
		return
	}
	ctx := c.Request.Context()
	children, err := h.q.CountChildDepts(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if children > 0 {
		c.JSON(http.StatusConflict, gin.H{"error": "请先删除下级部门"})
		return
	}
	users, err := h.q.CountDeptUsers(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if users > 0 {
		c.JSON(http.StatusConflict, gin.H{"error": "部门下仍有系统用户"})
		return
	}
	n, err := h.q.SoftDeleteDept(ctx, id)
	if err != nil {
		dbError(c, err, "", "")
		return
	}
	if n == 0 {
		c.JSON(http.StatusNotFound, gin.H{"error": "部门不存在"})
		return
	}
	c.Status(http.StatusNoContent)
}
