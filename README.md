# UI/UX Design Agent

[![Validate and package](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/validate-distributions.yml/badge.svg?branch=main)](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/validate-distributions.yml)
[![CodeQL](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/codeql.yml/badge.svg?branch=main)](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/codeql.yml)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

A platform-, framework-, vendor-, and model-agnostic UI/UX design specialist for product discovery, interface design, UX audits, redesigns, accessibility, design systems, and developer handoffs.

**Current project version:** 1.2.0  
**Guidelines baseline:** UI/UX Principles 1.3.0 (mandatory; R-1–R-6 process gates and six-layer specification model)  
**Default mode:** design, specification, and review—not application implementation.

## What it does

- Converts product goals and requirements into user journeys, information architecture, screen specifications, and interaction contracts.
- Reviews existing interfaces and prioritises usability, accessibility, consistency, and platform-convention issues.
- Specifies responsive and adaptive behaviour across web, desktop, mobile, tablet, foldable, and hybrid environments.
- Defines design tokens, component rules, states, validation behaviour, edge cases, and testable acceptance criteria.
- Separates verified observations, source-backed facts, assumptions, recommendations, and unresolved decisions.

The agent must not claim to have tested an interface unless it actually used an available browser, device, or test environment.

## Supported distributions

| Host | Distribution | Status |
|---|---|---|
| Portable Agent Skills hosts | Canonical skill under `.agents/skills/ui-ux-design-agent/` | Primary, host-agnostic |
| Claude Code — project | `.claude/skills/` and `.claude/agents/` | Supported project adapter |
| Claude Code — marketplace | Native plugin under `platforms/claude-plugin/` | Supported; verify against current CLI |
| Gemini CLI — workspace | `.agents/skills/` and `.gemini/agents/` | Legacy/maintenance only |
| Gemini CLI — extension | Root manifest, `GEMINI.md`, `skills/`, and `agents/` | Legacy/maintenance only |
| ChatGPT | Upload-ready skill ZIP | User-mediated upload; availability depends on account/workspace |

## Installation and updates

The installer scripts are stored in this repository. **Clone the repository before running them.** The scripts install the agent into an existing host; they do not install Git, Claude Code, or Gemini CLI.

### Prerequisites

