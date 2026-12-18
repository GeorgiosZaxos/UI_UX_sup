# UI/UX Design Agent — Gemini CLI extension (legacy adapter)

This extension bundles the portable UI/UX Design Agent skill for Gemini CLI installations that remain available.

For UI/UX, product-interface, usability, interaction, accessibility, responsive/adaptive design, or design-system tasks, activate the `ui-ux-design-agent` skill from `skills/ui-ux-design-agent/SKILL.md`.

Use the portable skill as the canonical method. Load only relevant reference documents from its `references/` directory. Do not assume one platform's conventions apply to another.

Default to design specifications, audits, recommendations, interaction contracts, and acceptance criteria rather than implementation code. Do not modify product files unless implementation is explicitly requested. Distinguish observed facts from assumptions and unverified recommendations. Never claim interface testing unless it was actually performed with available tools.

The local subagent is defined in `agents/ui-ux-design-agent.md`. Delegate to it for design reviews and specifications when the host supports extension subagents.

**Lifecycle notice:** Gemini CLI's upstream product status is changing. This adapter is maintained for compatibility only; no successor-product compatibility is implied.
