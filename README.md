# UI/UX Design Agent

A platform-, framework-, vendor-, and model-agnostic UI/UX design specialist, distributed through the open Agent Skills format with native adapters for Claude Code and Gemini CLI.

**Repository:** GeorgiosZaxos/UI_UX_sup  
**Release:** 1.0.0  
**Guidelines baseline:** UI/UX Principles 2.1 and Cross-Platform Guideline Pack 1.0

## What this repository contains

- A universal agent operating specification.
- A portable Agent Skill at `.agents/skills/ui-ux-design-agent/`.
- Cross-platform reference material for web, desktop, smartphones, tablets, accessibility, and design systems.
- A Claude Code subagent adapter and native skill installation.
- A Gemini CLI subagent adapter using the Agent Skills-compatible workspace skill.
- ChatGPT Skill upload guidance and optional Plugin distribution guidance.
- Installation notes for other Agent Skills-compatible systems.

## Quick start

### Claude Code

This repository includes a project-level skill in `.claude/skills/ui-ux-design-agent/` and a custom subagent in `.claude/agents/ui-ux-design-agent.md`.

Open Claude Code in the repository. Invoke the skill with `/ui-ux-design-agent`, or ask Claude Code to delegate a suitable UI/UX task to the `ui-ux-design-agent` subagent.

### Gemini CLI

The shared skill is available in `.agents/skills/ui-ux-design-agent/`; Gemini CLI recognizes this workspace location. The Gemini-specific subagent is in `.gemini/agents/ui-ux-design-agent.md`.

Open Gemini CLI in the repository, trust the workspace when prompted, check discovery with `/skills list`, and invoke the subagent with `@ui-ux-design-agent`.

### ChatGPT

Upload a ZIP of the contents of `.agents/skills/ui-ux-design-agent/` through **Skills → Add → Upload from your computer** where Skills are available on the account or workspace. The ZIP must contain `SKILL.md` at its root, alongside `references/` and `agents/`.

For distribution to other ChatGPT users through the Plugin Directory, use the instructions in [ChatGPT installation](distribution/chatgpt/INSTALLATION.md). A standalone skill upload and a published plugin are separate distribution paths.

### Other Agent Skills-compatible tools

Use `.agents/skills/ui-ux-design-agent/` as the portable skill directory. Copy it into the target tool's documented skill discovery location. The universal skill does not require a specific model, vendor, framework, or executable runtime.

## Repository map

| Path | Purpose |
|---|---|
| `core/` | Vendor-neutral agent specification and integration contract |
| `.agents/skills/ui-ux-design-agent/` | Canonical portable skill; Gemini, Codex and ChatGPT-compatible package |
| `.claude/skills/ui-ux-design-agent/` | Claude Code native skill copy |
| `.claude/agents/` | Claude Code custom subagent |
| `.gemini/agents/` | Gemini CLI custom subagent |
| `distribution/` | Platform-specific installation and distribution instructions |

## Operating boundaries

The agent specialises in product UX, interaction design, information architecture, visual-system guidance, accessibility, responsive/adaptive behaviour, and design QA. It produces design specifications, audits, recommendations, acceptance criteria, and developer handoffs.

It does not generate application implementation code by default. It must not claim to have tested an interface unless it actually used an available browser, device, or testing environment. It must distinguish verified observations from assumptions and recommendations.

## Source of truth

The canonical skill and reference documents are versioned in this repository. Platform adapters should remain thin: they provide host-specific discovery and invocation, while the universal methodology and design rules remain platform-neutral.

See [CHANGELOG.md](CHANGELOG.md), [VERSION](VERSION), and the platform installation guides under `distribution/`.
