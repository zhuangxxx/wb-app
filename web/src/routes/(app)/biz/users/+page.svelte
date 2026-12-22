<script lang="ts">
  import { onMount } from "svelte";
  import { goto } from "$app/navigation";
  import { api, qs } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import Pagination from "#lib/components/Pagination.svelte";
  import { accountLevelLabel, formatTime, userLevelLabel } from "#lib/labels.ts";
  import { toast, toastError } from "#lib/toast.svelte.ts";
  import type { PageResult, User } from "#lib/types.ts";

  let items = $state<User[]>([]);
  let total = $state(0);
  let limit = $state(20);
  let offset = $state(0);
  let keyword = $state("");
  let userLevel = $state("");
  let accountLevel = $state("");
  let query = $state({ keyword: "", userLevel: "", accountLevel: "" });
  let dialog = $state(false);
  let current = $state<User | null>(null);
  let form = $state({
    phone: "",
    nick_name: "",
    user_level: "l1",
    account_level: "normal",
    remark: "",
  });
  let fieldError = $state({ phone: "" });

  async function load() {
    try {
      const data = await api<PageResult<User>>(
        `/api/v1/users${qs({
          limit,
          offset,
          keyword: query.keyword,
          user_level: query.userLevel,
          account_level: query.accountLevel,
        })}`,
      );
      items = data.items;
      total = data.total;
    } catch (err) {
      toastError(err, "加载失败");
    }
  }

  function search() {
    query = { keyword, userLevel, accountLevel };
    offset = 0;
    load();
  }

  onMount(() => {
    load();
  });

  function openCreate() {
    current = null;
    form = { phone: "", nick_name: "", user_level: "l1", account_level: "normal", remark: "" };
    fieldError = { phone: "" };
    dialog = true;
  }

  function openEdit(row: User) {
    current = row;
    form = {
      phone: row.phone,
      nick_name: row.nick_name ?? "",
      user_level: row.user_level,
      account_level: row.account_level,
      remark: row.remark ?? "",
    };
    fieldError = { phone: "" };
    dialog = true;
  }

  async function save() {
    if (!current) {
      const phone = form.phone.trim();
      if (!phone) {
        fieldError = { phone: "请输入手机号" };
        toast.push("请完善表单信息");
        return;
      }
      if (!/^\d{11}$/.test(phone)) {
        fieldError = { phone: "请输入11位手机号" };
        toast.push("请完善表单信息");
        return;
      }
    }
    fieldError = { phone: "" };
    try {
      if (current) {
        await api(`/api/v1/users/${current.id}`, {
          method: "PUT",
          body: JSON.stringify({
            nick_name: form.nick_name || null,
            user_level: form.user_level,
            account_level: form.account_level,
            remark: form.remark || null,
          }),
        });
      } else {
        await api("/api/v1/users", {
          method: "POST",
          body: JSON.stringify({
            phone: form.phone,
            nick_name: form.nick_name || null,
            user_level: form.user_level,
            account_level: form.account_level,
            remark: form.remark || null,
          }),
        });
      }
      dialog = false;
      await load();
    } catch (err) {
      toastError(err, "保存失败");
    }
  }

  async function remove(row: User) {
    if (!confirm(`确认删除用户 ${row.phone}？`)) return;
    try {
      await api(`/api/v1/users/${row.id}`, { method: "DELETE" });
      await load();
    } catch (err) {
      toastError(err, "删除失败");
    }
  }
</script>

<div class="space-y-3">
  <div class="flex flex-wrap items-end justify-between gap-2">
    <div>
      <h1 class="text-lg font-semibold">普通用户</h1>
      <p class="mt-0.5 text-xs opacity-60">C 端业务用户、等级与账号级别</p>
    </div>
    {#if auth.can("biz:user:create")}
      <button class="btn btn-primary btn-sm" onclick={openCreate}>新增用户</button>
    {/if}
  </div>
  <div class="card bg-base-100 shadow-sm">
    <div class="card-body gap-3">
      <div class="flex flex-wrap gap-2">
        <input
          class="input input-bordered input-sm w-44"
          placeholder="手机号 / 昵称"
          bind:value={keyword}
        />
        <select class="select select-bordered select-sm toolbar-select" bind:value={userLevel}>
          <option value="">全部等级</option>
          {#each Object.entries(userLevelLabel) as [k, v]}<option value={k}>{v}</option>{/each}
        </select>
        <select class="select select-bordered select-sm toolbar-select" bind:value={accountLevel}>
          <option value="">全部级别</option>
          {#each Object.entries(accountLevelLabel) as [k, v]}<option value={k}>{v}</option>{/each}
        </select>
        <button class="btn btn-sm" onclick={search}>查询</button>
      </div>
      <div class="overflow-x-auto">
        <table class="table table-sm table-zebra">
          <thead>
            <tr>
              <th>手机号</th><th>昵称</th><th>等级</th><th>账号级别</th><th>创建时间</th><th></th>
            </tr>
          </thead>
          <tbody>
            {#each items as row}
              <tr>
                <td>{row.phone}</td>
                <td>{row.nick_name || "-"}</td>
                <td>{userLevelLabel[row.user_level]}</td>
                <td>{accountLevelLabel[row.account_level]}</td>
                <td>{formatTime(row.add_time)}</td>
                <td class="text-right whitespace-nowrap">
                  <button class="btn btn-ghost btn-xs" onclick={() => goto(`/biz/users/${row.id}`)}
                    >详情</button
                  >
                  {#if auth.can("biz:user:update")}<button
                      class="btn btn-ghost btn-xs"
                      onclick={() => openEdit(row)}>编辑</button
                    >{/if}
                  {#if auth.can("biz:user:delete")}<button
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
    <div class="modal-box max-w-md">
      <h3 class="text-sm font-semibold">{current ? "编辑用户" : "新增用户"}</h3>
      <div class="mt-3 grid gap-2">
        {#if !current}
          <div>
            <input
              class="input input-bordered input-sm w-full {fieldError.phone ? 'input-error' : ''}"
              placeholder="手机号"
              bind:value={form.phone}
            />
            {#if fieldError.phone}<p class="field-hint">{fieldError.phone}</p>{/if}
          </div>
        {/if}
        <input
          class="input input-bordered input-sm w-full"
          placeholder="昵称"
          bind:value={form.nick_name}
        />
        <select class="select select-bordered select-sm w-full" bind:value={form.user_level}>
          {#each Object.entries(userLevelLabel) as [k, v]}<option value={k}>{v}</option>{/each}
        </select>
        <select class="select select-bordered select-sm w-full" bind:value={form.account_level}>
          {#each Object.entries(accountLevelLabel) as [k, v]}<option value={k}>{v}</option>{/each}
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
