# Repository architecture

## Source of truth

The canonical portable skill is:

`.agents/skills/ui-ux-design-agent/`

It contains the primary `SKILL.md` and the complete reference library. All platform-specific copies are distribution adapters. Edit the canonical source first, then synchronize platform copies.

## Distribution layout

- **Portable Agent Skills:** `.agents/skills/ui-ux-design-agent/`
- **Claude Code project adapter:** `.claude/skills/` and `.claude/agents/`
- **Claude Code marketplace:** `.claude-plugin/marketplace.json`
- **Claude Code plugin:** `platforms/claude-plugin/.claude-plugin/plugin.json`, `platforms/claude-plugin/skills/`, and `platforms/claude-plugin/agents/`
- **Gemini CLI workspace adapter:** canonical skill discovery through `.agents/skills/` and local subagent in `.gemini/agents/`
- **Gemini CLI extension:** root `gemini-extension.json`, root `GEMINI.md`, `skills/`, and `agents/`
- **ChatGPT:** generated ZIP with `SKILL.md` and `references/` at archive root; upload is performed by the account holder through the product UI.

The Gemini CLI adapter is considered legacy/maintenance-only while the upstream product transitions. See `distribution/README.md`.

## Precedence

1. Applicable law, safety requirements, and mandatory accessibility obligations.
2. Platform/OS conventions and technical constraints.
3. Explicit product requirements and user preferences.
4. Universal UX principles and design-system standards.
5. Agent defaults and aesthetic preferences.

Conflicts must be stated and resolved explicitly. Do not silently discard a higher-priority requirement.

## Scope and trust boundaries

This repository distributes agent instructions and reference documentation. It is not a UI framework, a runtime application, or a guarantee that every host exposes identical tools or capabilities.

The agent defaults to read-only design, specification, and review. It must not claim to have inspected or tested an interface without relevant evidence and tools. Platform adapters must not silently expand tool permissions or bypass host authentication, consent, or workspace-trust controls.

## Release integrity

- Keep the version in `VERSION` aligned with native platform manifests and release tags.
- Validate canonical/adapter content parity before packaging.
- Build archives from repository source; do not hand-edit generated ZIPs.
- Record actual host/OS test coverage separately from static validation.
