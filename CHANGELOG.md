# Changelog

## 1.1.1 — 2026-12-18
- Added the MIT License and clarified the licensing of contributions and third-party materials.


- Corrected platform distribution and architecture documentation to match actual package layouts.
- Marked Gemini CLI support as legacy/maintenance-only in light of upstream product transition.
- Removed unattended Gemini extension consent bypass from installers.
- Made portable skill replacement stage-first with rollback to the previous installation.
- Added canonical skill/reference parity checks and version consistency validation.
- Added contributor, security, and conduct guidance plus issue and pull request templates.
- Added Dependabot for GitHub Actions, CodeQL scanning, and expanded Ubuntu/Windows CI validation.
- Added editor configuration, citation metadata, a release checklist, and standard build-artifact ignores.
- Made distribution ZIP metadata deterministic and added reproducibility checks.

## 1.1.0 — 2026-12-18

- Added a native Claude Code plugin with a marketplace catalog and isolated plugin payload.
- Added a native Gemini CLI extension with bundled Agent Skill and native subagent.
- Added idempotent install/update scripts for PowerShell and Bash.
- Added reproducible ZIP packaging for ChatGPT Skills, Claude Code, and Gemini CLI.
- Added automated manifest/payload validation and CI packaging.
- Documented the ChatGPT upload step as user-mediated because unattended account installation is not supported.

## 1.0.0

- Established the canonical portable Agent Skill and platform adapters.
