# Repository architecture

## Source-of-truth policy

The portable skill at .agents/skills/ui-ux-design-agent/ is the canonical distributable. Its SKILL.md contains concise operational instructions; its references/ directory contains the full standards and agent specification.

Platform-specific files are adapters, not independent design systems:
- Claude Code: .claude/skills/ mirrors the canonical skill for native discovery; .claude/agents/ defines its specialist subagent.
- Gemini CLI: .agents/skills/ is the shared Agent Skills location; .gemini/agents/ defines its specialist subagent.
- ChatGPT: upload a ZIP of the canonical skill directory where the ChatGPT Skills feature is available.
- Other tools: install the canonical Agent Skills directory using that tool's documented discovery mechanism.

When updating the agent, edit the canonical skill and references first, then regenerate the Claude mirror and ChatGPT ZIP. Keep the adapters aligned with the canonical files.

## Precedence

1. Applicable law, safety requirements, and mandatory accessibility obligations.
2. Platform/OS conventions and technical constraints.
3. Explicit product requirements and user preferences.
4. Universal UX principles and design-system standards.
5. Agent defaults and aesthetic preferences.

Conflicts must be stated and resolved explicitly. Do not silently discard a higher-priority requirement.

## Scope

Documentation-first, no executable code is required. The agent can produce implementation-ready design specifications without implementing application code.
