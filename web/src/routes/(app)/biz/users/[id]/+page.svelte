<script lang="ts">
  import { page } from "$app/state";
  import { api } from "#lib/api.ts";
  import { auth } from "#lib/auth.svelte.ts";
  import {
    accountLevelLabel,
    companyAuthLabel,
    formatTime,
    restrictLabel,
    userLevelLabel,
  } from "#lib/labels.ts";
  import { toastError } from "#lib/toast.svelte.ts";
  import type { Company, Identity, Restrict, User } from "#lib/types.ts";

  const id = $derived(page.params.id);
  let tab = $state<"base" | "identity" | "company" | "restrict">("base");
  let user = $state<User | null>(null);
  let identity = $state<Identity | null>(null);
  let companies = $state<Company[]>([]);
  let restricts = $state<Restrict[]>([]);
  let restrictStatus = $state("forbid_login");
  let restrictReason = $state("");
  let auditRemark = $state("");

  async function load() {
    try {
      user = await api<User>(`/api/v1/users/${id}`);
      identity = await api<Identity | null>(`/api/v1/users/${id}/identity`);
      companies = await api<Company[]>(`/api/v1/users/${id}/companies`);
      restricts = await api<Restrict[]>(`/api/v1/users/${id}/restricts`);
    } catch (err) {
      toastError(err, "加载失败");
    }
  }

  $effect(() => {
    id;
    load();
  });

  async function audit(company: Company, authStatus: string) {
    try {
      await api(`/api/v1/users/${id}/companies/${company.id}/audit`, {
        method: "PUT",
        body: JSON.stringify({ auth_status: authStatus, audit_remark: auditRemark || null }),
      });
      auditRemark = "";
      await load();
    } catch (err) {
      toastError(err, "审核失败");
    }
  }

  async function addRestrict() {
    try {
      await api(`/api/v1/users/${id}/restricts`, {
        method: "POST",
        body: JSON.stringify({ status: restrictStatus, reason: restrictReason || null }),
      });
      restrictReason = "";
      await load();
    } catch (err) {
      toastError(err, "施加限制失败");
    }
  }

  async function release(row: Restrict) {
    const reason = prompt("解除理由") ?? "";
    try {
      await api(`/api/v1/users/${id}/restricts/${row.id}/release`, {
        method: "POST",
        body: JSON.stringify({ release_reason: reason || null }),
      });
      await load();
    } catch (err) {
      toastError(err, "解除失败");
    }
  }
</script>

