# ChatGPT installation

ChatGPT supports uploaded Agent Skills and privately installed plugins, but it does not expose a supported public command-line API for silently installing a skill into a user's account. The ChatGPT target is therefore packaged for one-step upload rather than falsely claiming unattended account installation.

## Install the portable skill

1. Download the `ui-ux-design-agent-chatgpt-skill.zip` release asset.
2. In ChatGPT, open **Plugins → Skills → Add → Upload from your computer**.
3. Select the ZIP and wait for the platform scan to finish.
4. Install or enable the skill as permitted by the account/workspace.

## Existing private plugin

The ChatGPT plugin distribution is maintained separately from this repository and is updated through the Plugin Creator workflow. A ZIP upload does not install or update a ChatGPT plugin automatically.
