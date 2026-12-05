# Standards

Short, stack-specific coding standards. Each file is plain Markdown that an agent reads **on
demand**: Codex has no per-file-type rule mechanism, so these are pulled in by reference.

| File | Covers |
|---|---|
| `general-interaction.md` | Communication style, working habits, default definition of done |
| `react-typescript.md` | React / TypeScript frontend |
| `kotlin.md` | Kotlin backend services |
| `java.md` | Java backend services |
| `oracle-sql.md` | Oracle schema changes, queries, PL/SQL |
| `git-and-bitbucket.md` | Commits, branches, PRs, Bitbucket Pipelines |

## How agents find them

- A product repo's `AGENTS.md` should list the standards that apply (see
  [`../templates/AGENTS.md`](../templates/AGENTS.md)), using a path to this wiki.
- The Codex subagents in `.codex/agents/` name the files they must read before editing.
- Skills in `.agents/skills/` point at the matching file where relevant.

Keep each file under two minutes of reading. If a rule needs a long procedure, make it a skill
instead; if it is only for humans, put it in `docs/`.
