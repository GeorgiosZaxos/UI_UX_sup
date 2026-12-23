# UI/UX Design Agent

[![Validate and package](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/validate-distributions.yml/badge.svg?branch=main)](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/validate-distributions.yml)
[![CodeQL](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/codeql.yml/badge.svg?branch=main)](https://github.com/GeorgiosZaxos/UI_UX_sup/actions/workflows/codeql.yml)
[![License](https://img.shields.io/badge/license-not_yet_granted-lightgrey)](#license-and-reuse)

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

## Quick installation

### Windows PowerShell

```powershell
# Install/update Claude Code, Gemini CLI (legacy), and the portable user skill.
./installers/install.ps1 -Target all -Scope user

# Install only the portable skill in the current project.
./installers/install.ps1 -Target skills -Scope workspace
```

### macOS / Linux

```bash
./installers/install.sh all user
./installers/install.sh skills workspace
```

The installer uses Git and the relevant host CLI. It does not install those host applications or bypass their authentication and trust prompts. Review [installation details](installers/README.md) before running it.

### ChatGPT

Build the skill ZIP using the packaging instructions below, then upload it through the Skills interface if that capability is available to your account or workspace. This step is not unattended.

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
