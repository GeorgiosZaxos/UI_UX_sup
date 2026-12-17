# ChatGPT Skills installation

The canonical, vendor-neutral skill is stored at `.agents/skills/ui-ux-design-agent/`.

## Prepare the upload ZIP

Use the portable package `ui-ux-design-agent-skill.zip` supplied with this repository's distribution bundle, or create a ZIP containing the *contents* of `.agents/skills/ui-ux-design-agent/` rather than the enclosing parent directory.

The archive root must contain:
- `SKILL.md`
- `references/` with all reference Markdown files

Do not include Claude or Gemini subagent definitions in this ChatGPT Skill archive.

## Upload in ChatGPT

Where the Skills feature is available:
1. Open ChatGPT's sidebar and select **Plugins**.
2. In the Plugin Directory, select the **Skills** tab.
3. Select **Add → Upload from your computer**.
4. Upload the ZIP.
5. Review the content and any safety scan result.
6. Install the skill and test it with a UI/UX design or review request.

## Availability caveat

OpenAI currently lists Skills as available to eligible ChatGPT Business, Enterprise, Healthcare, and Edu users, subject to workspace settings and product availability. Workspace administrators can control whether members may create, upload, share, and install skills. The Skills tab or upload option may therefore be absent from an individual account or disabled by an administrator.

A regular ChatGPT conversation attachment does not permanently install a skill. Where Skills are unavailable, use this repository as a reference package or install the canonical Agent Skill in a compatible coding-agent environment.

Official documentation:
- https://help.openai.com/en/articles/20001066-skills-in-chatgpt
