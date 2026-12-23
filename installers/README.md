# Installers

The repository provides install/update scripts for the native Claude Code plugin, the legacy Gemini CLI extension, and the portable Agent Skill. The scripts install or update these adapters; they do not install the host applications or configure their accounts.

## Prerequisites

- **Git:** required to clone the repository and install/update the portable skill.
- **Claude Code CLI:** required only for the `claude` target. Follow the [official setup guide](https://code.claude.com/docs/en/setup), install it independently, run `claude --version`, then launch `claude` and complete authentication. On Windows PowerShell the native installer is `irm https://claude.ai/install.ps1 | iex`; on macOS/Linux use `curl -fsSL https://claude.ai/install.sh | bash`.
- **Gemini CLI:** required only for the optional, legacy `gemini` target.
- **Python:** not required to run the installer scripts. Python 3.10+ is required only for local validation and package building.

Clone the repository before running the scripts:

```bash
git clone https://github.com/GeorgiosZaxos/UI_UX_sup.git
cd UI_UX_sup
```

## Windows PowerShell

### First install

```powershell
# Install the native Claude Code plugin for your user account.
.\installers\install.ps1 -Target claude -Scope user

# Or install the portable skill for a host that supports .agents/skills.
.\installers\install.ps1 -Target skills -Scope user
```

For project-scoped Claude installation, run these commands from the target project's root. The marketplace is registered in the project's shared settings, and the installer installs the plugin at project scope:

```powershell
claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project
& "C:\path\to\UI_UX_sup\installers\install.ps1" -Target claude -Scope workspace -Workspace (Get-Location).Path
```

Commit the resulting `.claude/settings.json` to share the configuration. Each collaborator must download the plugin locally once per clone:

```powershell
claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project
```

### Update

From the cloned `UI_UX_sup` repository:

```powershell
git pull --ff-only

# Update a user-scoped Claude plugin.
.\installers\install.ps1 -Target claude -Scope user

# Or update the user-scoped portable skill.
.\installers\install.ps1 -Target skills -Scope user
```

For a project-scoped Claude plugin, invoke the installer from the target project directory and use `-Scope workspace`. The workspace scope maps to Claude Code's `project` scope.

## macOS / Linux

### First install

```bash
bash installers/install.sh claude user
# Or, for portable Agent Skills hosts:
bash installers/install.sh skills user
```

For project scope, run these commands from the target project's root:

```bash
claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project
bash /path/to/UI_UX_sup/installers/install.sh claude workspace
```

Commit the resulting `.claude/settings.json`. Each collaborator must install the plugin files locally once per clone:

```bash
claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project
```

### Update

From the cloned `UI_UX_sup` repository:

```bash
git pull --ff-only
bash installers/install.sh claude user
# Or update the portable skill:
bash installers/install.sh skills user
```

## Target and scope semantics

| Target | What it installs/updates | Required command |
|---|---|---|
| `claude` | Native Claude Code marketplace plugin | `claude` |
| `skills` | Portable skill under `.agents/skills/ui-ux-design-agent/` | `git` |
| `gemini` | Legacy Gemini CLI extension | `gemini` |
| `all` | All three adapters, including legacy Gemini | `claude`, `gemini`, and `git` |

- **Claude Code:** `user` maps to `--scope user`; `workspace` maps to `--scope project`. For a shared project install, register the marketplace at project scope with `claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project`, commit `.claude/settings.json`, and have each collaborator run `claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project` once per clone. This is necessary because project settings share the plugin declaration, not the downloaded plugin files.
- **Gemini CLI:** extension installation is global to the CLI installation. The script's `Scope` argument does not make it workspace-scoped.
- **Portable Agent Skill:** `user` installs under `~/.agents/skills/`; `workspace` installs under the current workspace's `.agents/skills/`.
- **all:** runs the Claude, Gemini, and portable installers. It fails when a required CLI is missing. Prefer explicit targets when you do not need every adapter.

## Verification and activation

- **Claude Code:** run `claude plugin list`, then open a new session or run `/reload-plugins`. You can also inspect the Installed tab in `/plugin`.
- **Gemini CLI (legacy):** run `gemini extensions list`.
- **Portable skill:** confirm that `SKILL.md` and the `references/` directory exist under the installation path.

The agent's invocation syntax and skill-discovery behavior are controlled by the host. Use the host's current skill autocomplete/discovery command rather than assuming all hosts expose the same slash command.

## Security and consent

The scripts do not install Claude Code, Gemini CLI, or Git. They do not request credentials, suppress host trust prompts, or grant additional model tools. Review the source before execution. Gemini CLI extension installation must retain its normal consent prompt; do not use the CLI's `--consent` option in unattended setup.

The PowerShell installer supports `-Repository` and `-Ref`. The Bash installer supports the `UI_UX_AGENT_REPOSITORY` and `UI_UX_AGENT_REF` environment variables.

## ChatGPT

The package builder creates an upload-ready skill archive. Upload it through the Skills interface when the feature is available to the account/workspace. This is a user-mediated action; the repository installer cannot install a skill into a ChatGPT account. See [ChatGPT installation instructions](../distribution/chatgpt/INSTALLATION.md).

## Troubleshooting

- **Required command not found:** install the relevant host CLI/Git and ensure its executable is on `PATH`; open a new terminal after changing PATH.
- **Claude marketplace or plugin failure:** run `claude plugin marketplace list` and `claude plugin list`; inspect any reported authentication, repository-access, or scope errors.
- **Skill not visible immediately:** restart the host session or use the host's documented skill reload/discovery mechanism.
- **Wrong project received the plugin/skill:** for `workspace` scope, ensure the installer is invoked while the current directory is the intended project root.

The repository CI validates packaging and static structure. It does not prove that the installer works with every host CLI release or operating system.
