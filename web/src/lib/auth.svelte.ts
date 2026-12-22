import { api, getToken, setToken } from "./api.ts";
import type { Me } from "./types.ts";

class AuthStore {
  token = $state<string | null>(null);
  me = $state<Me | null>(null);
  ready = $state(false);

  get perms() {
    return new Set(this.me?.perms ?? []);
  }

  can(perm: string) {
    if (!this.me) return false;
    if (this.me.super_admin) return true;
    return this.perms.has(perm);
  }

  async restore() {
    const token = getToken();
    this.token = token;
    if (!token) {
      this.me = null;
      this.ready = true;
      return;
    }
    try {
      this.me = await api<Me>("/api/v1/auth/me");
    } catch {
      setToken(null);
      this.token = null;
      this.me = null;
    } finally {
      this.ready = true;
    }
  }

  async login(username: string, password: string) {
    const data = await api<{ token: string }>("/api/v1/auth/login", {
      method: "POST",
      body: JSON.stringify({ username, password }),
    });
    setToken(data.token);
    this.token = data.token;
    this.me = await api<Me>("/api/v1/auth/me");
  }

  async logout() {
    try {
      await api("/api/v1/auth/logout", { method: "POST" });
    } catch {
      /* ignore */
    }
    setToken(null);
    this.token = null;
    this.me = null;
  }
}

export const auth = new AuthStore();
