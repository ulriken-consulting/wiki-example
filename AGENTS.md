# AGENTS.md — this wiki repository

This file governs edits **to this wiki repo itself** (meta-level). It is not the template product
repos should copy — for that, use `templates/AGENTS.md`.

## What this repo is

A starting-point knowledge base and AI-tool configuration template for development teams
(React, Kotlin, Java, Oracle Database, Bitbucket). It will be published publicly, so treat every
change as something an external reader will see.

## Rules for editing this repo

- Keep everything generic and organization-agnostic in examples. No real organization system names,
  internal hostnames, ticket numbers, or personal names in committed content.
- No secrets, tokens, connection strings, or credentials — not even as "obviously fake" examples
  that look real. Use `<PLACEHOLDER>` style tokens.
- Write documentation in English.
- Prefer short, practical files over exhaustive ones. This is a *starting point* — a team should
  be able to read any single file in under two minutes.
- When you add a new subagent, skill, or standards file, update the relevant index
  (`.codex/agents/README.md`, `.agents/skills/README.md`, `standards/README.md`) so it stays
  discoverable.
- Verify Codex-specific claims (file discovery rules, TOML schema, sandbox modes, CLI flags)
  against the current official docs before writing them down — these change fast. If you can't
  verify something, say so explicitly in the text rather than guessing.

## Build/test commands

There is no application code here — this repo is documentation and configuration only. There is
nothing to build or test. If you add scripts under `scripts/`, keep them short enough to read in
full before running, and prefer `-WhatIf`/dry-run style output by default.

## Boundaries

- STOP before adding a dependency on a specific vendor product beyond what's already referenced
  (React, Kotlin, Java, Oracle, Bitbucket) without checking with whoever owns this repo.
- STOP before restructuring the top-level folder layout — it's referenced by name from the README
  and from the linked skill-folder scripts.
- Don't delete `docs/bitbucket-and-cloud-agents.md` or weaken its warnings without replacing them
  with equally explicit guidance — this is the single most consequential constraint for a team on
  setup.
