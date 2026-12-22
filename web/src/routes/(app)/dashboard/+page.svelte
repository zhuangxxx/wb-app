<script lang="ts">
  import { api } from "#lib/api.ts";
  import { toastError } from "#lib/toast.svelte.ts";
  import { userLevelLabel } from "#lib/labels.ts";
  import type { DashboardStats } from "#lib/types.ts";

  let stats = $state<DashboardStats | null>(null);
  let loading = $state(true);

  $effect(() => {
    api<DashboardStats>("/api/v1/dashboard/stats")
      .then((data) => (stats = data))
      .catch((err) => toastError(err, "加载失败"))
      .finally(() => (loading = false));
  });
</script>

<div class="space-y-3">
  <div>
    <h1 class="text-lg font-semibold">工作台</h1>
    <p class="mt-0.5 text-xs opacity-60">当前业务与组织运行概览</p>
  </div>
  {#if loading}
    <div class="flex justify-center py-12">
      <span class="loading loading-spinner loading-md"></span>
    </div>
  {:else if stats}
    <div class="grid gap-3 md:grid-cols-2 xl:grid-cols-4">
      <div class="stat rounded-box bg-base-100 shadow-sm">
        <div class="stat-title text-xs">普通用户</div>
        <div class="stat-value text-primary">{stats.user_total}</div>
      </div>
      <div class="stat rounded-box bg-base-100 shadow-sm">
        <div class="stat-title text-xs">系统用户</div>
        <div class="stat-value">{stats.sys_user_total}</div>
      </div>
      <div class="stat rounded-box bg-base-100 shadow-sm">
        <div class="stat-title text-xs">待审企业</div>
        <div class="stat-value text-warning">{stats.pending_companies}</div>
      </div>
      <div class="stat rounded-box bg-base-100 shadow-sm">
        <div class="stat-title text-xs">生效限制</div>
        <div class="stat-value text-error">{stats.active_restricts}</div>
      </div>
    </div>
    <div class="card bg-base-100 shadow-sm">
      <div class="card-body">
        <h2 class="text-sm font-medium">用户等级分布</h2>
        <div class="grid gap-2 sm:grid-cols-5">
          {#each Object.entries(userLevelLabel) as [key, label]}
            <div class="rounded-box bg-base-200 p-3">
              <div class="text-xs opacity-60">{label}</div>
              <div class="mt-1 text-lg font-semibold">{stats.user_level_counts[key] ?? 0}</div>
            </div>
          {/each}
        </div>
      </div>
    </div>
  {/if}
</div>
