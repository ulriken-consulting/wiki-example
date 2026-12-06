# Subagents

Codex reads only the `.toml` files in this folder; this README is for humans.

| Agent | Role |
|---|---|
| `tech-lead` | Delegates scoped tasks and runs the development, review, and verification loop |
| `react-developer` | React/TypeScript frontend |
| `kotlin-developer` | Kotlin services |
| `java-developer` | Java services |
| `oracle-developer` | Oracle SQL/PL-SQL and schema changes |
| `bitbucket-pipeline-engineer` | `bitbucket-pipelines.yml` changes and reviews |
| `code-reviewer` | Read-only review of a diff |
| `test-runner` | Runs build/tests and reports results |

Each agent names the `standards/*.md` files it must read first. Add a new agent by creating a
`.toml` with `name`, `description` and `developer_instructions`, then list it here.

See `docs/agent-orchestration.md` in the wiki for setup, model routing, and a sample task queue.
