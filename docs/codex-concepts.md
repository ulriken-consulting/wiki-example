# Codex Concepts: Instructions, Skills, Subagents, MCP

How the building blocks in this wiki map onto Codex, and which one to reach for.

_Checked against OpenAI's Codex documentation in December 2026. Re-verify exact file paths and
field names against the current docs before relying on them — this space moves fast._

## The four concepts

| Concept | What it's for | Where it lives in Codex | Loaded |
|---|---|---|---|
| **Instructions** | Always-on guidance: conventions, architecture, how to build/test | `AGENTS.md` (global `~/.codex/AGENTS.md` + per-directory, merged root-down) | Every session |
| **Skills** | A named, on-demand workflow with its own templates/checklists | `.agents/skills/<name>/SKILL.md` (repo scope, walks up to the project root) and `$HOME/.agents/skills` (user scope) | When the task matches the `description`, or when invoked with `/skills` or `$name` |
| **Subagents** | A separately scoped agent you delegate a sub-task to | `.codex/agents/*.toml` (project) or `~/.codex/agents/*.toml` (personal) | Only when spawned; costs extra tokens/turns |
| **MCP servers** | External tools and data beyond the filesystem | `config.toml` → `[mcp_servers.<name>]` | When configured and enabled |

Codex has **no per-file-type rule mechanism**. The wiki handles that with plain Markdown in
[`standards/`](../standards/README.md): the product repo's `AGENTS.md` lists which standards apply,
and subagents and skills name the files they must read first.

## How this wiki uses them

| Folder | Concept | Notes |
|---|---|---|
| `AGENTS.md`, `templates/AGENTS.md` | Instructions | Root file governs this wiki; the template is what a product repo copies |
| `standards/` | Instructions (by reference) | Language and workflow standards, read on demand |
| `.agents/skills/` | Skills | Scaffolding and review workflows; linked into product repos |
| `.codex/agents/` | Subagents | Role-focused agents with stopping rules |
| `.codex/config.toml.example` | Config / MCP | Sandbox, approvals and optional MCP; copy and adapt |

## Shared wiki vs. per-repo AGENTS.md

Keep **shared, cross-repo** guidance here in the wiki: security rules, definition-of-done
defaults, general interaction style, language-wide conventions. Keep **repo-specific** guidance
(exact build/test commands, this repo's particular layering, this repo's boundaries) in that
repo's own `AGENTS.md`, starting from `templates/AGENTS.md`. See the root `README.md`'s quick
start for how the two connect in practice.

## Subagents use more tokens — delegate deliberately

Spawning a subagent costs more tokens and turns than doing the work in the current context. It is
worth it when:

- The sub-task is genuinely separable and benefits from a different, narrower system prompt
  (for example a focused code reviewer that shouldn't also be trying to fix things).
- You want several independent things done in parallel (for example "spawn one agent per module
  to check for X").

It is usually not worth it for a single, continuous, dependent chain of work — do that directly
in the main session.

## Other tools

Other AI coding tools implement similar ideas under different names and folders. This wiki does
not ship files for them. `AGENTS.md` and `.agents/skills/` follow open conventions that several
tools read, so the core content is reusable if your team ever evaluates another tool.
