---
name: bitbucket-pipeline-check
description: Use when reviewing or editing bitbucket-pipelines.yml, to verify the change doesn't silently weaken what blocks a merge or deploy, and doesn't introduce secrets.
---

# Bitbucket Pipeline Check

## When to Use

Before merging any change to `bitbucket-pipelines.yml`, or when asked to review/explain an
existing pipeline's behavior.

## Required Instruction Files

- `standards/git-and-bitbucket.md` (in the wiki)
- `docs/bitbucket-and-cloud-agents.md` (context on why this usually runs via a local agent)

## Checklist

- [ ] Every step that should block a merge/deploy actually fails the pipeline on error (no
      `|| true`, no ignored exit codes, no step marked non-blocking that used to be blocking).
- [ ] No secret, token, password, or connection string appears in the YAML — only references to
      Bitbucket repository/workspace "Secured" variables.
- [ ] Step order still makes sense (build → test → package → deploy, not deploy before test).
- [ ] Caching/artifacts configuration (if present) isn't silently broken by the change.
- [ ] The change is explained in the commit/PR description, not just left as a bare diff.

## Workflow

1. Read the full pipeline file, not just the diff — a change to one step can silently affect
   whether an earlier or later step's failure is still fatal.
2. Diff against the previous version specifically looking for: changed exit-code handling,
   removed `fail_fast`/blocking behavior, new inline secrets, changed step order.
3. If you can't run the pipeline locally, do a careful manual trace of what happens on both the
   success and failure path for the changed step.
4. Flag anything that changes *what blocks a deploy* explicitly in the review — don't let it pass
   silently even if the YAML is syntactically fine.

## Pitfalls

- A step that pipes to `| cat` or redirects stderr can look like it still runs the command while
  actually hiding its exit code.
- `allow_failure: true` (or equivalent) on a step that used to be blocking is easy to miss in a
  large diff — search for it explicitly.
- Inline environment variable defaults (`VAR: "some-value"`) are a common place a real secret
  gets committed by accident during local testing — check for anything that looks like a real
  credential, not just a placeholder.

## Resources

- `standards/git-and-bitbucket.md` (in the wiki)
- `docs/bitbucket-and-cloud-agents.md`
