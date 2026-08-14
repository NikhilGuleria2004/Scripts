export interface Env {
  // no bindings needed
}

const TARGETS = [
  { name: "api", url: "https://freecrm-api.onrender.com/health" },
  { name: "web", url: "https://freecrm-web.onrender.com/" },
] as const;

async function pingAll(): Promise<Array<{ name: string; url: string; ok: boolean; status?: number; error?: string }>> {
  return Promise.all(
    TARGETS.map(async (target) => {
      try {
        const res = await fetch(target.url, {
          method: "GET",
          // Render free services can take ~30-60s to cold-start; give it room.
          signal: AbortSignal.timeout(60_000),
          headers: { "User-Agent": "freecrm-keepalive-worker" },
        });
        return { name: target.name, url: target.url, ok: res.ok, status: res.status };
      } catch (err) {
        return {
          name: target.name,
          url: target.url,
          ok: false,
          error: err instanceof Error ? err.message : String(err),
        };
      }
    })
  );
}

export default {
  // Runs on the cron schedule defined in wrangler.toml.
  async scheduled(_event: ScheduledEvent, _env: Env, ctx: ExecutionContext): Promise<void> {
    ctx.waitUntil(
      pingAll().then((results) => {
        for (const r of results) {
          console.log(r.ok ? `[ok] ${r.name} -> ${r.status}` : `[fail] ${r.name} -> ${r.error ?? r.status}`);
        }
      })
    );
  },

  // Lets you trigger a ping manually by visiting the worker's URL, and see
  // the results — handy for testing without waiting for the cron.
  async fetch(): Promise<Response> {
    const results = await pingAll();
    return new Response(JSON.stringify(results, null, 2), {
      headers: { "content-type": "application/json" },
    });
  },
};