# Bitbucket On-Prem and Cloud AI Agents

**Read this before picking how to run an AI coding agent against a Bitbucket repo.**

## The constraint

This setup assumes source control is **Bitbucket on-prem** (Bitbucket Data Center / Server), not a cloud
Git host. As of this writing (checked December 2026):

- **Codex Cloud** connects to GitHub, and also GitLab — not Bitbucket.

Other vendors' cloud agents have the same gap, so this is a general rule rather than a Codex
quirk. None of the major vendor cloud agents can clone from, push to, or open a pull request
against an on-prem Bitbucket server today.

## The practical implication

For Bitbucket-hosted repos, use a **locally-run** agent instead of a cloud agent:

- **Codex CLI** (or the Codex IDE extension) running on your own machine, working against your
  own local clone.

With a local agent, the only thing that needs to reach the public internet is the model API call
itself (to OpenAI). Your Bitbucket server, your code, and your network don't need
to be internet-reachable at all — the agent runs where your normal development tools already run,
with your existing VPN/network access to Bitbucket.

```text
┌─────────────────────────────┐        model API call        ┌──────────────┐
│ Your machine                │ ─────────────────────────────▶│ Vendor cloud │
│  - local clone of Bitbucket │                                │ (model only) │
│  - Codex CLI                │◀───────────────────────────── │              │
│  - git push to Bitbucket    │        response only           └──────────────┘
└─────────────────────────────┘
        │
        │ normal git/network access (VPN, on-prem network, etc.)
        ▼
┌─────────────────────────────┐
│ Bitbucket on-prem server    │
└─────────────────────────────┘
```

## What this means for this wiki's setup

- `.codex/config.toml.example` and the subagents in `.codex/agents/` are written with a
  locally-run Codex CLI in mind.
- Nothing in this wiki assumes or requires a cloud agent's write-back-to-the-repo feature. If a
  future task genuinely wants that (e.g. "let an agent open its own PRs automatically"), that
  would require either a self-hosted bridge/automation your team builds and owns, or waiting for
  first-party Bitbucket support from one of these vendors — treat either as a deliberate,
  separately-evaluated decision, not a default.

## Keep checking this

Platform/source-control integrations for AI coding agents are expanding quickly. Re-verify this
page's claims against each vendor's current documentation before assuming it's still accurate,
and update the "as of this writing" date above when you do.
