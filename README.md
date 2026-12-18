# UI/UX Design Agent

A platform-, framework-, vendor-, and model-agnostic UI/UX design specialist.

**Release:** 1.1.0  
**Guidelines baseline:** UI/UX Principles 2.1 / Cross-Platform Guideline Pack 1.0

## What is included

- A portable Agent Skill with complete references.
- Universal operating specification and integration contract.
- Platform guidelines for web, desktop, smartphones, and tablets/foldables.
- Shared design-system and accessibility standards.
- Native Claude Code and Gemini CLI subagent adapters.
- ChatGPT Skills upload instructions and portable Agent Skills installation guidance.

## Quick start

- **Claude Code:** invoke `/ui-ux-design-agent` or delegate to `ui-ux-design-agent`.
- **Gemini CLI:** confirm discovery with `/skills list`, then delegate with `@ui-ux-design-agent`.
- **ChatGPT:** upload a ZIP of the canonical skill directory where the Skills feature is enabled for your account/workspace.
- **Other compatible tools:** install `.agents/skills/ui-ux-design-agent/` in the host's documented skill directory.

See [distribution/README.md](distribution/README.md) for target guidance and [installers/README.md](installers/README.md) for automated installation. Run `python scripts/validate_distribution.py` to validate manifests and package contents.

## Repository map

| Path | Purpose |
|---|---|
| `.agents/skills/ui-ux-design-agent/` | Canonical portable skill and nine reference documents |
| `platforms/claude-plugin/` | Self-contained native Claude Code plugin, skill and subagent |
| `.claude-plugin/marketplace.json` | Claude Code marketplace catalog |
| `gemini-extension.json`, `skills/`, `agents/` | Native Gemini CLI extension, bundled skill and subagent |
| `core/` | Architecture and distribution conformance rules |
| `distribution/`, `installers/` | Platform guides and automated install/update scripts |

## Operating boundaries

The agent specialises in product UX, interaction design, information architecture, visual-system guidance, accessibility, responsive/adaptive behaviour, and design QA. It produces design specifications, audits, recommendations, acceptance criteria, and developer handoffs.

It does not generate application implementation code by default. It must not claim to have tested an interface unless it actually used an available browser, device, or testing environment. It must distinguish verified observations from assumptions and recommendations.

## Source of truth

The canonical skill and reference documents are stored under `.agents/skills/ui-ux-design-agent/`. Claude's native skill entry point is an adapter. Keep all platform adapters aligned with the portable skill.

See [core/ARCHITECTURE.md](core/ARCHITECTURE.md), [CHANGELOG.md](CHANGELOG.md), [VERSION](VERSION), and the platform installation guides under `distribution/`.

**No executable application runtime is required.** The repository contains agent instructions and reference documentation, plus small installation and validation scripts for native platform distribution.
