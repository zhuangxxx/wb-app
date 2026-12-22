import { ApiError } from "./api.ts";

export type ToastKind = "error" | "success" | "info";

export interface ToastItem {
  id: number;
  kind: ToastKind;
  text: string;
}

const englishMessages: Record<string, string> = {
  "internal server error": "服务器内部错误",
  "permission denied": "没有操作权限",
  "not found": "记录不存在",
  "already exists": "记录已存在",
  "user not found": "用户不存在",
  "sys user not found": "系统用户不存在",
  "role not found": "角色不存在",
  "menu not found": "菜单不存在",
  "dept not found": "部门不存在",
  "identity not found": "实名信息不存在",
  "company not found": "企业信息不存在",
  "restrict not found": "限制记录不存在",
  "invalid uuid": "编号格式不正确",
  "invalid id": "无效的编号",
  "invalid token": "登录已失效",
};

class ToastStore {
  items = $state<ToastItem[]>([]);
  private seq = 0;

  push(text: string, kind: ToastKind = "error") {
    const msg = text.trim();
    if (!msg) return;
    if (this.items.some((t) => t.text === msg && t.kind === kind)) return;
    const id = ++this.seq;
    this.items = [...this.items, { id, kind, text: msg }];
    window.setTimeout(() => this.dismiss(id), 4200);
  }

  dismiss(id: number) {
    this.items = this.items.filter((t) => t.id !== id);
  }
}

export const toast = new ToastStore();

export function toastError(err: unknown, fallback = "操作失败") {
  toast.push(toChineseError(err instanceof ApiError ? err.message : fallback, fallback), "error");
}

function toChineseError(message: string, fallback: string) {
  const raw = message.trim();
  if (!raw) return fallback;
  if (/[\u4e00-\u9fff]/.test(raw)) return raw;
  const mapped = englishMessages[raw.toLowerCase()] ?? englishMessages[raw];
  if (mapped) return mapped;
  if (/^invalid\b/i.test(raw) || /field validation|key:/i.test(raw)) return "请求参数校验失败";
  return fallback;
}
