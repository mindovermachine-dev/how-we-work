# How We Work

Shared [agent skills](https://agentskills.io/) for Mind over Machine projects.
Each skill in [`skills/`](skills/) contains instructions and any supporting
resources needed for a particular workflow.

We maintain shared guidance once and distribute versioned copies to projects.
This reduces drift and duplication without tying our standards to one agent
vendor. Keep project instructions concise: load recurring guardrails as needed,
and leave occasional workflows out of the always-loaded context.

## Classification

We extend the Agent Skills format with a `mom-kind` value in its standard
`metadata` field:

```yaml
---
name: example-skill
description: What the skill does and when to use it.
metadata:
  mom-kind: rule
---
```

- **`rule`**: Recurring guidance or guardrails, such as testing standards.
  Commit the installed skill and include it in `AGENTS.md`.
- **`workflow`**: A reusable process needed occasionally. Commit the skill, but
  do not include it in `AGENTS.md`; load it when relevant.
- **`setup`**: An initialization or migration process, typically used once.
  Install when needed; normally do not commit or include it in `AGENTS.md`.

These are defaults, not restrictions: a project may choose differently when
reproducibility, auditability, or its workflow warrants it. If a skill has no
classification or an unknown value, ask its maintainers rather than guessing.

Use [`mom-docs`](skills/mom-docs/) for project documentation sites and
[`mom-takt`](skills/mom-takt/) for issue-driven development and delivery.

`mom-kind` is our convention, not a feature enforced by the Agent Skills
specification, GitHub CLI, or agent clients. Older or external skills may lack
this metadata. Keep descriptions clear about when to use a skill, and make
rule content conditional on the relevant work rather than asking agents to
perform a workflow on every request.

## Install

With [GitHub CLI](https://cli.github.com/) 2.90 or later, run this from the
project repository:

```sh
gh skill install mindovermachine-dev/how-we-work mom-unit-tests \
  --agent universal --scope project
```

Replace `mom-unit-tests` with the desired skill name. The universal project
location is `.agents/skills/`. Review the installed files and commit them when
the classification calls for a shared project copy. Agent support and discovery
locations vary; use `gh skill install --help` for other agents and scopes.

## Update

Installed skills are copies, not live links. From the project repository:

```sh
gh skill update --dry-run
gh skill update mom-unit-tests
```

Review and commit updates. Pinned skills are skipped unless unpinned; see
`gh skill update --help`.

## Include in project instructions

Agents can select installed skills when relevant. For a `rule`, add an explicit
reference to the root `AGENTS.md`:

```markdown
Before writing or changing tests, read and follow
`.agents/skills/mom-unit-tests/SKILL.md`.
```

Copilot CLI and Claude Code also support an unconditional `@` file import:

```text
@.agents/skills/mom-unit-tests/SKILL.md
```

The import includes the full file as instructions; it does not invoke the
skill. It can therefore increase context for every session. Instruction
discovery and import support vary by agent, so use an explicit read instruction
as a fallback and verify the behavior in each client.
