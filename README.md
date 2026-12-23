# How We Work

Shared [agent skills](https://agentskills.io/) for Mind over Machine projects.
Each skill in [`skills/`](skills/) contains instructions and any supporting
resources needed for a particular workflow.

## Install

With [GitHub CLI](https://cli.github.com/) 2.90 or later, run this from the
project repository:

```sh
gh skill install mindovermachine-dev/how-we-work mom-unit-tests --agent universal --scope project
```

Replace `mom-unit-tests` with the desired skill name. The universal project
location is `.agents/skills/`. Review the installed files and commit them to
share the skill with the project. Agent support and discovery locations vary;
use `gh skill install --help` for other agents and scopes.

## Update

Installed skills are copies, not live links. From the project repository:

```sh
gh skill update --dry-run
gh skill update mom-unit-tests
```

Review and commit updates. Pinned skills are skipped unless unpinned; see
`gh skill update --help`.

## Include in project instructions

Agents can select installed skills when relevant. To make a skill part of a
project's instructions, add an explicit reference to the root `AGENTS.md`:

```markdown
Before writing or changing tests, read and follow
`.agents/skills/mom-unit-tests/SKILL.md`.
```

Copilot CLI and Claude Code also support an unconditional `@` file import:

```text
@.agents/skills/mom-unit-tests/SKILL.md
```

The import includes the file as instructions; it does not invoke the skill.
Instruction discovery and import support vary by agent, so verify them in each
client.
