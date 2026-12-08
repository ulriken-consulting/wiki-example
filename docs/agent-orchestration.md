# Tech Lead: Delegation and Review Loop

> ⚠️ **AI-GENERATED CONTENT - NOT YET VERIFIED**\
> This page was created with AI assistance. Review and validate before use.

## Set up a product repo

1. Copy `templates/AGENTS.md` to the product repo root and fill in the build and test commands.
2. Keep the wiki and product repo as siblings and make the wiki standards readable. Merge
   the `[agents]` block from the wiki's `.codex/config.toml.example` into the trusted product
   repo's `.codex/config.toml`. Add `config_file` entries for the shared roles, as shown below.
3. Review wiki updates before using them and start a fresh Codex session. The references
   pick up the updated role definitions without copying files.

For a Java and React project, add these entries to the product repo's `.codex/config.toml`:

```toml
[agents.tech-lead]
config_file = "../../wiki-example/.codex/agents/tech-lead.toml"

[agents.java-developer]
config_file = "../../wiki-example/.codex/agents/java-developer.toml"

[agents.react-developer]
config_file = "../../wiki-example/.codex/agents/react-developer.toml"

[agents.code-reviewer]
config_file = "../../wiki-example/.codex/agents/code-reviewer.toml"

[agents.test-runner]
config_file = "../../wiki-example/.codex/agents/test-runner.toml"
```

Paths are relative to the `config.toml` declaring them. Choose the roles for your stack; for
the Kotlin example below, use `kotlin-developer` and `kotlin-developer.toml` instead of
`java-developer` and `java-developer.toml`. Keep a local copy only to customize or pin a role
independently. Do not register the same role both by reference and as a local copy.

On the V1 backend, `max_depth = 2` permits primary session -> `tech-lead` -> specialist. V2
ignores this setting. If the coordinator cannot spawn specialists, the primary session can
continue with the named agents if permitted, retaining the same approvals, checks, and repair
counts.

The workflow and handoff contract live in `.codex/agents/tech-lead.toml`. Model selection is
per task: use a lighter model for a narrow lookup or known test command, the configured
default for routine edits, and deeper reasoning for design or behavioral review. For example,
where available and approved, use `gpt-6-luna` with `high` for a test-only task and
`gpt-6.2-sol` with `high` for a complex review. These are examples, not required model pins.

## Example loop harness

Paste this into a local Codex session in a disposable product checkout with Kotlin and React.
Adapt the component names and keep the acceptance criteria explicit. This is a prompt-driven
harness; it does not install scripts, schedule runs, or publish changes.

```text
Use tech-lead's workflow and stopping rules for this queue. Delegate all implementation.
Keep the public API shape unchanged and do not edit Oracle or pipelines.

- service-validation (kotlin-developer; no dependencies): reject a display name containing
  only whitespace with the existing validation response. Valid names still work.
- form-validation (react-developer; depends on service-validation): show inline feedback
  for the same invalid input. Keep the normal submit path for valid names.

Report review and test evidence for each completed item. Leave changes uncommitted.
```

An example run: review finds that tabs are still accepted -> Kotlin developer fixes it ->
fresh review and service tests pass -> React work starts. If the service check cannot run,
report `service-validation` as `BLOCKED` and leave `form-validation` pending.

Codex references checked on 2026-12-07: [Subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents),
[configuration reference](https://learn.chatgpt.com/docs/config-file/config-reference), and
[config schema](https://github.com/openai/codex/blob/main/codex-rs/core/config.schema.json).
