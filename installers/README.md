# Automated installers

The repository provides native install/update paths for Claude Code and Gemini CLI, plus a portable Agent Skills installer. Each CLI target uses its platform's own package manager; Git and platform authentication are required.

## Windows PowerShell

```powershell
# Install or update all supported CLI targets and the portable user skill.
./installers/install.ps1 -Target all -Scope user

# Install or update only Claude Code.
./installers/install.ps1 -Target claude

# Install or update only Gemini CLI.
./installers/install.ps1 -Target gemini

# Install the portable skill into the current workspace.
./installers/install.ps1 -Target skills -Scope workspace

# Install the current development branch instead of main.
./installers/install.ps1 -Target all -Ref automated-platform-installers
```

## macOS / Linux

```bash
chmod +x installers/install.sh
./installers/install.sh all user
./installers/install.sh claude
./installers/install.sh gemini
./installers/install.sh skills workspace
```

Set `UI_UX_AGENT_REF` and `UI_UX_AGENT_REPOSITORY` to select a release branch or repository.

## Platform support

- **Claude Code:** native marketplace catalog at `.claude-plugin/marketplace.json`; plugin source under `platforms/claude-plugin/`; includes its own skill, all nine references, and a read-only specialist subagent.
- **Gemini CLI:** root-level `gemini-extension.json`; bundles the skill under `skills/`, context in `GEMINI.md`, and native subagent under `agents/`. Installation enables automatic updates.
- **Portable Agent Skills:** copies the canonical skill into user or workspace scope.
- **ChatGPT:** the build pipeline creates an upload-ready skill ZIP. ChatGPT currently requires a user to upload it through **Plugins → Skills → Add → Upload from your computer**; there is no supported unattended account-install command. The separately created private ChatGPT plugin remains managed through Plugin Creator.

The scripts do not bypass authentication, workspace trust, security scans, or platform consent prompts. After installation/update, verify using `claude plugin list`, `gemini extensions list`, and `gemini skills list`. Restart active CLI sessions when required.
