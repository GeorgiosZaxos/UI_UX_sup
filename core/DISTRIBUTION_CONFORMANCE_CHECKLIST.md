# Distribution conformance checklist

Use this checklist for every release.

## Canonical skill
- [ ] `.agents/skills/ui-ux-design-agent/SKILL.md` has valid YAML frontmatter.
- [ ] Skill name matches its directory name.
- [ ] Description clearly states activation tasks and expertise.
- [ ] All referenced documents exist in `references/`.
- [ ] Skill instructions fit within each host's supported limits.
- [ ] No vendor-specific behaviour is presented as universal.

## Claude Code
- [ ] Project skill under `.claude/skills/ui-ux-design-agent/` matches canonical skill and references.
- [ ] Project subagent under `.claude/agents/` has valid frontmatter and read-only planning constraints.
- [ ] Marketplace catalog points to `platforms/claude-plugin/`.
- [ ] Native plugin manifest version matches `VERSION`.
- [ ] Plugin skill and references match canonical source.
- [ ] Plugin subagent uses intended read-only tools and permission mode.
- [ ] Test project-local and marketplace installation on supported CLI versions.

## Gemini CLI (legacy compatibility)
- [ ] Workspace skill discovery uses `.agents/skills/`.
- [ ] Workspace subagent exists under `.gemini/agents/`.
- [ ] Extension manifest version matches `VERSION`.
- [ ] Extension package includes `GEMINI.md`, `skills/`, and `agents/`.
- [ ] Extension skill and references match canonical source.
- [ ] Test only against a documented, available Gemini CLI version; do not imply successor-product support.

## ChatGPT
- [ ] ZIP has `SKILL.md` at archive root.
- [ ] `references/` is present and all skill links resolve.
- [ ] Installation guide explains eligibility and workspace controls.
- [ ] No claim is made that every ChatGPT account can upload/install Skills.

## Content and release quality
- [ ] Universal master and platform guides cross-reference one another.
- [ ] Accessibility and design-system standards are included.
- [ ] Platform rules do not contradict universal principles without explanation.
- [ ] No unsupported conformance, testing, or implementation claims are made.
- [ ] CI validates source parity, manifests, package layout, and archive integrity.
- [ ] Changelog and VERSION are updated.
- [ ] License and reuse terms are clear before inviting external reuse.
