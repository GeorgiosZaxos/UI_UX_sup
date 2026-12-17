# Distribution packages

This repository provides one canonical Agent Skill and native adapters.

| Target | Package location | Discovery |
|---|---|---|
| Agnostic Agent Skills | .agents/skills/ui-ux-design-agent/ | Copy into the tool's documented skills directory |
| Claude Code | .claude/skills/ui-ux-design-agent/ plus .claude/agents/ui-ux-design-agent.md | Native project skill and subagent |
| Gemini CLI | .agents/skills/ui-ux-design-agent/ plus .gemini/agents/ui-ux-design-agent.md | Workspace skill and local subagent |
| ChatGPT | ZIP of .agents/skills/ui-ux-design-agent/ | Skills → Add → Upload, when enabled for the account/workspace |

See each target's installation guide. Product availability and discovery conventions can change; consult the official documentation linked by the guide before each major release.
