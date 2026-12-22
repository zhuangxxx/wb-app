<script lang="ts">
  import { api } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import { enableLabel } from "#lib/labels.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import type { Dept } from "#lib/types.ts";

  let tree = $state<Dept[]>([]);
  let dialog = $state(false);
  let current = $state<Dept | null>(null);
  let form = $state({ parent_id: "", name: "", sort: 0, status: "enabled", remark: "" });
  let fieldError = $state({ name: "" });

  async function load() {
    try {
      tree = await api<Dept[]>("/api/v1/depts/tree");
    } catch (err) {
      toastError(err, "加载失败");
    }
  }

  $effect(() => {
    load();
  });

  function flatten(nodes: Dept[], acc: Dept[] = []) {
    for (const n of nodes) {
      acc.push(n);
      if (n.children?.length) flatten(n.children, acc);
    }
    return acc;
  }

  function openCreate(parent?: Dept) {
    current = null;
    form = { parent_id: parent?.id ?? "", name: "", sort: 0, status: "enabled", remark: "" };
    fieldError = { name: "" };
    dialog = true;
  }

  function openEdit(row: Dept) {
    current = row;
    form = {
      parent_id: row.parent_id ?? "",
      name: row.name,
      sort: row.sort,
      status: row.status,
      remark: row.remark ?? "",
    };
    fieldError = { name: "" };
    dialog = true;
  }

  async function save() {
    const name = form.name.trim();
    if (!name) {
      fieldError = { name: "请输入部门名称" };
      toast.push("请完善表单信息");
      return;
    }
    if (name.length > 64) {
      fieldError = { name: "部门名称不能超过 64 位" };
      toast.push("请完善表单信息");
      return;
    }
    fieldError = { name: "" };
    try {
      const body = {
        parent_id: form.parent_id || null,
        name: form.name,
        sort: Number(form.sort),
        status: form.status,
        remark: form.remark || null,
      };
      if (current)
        await api(`/api/v1/depts/${current.id}`, { method: "PUT", body: JSON.stringify(body) });
      else await api("/api/v1/depts", { method: "POST", body: JSON.stringify(body) });
      dialog = false;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function remove(row: Dept) {
    if (!confirm(`确认删除部门 ${row.name}？`)) return;
    try {
      await api(`/api/v1/depts/${row.id}`, { method: "DELETE" });
      await load();
    } catch (err) {
      toastError(err, "删除失败");
    }
  }
</script>

{#snippet rows(nodes: Dept[], depth: number)}
  {#each nodes as row}
    <tr>
      <td style={`padding-left:${12 + depth * 16}px`}>{row.name}</td>
      <td>{row.sort}</td>
      <td>{enableLabel[row.status]}</td>
      <td>{row.remark || "-"}</td>
      <td class="text-right whitespace-nowrap">
        {#if auth.can("sys:dept:create")}<button
            class="btn btn-ghost btn-xs"
            onclick={() => openCreate(row)}>下级</button
          >{/if}
        {#if auth.can("sys:dept:update")}<button
            class="btn btn-ghost btn-xs"
            onclick={() => openEdit(row)}>编辑</button
          >{/if}
        {#if auth.can("sys:dept:delete")}<button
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
      <h1 class="text-lg font-semibold">部门管理</h1>
      <p class="mt-0.5 text-xs opacity-60">树形组织架构</p>
    </div>
    {#if auth.can("sys:dept:create")}
      <button class="btn btn-primary btn-sm" onclick={() => openCreate()}>新增部门</button>
    {/if}
  </div>
  <div class="card bg-base-100 shadow-sm">
    <div class="card-body">
      <div class="overflow-x-auto">
        <table class="table table-sm">
          <thead><tr><th>部门名称</th><th>排序</th><th>状态</th><th>备注</th><th></th></tr></thead>
          <tbody>
            {@render rows(tree, 0)}
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

{#if dialog}
  <dialog class="modal modal-open">
    <div class="modal-box max-w-md">
      <h3 class="text-sm font-semibold">{current ? "编辑部门" : "新增部门"}</h3>
      <div class="mt-3 grid gap-2">
        <select class="select select-bordered select-sm w-full" bind:value={form.parent_id}>
          <option value="">无上级（根部门）</option>
          {#each flatten(tree) as d}
            {#if d.id !== current?.id}<option value={d.id}>{d.name}</option>{/if}
          {/each}
        </select>
        <div>
          <input
            class="input input-bordered input-sm w-full {fieldError.name ? 'input-error' : ''}"
            placeholder="部门名称"
            bind:value={form.name}
          />
          {#if fieldError.name}<p class="field-hint">{fieldError.name}</p>{/if}
        </div>
        <input
          class="input input-bordered input-sm w-full"
          type="number"
          placeholder="排序"
          bind:value={form.sort}
        />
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
        <button class="btn btn-sm" onclick={() => (dialog = false)}>取消</button>
        <button class="btn btn-primary btn-sm" onclick={save}>保存</button>
      </div>
    </div>
    <form method="dialog" class="modal-backdrop">
      <button onclick={() => (dialog = false)}>close</button>
    </form>
  </dialog>
{/if}
