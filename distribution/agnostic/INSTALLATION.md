# Portable Agent Skills installation

The canonical package is .agents/skills/ui-ux-design-agent/.

1. Copy the complete ui-ux-design-agent directory to the target tool's documented Agent Skills discovery location.
2. Keep SKILL.md and its references/ directory together.
3. Start a new session or refresh skill discovery if the host requires it.
4. Confirm the skill appears in the host's skill list.
5. Test it with a short UI/UX audit request before relying on it for a full design.

This portable package follows the open Agent Skills directory convention. Host-specific features such as subagents, tool restrictions, automatic delegation, or slash-command syntax are not guaranteed by the portable format; use the relevant native adapter where provided.
