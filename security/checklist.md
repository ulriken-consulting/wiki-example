# Security Checklist for AI Coding Agents

Five rules. Read before your first real task with an AI coding agent, and whenever you set one up
in a new repo.

## Five Rules

1. **Use your organization's enterprise/business account for the AI tool, not a personal one.**
   Enterprise accounts carry the data-handling and admin controls your organization has agreed
   to; a personal account does not.
2. **Confirm your conversations and code are not used to train the vendor's models.** This is
   usually an account/org-level setting — verify it's set correctly for your organization's plan
   rather than assuming it's the default.
3. **Never paste or commit secrets** — passwords, API keys, connection strings, tokens,
   certificates — into a chat, a prompt, a committed file, or a config file an agent can read.
   Use environment variables, a secrets manager, or your platform's secured variables (e.g.
   Bitbucket repository/workspace "Secured" variables) instead.
4. **Give the agent least privilege**, not maximum convenience. Prefer a read-only sandbox for
   exploration and review tasks; only grant write/execute (and never grant broad network access)
   for the specific task that needs it. See `.codex/config.toml.example` for sandbox options.
5. **Read the diff before you trust it.** An agent's output is a draft from a tool, not a
   reviewed change. You are responsible for what you commit, merge, or deploy — treat an agent's
   suggestion the way you'd treat a junior contributor's PR: read it, understand it, and be able
   to explain it yourself.

## Six Quality Habits

These aren't security rules, but they're what separates "the agent happened to work" from
"the agent reliably helps":

1. **Work in small steps.** A small, reviewable change is easier to verify than a sprawling one —
   for both you and the agent.
2. **Plan before you edit**, especially for anything touching more than one file. A short bullet
   list the agent (or you) writes down first catches a wrong approach before it's code.
3. **Test — don't just read the code and assume it's right.** Run it. Run the existing test
   suite. Add a test for the thing you just fixed.
4. **Read the diff.** (Worth repeating — see rule 5 above. This is the single highest-leverage
   habit on this list.)
5. **Make the agent explain itself.** If you can't explain why a change works, you're not ready
   to merge it — ask the agent to explain the reasoning, or work it out yourself.
6. **Review like you would a colleague's PR.** The fact that an AI wrote it doesn't lower the bar
   — if anything, it's a reason to look closer the first few times you work with a given tool or
   agent configuration, until you've calibrated how much to trust it.

## Related

- [docs/bitbucket-and-cloud-agents.md](../docs/bitbucket-and-cloud-agents.md) — network/data-flow
  constraints specific to an on-prem source control setup.
- [docs/codex-configuration.md](../docs/codex-configuration.md) — sandbox and approval policy
  details referenced in rule 4.
- [standards/general-interaction.md](../standards/general-interaction.md) — the "never commit
  secrets" rule applied as a standing instruction, not just a human checklist item.
