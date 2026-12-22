<script lang="ts">
  import Icon from "#lib/components/Icon.svelte";
  import { theme, type ThemeMode } from "#lib/theme.svelte.ts";

  const options: { id: ThemeMode; label: string; icon: string }[] = [
    { id: "system", label: "跟随系统", icon: "monitor" },
    { id: "light", label: "浅色", icon: "sun" },
    { id: "dark", label: "深色", icon: "moon" },
  ];

  const current = $derived(options.find((o) => o.id === theme.mode) ?? options[0]);
</script>

<div class="dropdown dropdown-end">
  <button
    type="button"
    tabindex="0"
    class="btn btn-ghost btn-xs h-7 min-h-0 gap-1 px-1.5"
    title={current.label}
  >
    <Icon name={current.icon} class="h-3.5 w-3.5" />
    <span class="hidden sm:inline text-xs">{current.label}</span>
  </button>
  <ul
    class="dropdown-content menu menu-sm z-40 mt-1 w-32 rounded-lg border border-base-300 bg-base-100 p-1 shadow-md"
  >
    {#each options as opt}
      <li>
        <button
          type="button"
          class:menu-active={theme.mode === opt.id}
          onclick={() => theme.set(opt.id)}
        >
          <Icon name={opt.icon} class="h-3.5 w-3.5" />
          {opt.label}
        </button>
      </li>
    {/each}
  </ul>
</div>
