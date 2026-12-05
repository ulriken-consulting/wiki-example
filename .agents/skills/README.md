# Skills

Skills are on-demand workflows: unlike `AGENTS.md` (always loaded) or the files in `standards/`
(read when referenced), a skill only loads when
the agent decides the task matches its `description` — or when explicitly invoked (`/skills` or
`$skill-name` in Codex).

Codex reads skills from `.agents/skills/<skill-name>/SKILL.md`. See
`docs/codex-concepts.md` for the full picture, and `scripts/link-skills.ps1`/`.sh` for linking
this folder into a product repo without copying files.

## Available Skills

| Skill | Use for |
|---|---|
| `react-component-scaffold` | Scaffolding a new React component with the project's conventions (co-located styles/tests) |
| `kotlin-service-scaffold` | Scaffolding a new Kotlin controller/service/repository slice |
| `java-service-scaffold` | Scaffolding a new Java controller/service/repository slice |
| `oracle-schema-change` | Writing a reviewed, versioned Oracle migration end-to-end |
| `bitbucket-pipeline-check` | Reviewing a `bitbucket-pipelines.yml` change before it merges |

## Adding a new skill

1. Create `.agents/skills/<skill-name>/SKILL.md` with required frontmatter `name` and
   `description` — the description is what triggers implicit invocation, so make it specific
   about *when* to use this skill, not just what it does.
2. Add optional `scripts/`, `references/`, or `assets/` subfolders if the skill needs them.
3. Add a row to the table above.
4. Keep the skill's `SKILL.md` focused on one workflow. If it's accumulating unrelated steps,
   split it into two skills.
