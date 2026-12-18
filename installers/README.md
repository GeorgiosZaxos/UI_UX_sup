# Automated installers

The repository now provides native install targets for Claude Code and Gemini CLI, plus a portable Agent Skills installer.

## Windows PowerShell

```powershell
# Install all supported CLI targets and the portable user skill.
./installers/install.ps1 -Target all -Scope user

# Install only Claude Code.
./installers/install.ps1 -Target claude

# Install only Gemini CLI.
./installers/install.ps1 -Target gemini

# Install the portable skill into the current workspace.
./installers/install.ps1 -Target skills -Scope workspace
```

## macOS / Linux

```bash
chmod +x installers/install.sh
./installers/install.sh all user
./installers/install.sh claude
./installers/install.sh gemini
./installers/install.sh skills workspace
```

The scripts require Git and the relevant platform CLI to be installed and authenticated. For private repositories, Git must already have access. The scripts do not bypass platform consent, trust, authentication, or security prompts.

## Platform support

- Claude Code: native plugin manifest, skill, and subagent. Install through Claude's plugin marketplace command.
- Gemini CLI: native extension manifest, extension context, local subagent, and Agent Skill.
- Portable Agent Skills: copies the canonical skill into user or workspace scope.
- ChatGPT: upload-ready skill package. ChatGPT does not currently provide a supported unattended account-install command; see `chatgpt/README.md`.

After installing or updating, verify discovery using the host's own command (for example, Claude plugin list, Gemini `/extensions list` and `/skills list`).
