<script lang="ts">
  let {
    total,
    limit,
    offset,
    onchange,
  }: {
    total: number;
    limit: number;
    offset: number;
    onchange: (offset: number) => void;
  } = $props();

  const page = $derived(Math.floor(offset / limit) + 1);
  const pages = $derived(Math.max(1, Math.ceil(total / limit)));
</script>

<div class="flex items-center justify-between gap-2 px-0.5 pt-1 text-xs">
  <span class="opacity-60">共 {total} 条</span>
  <div class="join">
    <button
      class="btn btn-xs join-item"
      disabled={page <= 1}
      onclick={() => onchange(Math.max(0, offset - limit))}>上一页</button
    >
    <button class="btn btn-xs join-item btn-ghost pointer-events-none">{page} / {pages}</button>
    <button
      class="btn btn-xs join-item"
      disabled={page >= pages}
      onclick={() => onchange(offset + limit)}>下一页</button
    >
  </div>
</div>