<div class="space-y-3">
  <div>
    <a class="link text-xs" href="/biz/users">返回列表</a>
    <h1 class="mt-1 text-lg font-semibold">用户详情</h1>
  </div>
  {#if user}
    <div role="tablist" class="tabs tabs-box tabs-sm w-fit">
      <button class="tab" class:tab-active={tab === "base"} onclick={() => (tab = "base")}
        >基本信息</button
      >
      <button class="tab" class:tab-active={tab === "identity"} onclick={() => (tab = "identity")}
        >实名信息</button
      >
      <button class="tab" class:tab-active={tab === "company"} onclick={() => (tab = "company")}
        >企业认证</button
      >
      <button class="tab" class:tab-active={tab === "restrict"} onclick={() => (tab = "restrict")}
        >限制状态</button
      >
    </div>

    {#if tab === "base"}
      <div class="card bg-base-100 shadow-sm">
        <div class="card-body grid gap-2 text-sm md:grid-cols-2">
          <div>
            <div class="text-[11px] opacity-50">手机号</div>
            {user.phone}
          </div>
          <div>
            <div class="text-[11px] opacity-50">昵称</div>
            {user.nick_name || "-"}
          </div>
          <div>
            <div class="text-[11px] opacity-50">用户等级</div>
            {userLevelLabel[user.user_level]}
          </div>
          <div>
            <div class="text-[11px] opacity-50">账号级别</div>
            {accountLevelLabel[user.account_level]}
          </div>
          <div>
            <div class="text-[11px] opacity-50">分享人</div>
            {user.share_id || "-"}
          </div>
          <div>
            <div class="text-[11px] opacity-50">创建时间</div>
            {formatTime(user.add_time)}
          </div>
          <div class="md:col-span-2">
            <div class="text-[11px] opacity-50">备注</div>
            {user.remark || "-"}
          </div>
        </div>
      </div>
    {:else if tab === "identity"}
      <div class="card bg-base-100 shadow-sm">
        <div class="card-body">
          {#if !identity}
            <p class="text-sm opacity-50">尚未录入实名信息</p>
          {:else}
            <div class="grid gap-2 text-sm md:grid-cols-2">
              <div>
                <div class="text-[11px] opacity-50">姓名</div>
                {identity.real_name}
              </div>
              <div>
                <div class="text-[11px] opacity-50">身份证号</div>
                {identity.id_card}
              </div>
              <div>
                <div class="text-[11px] opacity-50">性别</div>
                {identity.gender === "male" ? "男" : identity.gender === "female" ? "女" : "-"}
              </div>
              <div>
                <div class="text-[11px] opacity-50">出生日期</div>
                {identity.birthday || "-"}
              </div>
              <div>
                <div class="text-[11px] opacity-50">民族</div>
                {identity.nation || "-"}
              </div>
              <div>
                <div class="text-[11px] opacity-50">归属地</div>
                {identity.region || "-"}
              </div>
              <div class="md:col-span-2">
                <div class="text-[11px] opacity-50">住址</div>
                {identity.address || "-"}
              </div>
            </div>
          {/if}
        </div>
      </div>
    {:else if tab === "company"}
      <div class="space-y-2">
        {#if auth.can("biz:user:audit")}
          <input
            class="input input-bordered input-sm w-full max-w-md"
            placeholder="审核备注（可选）"
            bind:value={auditRemark}
          />
        {/if}
        {#each companies as c}
          <div class="card bg-base-100 shadow-sm">
            <div class="card-body gap-2 text-sm">
              <div class="flex flex-wrap justify-between gap-2">
                <div>
                  <div class="font-medium">{c.name}</div>
                  <div class="text-xs opacity-60">{c.tax_no}</div>
                </div>
                <span class="badge badge-sm"
                  >{companyAuthLabel[c.auth_status] ?? c.auth_status}</span
                >
              </div>
              <div class="text-xs">法人 {c.legal_name || "-"} · 职位 {c.position || "-"}</div>
              {#if c.audit_remark}<div class="text-xs opacity-70">
                  审核备注：{c.audit_remark}
                </div>{/if}
              {#if auth.can("biz:user:audit") && c.auth_status === "pending"}
                <div class="mt-1 flex flex-wrap gap-2">
                  <button class="btn btn-xs btn-success" onclick={() => audit(c, "approved")}
                    >通过</button
                  >
                  <button class="btn btn-xs" onclick={() => audit(c, "rejected_resubmit")}
                    >驳回可重提</button
                  >
                  <button
                    class="btn btn-xs btn-warning"
                    onclick={() => audit(c, "rejected_locked_show")}>锁定并展示</button
                  >
                  <button
                    class="btn btn-xs btn-error"
                    onclick={() => audit(c, "rejected_locked_hide")}>锁定不展示</button
                  >
                </div>
              {/if}
            </div>
          </div>
        {:else}
          <div class="card bg-base-100 shadow-sm">
            <div class="card-body text-sm opacity-50">暂无关联企业</div>
          </div>
        {/each}
      </div>
    {:else}
      <div class="card bg-base-100 shadow-sm">
        <div class="card-body gap-3">
          {#if auth.can("biz:user:restrict")}
            <div class="flex flex-wrap gap-2">
              <select
                class="select select-bordered select-sm toolbar-select"
                bind:value={restrictStatus}
              >
                {#each Object.entries(restrictLabel) as [k, v]}<option value={k}>{v}</option>{/each}
              </select>
              <input
                class="input input-bordered input-sm"
                placeholder="限制理由"
                bind:value={restrictReason}
              />
              <button class="btn btn-sm btn-error" onclick={addRestrict}>施加限制</button>
            </div>
          {/if}
          <div class="overflow-x-auto">
            <table class="table table-sm">
              <thead>
                <tr
                  ><th>状态</th><th>理由</th><th>操作人</th><th>施加时间</th><th>解除</th><th
                  ></th></tr
                >
              </thead>
              <tbody>
                {#each restricts as r}
                  <tr>
                    <td>{restrictLabel[r.status] ?? r.status}</td>
                    <td>{r.reason || "-"}</td>
                    <td>{r.operator_name || "-"}</td>
                    <td>{formatTime(r.add_time)}</td>
                    <td
                      >{r.release_time
                        ? `${formatTime(r.release_time)} ${r.releaser_name || ""}`
                        : "未解除"}</td
                    >
                    <td>
                      {#if auth.can("biz:user:release") && !r.release_time}
                        <button class="btn btn-ghost btn-xs" onclick={() => release(r)}>解除</button
                        >
                      {/if}
                    </td>
                  </tr>
                {:else}
                  <tr><td colspan="6" class="text-center opacity-50">暂无限制记录</td></tr>
                {/each}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    {/if}
  {/if}
</div>
