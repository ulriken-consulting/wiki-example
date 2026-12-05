# AI-Assisted Development Wiki (Starting Point)

This repository is a **starting point**, not a finished standard. It gives development teams a ready-to-clone wiki repo for AI-assisted development with **Codex (ChatGPT Enterprise)**. It is intentionally bare-bones: copy it, delete what you don't need,
and grow it the way your team actually works.

Stack this template targets: **React/TypeScript** frontends, **Kotlin** and **Java** backend
services, **Oracle Database**, and **Bitbucket** (on-prem) for source control and pipelines.

> This is a generic example. Adapt every file to your own organization, stack and policies.

## What's in here

| Path | Purpose | Who reads it |
|---|---|---|
| `AGENTS.md` | Root instructions for this repo itself (meta: how to edit this wiki) | Codex |
| `standards/*.md` | Language and workflow standards (React, Kotlin, Java, Oracle, Git/Bitbucket) | Codex, via AGENTS.md / skills / subagents |
| `.agents/skills/*/SKILL.md` | On-demand workflows and templates, loaded only when relevant | Codex |
| `.codex/agents/*.toml` | Subagent definitions (roles, stopping rules) | Codex |
| `.codex/config.toml.example` | Example Codex config (sandbox, approvals, MCP) | Codex (copy to `~/.codex/config.toml` or `.codex/config.toml`) |
| `templates/AGENTS.md` | Starter `AGENTS.md` for a *product* repo (not this wiki) — copy into the repo under development | Codex |
| `templates/lessons-learned.md` | One-page log template for tracking agent wins and misses | Humans |
| `security/checklist.md` | Five rules for safe use of AI coding agents | Humans |
| `docs/` | Longer explainers (workspace setup, Bitbucket constraint, Codex config, Codex concepts) | Humans |
| `scripts/` | Helper scripts to link this wiki's skills into other repos | Humans |

## Quick start

1. **Clone this wiki next to your product repo(s)**, as a sibling folder, not inside them:

   ```text
   C:\dev\
   ├── wiki-example\  ← this repo (rename the clone if you like; update paths below if you do)
   ├── my-frontend\      ← React app
   ├── my-backend\       ← Kotlin/Java service
   └── my-db-scripts\    ← Oracle DDL/migrations
   ```

   Relative paths in the example `.code-workspace` file assume this layout. Adjust if yours differs.

2. **Open the multi-repo workspace** so your editor (and the agent) sees the wiki standards
   alongside the code in one window. Copy `wiki-example.code-workspace` into your product
   repo, rename it, and edit the folder list. See [docs/workspace-setup.md](docs/workspace-setup.md)
   for the full walkthrough.

3. **Link (don't copy) the skills folder** into each product repo, so Codex discovers
   this wiki's skills without duplicating files. Run:

   ```powershell
   # Windows (PowerShell), from inside the product repo
   ..\wiki-example\scripts\link-skills.ps1
   ```

   ```bash
   # macOS/Linux, from inside the product repo
   ../wiki-example/scripts/link-skills.sh
   ```

   This creates a junction/symlink so `.agents/skills` in the product repo points at this wiki's
   `.agents/skills`. Codex reads `.agents/skills`. Details and caveats (e.g. what
   happens with two skills of the same name) are in [docs/workspace-setup.md](docs/workspace-setup.md).

4. **Add a short `AGENTS.md` to each product repo.** Copy `templates/AGENTS.md` as a starting
   point and keep it small: build/test commands first, then code conventions, then boundaries.
   Shared rules (security, definition-of-done) stay in this wiki; repo-specific build and
   architecture rules stay in the repo's own `AGENTS.md`. See
   [docs/codex-concepts.md](docs/codex-concepts.md) for why both files exist.

5. **Read [docs/bitbucket-and-cloud-agents.md](docs/bitbucket-and-cloud-agents.md) before
   picking a workflow.** If your code lives in Bitbucket on-prem. Codex Cloud only connects to GitHub and GitLab, and other vendors' cloud agents have the same gap. None of them talk to Bitbucket on-prem today. For Bitbucket repos, run the agent **locally** (Codex CLI or IDE extension) so only model API calls leave the network — nothing
   about your Bitbucket server needs to be internet-reachable.

6. **Before your first real task, skim [security/checklist.md](security/checklist.md).** Five
   rules, five minutes.

## Codex concepts in one table

| Concept | Where it lives here |
|---|---|
| Always-on instructions | `AGENTS.md` (global `~/.codex/AGENTS.md` + per-directory) |
| File-type guidance | `standards/*.md`, listed from the product repo's `AGENTS.md` (Codex has no per-file-type rules) |
| On-demand workflows | `.agents/skills/*/SKILL.md` |
| Delegated agent personas | `.codex/agents/*.toml` |
| External tools/data | `.codex/config.toml.example` (`[mcp_servers.*]`) |

See [docs/codex-concepts.md](docs/codex-concepts.md) for details.

## What this template deliberately does *not* include

- No organization-specific business rules, system names, or internal URLs. Replace the placeholder
  examples with your own as you adopt this template.
- No finished CI/CD pipeline. `standards/git-and-bitbucket.md` and the
  `bitbucket-pipeline-check` skill describe *conventions*, not a working `bitbucket-pipelines.yml`.
- No secrets, connection strings, or real MCP server credentials anywhere. The Oracle MCP example
  in `.codex/config.toml.example` is a placeholder — fill in your own DSN via environment
  variables or a secrets manager, never inline.

## License

This template is provided under the [MIT License](LICENSE) so any team can freely copy, adapt,
and republish it. Replace with your organization's preferred license if required.
