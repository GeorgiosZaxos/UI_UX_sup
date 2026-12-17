# ChatGPT Skills installation

The canonical skill is .agents/skills/ui-ux-design-agent/.

## Create the upload archive

Create a ZIP containing the contents of that skill directory, not an enclosing parent directory. The archive root must contain:
- SKILL.md
- references/ with all reference Markdown files

This repository's release assets may provide a prebuilt upload ZIP.

## Upload in ChatGPT

Where the Skills feature is available:
1. Open ChatGPT's Plugins area and select the Skills tab.
2. Select Add → Upload from your computer.
3. Upload the ZIP.
4. Review the content and any safety scan result.
5. Install the skill and test it with a UI/UX design or review request.

## Availability caveat

ChatGPT Skills availability, uploading, and sharing depend on product eligibility, workspace settings, and administrator permissions. OpenAI's current help documentation lists eligible Business, Enterprise, Healthcare, and Edu users, with availability subject to workspace settings. Do not assume the Skills upload option exists on every individual plan. If it is unavailable, use the skill as a reference document in a supported workspace or another Agent Skills-compatible tool; do not claim that a normal chat attachment permanently installs a skill.

Official documentation:
- https://help.openai.com/en/articles/20001066-skills-in-chatgpt
