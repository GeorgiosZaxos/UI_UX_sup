# ChatGPT installation

The portable ChatGPT Skill is generated from the canonical source in `.agents/skills/ui-ux-design-agent/`.

## Build and upload

From the repository root:

```bash
python scripts/validate_distribution.py
python scripts/package_distributions.py --output dist
```

Upload `dist/ui-ux-design-agent-chatgpt-skill.zip` through the ChatGPT Skills interface when that feature is available to the account or workspace. The ZIP must contain `SKILL.md` and `references/` at its root.

## Existing private ChatGPT plugin

The separately created private ChatGPT plugin is not the same artifact as the uploaded Agent Skill. Building or uploading the Skill ZIP does not update that plugin. Maintain and verify the private plugin through its own supported plugin-management workflow.

## Availability

Feature availability and workspace permissions can vary. Follow the current in-product instructions and official help documentation:
- https://help.openai.com/en/articles/20001066-skills-in-chatgpt
