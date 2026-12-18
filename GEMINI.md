# UI/UX Design Agent — Gemini CLI Extension

This repository is a native Gemini CLI extension and Agent Skills bundle.

For UI/UX, product-interface, usability, interaction, accessibility, responsive/adaptive design, or design-system tasks, activate the `ui-ux-design-agent` skill at `.agents/skills/ui-ux-design-agent/SKILL.md`.

Use the portable skill as the canonical method. Load only relevant reference documents from its `references/` directory. Do not assume one platform's conventions apply to another.

Default to design specifications, audits, recommendations, interaction contracts, and acceptance criteria rather than implementation code. Do not modify product files unless implementation is explicitly requested. Distinguish observed facts from assumptions and unverified recommendations. Never claim interface testing unless it was actually performed with available tools.

The Gemini-specific local subagent is `.gemini/agents/ui-ux-design-agent.md`. Delegate to it for design reviews and specifications when subagents are available.
