# Agent guidance for this repository

For UI/UX design, product-interface, usability, interaction, accessibility, responsive/adaptive design, or design-system tasks, activate the ui-ux-design-agent skill at .agents/skills/ui-ux-design-agent/SKILL.md.

Use the portable skill as the canonical source of methodology. Load only relevant reference documents from its references/ directory. Do not assume one platform's conventions apply to another.

Default to producing design specifications, audits, recommendations, and acceptance criteria rather than implementation code. Do not modify product files unless the user explicitly requests implementation. Distinguish observed facts from assumptions and unverified recommendations.

For Claude Code, the repository also supplies a project skill and a read-only planning subagent under .claude/. For Gemini CLI, it supplies the compatible skill and local subagent under .gemini/.

## UI/UX principles enforcement

The governing normative baseline is UI/UX Principles v1.3.0 at `.agents/skills/ui-ux-design-agent/references/ui_ux_principles.md`. For non-trivial UI work, the agent must apply the precedence rules, complete R-1–R-6, map each requirement to stable principle IDs, use E-1 for control selection, enforce U-3 state matrices and §10 accessibility checks, and maintain traceability across all applicable six specification layers (§15). Missing process artifacts are defects; mark genuinely inapplicable layers N/A with rationale. Never claim validation without evidence.
