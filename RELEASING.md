# Releasing

This project uses Semantic Versioning. Keep the following version values synchronized:

- `VERSION`
- Claude plugin manifest: `platforms/claude-plugin/.claude-plugin/plugin.json`
- Claude marketplace metadata and plugin entry: `.claude-plugin/marketplace.json`
- Gemini extension manifest: `gemini-extension.json`
- `CITATION.cff`
- README version and changelog heading

## Release checklist
- Confirm the MIT `LICENSE` file is present and included in repository release source archives.

1. Update the canonical skill and all platform adapters.
2. Update `VERSION`, all manifests, `CITATION.cff`, and `CHANGELOG.md`.
3. Run locally:
   ```bash
   python scripts/validate_distribution.py
   python -m compileall -q scripts
   python scripts/package_distributions.py --output dist
   bash -n installers/install.sh
   ```
4. Review ZIP contents. ChatGPT's archive must contain `SKILL.md` and `references/` at its root.
5. Confirm Ubuntu and Windows CI pass, including PowerShell syntax validation and CodeQL.
6. Test actual installation/update on the host versions being claimed as supported. Record OS, host version, scope, commands, and outcome.
7. Merge the reviewed release PR into `main`.
8. Create a tag matching the version, for example `v1.1.1`, and publish release notes from the changelog.
9. Attach the three generated ZIP packages to the GitHub release if the workflow artifacts are not retained as release assets.
10. Verify the public release page, package downloads, installation instructions, and compatibility notices.

## ChatGPT plugin maintenance

The ChatGPT Skill ZIP and the separately created private ChatGPT plugin are distinct products. Publishing a repository release or uploading a Skill ZIP does not update the private plugin. Update that plugin through its own supported management workflow and verify its release independently.

## Release claims

A successful CI run verifies static structure, package layout, archive integrity, and the checks listed in the workflow. It does not prove that the Claude Code plugin, Gemini CLI extension, ChatGPT Skill, or installer was exercised end-to-end.
