<script lang="ts">
  import { goto } from "$app/navigation";
  import { page } from "$app/state";
  import { auth } from "#lib/auth.svelte.ts";
  import Icon from "#lib/components/Icon.svelte";
  import ThemeSwitch from "#lib/components/ThemeSwitch.svelte";
  import type { Menu } from "#lib/types.ts";

  let { children } = $props();
  let drawer = $state(false);

  const menus = $derived(auth.me?.menus ?? []);
  const path = $derived(page.url.pathname);
  const user = $derived(auth.me?.user);
  const letter = $derived((user?.real_name || user?.username || "A").slice(0, 1));

  function active(item: Menu): boolean {
    if (item.path && path === item.path) return true;
    return (item.children ?? []).some((c) => active(c));
  }

  async function logout() {
    await auth.logout();
    await goto("/login");
  }
</script>

{#snippet avatar(sizeClass: string)}
  <div class="avatar {user?.head_img ? '' : 'avatar-placeholder'}">
    {#if user?.head_img}
      <div class="{sizeClass} rounded-full">
        <img src={user.head_img} alt="" />
      </div>
    {:else}
      <div class="avatar-letter {sizeClass} rounded-full bg-primary/15 text-primary">
        <span class="text-[11px] font-medium leading-none">{letter}</span>
      </div>
    {/if}
  </div>
{/snippet}

{#snippet menuItems(items: Menu[])}
  {#each items as item (item.id)}
    {#if item.type === "catalog"}
      <li>
        <details open={active(item)}>
          <summary>
            <Icon name={item.icon ?? "menu"} class="h-3.5 w-3.5" />
            {item.name}
          </summary>
          <ul>
            {@render menuItems(item.children ?? [])}
          </ul>
        </details>
      </li>
    {:else if item.path}
      <li>
        <a
          class:menu-active={path === item.path || path.startsWith(item.path + "/")}
          href={item.path}
          onclick={() => (drawer = false)}
        >
          <Icon name={item.icon ?? "dot"} class="h-3.5 w-3.5" />
          {item.name}
        </a>
      </li>
    {/if}
  {/each}
{/snippet}

<div class="drawer md:drawer-open min-h-screen bg-base-200">
  <input id="admin-drawer" type="checkbox" class="drawer-toggle" bind:checked={drawer} />
  <div class="drawer-content flex flex-col min-h-screen">
    <header class="navbar navbar-compact sticky top-0 z-20 border-b border-base-300 bg-base-100">
      <div class="flex min-w-0 flex-1 items-center gap-2">
        <button
          type="button"
          class="btn btn-ghost btn-xs h-7 min-h-0 btn-square md:hidden"
          onclick={() => (drawer = true)}
        >
          <Icon name="menu" class="h-4 w-4" />
        </button>
        <span class="truncate text-xs opacity-50">{path}</span>
      </div>
      <div class="flex shrink-0 items-center gap-1.5">
        <ThemeSwitch />
        <div class="dropdown dropdown-end">
          <button
            type="button"
            tabindex="0"
            class="flex h-7 items-center gap-1.5 rounded-full bg-base-200 py-0.5 pr-2 pl-0.5"
          >
            {@render avatar("w-6")}
            <span class="hidden max-w-40 truncate text-xs sm:inline">
              {user?.real_name || user?.username}
              {#if user?.username && user.real_name}
                <span class="opacity-50">· {user.username}</span>
              {/if}
            </span>
          </button>
          <ul
            class="dropdown-content menu menu-sm z-40 mt-1 w-40 rounded-lg border border-base-300 bg-base-100 p-1 shadow-md"
          >
            <li class="menu-title px-2 py-1 text-[11px]">{user?.username}</li>
            <li><button onclick={logout}>退出登录</button></li>
          </ul>
        </div>
      </div>
    </header>
    <main class="flex-1 p-3 md:p-4">
      {@render children()}
    </main>
  </div>
  <div class="drawer-side z-30">
    <label for="admin-drawer" class="drawer-overlay"></label>
    <aside class="min-h-full w-56 border-r border-base-300 bg-base-100">
      <div class="border-b border-base-300 px-3 py-2.5">
        <div class="text-sm font-semibold">WB Admin</div>
        <div class="text-[11px] opacity-50">通用管理后台</div>
      </div>
      <ul class="menu menu-sm w-full p-2">
        {@render menuItems(menus)}
      </ul>
    </aside>
  </div>
</div>
