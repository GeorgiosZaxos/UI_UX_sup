# Claude Code installation

This repository includes a self-contained Claude Code skill and a specialist subagent:

- Project skill: `.claude/skills/ui-ux-design-agent/`
- Specialist subagent: `.claude/agents/ui-ux-design-agent.md`

## Project-level use

1. Clone the repository or copy its `.claude/` directory into your project.
2. Open Claude Code at the repository/project root and trust the folder when prompted.
3. Invoke the skill with `/ui-ux-design-agent`.
4. For a separate delegated review, ask Claude Code to use the `ui-ux-design-agent` subagent.

The Claude skill contains its own references directory and does not depend on the portable `.agents/` copy. The subagent preloads the Claude skill, runs in plan mode, and is restricted to Read, Grep, and Glob tools. It is intended for analysis and design handoff, not file modification.

## User-level use

Copy these directories/files into the same user profile:

- `.claude/skills/ui-ux-design-agent/` to `%USERPROFILE%\.claude\skills\ui-ux-design-agent\` (Windows) or `~/.claude/skills/ui-ux-design-agent/` (macOS/Linux).
- `.claude/agents/ui-ux-design-agent.md` to `%USERPROFILE%\.claude\agents\ui-ux-design-agent.md` (Windows) or `~/.claude/agents/ui-ux-design-agent.md` (macOS/Linux).

Start a new Claude Code session or refresh skill discovery if needed.

Official documentation:
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/sub-agents


## Native marketplace plugin

The repository also includes a native Claude Code plugin under `platforms/claude-plugin/` and its marketplace catalog at `.claude-plugin/marketplace.json`. This distribution is separate from the project-local `.claude/` adapter described above. For installation and update commands, use [the installer guide](../../installers/README.md) and check the current [Claude Code plugin documentation](https://code.claude.com/docs/en/plugins).
