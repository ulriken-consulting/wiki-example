# Exercises

1. **Check your ChatGPT Enterprise agreement and data residency.** Confirm with the agreement owner what applies to Codex in your workspace and setup. Where are prompts, responses, and included context stored and processed? Check retention, logging, and use for model training. Record what is confirmed and what remains open.
2. **Clone `wiki-example` into your organization's Bitbucket.** Adapt the wiki, `AGENTS.md` template, skills, and example configuration to your stack, workflows, and policies.
    - If ready, you can use AI to analyze some of your repos wrt to this wiki-example setup and find gaps or adaptions.
3. **Decide what your team must change before using Codex.**
    - Map sensitive information the agent can read: working files, Git history, local configuration, logs, test data, and results from connected tools.
    - For each category, decide whether the agreement permits sending it to or from the cloud in prompts, context, and responses, and whether the remaining risk is acceptable. Block use with unapproved data.
    - Assign actions for gaps: start a sanitized repo from a clean snapshot without the old history, rotate exposed credentials, anonymize or replace dev/test data, apply deletion locks where appropriate, or tighten production access.
4. **Create an MCP allowlist.** Specify approved servers and individual tools, permitted data and operations, and an owner. If no approved tool meets the need, build a narrowly scoped internal MCP tool. Start with read-only access.
5. **Create an URL allowlist for Codex.** List the required outbound destinations and why each is needed. Decide where to enforce the list for your setup. Check that approved destinations work and an unlisted test destination is blocked.

## Optional exercises

- **Run a small pilot.** Give Codex one low-risk task with acceptance criteria. Run tests, review the diff, and update `AGENTS.md` based on one thing the agent missed.
- **Test the permission boundaries.** Verify that use of MCP-tools not in an allow-list are blocked, and that attempt to reach URLs now on the whitelist are blocked.
