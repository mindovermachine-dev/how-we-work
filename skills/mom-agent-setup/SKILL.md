---
name: mom-agent-setup
description: >-
  Set up or migrate project agent instructions to AGENTS.md, link CLAUDE.md,
  and include installed shared skills. Use when asked to configure, consolidate,
  or migrate agent instructions for a Mind over Machine project.
metadata:
  mom-kind: setup
---

# Agent setup

Use this workflow when explicitly asked to set up or migrate a project's agent
instructions. Including this file in project instructions does not itself
request a migration on every task.

## Inspect

- Inspect the repository's existing agent instructions, installed project
  skills, symlinks, and uncommitted changes before making changes.
- Identify repository-wide guidance, scoped guidance, and instructions that
  are duplicated or conflict. Preserve project-specific conventions.
- Do not overwrite or discard existing instructions or uncommitted work. Ask
  for guidance if conflicts or existing changes cannot be safely reconciled.

## Consolidate instructions

- Prefer a root `AGENTS.md` as the shared, agent-neutral entry point over
  vendor-specific instruction files. Create it if needed and consolidate
  equivalent repository-wide instructions without changing their meaning.
- Preserve the scope of conditional, path-specific, and nested instructions.
  Move them to nested `AGENTS.md` files only when their original scope can be
  represented accurately. Otherwise keep the existing scoped file, explain why,
  and do not promote its rules to the whole repository.
- Remove redundant vendor-specific instructions only after their applicable
  content has been preserved. Do not remove instructions or settings that remain
  necessary for the project's supported agents.

## Link Claude instructions

- Make the root `CLAUDE.md` a relative symbolic link to `AGENTS.md`, not a
  duplicate file:

  ```sh
  ln -s AGENTS.md CLAUDE.md
  ```

- If `CLAUDE.md` already exists, first preserve any distinct instructions and
  resolve conflicts. Replace it only when doing so will not lose content or
  user changes. Leave an existing correct link unchanged.
- If symbolic links are unavailable or cannot be checked out reliably, report
  the limitation and ask before choosing an alternative. Do not silently use
  a hard link or duplicate the file.

## Include shared skills

- Prefer organization-wide skills from `mindovermachine-dev/how-we-work` for
  shared workflows. Project-scope universal skills live in `.agents/skills/`;
  installed copies are updated with `gh skill update`, not automatically.
- Read each installed project skill's `metadata.mom-kind` and apply these
  defaults, unless the project has chosen otherwise:
  - `rule`: keep a shared project copy and include it in `AGENTS.md`.
  - `workflow`: keep a shared project copy, but load it only when relevant.
  - `setup`: install when needed; normally do not commit or include it.
- If the classification is missing or unknown, ask the skill's maintainers or
  the user rather than guessing. Do not remove existing skills, instructions,
  or intentional exceptions without agreement.
- Include each project rule in the root `AGENTS.md` using its actual
  repository-relative path, once per rule. For example:

  ```text
  @.agents/skills/mom-unit-tests/SKILL.md
  ```

- Do not invent paths or install skills without a request. Review installed
  skills and preserve their contents and source metadata.
- An `@` include loads the file as instructions in clients that support it;
  it does not invoke the skill. Support differs by agent and client. For
  supported clients that do not expand `@`, also give an explicit instruction
  to read and follow the relevant file. Do not claim universal support.

## Verify

- Confirm migrated instructions retain their meaning and original scope; check
  that every included skill path exists and references are not duplicated.
- Confirm `CLAUDE.md` is a relative symlink to `AGENTS.md`, not a regular file
  or hard link. Report any platform or Git checkout limitations.
- Check the diff for unintended changes and report what was migrated, retained,
  or could not be verified. Do not stage or commit changes unless requested.
