<script lang="ts">
  import { onMount } from "svelte";
  import Toast from "#lib/components/Toast.svelte";
  import { theme } from "#lib/theme.svelte.ts";
  import "../app.css";

  let { children } = $props();

  onMount(() => theme.init());
</script>

{@render children()}
<Toast />
