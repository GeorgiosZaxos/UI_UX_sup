# ChatGPT Skills installation

The canonical, vendor-neutral skill is stored at `.agents/skills/ui-ux-design-agent/`.

## Build the upload ZIP

From the repository root, run:

```bash
python scripts/validate_distribution.py
python scripts/package_distributions.py --output dist
```

Upload `dist/ui-ux-design-agent-chatgpt-skill.zip`. Its archive root contains:
- `SKILL.md`
- `references/` with all reference Markdown files

The archive does not include Claude or Gemini subagent definitions.

## Upload in ChatGPT

Where the Skills feature is available:
1. Open the Skills area in ChatGPT.
2. Select the option to add or upload a skill from your computer.
3. Select `ui-ux-design-agent-chatgpt-skill.zip`.
4. Review the content and any safety scan result.
5. Install or enable the skill as permitted by the account/workspace.
6. Test it with a UI/UX design or review request.

Product labels, availability, and administrator controls may vary. Follow the current in-product instructions and official help documentation.

## Availability caveat

The Skills feature and upload capability may be limited by account type, workspace policy, rollout, or administrator settings. A regular conversation attachment does not permanently install a skill.

Official documentation:
- https://help.openai.com/en/articles/20001066-skills-in-chatgpt
