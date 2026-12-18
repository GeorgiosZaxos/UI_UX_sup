# Distribution and platform support

This repository maintains one canonical Agent Skill and platform-specific adapters. The canonical skill is the source of truth; generated or copied platform payloads must not become independent design systems.

## Support matrix

| Host | Payload | Install route | Support status |
|---|---|---|---|
| Portable Agent Skills hosts | `.agents/skills/ui-ux-design-agent/` | Copy into the host's documented skill directory | Primary |
| Claude Code project | `.claude/skills/` and `.claude/agents/` | Copy repository's `.claude/` directory into a project | Supported |
| Claude Code marketplace | `.claude-plugin/marketplace.json` and `platforms/claude-plugin/` | Claude Code marketplace/plugin CLI | Supported; verify current CLI |
| Gemini CLI workspace | `.agents/skills/` and `.gemini/agents/` | Open the repository as a trusted workspace | Legacy/maintenance only |
| Gemini CLI extension | Root `gemini-extension.json`, `GEMINI.md`, `skills/`, and `agents/` | `gemini extensions install` | Legacy/maintenance only |
| ChatGPT | ZIP with `SKILL.md` and `references/` at archive root | Upload through the Skills UI where enabled | User-mediated |

## Gemini CLI lifecycle notice

The Gemini CLI documentation currently describes extension installation, skills, and subagents, but the Gemini CLI product's current landing page announces a transition to Antigravity. Treat this adapter as a compatibility distribution, not a guarantee of future Gemini CLI availability. Do not promise support for successor products until a separate adapter has been implemented and tested.

References:
- [Gemini CLI extension reference](https://geminicli.com/docs/extensions/reference/)
- [Gemini CLI extension release guidance](https://geminicli.com/docs/extensions/releasing/)
- [Gemini CLI current product notice](https://geminicli.com/)

## Package contents

- **Portable skill:** `SKILL.md` and all nine files in `references/`.
- **Claude Code project:** `.claude/` contains the project skill and read-only subagent.
- **Claude Code marketplace:** catalog plus the self-contained plugin directory, plugin manifest, skill, references, and read-only subagent.
- **Gemini CLI workspace:** `.gemini/agents/` contains the workspace-local subagent; the portable skill is under `.agents/skills/`.
- **Gemini CLI extension:** extension manifest, context file, skill, references, and extension-local subagent.
- **ChatGPT:** the canonical skill files packaged at archive root; no Claude or Gemini subagent definitions are included.

Build all archives with:

```bash
python scripts/validate_distribution.py
python scripts/package_distributions.py --output dist
```

## Source-of-truth rules

1. Edit `.agents/skills/ui-ux-design-agent/` first.
2. Update the Claude and Gemini copies from the canonical skill and references.
3. Update platform-specific manifests and adapter instructions only where required.
4. Run the validator and package builder.
5. Review the generated archives and test installation on each supported host before release.

Do not claim an adapter is tested merely because its manifest parses or its ZIP builds. Record host CLI version, operating system, install scope, verification steps, and outcome in release notes.
