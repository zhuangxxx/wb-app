<script lang="ts">
  import { onMount } from "svelte";
  import { api, qs } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import Pagination from "#lib/components/Pagination.svelte";
  import { formatTime, sysUserStatusLabel } from "#lib/labels.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import type { Dept, PageResult, Role, SysUser } from "#lib/types.ts";

  let items = $state<SysUser[]>([]);
  let total = $state(0);
  let limit = $state(20);
  let offset = $state(0);
  let keyword = $state("");
  let status = $state("");
  let deptId = $state("");
  let query = $state({ keyword: "", status: "", deptId: "" });
  let depts = $state<Dept[]>([]);
  let roles = $state<Role[]>([]);
  let loading = $state(false);
  let dialog = $state<"edit" | "password" | "roles" | null>(null);
  let current = $state<SysUser | null>(null);
  let form = $state({
    dept_id: "",
    username: "",
    password: "",
    real_name: "",
    nick_name: "",
    phone: "",
    email: "",
    status: "active",
    remark: "",
    role_ids: [] as string[],
  });
  let password = $state("");
  let roleIds = $state<string[]>([]);
  let fieldError = $state({
    username: "",
    password: "",
    real_name: "",
    dept_id: "",
    phone: "",
    email: "",
    reset: "",
  });

  function flatten(nodes: Dept[], acc: Dept[] = []) {
    for (const n of nodes) {
      acc.push(n);
      if (n.children?.length) flatten(n.children, acc);
    }
    return acc;
  }

  async function loadMeta() {
    depts = flatten(await api<Dept[]>("/api/v1/depts/tree"));
    roles = await api<Role[]>("/api/v1/roles/options");
  }

  async function load() {
    loading = true;
    try {
      const data = await api<PageResult<SysUser>>(
        `/api/v1/sys-users${qs({
          limit,
          offset,
          keyword: query.keyword,
          status: query.status,
          dept_id: query.deptId,
        })}`,
      );
      items = data.items;
      total = data.total;
    } catch (err) {
      toastError(err, "加载失败");
    } finally {
      loading = false;
    }
  }

  function search() {
    query = { keyword, status, deptId };
    offset = 0;
    load();
  }

  onMount(() => {
    loadMeta().catch((err) => toastError(err, "加载部门或角色失败"));
    load();
  });

  function resetErrors() {
    fieldError = {
      username: "",
      password: "",
      real_name: "",
      dept_id: "",
      phone: "",
      email: "",
      reset: "",
    };
  }

  function openCreate() {
    current = null;
    form = {
      dept_id: depts[0]?.id ?? "",
      username: "",
      password: "",
      real_name: "",
      nick_name: "",
      phone: "",
      email: "",
      status: "active",
      remark: "",
      role_ids: [],
    };
    resetErrors();
    dialog = "edit";
  }

  function openEdit(row: SysUser) {
    current = row;
    form = {
      dept_id: row.dept_id,
      username: row.username,
      password: "",
      real_name: row.real_name,
      nick_name: row.nick_name ?? "",
      phone: row.phone ?? "",
      email: row.email ?? "",
      status: row.status,
      remark: row.remark ?? "",
      role_ids: row.role_ids ?? [],
    };
    resetErrors();
    dialog = "edit";
  }

  async function save() {
    const username = form.username.trim();
    const phone = form.phone.trim();
    const email = form.email.trim();
    const next = {
      username: !current
        ? !username
          ? "请输入用户名"
          : username.length < 3
            ? "用户名至少 3 位"
            : username.length > 64
              ? "用户名不能超过 64 位"
              : ""
        : "",
      password: !current
        ? form.password.length < 8
          ? "密码至少 8 位"
          : form.password.length > 72
            ? "密码不能超过 72 位"
            : ""
        : "",
      real_name: form.real_name.trim()
        ? form.real_name.trim().length > 64
          ? "真实姓名不能超过 64 位"
          : ""
        : "请输入真实姓名",
      dept_id: form.dept_id ? "" : "请选择部门",
      phone: phone && !/^\d{11}$/.test(phone) ? "请输入11位手机号" : "",
      email: email && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) ? "邮箱格式不正确" : "",
      reset: "",
    };
    fieldError = next;
    if (
      next.username ||
      next.password ||
      next.real_name ||
      next.dept_id ||
      next.phone ||
      next.email
    ) {
      toast.push("请完善表单信息");
      return;
    }
    try {
      if (current) {
        await api(`/api/v1/sys-users/${current.id}`, {
          method: "PUT",
          body: JSON.stringify({
            dept_id: form.dept_id,
            real_name: form.real_name,
            nick_name: form.nick_name || null,
            phone: form.phone || null,
            email: form.email || null,
            status: form.status,
            remark: form.remark || null,
          }),
        });
      } else {
        await api("/api/v1/sys-users", {
          method: "POST",
          body: JSON.stringify({
            ...form,
            nick_name: form.nick_name || null,
            phone: form.phone || null,
            email: form.email || null,
            remark: form.remark || null,
          }),
        });
      }
      dialog = null;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function remove(row: SysUser) {
    if (!confirm(`确认删除用户 ${row.username}？`)) return;
    try {
      await api(`/api/v1/sys-users/${row.id}`, { method: "DELETE" });
      await load();
    } catch (err) {
      toastError(err, "删除失败");
    }
  }

  async function savePassword() {
    if (!current) return;
    if (password.length < 8) {
      fieldError = { ...fieldError, reset: "密码至少 8 位" };
      toast.push("请完善表单信息");
      return;
    }
    if (password.length > 72) {
      fieldError = { ...fieldError, reset: "密码不能超过 72 位" };
      toast.push("请完善表单信息");
      return;
    }
    fieldError = { ...fieldError, reset: "" };
    try {
      await api(`/api/v1/sys-users/${current.id}/password`, {
        method: "PUT",
        body: JSON.stringify({ password }),
      });
      dialog = null;
    } catch (err) {
      toastError(err, "重置失败");
    }
  }

  async function saveRoles() {
    if (!current) return;
    try {
      await api(`/api/v1/sys-users/${current.id}/roles`, {
        method: "PUT",
        body: JSON.stringify({ ids: roleIds }),
      });
      dialog = null;
      await load();
    } catch (err) {
      toastError(err, "分配失败");
    }
  }
</script>

<div class="space-y-3">
  <div class="flex flex-wrap items-end justify-between gap-2">
    <div>
      <h1 class="text-lg font-semibold">系统用户</h1>
      <p class="mt-0.5 text-xs opacity-60">后台内部账号、部门归属与角色绑定</p>
    </div>
    {#if auth.can("sys:user:create")}
      <button class="btn btn-primary btn-sm" onclick={openCreate}>新增用户</button>
    {/if}
  </div>
  <div class="card bg-base-100 shadow-sm">
    <div class="card-body gap-3">
      <div class="flex flex-wrap gap-2">
        <input
          class="input input-bordered input-sm w-44"
          placeholder="用户名 / 姓名 / 手机"
          bind:value={keyword}
        />
        <select class="select select-bordered select-sm toolbar-select" bind:value={status}>
          <option value="">全部状态</option>
          <option value="active">在职</option>
          <option value="disabled">禁用</option>
          <option value="resigned">离职</option>
        </select>
        <select class="select select-bordered select-sm toolbar-select" bind:value={deptId}>
          <option value="">全部部门</option>
          {#each depts as d}
            <option value={d.id}>{d.name}</option>
          {/each}
        </select>
        <button class="btn btn-sm" onclick={search}>查询</button>
      </div>
      <div class="overflow-x-auto">
        <table class="table table-sm table-zebra">
          <thead>
            <tr>
              <th>用户名</th>
              <th>姓名</th>
              <th>部门</th>
              <th>手机</th>
              <th>状态</th>
              <th>创建时间</th>
              <th></th>
            </tr>
          </thead>
          <tbody>
            {#if loading}
              <tr
                ><td colspan="7" class="text-center py-6"
                  ><span class="loading loading-spinner loading-sm"></span></td
                ></tr
              >
            {:else if items.length === 0}
              <tr><td colspan="7" class="text-center opacity-50 py-6">暂无数据</td></tr>
            {:else}
              {#each items as row}
                <tr>
                  <td>{row.username}</td>
                  <td>{row.real_name}</td>
                  <td>{row.dept_name || "-"}</td>
                  <td>{row.phone || "-"}</td>
                  <td
                    ><span class="badge badge-ghost badge-sm">{sysUserStatusLabel[row.status]}</span
                    ></td
                  >
                  <td>{formatTime(row.add_time)}</td>
                  <td class="text-right whitespace-nowrap">
                    {#if auth.can("sys:user:update")}
                      <button class="btn btn-ghost btn-xs" onclick={() => openEdit(row)}
                        >编辑</button
                      >
                    {/if}
                    {#if auth.can("sys:user:role")}
                      <button
                        class="btn btn-ghost btn-xs"
                        onclick={() => {
                          current = row;
                          roleIds = [...(row.role_ids ?? [])];
                          dialog = "roles";
                        }}>角色</button
                      >
                    {/if}
                    {#if auth.can("sys:user:password")}
                      <button
                        class="btn btn-ghost btn-xs"
                        onclick={() => {
                          current = row;
                          password = "";
                          resetErrors();
                          dialog = "password";
                        }}>密码</button
                      >
                    {/if}
                    {#if auth.can("sys:user:delete")}
                      <button class="btn btn-ghost btn-xs text-error" onclick={() => remove(row)}
                        >删除</button
                      >
                    {/if}
                  </td>
                </tr>
              {/each}
            {/if}
          </tbody>
        </table>
      </div>
      <Pagination
        {total}
        {limit}
        {offset}
        onchange={(v) => {
          offset = v;
          load();
        }}
      />
    </div>
  </div>
</div>

{#if dialog}
  <dialog class="modal modal-open">
    <div class="modal-box max-w-lg">
      {#if dialog === "edit"}
        <h3 class="text-sm font-semibold">{current ? "编辑系统用户" : "新增系统用户"}</h3>
        <div class="mt-3 grid gap-2">
          {#if !current}
            <div>
              <input
                class="input input-bordered input-sm w-full {fieldError.username
                  ? 'input-error'
                  : ''}"
                placeholder="用户名"
                bind:value={form.username}
              />
              {#if fieldError.username}<p class="field-hint">{fieldError.username}</p>{/if}
            </div>
            <div>
              <input
                class="input input-bordered input-sm w-full {fieldError.password
                  ? 'input-error'
                  : ''}"
                type="password"
                placeholder="密码，至少 8 位"
                bind:value={form.password}
              />
              {#if fieldError.password}<p class="field-hint">{fieldError.password}</p>{/if}
            </div>
          {/if}
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.real_name
                ? 'input-error'
                : ''}"
              placeholder="真实姓名"
              bind:value={form.real_name}
            />
            {#if fieldError.real_name}<p class="field-hint">{fieldError.real_name}</p>{/if}
          </div>
          <div>
            <select
              class="select select-bordered select-sm w-full {fieldError.dept_id
                ? 'select-error'
                : ''}"
              bind:value={form.dept_id}
            >
              {#each depts as d}<option value={d.id}>{d.name}</option>{/each}
            </select>
            {#if fieldError.dept_id}<p class="field-hint">{fieldError.dept_id}</p>{/if}
          </div>
          <input
            class="input input-bordered input-sm w-full"
            placeholder="昵称"
            bind:value={form.nick_name}
          />
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.phone ? 'input-error' : ''}"
              placeholder="手机号"
              bind:value={form.phone}
            />
            {#if fieldError.phone}<p class="field-hint">{fieldError.phone}</p>{/if}
          </div>
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.email ? 'input-error' : ''}"
              placeholder="邮箱"
              bind:value={form.email}
            />
            {#if fieldError.email}<p class="field-hint">{fieldError.email}</p>{/if}
          </div>
          <select class="select select-bordered select-sm w-full" bind:value={form.status}>
            <option value="active">在职</option>
            <option value="disabled">禁用</option>
            <option value="resigned">离职</option>
          </select>
          {#if !current}
            <div class="flex flex-wrap gap-2">
              {#each roles as r}
                <label class="label cursor-pointer gap-1.5 py-0">
                  <input
                    type="checkbox"
                    class="checkbox checkbox-xs"
                    checked={form.role_ids.includes(r.id)}
                    onchange={(e) => {
                      const checked = (e.currentTarget as HTMLInputElement).checked;
                      form.role_ids = checked
                        ? [...form.role_ids, r.id]
                        : form.role_ids.filter((id) => id !== r.id);
                    }}
                  />
                  <span class="text-xs">{r.name}</span>
                </label>
              {/each}
            </div>
          {/if}
          <textarea
            class="textarea textarea-bordered textarea-sm w-full"
            placeholder="备注"
            bind:value={form.remark}></textarea>
        </div>
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={save}>保存</button>
        </div>
      {:else if dialog === "password"}
        <h3 class="text-sm font-semibold">重置密码</h3>
        <div class="mt-3">
          <input
            class="input input-bordered input-sm w-full {fieldError.reset ? 'input-error' : ''}"
            type="password"
            placeholder="新密码"
            bind:value={password}
          />
          {#if fieldError.reset}<p class="field-hint">{fieldError.reset}</p>{/if}
        </div>
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={savePassword}>确认</button>
        </div>
      {:else}
        <h3 class="text-sm font-semibold">分配角色</h3>
        <div class="mt-3 flex flex-col gap-1.5">
          {#each roles as r}
            <label class="label cursor-pointer justify-start gap-2 py-0">
              <input
                type="checkbox"
                class="checkbox checkbox-sm"
                checked={roleIds.includes(r.id)}
                onchange={(e) => {
                  const checked = (e.currentTarget as HTMLInputElement).checked;
                  roleIds = checked ? [...roleIds, r.id] : roleIds.filter((id) => id !== r.id);
                }}
              />
              <span class="text-sm">{r.name} <span class="text-xs opacity-50">{r.code}</span></span>
            </label>
          {/each}
        </div>
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={saveRoles}>保存</button>
        </div>
      {/if}
    </div>
    <form method="dialog" class="modal-backdrop">
      <button onclick={() => (dialog = null)}>close</button>
    </form>
  </dialog>
{/if}
