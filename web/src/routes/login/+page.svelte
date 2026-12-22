<script lang="ts">
  import { goto } from "$app/navigation";
  import { auth } from "#lib/auth.svelte.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import ThemeSwitch from "#lib/components/ThemeSwitch.svelte";

  let username = $state("");
  let password = $state("");
  let loading = $state(false);
  let fieldError = $state({ username: "", password: "" });

  function validate() {
    const name = username.trim();
    fieldError = {
      username: !name ? "请输入用户名" : name.length > 64 ? "用户名不能超过 64 位" : "",
      password: !password ? "请输入密码" : password.length > 72 ? "密码不能超过 72 位" : "",
    };
    return !fieldError.username && !fieldError.password;
  }

  async function submit(e: Event) {
    e.preventDefault();
    if (!validate()) {
      toast.push("请完善登录信息");
      return;
    }
    loading = true;
    try {
      await auth.login(username.trim(), password);
      await goto("/dashboard");
    } catch (err) {
      toastError(err, "登录失败");
      fieldError = { username: "用户名或密码不正确", password: "用户名或密码不正确" };
    } finally {
      loading = false;
    }
  }
</script>

<div class="min-h-screen grid lg:grid-cols-2 bg-base-200">
  <div class="hidden lg:flex flex-col justify-between p-10 bg-primary text-primary-content">
    <div>
      <div class="text-xl font-semibold tracking-wide">WB Admin</div>
      <p class="mt-2 max-w-md text-sm opacity-80">
        面向内部运营的通用管理后台，覆盖组织、权限、系统账号与业务用户。
      </p>
    </div>
    <div class="grid grid-cols-2 gap-3 max-w-lg">
      <div class="rounded-box bg-primary-content/10 p-3">
        <div class="text-xs opacity-70">权限模型</div>
        <div class="mt-1 text-sm font-medium">角色 · 菜单 · 数据范围</div>
      </div>
      <div class="rounded-box bg-primary-content/10 p-3">
        <div class="text-xs opacity-70">业务用户</div>
        <div class="mt-1 text-sm font-medium">实名 · 企业 · 限制</div>
      </div>
    </div>
  </div>
  <div class="relative flex items-center justify-center p-5">
    <div class="absolute right-4 top-3">
      <ThemeSwitch />
    </div>
    <form class="card w-full max-w-sm bg-base-100 shadow-md" onsubmit={submit} novalidate>
      <div class="card-body gap-3">
        <div>
          <h1 class="text-lg font-semibold">登录管理后台</h1>
          <p class="mt-0.5 text-xs opacity-60">使用系统用户账号进入</p>
        </div>
        <label class="form-control">
          <span class="label-text mb-1 text-xs">用户名</span>
          <input
            class="input input-bordered input-sm w-full {fieldError.username ? 'input-error' : ''}"
            bind:value={username}
            autocomplete="username"
          />
          {#if fieldError.username}<span class="field-hint">{fieldError.username}</span>{/if}
        </label>
        <label class="form-control">
          <span class="label-text mb-1 text-xs">密码</span>
          <input
            class="input input-bordered input-sm w-full {fieldError.password ? 'input-error' : ''}"
            type="password"
            bind:value={password}
            autocomplete="current-password"
          />
          {#if fieldError.password}<span class="field-hint">{fieldError.password}</span>{/if}
        </label>
        <button class="btn btn-primary btn-sm w-full" disabled={loading}>
          {#if loading}<span class="loading loading-spinner loading-xs"></span>{/if}
          登录
        </button>
        <p class="text-[11px] opacity-50">
          初始账号与密码见本地 `.env` 中的 `ADMIN_USER` / `ADMIN_PASSWORD`
        </p>
      </div>
    </form>
  </div>
</div>
