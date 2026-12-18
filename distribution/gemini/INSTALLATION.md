# Gemini CLI installation

This repository includes:
- Portable workspace skill: .agents/skills/ui-ux-design-agent/
- Gemini local subagent: .gemini/agents/ui-ux-design-agent.md

## Workspace-level use

1. Clone the repository.
2. Open Gemini CLI from the repository root.
3. Trust the workspace when prompted; workspace skills are not available in untrusted folders.
4. Run /skills list and confirm ui-ux-design-agent is discovered.
5. Invoke the specialist subagent by mentioning @ui-ux-design-agent at the beginning of a prompt.

The agent definition is Markdown with YAML frontmatter and uses a local agent kind. It requests read_file and grep_search tools for analysis. Exact tool names and supported settings can vary by Gemini CLI version; verify discovery with your installed version.

## User-level skill use

You can also copy the skill directory to %USERPROFILE%/.gemini/skills/ui-ux-design-agent/ (Windows) or ~/.gemini/skills/ui-ux-design-agent/ (macOS/Linux). The subagent file can be copied to the matching user-level agents/ directory if user-wide delegation is desired.

Official documentation:
- https://geminicli.com/docs/cli/skills/
- https://geminicli.com/docs/core/subagents/


## Native extension package

The repository also includes a root-level extension package containing `gemini-extension.json`, `GEMINI.md`, `skills/`, and `agents/`. Install it from a terminal with:

```bash
gemini extensions install https://github.com/GeorgiosZaxos/UI_UX_sup --ref main
```

Review and approve the host's normal consent prompt. This is a legacy compatibility adapter while the upstream Gemini CLI product transitions; no Antigravity or successor-product compatibility is implied. See [the extension reference](https://geminicli.com/docs/extensions/reference/) and [the support matrix](../README.md).
