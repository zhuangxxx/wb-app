<script lang="ts">
  import { api } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import { enableLabel, menuTypeLabel } from "#lib/labels.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import type { Menu } from "#lib/types.ts";

  let tree = $state<Menu[]>([]);
  let dialog = $state(false);
  let current = $state<Menu | null>(null);
  let form = $state({
    parent_id: "",
    name: "",
    type: "menu",
    path: "",
    component: "",
    perm: "",
    icon: "",
    sort: 0,
    visible: true,
    keep_alive: true,
    status: "enabled",
    remark: "",
  });
  let fieldError = $state({ name: "" });

  async function load() {
    try {
      tree = await api<Menu[]>("/api/v1/menus/tree");
    } catch (err) {
      toastError(err, "加载失败");
    }
  }

  $effect(() => {
    load();
  });

  function flatten(nodes: Menu[], acc: Menu[] = []) {
    for (const n of nodes) {
      acc.push(n);
      if (n.children?.length) flatten(n.children, acc);
    }
    return acc;
  }

  function openCreate(parent?: Menu) {
    current = null;
    form = {
      parent_id: parent?.id ?? "",
      name: "",
      type: parent ? "menu" : "catalog",
      path: "",
      component: "",
      perm: "",
      icon: "",
      sort: 0,
      visible: true,
      keep_alive: true,
      status: "enabled",
      remark: "",
    };
    fieldError = { name: "" };
    dialog = true;
  }

  function openEdit(row: Menu) {
    current = row;
    form = {
      parent_id: row.parent_id ?? "",
      name: row.name,
      type: row.type,
      path: row.path ?? "",
      component: row.component ?? "",
      perm: row.perm ?? "",
      icon: row.icon ?? "",
      sort: row.sort,
      visible: row.visible,
      keep_alive: row.keep_alive,
      status: row.status,
      remark: row.remark ?? "",
    };
    fieldError = { name: "" };
    dialog = true;
  }

  async function save() {
    const name = form.name.trim();
    if (!name) {
      fieldError = { name: "请输入名称" };
      toast.push("请完善表单信息");
      return;
    }
    if (name.length > 64) {
      fieldError = { name: "名称不能超过 64 位" };
      toast.push("请完善表单信息");
      return;
    }
    fieldError = { name: "" };
    try {
      const body = {
        parent_id: form.parent_id || null,
        name: form.name,
        type: form.type,
        path: form.path || null,
        component: form.component || null,
        perm: form.perm || null,
        icon: form.icon || null,
        sort: Number(form.sort),
        visible: form.visible,
        keep_alive: form.keep_alive,
        status: form.status,
        remark: form.remark || null,
      };
      if (current)
        await api(`/api/v1/menus/${current.id}`, { method: "PUT", body: JSON.stringify(body) });
      else await api("/api/v1/menus", { method: "POST", body: JSON.stringify(body) });
      dialog = false;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function remove(row: Menu) {
    if (!confirm(`确认删除 ${row.name}？`)) return;
    try {
      await api(`/api/v1/menus/${row.id}`, { method: "DELETE" });
      await load();
    } catch (err) {
      toastError(err, "删除失败");
    }
  }
</script>

{#snippet rows(nodes: Menu[], depth: number)}
  {#each nodes as row}
    <tr>
      <td style={`padding-left:${12 + depth * 16}px`}>{row.name}</td>
      <td><span class="badge badge-ghost badge-sm">{menuTypeLabel[row.type]}</span></td>
      <td>{row.path || "-"}</td>
      <td>{row.perm || "-"}</td>
      <td>{row.visible ? "显示" : "隐藏"}</td>
      <td>{enableLabel[row.status]}</td>
      <td class="text-right whitespace-nowrap">
        {#if auth.can("sys:menu:create")}<button
            class="btn btn-ghost btn-xs"
            onclick={() => openCreate(row)}>下级</button
          >{/if}
        {#if auth.can("sys:menu:update")}<button
            class="btn btn-ghost btn-xs"
            onclick={() => openEdit(row)}>编辑</button
          >{/if}
        {#if auth.can("sys:menu:delete")}<button
            class="btn btn-ghost btn-xs text-error"
            onclick={() => remove(row)}>删除</button
          >{/if}
      </td>
    </tr>
    {#if row.children?.length}
      {@render rows(row.children, depth + 1)}
    {/if}
  {/each}
{/snippet}

<div class="space-y-3">
  <div class="flex flex-wrap items-end justify-between gap-2">
    <div>
      <h1 class="text-lg font-semibold">菜单权限</h1>
      <p class="mt-0.5 text-xs opacity-60">目录、页面与按钮权限点</p>
    </div>
    {#if auth.can("sys:menu:create")}
      <button class="btn btn-primary btn-sm" onclick={() => openCreate()}>新增菜单</button>
    {/if}
  </div>
  <div class="card bg-base-100 shadow-sm">
    <div class="card-body">
      <div class="overflow-x-auto">
        <table class="table table-sm">
          <thead>
            <tr
              ><th>名称</th><th>类型</th><th>路由</th><th>权限标识</th><th>可见</th><th>状态</th><th
              ></th></tr
            >
          </thead>
          <tbody>{@render rows(tree, 0)}</tbody>
        </table>
      </div>
    </div>
  </div>
</div>

{#if dialog}
  <dialog class="modal modal-open">
    <div class="modal-box max-w-lg">
      <h3 class="text-sm font-semibold">{current ? "编辑菜单" : "新增菜单"}</h3>
      <div class="mt-3 grid gap-2">
        <select class="select select-bordered select-sm w-full" bind:value={form.parent_id}>
          <option value="">根节点</option>
          {#each flatten(tree) as m}
            {#if m.id !== current?.id}<option value={m.id}>{m.name}</option>{/if}
          {/each}
        </select>
        <div>
          <input
            class="input input-bordered input-sm w-full {fieldError.name ? 'input-error' : ''}"
            placeholder="名称"
            bind:value={form.name}
          />
          {#if fieldError.name}<p class="field-hint">{fieldError.name}</p>{/if}
        </div>
        <select class="select select-bordered select-sm w-full" bind:value={form.type}>
          <option value="catalog">目录</option>
          <option value="menu">菜单</option>
          <option value="button">按钮</option>
        </select>
        <input
          class="input input-bordered input-sm w-full"
          placeholder="路由 path"
          bind:value={form.path}
        />
        <input
          class="input input-bordered input-sm w-full"
          placeholder="组件 component"
          bind:value={form.component}
        />
        <input
          class="input input-bordered input-sm w-full"
          placeholder="权限标识 perm"
          bind:value={form.perm}
        />
        <input
          class="input input-bordered input-sm w-full"
          placeholder="图标"
          bind:value={form.icon}
        />
        <input class="input input-bordered input-sm w-full" type="number" bind:value={form.sort} />
        <label class="label cursor-pointer justify-start gap-2 py-0 text-sm"
          ><input
            type="checkbox"
            class="checkbox checkbox-sm"
            bind:checked={form.visible}
          />菜单可见</label
        >
        <label class="label cursor-pointer justify-start gap-2 py-0 text-sm"
          ><input
            type="checkbox"
            class="checkbox checkbox-sm"
            bind:checked={form.keep_alive}
          />路由缓存</label
        >
        <select class="select select-bordered select-sm w-full" bind:value={form.status}>
          <option value="enabled">启用</option>
          <option value="disabled">停用</option>
        </select>
      </div>
      <div class="modal-action mt-3">
        <button class="btn btn-sm" onclick={() => (dialog = false)}>取消</button>
        <button class="btn btn-primary btn-sm" onclick={save}>保存</button>
      </div>
    </div>
    <form method="dialog" class="modal-backdrop">
      <button onclick={() => (dialog = false)}>close</button>
    </form>
  </dialog>
{/if}
