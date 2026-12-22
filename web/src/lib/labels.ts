export const enableLabel: Record<string, string> = {
  enabled: "启用",
  disabled: "停用",
};

export const sysUserStatusLabel: Record<string, string> = {
  active: "在职",
  disabled: "禁用",
  resigned: "离职",
};

export const dataScopeLabel: Record<string, string> = {
  all: "全部数据",
  dept: "本部门",
  dept_and_child: "本部门及下级",
  custom: "自定义部门",
  self: "仅本人",
};

export const menuTypeLabel: Record<string, string> = {
  catalog: "目录",
  menu: "菜单",
  button: "按钮",
};

export const userLevelLabel: Record<string, string> = {
  l1: "一级",
  l2: "二级",
  l3: "三级",
  l4: "四级",
  l5: "五级",
};

export const accountLevelLabel: Record<string, string> = {
  normal: "普通用户",
  advanced: "高级用户",
  enterprise: "企业用户",
};

export const companyAuthLabel: Record<string, string> = {
  unverified: "未认证",
  pending: "审核中",
  approved: "已通过",
  rejected_resubmit: "未通过可重提",
  rejected_locked_show: "未通过已锁定(展示)",
  rejected_locked_hide: "未通过已锁定(隐藏)",
};

export const restrictLabel: Record<string, string> = {
  forbid_withdraw: "禁止提现",
  forbid_promote: "禁止推广",
  forbid_login: "禁止登录",
  forbid_recruit: "禁止招募",
  blacklist: "黑名单",
  no_ops: "无运营",
};

export function formatTime(value: string | null | undefined) {
  if (!value) return "-";
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString("zh-CN", { hour12: false });
}
