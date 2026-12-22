<script lang="ts">
  import { toast } from "#lib/toast.svelte.ts";

  function alertClass(kind: string) {
    if (kind === "success") return "alert-success";
    if (kind === "info") return "alert-info";
    return "alert-error";
  }
</script>

{#if toast.items.length}
  <div class="toast toast-top toast-center z-[2000]">
    {#each toast.items as item (item.id)}
      <button
        type="button"
        class="alert {alertClass(item.kind)}"
        onclick={() => toast.dismiss(item.id)}
      >
        <span>{item.text}</span>
      </button>
    {/each}
  </div>
{/if}
