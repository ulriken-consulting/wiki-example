# Git & Bitbucket Guidelines

_Applies to: all Git operations and `bitbucket-pipelines.yml`._

This wiki assumes **Bitbucket on-prem** for source control and pipelines. See
[docs/bitbucket-and-cloud-agents.md](../docs/bitbucket-and-cloud-agents.md) for why this
matters for *which AI agent setup you can use at all* — this file only covers day-to-day Git
conventions.

## Commits

- Write commit messages that explain *why*, not just *what* — the diff already shows what changed.
- Reference the relevant ticket/issue key from your tracker if your team uses one (adjust this
  rule to match your actual tracker and ID format; this template doesn't assume one).
- Keep commits focused: one logical change per commit. Don't mix a refactor with a behavior
  change in the same commit if you can avoid it.

## Branching

- Use short-lived feature branches off the trunk branch (commonly `main` or `master` — check the
  repo's actual default branch name; don't assume).
- Rebase or merge from trunk regularly to avoid large, conflict-prone merges at the end.
- Delete branches after merge.

## Pull Requests

- Keep PRs small enough to review in one sitting. If a PR is "too big to review," split it.
- Self-review the diff before requesting review — many issues are obvious once you look at the
  diff as a reviewer would, before anyone else sees it.
- Describe *why* in the PR description; link the ticket for *what was asked for*.

## Bitbucket Pipelines

- Treat `bitbucket-pipelines.yml` as code: review changes to it with the same scrutiny as
  application code — a pipeline change can silently stop running tests or deploy the wrong thing.
- Keep pipeline secrets in Bitbucket's repository/workspace variables (marked "Secured"), never
  committed in the YAML or in application config files.
- Fail the pipeline on lint/test failure — don't let a pipeline step be "informational only"
  for something that should block a merge.

## Common Pitfalls

- ❌ Force-pushing a shared branch that others have already pulled.
- ❌ A pipeline step that always exits 0 regardless of the underlying command's result.
- ❌ Secrets or connection strings committed to `bitbucket-pipelines.yml` or any tracked file.
- ❌ Assuming a cloud AI coding agent (such as Codex Cloud) can open a PR directly against
    Bitbucket on-prem — it can't. See
    [docs/bitbucket-and-cloud-agents.md](../docs/bitbucket-and-cloud-agents.md).
