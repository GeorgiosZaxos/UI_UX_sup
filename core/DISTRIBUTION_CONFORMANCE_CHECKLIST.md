# Distribution conformance checklist

Use this checklist for every release.

## Canonical skill
- [ ] SKILL.md begins with valid YAML frontmatter.
- [ ] Skill name matches its directory name.
- [ ] Description clearly states activation tasks and expertise.
- [ ] All referenced documents exist in references/.
- [ ] Skill instructions fit within the host's supported limits.
- [ ] No vendor-specific behaviour is presented as universal.

## Claude Code
- [ ] Project skill exists under .claude/skills/ui-ux-design-agent/.
- [ ] Claude mirror matches the canonical skill and references.
- [ ] Subagent frontmatter parses and the preloaded skill name matches.
- [ ] Read-only tool and plan-mode restrictions are retained.

## Gemini CLI
- [ ] Canonical skill exists under .agents/skills/ui-ux-design-agent/.
- [ ] Gemini agent frontmatter parses.
- [ ] Agent name matches the referenced skill.
- [ ] Only valid Gemini tool names are included in tool restrictions.

## ChatGPT
- [ ] ZIP has SKILL.md at archive root.
- [ ] references/ is present and all skill links resolve.
- [ ] Installation guide explains eligibility and workspace controls.
- [ ] No claim is made that every ChatGPT plan can upload/install Skills.

## Content quality
- [ ] Universal master and platform guides cross-reference one another.
- [ ] Accessibility and design-system standards are included.
- [ ] Platform rules do not contradict universal principles without an explanation.
- [ ] No unsupported conformance, testing, or implementation claims are made.
- [ ] Changelog and VERSION are updated.
