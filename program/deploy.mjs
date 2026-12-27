// Puts Comment Loupe online in this Cloudflare account. It comes with the program, so every version brings its own.
import { spawnSync } from "node:child_process";
import { readFileSync, writeFileSync } from "node:fs";
import { unstable_readConfig } from "wrangler";

const tool = process.env.LOUPE_WRANGLER ?? "node_modules/.bin/wrangler", CONFIG = "program/wrangler.json";
function wrangler(args, quiet = false) {
  const r = spawnSync(tool, args, { encoding: "utf8", env: { ...process.env, WRANGLER_SEND_METRICS: "false" }, maxBuffer: 1 << 26 });
  if (!quiet || r.status !== 0) process.stdout.write(`${r.stdout}${r.stderr}`);
  if (r.status !== 0) { console.error(`\nStopped: "wrangler ${args.slice(0, 3).join(" ")}" didn't work, the reason is above. The version before keeps running.`); process.exit(1); }
  return r.stdout;
}

const mine = unstable_readConfig({ config: "wrangler.jsonc" }, { hideWarnings: true }), settings = JSON.parse(readFileSync("program/settings.json", "utf8"));
const name = process.env.WRANGLER_CI_OVERRIDE_NAME || mine.name;

/** The install button writes down what it created. If that's missing (zeros), it's looked up by its name, or created. */
function idOf(known, wanted, list, create, label, id) {
  if (known && !/^[0-]+$/.test(known)) return known;
  const find = () => { const out = wrangler(list, true); return JSON.parse(out.slice(out.indexOf("["))).find((x) => x[label] === wanted)?.[id]; };
  const there = find();
  if (there) return there;
  wrangler(create);
  return find() ?? (console.error(`Cloudflare created ${wanted}, but doesn't list it yet. Start this again in a minute.`), process.exit(1));
}
const db = mine.d1_databases.find((d) => d.binding === "DB"), shots = mine.kv_namespaces.find((k) => k.binding === "SHOTS");
const database = idOf(db?.database_id, `${name}-comments`, ["d1", "list", "--json"], ["d1", "create", `${name}-comments`], "name", "uuid");
const pictures = idOf(shots?.id, `${name}-pictures`, ["kv", "namespace", "list"], ["kv", "namespace", "create", `${name}-pictures`], "title", "id");

writeFileSync(CONFIG, JSON.stringify({
  ...settings, name, ...(mine.account_id ? { account_id: mine.account_id } : {}), ...(mine.routes?.length ? { routes: mine.routes } : {}),
  d1_databases: [{ binding: "DB", database_name: db?.database_name ?? `${name}-comments`, database_id: database, migrations_dir: "migrations" }],
  kv_namespaces: [{ binding: "SHOTS", id: pictures }],
}, null, 2));
wrangler(["d1", "migrations", "apply", "DB", "--remote", "--config", CONFIG]);
const said = wrangler(["deploy", "--config", CONFIG]);

// like a stranger: nobody may see anything without signing in
const address = said.match(/https?:\/\/(?:[^\s"/]+\.workers\.dev|127\.0\.0\.1:\d+)/)?.[0];
if (!address) console.log("\nInstalled. Cloudflare didn't name an address, you'll find it under Workers & Pages.");
else {
  let status = 0;
  for (let i = 0; i < 20 && (status === 0 || status === 404 || status >= 500); i++) {
    if (i) await new Promise((r) => setTimeout(r, Number(process.env.LOUPE_PAUSE ?? 3000)));
    status = await fetch(`${address}/_loupe/settings`, { redirect: "manual", headers: { accept: "text/html" } }).then((r) => (r.body?.cancel(), r.status), () => 0);
  }
  if ([301, 302, 303, 307, 401, 403].includes(status)) console.log(`\nInstalled, and closed for everyone who isn't signed in.\nOpen it to go on: ${address}`);
  else if (status === 200) { console.error(`\nATTENTION: ${address} can be opened without signing in. Switch its address off at Cloudflare (Settings > Domains & Routes) and tell the people who make Comment Loupe.`); process.exit(1); }
  else console.log(`\nInstalled. ${address} doesn't answer yet, that can take a few minutes.`);
}
