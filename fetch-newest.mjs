// Runs before every deployment: gets the newest Comment Loupe. That's all an update needs.
import { execFileSync } from "node:child_process";
import { cpSync, mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const source = process.env.LOUPE_SOURCE ?? "https://github.com/jeffreylkarl/comment-loupe-install.git", to = mkdtempSync(join(tmpdir(), "loupe-"));
try {
  execFileSync("git", ["clone", "--quiet", "--depth", "1", source, to], { stdio: "inherit", env: { ...process.env, GIT_TERMINAL_PROMPT: "0" } });
  const { version } = JSON.parse(readFileSync(join(to, "release.json"), "utf8"));
  rmSync("program", { recursive: true, force: true });
  cpSync(join(to, "program"), "program", { recursive: true });
  cpSync(join(to, "release.json"), "release.json");
  console.log(`Comment Loupe ${version} is ready to be installed`);
} finally { rmSync(to, { recursive: true, force: true }); }
