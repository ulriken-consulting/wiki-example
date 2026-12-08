# Workspace Setup

How to lay out repos on disk, open them together, and link this wiki's skills into a product
repo without copying files. Written for Codex.

_Facts about Codex behavior below were checked against OpenAI's published Codex documentation in
December 2026. Codex changes quickly — if something here seems off, verify against the current
docs before trusting this file over what you observe._

## 1. Clone repos as siblings

Clone this wiki and each product repo into the same parent folder:

```text
C:\dev\
├── wiki-example\  ← this repo (rename as you like; update the relative paths below if you do)
├── my-frontend\
├── my-backend\
└── my-db-scripts\
```

Sibling layout matters because the example `.code-workspace` file and `scripts/link-skills.*`
use **relative** paths (`../wiki-example`) to reach this wiki from a product repo. If your
repos live somewhere else relative to each other, or you rename the wiki clone, adjust those
relative paths accordingly — don't assume the defaults will work unmodified.

## 2. Open a multi-repo workspace

Copy `wiki-example.code-workspace` into a product repo (or keep a copy at the parent
folder level) and edit the `folders` list to match your actual repos. Opening this `.code-workspace` file in your editor gives you one window with the wiki and the product code both visible and searchable.

Codex CLI doesn't use `.code-workspace` files — it works from whatever directory you run it in (plus `--add-dir` for extra write access; see below). The workspace file is purely a convenience for your editor.

## 3. Link (don't copy) this wiki's skills into a product repo

Codex looks for skills under `.agents/skills/` **starting from the current
working directory and walking up**. If a product repo is a sibling of this wiki (not nested
inside it), that walk-up won't reach the wiki's `.agents/skills` on its own — you need to make
the product repo see those skills some other way. The simplest option: a **junction (Windows) or
symlink (macOS/Linux)** named `.agents/skills` inside the product repo, pointing at this wiki's
`.agents/skills` folder.

```powershell
# From inside a product repo, using this wiki's script:
..\wiki-example\scripts\link-skills.ps1
```

```bash
# macOS/Linux:
../wiki-example/scripts/link-skills.sh
```

This avoids duplicating skill files (and them drifting out of sync) while still making them
show up as if they were local to the product repo. `.gitignore` in the product repo should
exclude the link itself (`.agents/skills`) if you don't want it tracked as a real folder in that
repo's history — treat it as a local, per-clone setup step, similar to installing dependencies.

**Caveat (unverified, not confirmed):** if a skill
with the same `name` exists both via this junction/symlink and via a second path (e.g. also
passed with `--add-dir`), it's not confirmed what happens — possibly a duplicate, possibly the
first one found wins. Avoid relying on exact behavior here; keep one path per skill name.

### User-level alternative

Codex also reads skills from `$HOME/.agents/skills` (USER scope) in addition to the per-project
`.agents/skills` (REPO scope). If your whole team works across many repos, linking this
wiki's skills folder once at `~/.agents/skills` makes them available everywhere without touching
every product repo — but then skills aren't visible to someone who hasn't done that personal
one-time setup, and they load for *every* project you touch, not just this team's repos. Decide
per team whether per-repo linking or a personal `~/.agents/skills` link suits you better.

## 4. AGENTS.md discovery (Codex)

- **Global**: Codex checks `~/.codex` (or `$CODEX_HOME`) for `AGENTS.override.md`, then
  `AGENTS.md`; only the first non-empty file found is used.
- **Project**: starting at the project root (usually the git root) and walking down to your
  current directory, each directory is checked for `AGENTS.override.md`, then `AGENTS.md`, then
  any configured fallback filenames. At most one file per directory is used.
- **Merge order**: files are concatenated root-first, with files closer to your current directory
  overriding earlier (more general) guidance for anything that conflicts.
- **Size cap**: there's a configurable byte cap (`project_doc_max_bytes`, 32 KiB by default) on
  how much AGENTS.md content gets loaded — keep each `AGENTS.md` lean, especially the one closest
  to where you're actually working.

**Important**: `~/.codex/AGENTS.md` should be a real **copy**, not a hardlink, if you're syncing
it from somewhere like this wiki. A hardlink can silently break the moment the source file gets
rewritten by a normal git operation (checkout, rebase) that replaces the file rather than editing
it in place — the hardlink then points at the old, orphaned data instead of the current content.
Re-copy it when it changes, or script that copy step instead of relying on a link.

`--add-dir` only grants Codex permission to **write** in an additional directory — it does not
make Codex load instructions (AGENTS.md or skills) from that directory. Don't rely on it for
instruction discovery.

For shared subagents, reference the wiki's role files with `config_file` entries in the product
repo's `.codex/config.toml`. See [Tech Lead setup](agent-orchestration.md#set-up-a-product-repo)
for an example. This keeps role definitions in the wiki without requiring copies or symlinks.

## 5. Trusted projects

Project-level `.codex/config.toml` and `.codex/agents/*.toml` only take effect in a project Codex
considers "trusted." If your custom subagents or project config don't seem to be applying, check
your Codex CLI's current trust/approval prompt for the project — this is a safety boundary, not a
bug, and the exact trust UX may change between Codex versions.

## 6. PowerShell notes

- Creating a junction: `New-Item -ItemType Junction -Path <link> -Target <target>` (see
  `scripts/link-skills.ps1`, which wraps this with a dry-run default and an existing-folder
  check).
- Junctions don't require admin rights on Windows (unlike symlinks, historically); that's why
  this template uses a junction on Windows rather than `New-Item -ItemType SymbolicLink`.
