# Installers

The repository provides install/update scripts for Claude Code, a legacy Gemini CLI extension, and the portable Agent Skill. These scripts require Git and the relevant host CLI to be installed already.

## Windows PowerShell

```powershell
# Install/update all targets (Gemini CLI target is legacy).
./installers/install.ps1 -Target all -Scope user

# Claude Code only.
./installers/install.ps1 -Target claude -Scope user

# Legacy Gemini CLI extension only.
./installers/install.ps1 -Target gemini

# Portable skill in the current workspace.
./installers/install.ps1 -Target skills -Scope workspace
```

## macOS / Linux

```bash
./installers/install.sh all user
./installers/install.sh claude
./installers/install.sh gemini
./installers/install.sh skills workspace
```

Set `UI_UX_AGENT_REF` and `UI_UX_AGENT_REPOSITORY` to select a branch/tag or another repository in the Bash installer. PowerShell exposes `-Ref` and `-Repository`.

## Scope semantics

- **Claude Code:** user scope maps to `--scope user`; workspace scope maps to `--scope project`.
- **Gemini CLI:** the current extension install command is global to the CLI installation. The script's `Scope` parameter does not make Gemini extension installation workspace-scoped.
- **Portable Agent Skill:** user scope installs under `~/.agents/skills/`; workspace scope installs under the current workspace's `.agents/skills/`.

## Security and consent

The scripts do not install Claude Code, Gemini CLI, or Git. They do not request credentials, suppress host trust prompts, or grant additional model tools. Review the source before execution. Gemini CLI extension installation must retain its normal consent prompt; do not use the CLI's `--consent` option in unattended setup.

## Verification

After installation, verify with the host's own commands, where supported:

- Claude Code: `claude plugin list`
- Gemini CLI (legacy): `gemini extensions list`
- Portable skill: inspect the installed `SKILL.md` and references directory.

Restart active CLI sessions if required. The repository CI validates packaging and static structure; it does not prove that the installer works with every host CLI release or operating system.

## ChatGPT

The package builder creates an upload-ready skill archive. Upload it through the Skills interface when the feature is available to the account/workspace. This is a user-mediated action; the repository installer cannot install a skill into a ChatGPT account.
