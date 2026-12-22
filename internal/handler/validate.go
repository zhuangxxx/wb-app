package handler

import (
	"errors"
	"fmt"
	"reflect"
	"strings"
	"unicode"

	"github.com/go-playground/validator/v10"
)

var fieldNames = map[string]string{
	"Username":      "用户名",
	"Password":      "密码",
	"DeptID":        "部门",
	"RealName":      "真实姓名",
	"NickName":      "昵称",
	"Phone":         "手机号",
	"Email":         "邮箱",
	"HeadImg":       "头像",
	"Status":        "状态",
	"Remark":        "备注",
	"Name":          "名称",
	"Code":          "编码",
	"DataScope":     "数据范围",
	"Type":          "类型",
	"Path":          "路径",
	"Component":     "组件",
	"Perm":          "权限标识",
	"Icon":          "图标",
	"UserLevel":     "用户等级",
	"AccountLevel":  "账号级别",
	"AuthStatus":    "审核状态",
	"AuditRemark":   "审核备注",
	"Reason":        "原因",
	"ReleaseReason": "解除原因",
	"Limit":         "每页条数",
	"Offset":        "偏移量",
	"ShareID":       "分享编号",
	"ParentID":      "上级编号",
}

func bindErrorMessage(err error) string {
	var verrs validator.ValidationErrors
	if errors.As(err, &verrs) {
		if len(verrs) == 0 {
			return "请求参数无效"
		}
		return validationMessage(verrs[0])
	}
	msg := strings.TrimSpace(err.Error())
	switch msg {
	case "invalid uuid":
		return "编号格式不正确"
	}
	if containsHan(msg) {
		return msg
	}
	lower := strings.ToLower(msg)
	if strings.Contains(lower, "json") ||
		strings.Contains(lower, "unmarshal") ||
		strings.Contains(lower, "invalid character") ||
		strings.Contains(lower, "unexpected end") {
		return "请求参数格式不正确"
	}
	return "请求参数无效"
}

func validationMessage(e validator.FieldError) string {
	name := fieldLabel(e.Field())
	switch e.Tag() {
	case "required":
		return name + "不能为空"
	case "min":
		if isStringLike(e) {
			return fmt.Sprintf("%s长度不能少于%s", name, e.Param())
		}
		return fmt.Sprintf("%s不能小于%s", name, e.Param())
	case "max":
		if isStringLike(e) {
			return fmt.Sprintf("%s长度不能超过%s", name, e.Param())
		}
		return fmt.Sprintf("%s不能大于%s", name, e.Param())
	case "len":
		return fmt.Sprintf("%s必须为%s位", name, e.Param())
	case "email":
		return name + "格式不正确"
	case "oneof":
		return name + "取值无效"
	default:
		return name + "校验失败"
	}
}

func fieldLabel(field string) string {
	if name, ok := fieldNames[field]; ok {
		return name
	}
	return field
}

func isStringLike(e validator.FieldError) bool {
	kind := e.Kind()
	if kind == reflect.Ptr {
		kind = e.Type().Elem().Kind()
	}
	return kind == reflect.String
}

func containsHan(s string) bool {
	for _, r := range s {
		if unicode.Is(unicode.Han, r) {
			return true
		}
	}
	return false
}
