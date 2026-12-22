package handler

import (
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type deptDTO struct {
	ID       string     `json:"id"`
	ParentID *string    `json:"parent_id"`
	Name     string     `json:"name"`
	Sort     int32      `json:"sort"`
	Status   string     `json:"status"`
	Remark   *string    `json:"remark"`
	AddTime  *string    `json:"add_time"`
	ModTime  *string    `json:"mod_time"`
	Children []*deptDTO `json:"children,omitempty"`
}

type roleDTO struct {
	ID        string   `json:"id"`
	Name      string   `json:"name"`
	Code      string   `json:"code"`
	DataScope string   `json:"data_scope"`
	Status    string   `json:"status"`
	Remark    *string  `json:"remark"`
	AddTime   *string  `json:"add_time"`
	ModTime   *string  `json:"mod_time"`
	MenuIDs   []string `json:"menu_ids,omitempty"`
	DeptIDs   []string `json:"dept_ids,omitempty"`
}

type menuDTO struct {
	ID        string     `json:"id"`
	ParentID  *string    `json:"parent_id"`
	Name      string     `json:"name"`
	Type      string     `json:"type"`
	Path      *string    `json:"path"`
	Component *string    `json:"component"`
	Perm      *string    `json:"perm"`
	Icon      *string    `json:"icon"`
	Sort      int32      `json:"sort"`
	Visible   bool       `json:"visible"`
	KeepAlive bool       `json:"keep_alive"`
	Status    string     `json:"status"`
	Remark    *string    `json:"remark"`
	AddTime   *string    `json:"add_time"`
	ModTime   *string    `json:"mod_time"`
	Children  []*menuDTO `json:"children,omitempty"`
}

type sysUserDTO struct {
	ID       string    `json:"id"`
	DeptID   string    `json:"dept_id"`
	DeptName string    `json:"dept_name,omitempty"`
	Username string    `json:"username"`
	RealName string    `json:"real_name"`
	NickName *string   `json:"nick_name"`
	Phone    *string   `json:"phone"`
	Email    *string   `json:"email"`
	HeadImg  *string   `json:"head_img"`
	Status   string    `json:"status"`
	Remark   *string   `json:"remark"`
	AddTime  *string   `json:"add_time"`
	ModTime  *string   `json:"mod_time"`
	RoleIDs  []string  `json:"role_ids,omitempty"`
	Roles    []roleDTO `json:"roles,omitempty"`
}

type userDTO struct {
	ID           string  `json:"id"`
	ShareID      *string `json:"share_id"`
	Phone        string  `json:"phone"`
	NickName     *string `json:"nick_name"`
	HeadImg      *string `json:"head_img"`
	UserLevel    string  `json:"user_level"`
	AccountLevel string  `json:"account_level"`
	Remark       *string `json:"remark"`
	AddTime      *string `json:"add_time"`
	ModTime      *string `json:"mod_time"`
}

type identityDTO struct {
	ID               string  `json:"id"`
	UserID           string  `json:"user_id"`
	RealName         string  `json:"real_name"`
	IDCard           string  `json:"id_card"`
	FrontImg         *string `json:"front_img"`
	BackImg          *string `json:"back_img"`
	Region           *string `json:"region"`
	Address          *string `json:"address"`
	Nation           *string `json:"nation"`
	Gender           *string `json:"gender"`
	Birthday         *string `json:"birthday"`
	IssuingAuthority *string `json:"issuing_authority"`
	IssuingDate      *string `json:"issuing_date"`
	ExpireTime       *string `json:"expire_time"`
	AddTime          *string `json:"add_time"`
	ModTime          *string `json:"mod_time"`
}

type companyDTO struct {
	ID                    string  `json:"id"`
	UserID                string  `json:"user_id"`
	Name                  string  `json:"name"`
	TaxNo                 string  `json:"tax_no"`
	AuthStatus            string  `json:"auth_status"`
	Position              *string `json:"position"`
	LicenseImg            *string `json:"license_img"`
	LegalName             *string `json:"legal_name"`
	CompanyType           *string `json:"company_type"`
	Address               *string `json:"address"`
	RegisteredCapital     *string `json:"registered_capital"`
	EstablishDate         *string `json:"establish_date"`
	LicenseStartDate      *string `json:"license_start_date"`
	LicenseEndDate        *string `json:"license_end_date"`
	RegistrationAuthority *string `json:"registration_authority"`
	BusinessScope         *string `json:"business_scope"`
	WorkplaceImg          *string `json:"workplace_img"`
	AuditRemark           *string `json:"audit_remark"`
	AuditorID             *string `json:"auditor_id"`
	AuditTime             *string `json:"audit_time"`
	AddTime               *string `json:"add_time"`
	ModTime               *string `json:"mod_time"`
}

type restrictDTO struct {
	ID            string  `json:"id"`
	UserID        string  `json:"user_id"`
	Status        string  `json:"status"`
	OperatorID    string  `json:"operator_id"`
	OperatorName  string  `json:"operator_name,omitempty"`
	Reason        *string `json:"reason"`
	ReleaserID    *string `json:"releaser_id"`
	ReleaserName  *string `json:"releaser_name,omitempty"`
	ReleaseReason *string `json:"release_reason"`
	ReleaseTime   *string `json:"release_time"`
	AddTime       *string `json:"add_time"`
	ModTime       *string `json:"mod_time"`
}

func toDeptDTO(d sqlc.Dept) deptDTO {
	return deptDTO{
		ID:       uuidToString(d.ID),
		ParentID: uuidOrNil(d.ParentID),
		Name:     d.Name,
		Sort:     d.Sort,
		Status:   string(d.Status),
		Remark:   textOrNil(d.Remark),
		AddTime:  timeOrNil(d.AddTime),
		ModTime:  timeOrNil(d.ModTime),
	}
}

func toRoleDTO(r sqlc.Role) roleDTO {
	return roleDTO{
		ID:        uuidToString(r.ID),
		Name:      r.Name,
		Code:      r.Code,
		DataScope: string(r.DataScope),
		Status:    string(r.Status),
		Remark:    textOrNil(r.Remark),
		AddTime:   timeOrNil(r.AddTime),
		ModTime:   timeOrNil(r.ModTime),
	}
}

func toMenuDTO(m sqlc.Menu) menuDTO {
	return menuDTO{
		ID:        uuidToString(m.ID),
		ParentID:  uuidOrNil(m.ParentID),
		Name:      m.Name,
		Type:      string(m.Type),
		Path:      textOrNil(m.Path),
		Component: textOrNil(m.Component),
		Perm:      textOrNil(m.Perm),
		Icon:      textOrNil(m.Icon),
		Sort:      m.Sort,
		Visible:   m.Visible,
		KeepAlive: m.KeepAlive,
		Status:    string(m.Status),
		Remark:    textOrNil(m.Remark),
		AddTime:   timeOrNil(m.AddTime),
		ModTime:   timeOrNil(m.ModTime),
	}
}

func toSysUserDTO(u sqlc.SysUser) sysUserDTO {
	return sysUserDTO{
		ID:       uuidToString(u.ID),
		DeptID:   uuidToString(u.DeptID),
		Username: u.Username,
		RealName: u.RealName,
		NickName: textOrNil(u.NickName),
		Phone:    textOrNil(u.Phone),
		Email:    textOrNil(u.Email),
		HeadImg:  textOrNil(u.HeadImg),
		Status:   string(u.Status),
		Remark:   textOrNil(u.Remark),
		AddTime:  timeOrNil(u.AddTime),
		ModTime:  timeOrNil(u.ModTime),
	}
}

func toSysUserRowDTO(u sqlc.ListSysUsersRow) sysUserDTO {
	return sysUserDTO{
		ID:       uuidToString(u.ID),
		DeptID:   uuidToString(u.DeptID),
		DeptName: u.DeptName,
		Username: u.Username,
		RealName: u.RealName,
		NickName: textOrNil(u.NickName),
		Phone:    textOrNil(u.Phone),
		Email:    textOrNil(u.Email),
		HeadImg:  textOrNil(u.HeadImg),
		Status:   string(u.Status),
		Remark:   textOrNil(u.Remark),
		AddTime:  timeOrNil(u.AddTime),
		ModTime:  timeOrNil(u.ModTime),
	}
}

func toUserDTO(u sqlc.User) userDTO {
	return userDTO{
		ID:           uuidToString(u.ID),
		ShareID:      uuidOrNil(u.ShareID),
		Phone:        u.Phone,
		NickName:     textOrNil(u.NickName),
		HeadImg:      textOrNil(u.HeadImg),
		UserLevel:    string(u.UserLevel),
		AccountLevel: string(u.AccountLevel),
		Remark:       textOrNil(u.Remark),
		AddTime:      timeOrNil(u.AddTime),
		ModTime:      timeOrNil(u.ModTime),
	}
}

func toIdentityDTO(v sqlc.UserIdentity) identityDTO {
	var gender *string
	if v.Gender.Valid {
		s := string(v.Gender.Gender)
		gender = &s
	}
	return identityDTO{
		ID:               uuidToString(v.ID),
		UserID:           uuidToString(v.UserID),
		RealName:         v.RealName,
		IDCard:           v.IDCard,
		FrontImg:         textOrNil(v.FrontImg),
		BackImg:          textOrNil(v.BackImg),
		Region:           textOrNil(v.Region),
		Address:          textOrNil(v.Address),
		Nation:           textOrNil(v.Nation),
		Gender:           gender,
		Birthday:         dateOrNil(v.Birthday),
		IssuingAuthority: textOrNil(v.IssuingAuthority),
		IssuingDate:      dateOrNil(v.IssuingDate),
		ExpireTime:       dateOrNil(v.ExpireTime),
		AddTime:          timeOrNil(v.AddTime),
		ModTime:          timeOrNil(v.ModTime),
	}
}

func toCompanyDTO(v sqlc.UserCompany) companyDTO {
	return companyDTO{
		ID:                    uuidToString(v.ID),
		UserID:                uuidToString(v.UserID),
		Name:                  v.Name,
		TaxNo:                 v.TaxNo,
		AuthStatus:            string(v.AuthStatus),
		Position:              textOrNil(v.Position),
		LicenseImg:            textOrNil(v.LicenseImg),
		LegalName:             textOrNil(v.LegalName),
		CompanyType:           textOrNil(v.CompanyType),
		Address:               textOrNil(v.Address),
		RegisteredCapital:     textOrNil(v.RegisteredCapital),
		EstablishDate:         dateOrNil(v.EstablishDate),
		LicenseStartDate:      dateOrNil(v.LicenseStartDate),
		LicenseEndDate:        dateOrNil(v.LicenseEndDate),
		RegistrationAuthority: textOrNil(v.RegistrationAuthority),
		BusinessScope:         textOrNil(v.BusinessScope),
		WorkplaceImg:          textOrNil(v.WorkplaceImg),
		AuditRemark:           textOrNil(v.AuditRemark),
		AuditorID:             uuidOrNil(v.AuditorID),
		AuditTime:             timeOrNil(v.AuditTime),
		AddTime:               timeOrNil(v.AddTime),
		ModTime:               timeOrNil(v.ModTime),
	}
}

func toRestrictDTO(v sqlc.ListUserRestrictsRow) restrictDTO {
	return restrictDTO{
		ID:            uuidToString(v.ID),
		UserID:        uuidToString(v.UserID),
		Status:        string(v.Status),
		OperatorID:    uuidToString(v.OperatorID),
		OperatorName:  v.OperatorName,
		Reason:        textOrNil(v.Reason),
		ReleaserID:    uuidOrNil(v.ReleaserID),
		ReleaserName:  textOrNil(v.ReleaserName),
		ReleaseReason: textOrNil(v.ReleaseReason),
		ReleaseTime:   timeOrNil(v.ReleaseTime),
		AddTime:       timeOrNil(v.AddTime),
		ModTime:       timeOrNil(v.ModTime),
	}
}

func buildDeptTree(items []sqlc.Dept) []*deptDTO {
	nodes := make(map[string]*deptDTO, len(items))
	order := make([]*deptDTO, 0, len(items))
	for _, item := range items {
		dto := toDeptDTO(item)
		dto.Children = []*deptDTO{}
		nodes[dto.ID] = &dto
		order = append(order, nodes[dto.ID])
	}
	roots := make([]*deptDTO, 0)
	for _, node := range order {
		if node.ParentID != nil {
			if parent, ok := nodes[*node.ParentID]; ok {
				parent.Children = append(parent.Children, node)
				continue
			}
		}
		roots = append(roots, node)
	}
	return roots
}

func buildMenuTree(items []sqlc.Menu, onlyNav bool) []*menuDTO {
	nodes := make(map[string]*menuDTO, len(items))
	order := make([]*menuDTO, 0, len(items))
	for _, item := range items {
		if onlyNav {
			if item.Type == sqlc.MenuTypeButton || !item.Visible || item.Status != sqlc.EnableStateEnabled {
				continue
			}
		}
		dto := toMenuDTO(item)
		dto.Children = []*menuDTO{}
		nodes[dto.ID] = &dto
		order = append(order, nodes[dto.ID])
	}
	roots := make([]*menuDTO, 0)
	for _, node := range order {
		if node.ParentID != nil {
			if parent, ok := nodes[*node.ParentID]; ok {
				parent.Children = append(parent.Children, node)
				continue
			}
		}
		roots = append(roots, node)
	}
	return roots
}
