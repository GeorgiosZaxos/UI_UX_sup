# Claude Code installation

This repository includes:
- Project skill: .claude/skills/ui-ux-design-agent/
- Specialist subagent: .claude/agents/ui-ux-design-agent.md

## Project-level use

1. Clone the repository or copy its .claude/ directory and .agents/ directory into your project.
2. Open Claude Code at the repository/project root and trust the folder when prompted.
3. Use /ui-ux-design-agent to invoke the skill.
4. Ask Claude to delegate to ui-ux-design-agent for a separate specialist review.

The subagent preloads the skill, runs in plan mode, and is restricted to Read, Grep, and Glob tools. It is intended for analysis and design handoff, not file modification.

## User-level use

Copy:
- .claude/skills/ui-ux-design-agent/ to ~/.claude/skills/ui-ux-design-agent/
- .claude/agents/ui-ux-design-agent.md to ~/.claude/agents/ui-ux-design-agent.md
- .agents/skills/ui-ux-design-agent/ to ~/.agents/skills/ui-ux-design-agent/ (or provide the canonical references at the paths expected by the skill).

Ensure the subagent's skill is installed at the same scope. The skill name in its skills frontmatter must remain ui-ux-design-agent.

Official documentation:
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/sub-agents