- **Git:** required to clone the repository. Install it from [git-scm.com](https://git-scm.com/downloads), then verify with `git --version`.
- **Claude Code:** required for the native plugin. Follow [Claude Code's official setup guide](https://code.claude.com/docs/en/setup). On Windows PowerShell, its native installer is `irm https://claude.ai/install.ps1 | iex`; on macOS/Linux, use `curl -fsSL https://claude.ai/install.sh | bash`. Open a new terminal, run `claude --version`, then run `claude` and complete the sign-in/authentication flow before installing the plugin.
- **Gemini CLI:** optional and required only for the legacy Gemini extension.
- Use a terminal opened in a directory where you have permission to create files.

Check the commands before proceeding:

```text
git --version
claude --version
```

Run only the checks for the host you intend to install. The installer will report a missing required command.

### First-time setup — Windows PowerShell

Clone the repository and enter its directory:

```powershell
git clone https://github.com/GeorgiosZaxos/UI_UX_sup.git
Set-Location UI_UX_sup
```

Install the native Claude Code plugin for your user account:

```powershell
.\installers\install.ps1 -Target claude -Scope user
```

For installation into a project for all collaborators, run these commands from the **target project's root**. The first command registers the marketplace in project settings; the installer then installs/enables the plugin at Claude's project scope:

```powershell
claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project
& "C:\path\to\UI_UX_sup\installers\install.ps1" -Target claude -Scope workspace -Workspace (Get-Location).Path
```

The `workspace` scope maps to Claude Code's `project` scope. Commit the resulting `.claude/settings.json` if you intend to share the plugin configuration. Each collaborator must install the plugin files on their own machine once per clone:

```powershell
claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project
```

Run the commands while the current directory is the target project, not the installer repository. See [Claude Code's plugin scope documentation](https://code.claude.com/docs/en/plugins/install#choose-an-install-scope).

### First-time setup — macOS / Linux

```bash
git clone https://github.com/GeorgiosZaxos/UI_UX_sup.git
cd UI_UX_sup
bash installers/install.sh claude user
```

For project scope, run the following from the target project's root. The marketplace declaration and plugin enablement are stored in the project's `.claude/settings.json`:

```bash
claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project
bash /path/to/UI_UX_sup/installers/install.sh claude workspace
```

Commit `.claude/settings.json` to share the configuration. Each collaborator must install the plugin files locally once per clone:

```bash
claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project
```

### Optional: portable Agent Skill

Use this target only for tools that discover portable Agent Skills from the `.agents/skills/` directory. It is not required when using the native Claude Code plugin.

Windows PowerShell:

```powershell
# User-wide installation.
.\installers\install.ps1 -Target skills -Scope user

# Current workspace installation (run from the target workspace root).
.\installers\install.ps1 -Target skills -Scope workspace
```

macOS / Linux:

```bash
# User-wide installation.
bash installers/install.sh skills user

# Current workspace installation (run from the target workspace root).
bash /path/to/UI_UX_sup/installers/install.sh skills workspace
```

### Updating an existing installation

First update the local installer repository. Open a terminal in the cloned `UI_UX_sup` directory:

```bash
git pull --ff-only
```

Then run the installer again for the target and scope used during the original installation.

Windows PowerShell, Claude Code user scope:

```powershell
.\installers\install.ps1 -Target claude -Scope user
```

macOS / Linux, Claude Code user scope:

```bash
bash installers/install.sh claude user
```

For a project-scoped Claude plugin, register the marketplace with `claude plugin marketplace add https://github.com/GeorgiosZaxos/UI_UX_sup.git --scope project` (if not already registered in project scope), then run the installer with `workspace` scope from the target project root. Commit `.claude/settings.json`. Every collaborator runs `claude plugin install ui-ux-design-agent@ui-ux-design-agent-marketplace --scope project` once per clone to download the plugin locally. For a portable skill, use `-Target skills` (PowerShell) or `skills` (Bash) with the original scope.

The installer refreshes the Claude marketplace and updates or installs the plugin. For portable skills, it retrieves the current repository version and replaces the installed skill using a staged update with rollback protection. Gemini extension updates are available through the explicit `gemini` target only.

### Gemini CLI (legacy adapter only)

The Gemini extension is optional and is maintained as a legacy compatibility adapter. It is not included in the recommended Claude setup.

Windows PowerShell:

```powershell
.\installers\install.ps1 -Target gemini
```

macOS / Linux:

```bash
bash installers/install.sh gemini
```

The Gemini extension install/update is global to that CLI installation; the installer's `Scope` argument does not make it workspace-scoped. Review and approve Gemini's normal extension consent prompt.

### Verify and activate

For Claude Code:

```text
claude plugin list
```

Then start a new Claude Code session or run `/reload-plugins` in an existing session. Open `/plugin` and check the Installed tab. Use slash-command autocomplete to locate the skill provided by the plugin.

For a portable skill, verify that the installed directory contains both `SKILL.md` and `references/`. On Windows, for example:

```powershell
Test-Path "$HOME\.agents\skills\ui-ux-design-agent\SKILL.md"
Test-Path "$HOME\.agents\skills\ui-ux-design-agent\references\ui_ux_principles.md"
```

On macOS / Linux:

```bash
test -f "$HOME/.agents/skills/ui-ux-design-agent/SKILL.md"
test -f "$HOME/.agents/skills/ui-ux-design-agent/references/ui_ux_principles.md"
```

If the host does not discover the skill immediately, start a new session or use the host's documented skill-refresh mechanism.

### Install all available adapters

The `all` target installs/updates Claude Code, the legacy Gemini extension, and the portable skill. It requires the relevant CLI applications and Git to be installed already. Use it only when you intentionally need all three:

```powershell
.\installers\install.ps1 -Target all -Scope user
```

```bash
bash installers/install.sh all user
```

The installer does not install host applications, sign in to accounts, bypass trust prompts, or install a skill into a ChatGPT account. For ChatGPT, build and upload the ZIP using the instructions in [ChatGPT installation](distribution/chatgpt/INSTALLATION.md). Review [installer details](installers/README.md) before running installer scripts.

## Build and validate locally

Requires Python 3.10+ and Git. The repository has no runtime application dependencies.

```bash
python scripts/validate_distribution.py
python scripts/package_distributions.py --output dist
```

The CI workflow validates manifests and package contents, checks the Bash installer syntax, and uploads the generated ZIP packages as workflow artifacts. A successful CI run is not proof that installation was exercised against every host CLI or operating system.

## Repository map

| Path | Purpose |
|---|---|
| `.agents/skills/ui-ux-design-agent/` | Canonical portable skill and nine reference documents |
| `.claude/skills/`, `.claude/agents/` | Claude Code project-level skill and subagent |
| `platforms/claude-plugin/` | Self-contained Claude Code marketplace plugin |
| `.claude-plugin/marketplace.json` | Claude Code marketplace catalog |
| `.gemini/agents/` | Gemini CLI workspace-level local subagent |
| `gemini-extension.json`, `GEMINI.md`, `skills/`, `agents/` | Gemini CLI extension payload |
| `core/` | Architecture and integration contracts |
| `distribution/`, `installers/` | Distribution guidance and install/update scripts |
| `scripts/` | Validation and reproducible package generation |

See [architecture](core/ARCHITECTURE.md), [distribution guidance](distribution/README.md), [installer guide](installers/README.md), [release process](RELEASING.md), and [changelog](CHANGELOG.md).

## Design principles and operating boundaries

The canonical skill and its references define the source of truth. UI/UX Principles v1.3.0 is the mandatory normative baseline: non-trivial work must pass R-1–R-6, apply E-1 and U-3, and maintain six-layer specification traceability. Platform packages are adapters and must remain aligned with that source. The agent defaults to design specifications, audits, recommendations, acceptance criteria, and developer handoffs. It does not generate application implementation code unless explicitly requested.

It must preserve user-provided source terminology, identify uncertainty, avoid unsupported accessibility-conformance claims, and respect applicable law, safety, platform conventions, and user requirements.

## Contributing and security

- Read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes.
- Follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- Report security issues using the process in [SECURITY.md](SECURITY.md); do not publish exploit details in a public issue.

## License

This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for the full text. You may use, copy, modify, merge, publish, distribute, sublicense, and sell copies of the project, subject to the license conditions.

Third-party names, trademarks, platform documentation, and externally sourced materials remain subject to their respective owners' terms. The MIT license applies to this repository's original project materials to the extent the copyright holder has rights to license them.

## Maintainer notes

This is an agent-instructions and documentation project, not a standalone UI framework or executable application. Host capabilities, agent discovery rules, and CLI commands can change independently; verify platform-specific instructions against the official documentation before each release.
