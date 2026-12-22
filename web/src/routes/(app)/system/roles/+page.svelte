<script lang="ts">
  import { onMount } from "svelte";
  import { api, qs } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import Pagination from "#lib/components/Pagination.svelte";
  import { dataScopeLabel, enableLabel, formatTime } from "#lib/labels.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import type { Dept, Menu, PageResult, Role } from "#lib/types.ts";

  let items = $state<Role[]>([]);
  let total = $state(0);
  let limit = $state(20);
  let offset = $state(0);
  let keyword = $state("");
  let status = $state("");
  let query = $state({ keyword: "", status: "" });
  let dialog = $state<"edit" | "perm" | "data" | null>(null);
  let current = $state<Role | null>(null);
  let menus = $state<Menu[]>([]);
  let depts = $state<Dept[]>([]);
  let checkedMenus = $state<string[]>([]);
  let checkedDepts = $state<string[]>([]);
  let form = $state({ name: "", code: "", data_scope: "self", status: "enabled", remark: "" });
  let fieldError = $state({ name: "", code: "" });

  async function load() {
    try {
      const data = await api<PageResult<Role>>(
        `/api/v1/roles${qs({ limit, offset, keyword: query.keyword, status: query.status })}`,
      );
      items = data.items;
      total = data.total;
    } catch (err) {
      toastError(err, "加载失败");
    }
  }

  function search() {
    query = { keyword, status };
    offset = 0;
    load();
  }

  onMount(() => {
    load();
  });

  function flattenMenus(nodes: Menu[], acc: Menu[] = []) {
    for (const n of nodes) {
      acc.push(n);
      if (n.children?.length) flattenMenus(n.children, acc);
    }
    return acc;
  }
  function flattenDepts(nodes: Dept[], acc: Dept[] = []) {
    for (const n of nodes) {
      acc.push(n);
      if (n.children?.length) flattenDepts(n.children, acc);
    }
    return acc;
  }

  function openCreate() {
    current = null;
    form = { name: "", code: "", data_scope: "self", status: "enabled", remark: "" };
    fieldError = { name: "", code: "" };
    dialog = "edit";
  }

  function openEdit(row: Role) {
    current = row;
    form = {
      name: row.name,
      code: row.code,
      data_scope: row.data_scope,
      status: row.status,
      remark: row.remark ?? "",
    };
    fieldError = { name: "", code: "" };
    dialog = "edit";
  }

  async function save() {
    const name = form.name.trim();
    const code = form.code.trim();
    const next = {
      name: !name ? "请输入角色名称" : name.length > 64 ? "角色名称不能超过 64 位" : "",
      code: !code ? "请输入角色编码" : code.length > 64 ? "角色编码不能超过 64 位" : "",
    };
    fieldError = next;
    if (next.name || next.code) {
      toast.push("请完善表单信息");
      return;
    }
    try {
      const body = { ...form, remark: form.remark || null };
      if (current)
        await api(`/api/v1/roles/${current.id}`, { method: "PUT", body: JSON.stringify(body) });
      else await api("/api/v1/roles", { method: "POST", body: JSON.stringify(body) });
      dialog = null;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function remove(row: Role) {
    if (!confirm(`确认删除角色 ${row.name}？`)) return;
    try {
      await api(`/api/v1/roles/${row.id}`, { method: "DELETE" });
      await load();
    } catch (err) {
      toastError(err, "删除失败");
    }
  }

  async function openPerm(row: Role) {
    current = row;
    try {
      menus = await api<Menu[]>("/api/v1/menus/tree");
      const detail = await api<Role>(`/api/v1/roles/${row.id}`);
      checkedMenus = detail.menu_ids ?? [];
      dialog = "perm";
    } catch (err) {
      toastError(err, "加载权限失败");
    }
  }

  async function savePerm() {
    if (!current) return;
    try {
      await api(`/api/v1/roles/${current.id}/menus`, {
        method: "PUT",
        body: JSON.stringify({ ids: checkedMenus }),
      });
      dialog = null;
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function openData(row: Role) {
    current = row;
    try {
      depts = await api<Dept[]>("/api/v1/depts/tree");
      const detail = await api<Role>(`/api/v1/roles/${row.id}`);
      checkedDepts = detail.dept_ids ?? [];
      dialog = "data";
    } catch (err) {
      toastError(err, "加载数据权限失败");
    }
  }

  async function saveData() {
    if (!current) return;
    try {
      await api(`/api/v1/roles/${current.id}`, {
        method: "PUT",
        body: JSON.stringify({
          name: current.name,
          code: current.code,
          data_scope: form.data_scope,
          status: current.status,
          remark: current.remark,
        }),
      });
      if (form.data_scope === "custom") {
        await api(`/api/v1/roles/${current.id}/depts`, {
          method: "PUT",
          body: JSON.stringify({ ids: checkedDepts }),
        });
      }
      dialog = null;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  function toggle(list: string[], id: string, checked: boolean) {
    return checked ? [...list, id] : list.filter((x) => x !== id);
  }
</script>

<div class="space-y-3">
  <div class="flex flex-wrap items-end justify-between gap-2">
    <div>
      <h1 class="text-lg font-semibold">角色管理</h1>
      <p class="mt-0.5 text-xs opacity-60">菜单权限与数据权限范围</p>
    </div>
    {#if auth.can("sys:role:create")}
      <button class="btn btn-primary btn-sm" onclick={openCreate}>新增角色</button>
    {/if}
  </div>
  <div class="card bg-base-100 shadow-sm">
    <div class="card-body gap-3">
      <div class="flex flex-wrap gap-2">
        <input
          class="input input-bordered input-sm w-44"
          placeholder="名称 / 编码"
          bind:value={keyword}
        />
        <select class="select select-bordered select-sm toolbar-select" bind:value={status}>
          <option value="">全部状态</option>
          <option value="enabled">启用</option>
          <option value="disabled">停用</option>
        </select>
        <button class="btn btn-sm" onclick={search}>查询</button>
      </div>
      <div class="overflow-x-auto">
        <table class="table table-sm table-zebra">
          <thead>
            <tr>
              <th>名称</th><th>编码</th><th>数据范围</th><th>状态</th><th>创建时间</th><th></th>
            </tr>
          </thead>
          <tbody>
            {#each items as row}
              <tr>
                <td>{row.name}</td>
                <td>{row.code}</td>
                <td>{dataScopeLabel[row.data_scope]}</td>
                <td>{enableLabel[row.status]}</td>
                <td>{formatTime(row.add_time)}</td>
                <td class="text-right whitespace-nowrap">
                  {#if auth.can("sys:role:update")}<button
                      class="btn btn-ghost btn-xs"
                      onclick={() => openEdit(row)}>编辑</button
                    >{/if}
                  {#if auth.can("sys:role:perm")}<button
                      class="btn btn-ghost btn-xs"
                      onclick={() => openPerm(row)}>权限</button
                    >{/if}
                  {#if auth.can("sys:role:data")}<button
                      class="btn btn-ghost btn-xs"
                      onclick={() => {
                        form.data_scope = row.data_scope;
                        openData(row);
                      }}>数据</button
                    >{/if}
                  {#if auth.can("sys:role:delete") && row.code !== "super_admin"}<button
                      class="btn btn-ghost btn-xs text-error"
                      onclick={() => remove(row)}>删除</button
                    >{/if}
                </td>
              </tr>
            {:else}
              <tr><td colspan="6" class="text-center opacity-50 py-6">暂无数据</td></tr>
            {/each}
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
    <div class="modal-box max-w-xl">
      {#if dialog === "edit"}
        <h3 class="text-sm font-semibold">{current ? "编辑角色" : "新增角色"}</h3>
        <div class="mt-3 grid gap-2">
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.name ? 'input-error' : ''}"
              placeholder="角色名称"
              bind:value={form.name}
            />
            {#if fieldError.name}<p class="field-hint">{fieldError.name}</p>{/if}
          </div>
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.code ? 'input-error' : ''}"
              placeholder="角色编码"
              bind:value={form.code}
              disabled={current?.code === "super_admin"}
            />
            {#if fieldError.code}<p class="field-hint">{fieldError.code}</p>{/if}
          </div>
          <select class="select select-bordered select-sm w-full" bind:value={form.data_scope}>
            {#each Object.entries(dataScopeLabel) as [k, v]}<option value={k}>{v}</option>{/each}
          </select>
          <select class="select select-bordered select-sm w-full" bind:value={form.status}>
            <option value="enabled">启用</option>
            <option value="disabled">停用</option>
          </select>
          <textarea
            class="textarea textarea-bordered textarea-sm w-full"
            placeholder="备注"
            bind:value={form.remark}></textarea>
        </div>
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={save}>保存</button>
        </div>
      {:else if dialog === "perm"}
        <h3 class="text-sm font-semibold">分配菜单权限</h3>
        <div class="mt-3 max-h-80 space-y-0.5 overflow-auto">
          {#each flattenMenus(menus) as m}
            <label
              class="flex items-center gap-2 py-0.5 text-sm"
              style={`padding-left:${m.parent_id ? 16 : 0}px`}
            >
              <input
                type="checkbox"
                class="checkbox checkbox-xs"
                checked={checkedMenus.includes(m.id)}
                onchange={(e) =>
                  (checkedMenus = toggle(
                    checkedMenus,
                    m.id,
                    (e.currentTarget as HTMLInputElement).checked,
                  ))}
              />
              <span>{m.name}</span>
              <span class="badge badge-ghost badge-xs">{m.type}</span>
            </label>
          {/each}
        </div>
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={savePerm}>保存</button>
        </div>
      {:else}
        <h3 class="text-sm font-semibold">数据权限</h3>
        <select class="select select-bordered select-sm mt-3 w-full" bind:value={form.data_scope}>
          {#each Object.entries(dataScopeLabel) as [k, v]}<option value={k}>{v}</option>{/each}
        </select>
        {#if form.data_scope === "custom"}
          <div class="mt-2 max-h-64 overflow-auto">
            {#each flattenDepts(depts) as d}
              <label class="flex items-center gap-2 py-0.5 text-sm">
                <input
                  type="checkbox"
                  class="checkbox checkbox-xs"
                  checked={checkedDepts.includes(d.id)}
                  onchange={(e) =>
                    (checkedDepts = toggle(
                      checkedDepts,
                      d.id,
                      (e.currentTarget as HTMLInputElement).checked,
                    ))}
                />
                {d.name}
              </label>
            {/each}
          </div>
        {/if}
        <div class="modal-action mt-3">
          <button class="btn btn-sm" onclick={() => (dialog = null)}>取消</button>
          <button class="btn btn-primary btn-sm" onclick={saveData}>保存</button>
        </div>
      {/if}
    </div>
    <form method="dialog" class="modal-backdrop">
      <button onclick={() => (dialog = null)}>close</button>
    </form>
  </dialog>
{/if}
