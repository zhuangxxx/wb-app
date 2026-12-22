export type EnableState = "enabled" | "disabled";
export type SysUserStatus = "active" | "disabled" | "resigned";
export type DataScope = "all" | "dept" | "dept_and_child" | "custom" | "self";
export type MenuType = "catalog" | "menu" | "button";
export type UserLevel = "l1" | "l2" | "l3" | "l4" | "l5";
export type AccountLevel = "normal" | "advanced" | "enterprise";

export interface PageResult<T> {
  items: T[];
  total: number;
}

export interface Dept {
  id: string;
  parent_id: string | null;
  name: string;
  sort: number;
  status: EnableState;
  remark: string | null;
  add_time: string | null;
  mod_time: string | null;
  children?: Dept[];
}

export interface Role {
  id: string;
  name: string;
  code: string;
  data_scope: DataScope;
  status: EnableState;
  remark: string | null;
  add_time: string | null;
  mod_time: string | null;
  menu_ids?: string[];
  dept_ids?: string[];
}

export interface Menu {
  id: string;
  parent_id: string | null;
  name: string;
  type: MenuType;
  path: string | null;
  component: string | null;
  perm: string | null;
  icon: string | null;
  sort: number;
  visible: boolean;
  keep_alive: boolean;
  status: EnableState;
  remark: string | null;
  add_time: string | null;
  mod_time: string | null;
  children?: Menu[];
}

export interface SysUser {
  id: string;
  dept_id: string;
  dept_name?: string;
  username: string;
  real_name: string;
  nick_name: string | null;
  phone: string | null;
  email: string | null;
  head_img: string | null;
  status: SysUserStatus;
  remark: string | null;
  add_time: string | null;
  mod_time: string | null;
  role_ids?: string[];
  roles?: Role[];
}

export interface User {
  id: string;
  share_id: string | null;
  phone: string;
  nick_name: string | null;
  head_img: string | null;
  user_level: UserLevel;
  account_level: AccountLevel;
  remark: string | null;
  add_time: string | null;
  mod_time: string | null;
}

export interface Identity {
  id: string;
  user_id: string;
  real_name: string;
  id_card: string;
  front_img: string | null;
  back_img: string | null;
  region: string | null;
  address: string | null;
  nation: string | null;
  gender: string | null;
  birthday: string | null;
  issuing_authority: string | null;
  issuing_date: string | null;
  expire_time: string | null;
}

export interface Company {
  id: string;
  user_id: string;
  name: string;
  tax_no: string;
  auth_status: string;
  position: string | null;
  license_img: string | null;
  legal_name: string | null;
  company_type: string | null;
  address: string | null;
  audit_remark: string | null;
  audit_time: string | null;
}

export interface Restrict {
  id: string;
  user_id: string;
  status: string;
  operator_id: string;
  operator_name?: string;
  reason: string | null;
  releaser_id: string | null;
  releaser_name?: string | null;
  release_reason: string | null;
  release_time: string | null;
  add_time: string | null;
}

export interface Me {
  user: SysUser;
  roles: Role[];
  perms: string[];
  menus: Menu[];
  super_admin: boolean;
}

export interface DashboardStats {
  user_total: number;
  sys_user_total: number;
  pending_companies: number;
  active_restricts: number;
  user_level_counts: Record<string, number>;
}
