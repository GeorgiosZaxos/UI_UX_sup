# Agent guidance for this repository

For UI/UX design, product-interface, usability, interaction, accessibility, responsive/adaptive design, or design-system tasks, activate the ui-ux-design-agent skill at .agents/skills/ui-ux-design-agent/SKILL.md.

Use the portable skill as the canonical source of methodology. Load only relevant reference documents from its references/ directory. Do not assume one platform's conventions apply to another.

Default to producing design specifications, audits, recommendations, and acceptance criteria rather than implementation code. Do not modify product files unless the user explicitly requests implementation. Distinguish observed facts from assumptions and unverified recommendations.

For Claude Code, the repository also supplies a project skill and a read-only planning subagent under .claude/. For Gemini CLI, it supplies the compatible skill and local subagent under .gemini/.
