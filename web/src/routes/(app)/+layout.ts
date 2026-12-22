import { redirect } from "@sveltejs/kit";
import { auth } from "#lib/auth.svelte.ts";

export async function load() {
  if (!auth.ready) await auth.restore();
  if (!auth.me) redirect(307, "/login");
  return { me: auth.me };
}
