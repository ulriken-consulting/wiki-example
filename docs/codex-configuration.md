# Codex Configuration: Sandbox, Approvals, Config Precedence, MCP

A practical companion to `.codex/config.toml.example`. Read that file first; this page explains
the *why* behind its choices.

_Checked against OpenAI's published Codex documentation in December 2026. Codex's configuration
surface changes quickly — treat anything below as a starting point to verify against
`codex --help` or the current docs, not a permanent reference._

## Sandbox modes

| Mode | What it allows | When to use |
|---|---|---|
| `read-only` | Codex can read files but not write or execute changes without separate approval | First look at an unfamiliar repo; pure review/analysis tasks |
| `workspace-write` (default) | Codex can read/write within the workspace; network access is off by default | Normal day-to-day coding |
| *(a more permissive "full access" mode is sometimes mentioned in community discussion)* | Unconfirmed in the docs this page was built from | **Verify it exists and what it disables in your installed version before using it; don't put it in a shared/committed config** |

Switch sandbox mode mid-session with `/permissions` if you started more open than you needed and
want to tighten it, or vice versa for a task you've decided needs more access.

## Approval policy

- `on-request` (confirmed, used in `.codex/config.toml.example`): Codex asks before doing
  anything the sandbox mode itself doesn't already allow — e.g. network access, or a write
  outside the workspace.
- An older `untrusted` policy is **retired**. Don't configure it — it can prevent Codex from
  starting at all.
- Flags form: `--sandbox workspace-write --ask-for-approval on-request`.

## Config file precedence (highest wins first)

1. CLI flags / `--config` overrides for that invocation.
2. Project config (`.codex/config.toml` in the project — closest directory wins if nested).
3. A named profile (`~/.codex/<profile-name>.config.toml`, selected with `--profile`).
4. User config (`~/.codex/config.toml`).
5. Cloud-managed configuration (if your organization uses one).
6. System-wide config (`/etc/codex/config.toml`).
7. Built-in defaults.

An enterprise `requirements.toml` can additionally constrain what's allowed regardless of the
above — if your organization has one, it can override settings in this template.

**Reminder**: project-level `.codex/config.toml` and `.codex/agents/*.toml` only load for a
project Codex considers trusted. See `docs/workspace-setup.md` for more on that.

## Subagents

Subagents (`.codex/agents/*.toml`) are separate, named configurations Codex can delegate a
sub-task to (see `docs/codex-concepts.md` for when that's worth it). A few things worth
knowing:

- They **inherit** the parent session's sandbox mode, approval policy, model provider, and MCP
  servers — a subagent file cannot grant itself broader access than the session already has.
- Required fields are `name`, `description`, and `developer_instructions`. Everything else
  (`model`, `model_reasoning_effort`, feature toggles) is optional — this template's example
  agents (`code-reviewer`, `test-runner`) omit `model` deliberately, so they follow whatever
  model the parent session is using rather than hardcoding one that may become outdated.
- Global subagent behavior (how many can run concurrently, a default model/reasoning effort for
  subagents generally) is configured once under `[agents]` in `config.toml`, not per-agent.

## MCP (Model Context Protocol) servers

MCP servers give Codex access to external tools/data beyond the filesystem — for
example, a read-only database query tool. Configure them under `[mcp_servers.<name>]` in
`config.toml`, with `command`, `args`, and `env` fields (see the Oracle example in
`.codex/config.toml.example`).

**Security notes:**

- Never put a credential directly in `config.toml`. Use environment variables (`env = { KEY =
  "${REAL_ENV_VAR_NAME}" }`) set outside of any committed file, or your platform's secret
  manager.
- Prefer a **read-only** MCP server for anything touching a production or shared database. A
  write-capable database MCP server is a much larger blast radius for a mistake (by the agent or
  by a prompt-injection style issue) than a read-only one.
- `.mcp.json`-style configs (used by some tools/IDE integrations) follow the same "no inline
  secrets" rule — this repo's `.gitignore` excludes `.mcp.json` for exactly this reason; commit an
  `.example` version instead if you want to share the shape of your config.

**Unverified, not confirmed:** the exact file
format for an `--additional-mcp-config` style flag (layering an extra MCP config file onto a
session) wasn't confirmed against current docs. Check `codex mcp --help` / current docs for your
installed version before relying on a specific flag/file shape.
