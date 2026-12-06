# Alkhazim Development Agent

A reusable software-development skill package for websites and full web applications across different projects and clients.

## Quick start

1. Download or clone this repository.
2. Read `SKILL.md` first, then `core/operating-principles.md` and `core/authorization-rules.md`.
3. Make the skill instructions available to the AI assistant or development environment you use. The exact installation method depends on that platform; this repository does not install or activate itself.
4. Before creating anything reusable, inspect `references/asset-index.md`.
5. For each client or project, create a separate private workspace and project-specific instruction file using `projects/example-project/project-instructions.md` and `templates/project-brief.md`.
6. Follow `templates/change-record.md` for meaningful changes and `checklists/release-verification.md` before declaring a release ready.

## Use it safely

- Start by asking the agent to inspect the existing project before proposing edits.
- Keep client workspaces, credentials, requirements, and approvals separate.
- Do not place secrets or private client data in this public repository.
- Require explicit approval for production releases, spending, destructive changes, and other reserved decisions.
- Verify the actual results; the package does not guarantee that code is correct or production-ready.

## Mandatory operating formula

**Rapid delivery + reusable assets + quality verification.**

Speed must come from clarity, reuse, focused implementation, and automation—not from skipping essential checks.

**Non-negotiable quality gate:** The final pre-delivery gate applies to every client, project, delivery mode, and handover. A fast result that fails an applicable standard is not finished. Fix and retest safe in-scope failures; otherwise report the work as blocked or draft. Never call a failed or unverified result complete or ready.

## Package contents

- `core/`: operating principles, approvals, workflow, delivery, reuse, quality.
- `skills/`: focused engineering playbooks.
- `templates/`: reusable project and engineering documents.
- `examples/`: clearly fictional examples.
- `scripts/`: optional, read-only helper scripts.
- `checklists/`: repeatable verification checklists.
- `starters/`: starter-project guidance and future starter locations.
- `reusable-assets/`: shared component and configuration guidance.
- `projects/`: project-specific instructions, isolated from general rules.

## Important limitation

This package supplies instructions, templates, examples, and helper scripts. It does not independently grant access to a computer, repositories, accounts, deployment systems, or external services. Use only tools and permissions actually available, and obtain required approval before consequential actions.
