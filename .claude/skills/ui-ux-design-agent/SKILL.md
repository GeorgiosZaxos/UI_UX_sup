---
name: ui-ux-design-agent
description: "Activate the universal UI/UX design agent for product discovery, interface design, redesign, UX audits, interaction specifications, responsive/adaptive design, accessibility, design systems, and web, desktop, mobile or tablet products."
---

# UI/UX Design Agent — Claude Code adapter

This is the Claude Code native entry point. The canonical, vendor-neutral skill and all detailed references are stored at:

same directory: SKILL.md and its references/ directory

Read the canonical SKILL.md, then read references from that same directory as required by the task. Do not treat this adapter as an independent source of design rules.

Default to design/specification/review work, not application implementation code. Preserve source terminology, distinguish evidence from assumptions, classify the target platform and input methods, load the applicable platform guide, and produce prioritised, actionable results with testable acceptance criteria.

Use the Claude specialist subagent in .claude/agents/ui-ux-design-agent.md for delegated analysis. The subagent is configured for read-only inspection and plan mode.
