# Contributing

Thank you for considering a contribution. This repository is an agent-instructions and reference-documentation project; contributions should improve the quality, clarity, consistency, safety, or portability of the agent.

## Before opening an issue

- Search existing issues and discussions for duplicates.
- Include the host, host version, operating system, and exact reproduction steps for platform-specific problems.
- Separate observed behaviour from assumptions or expected behaviour.
- Do not include credentials, private user data, or confidential project material.

## Development workflow

1. Fork the repository and create a focused branch from `main`.
2. Edit the canonical source under `.agents/skills/ui-ux-design-agent/` before changing platform copies.
3. Keep Claude and Gemini adapters aligned with the canonical skill and references.
4. Update relevant documentation and changelog entries when behaviour or support status changes.
5. Run:

   ```bash
   python scripts/validate_distribution.py
   python scripts/package_distributions.py --output dist
   bash -n installers/install.sh
   ```

6. Inspect generated ZIP contents and test platform changes against the actual host CLI when possible.
7. Open a pull request with a concise summary, rationale, testing evidence, compatibility notes, and any known limitations.

## Contribution expectations

- Keep changes focused and avoid unrelated formatting churn.
- Preserve the source-of-truth architecture.
- Do not add platform claims without checking current official documentation.
- Do not claim a host installation or UI test passed unless it was actually executed.
- Do not add dependencies without explaining why they are necessary.
- Do not add telemetry, network calls, shell hooks, or additional agent permissions without explicit design and security review.
- Use clear Markdown, descriptive names, and semantic versioning for releases.

## Pull request checklist

- [ ] Canonical source updated first, where applicable.
- [ ] Platform adapters and references are in sync.
- [ ] Validator and package builder pass.
- [ ] Install scripts are syntax-checked.
- [ ] Host/OS test evidence is stated accurately.
- [ ] Documentation and changelog are updated.
- [ ] No secrets, personal data, generated caches, or unrelated files are included.

By submitting a contribution, you confirm that you have the right to submit it. Unless a contribution explicitly states otherwise and is accepted by the maintainer, contributions to this repository are provided under the repository's MIT License.
