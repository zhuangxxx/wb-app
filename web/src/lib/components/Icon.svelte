<script lang="ts">
  import Briefcase from "@lucide/svelte/icons/briefcase";
  import Building from "@lucide/svelte/icons/building";
  import Circle from "@lucide/svelte/icons/circle";
  import Dot from "@lucide/svelte/icons/dot";
  import Home from "@lucide/svelte/icons/home";
  import Menu from "@lucide/svelte/icons/menu";
  import Monitor from "@lucide/svelte/icons/monitor";
  import Moon from "@lucide/svelte/icons/moon";
  import Settings from "@lucide/svelte/icons/settings";
  import Shield from "@lucide/svelte/icons/shield";
  import Sun from "@lucide/svelte/icons/sun";
  import User from "@lucide/svelte/icons/user";
  import Users from "@lucide/svelte/icons/users";
  import type { LucideIcon } from "@lucide/svelte";

  let { name = "dot", class: className = "h-4 w-4" }: { name?: string; class?: string } = $props();

  const icons: Record<string, LucideIcon> = {
    home: Home,
    house: Home,
    settings: Settings,
    users: Users,
    shield: Shield,
    building: Building,
    menu: Menu,
    briefcase: Briefcase,
    user: User,
    sun: Sun,
    moon: Moon,
    monitor: Monitor,
    dot: Dot,
    circle: Circle,
  };

  const Glyph = $derived(icons[name] ?? Circle);
</script>

<Glyph class={className} />
