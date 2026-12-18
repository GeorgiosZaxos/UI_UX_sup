# Security Policy

## Supported distribution

Security reports are accepted for the current default branch and the latest published release. Older versions may not receive fixes.

## Reporting a vulnerability

**Do not report security vulnerabilities in public issues, discussions, or pull requests.**

Use GitHub's private vulnerability reporting feature for this repository if it is enabled. If it is unavailable, contact the maintainer privately through the contact options on https://github.com/GeorgiosZaxos.

Include:
- A concise description of the affected component and potential impact.
- Steps to reproduce or a proof of concept that does not expose real credentials or private data.
- The affected commit, release, host, and version where known.
- Any suggested mitigation.

Please allow reasonable time for investigation and remediation before public disclosure. Do not send passwords, access tokens, private keys, or unrelated personal data.

## Repository security settings

The maintainer should review **Settings → Code security and analysis** and enable, where available:
- Dependabot alerts and security updates.
- Secret scanning and push protection.
- Private vulnerability reporting.
- Code scanning using the repository's CodeQL workflow.

These are repository settings and are not enabled merely by adding this policy file or workflow. Review the security dashboard periodically.

## Scope

Report vulnerabilities involving repository scripts, distribution packages, manifests, supply-chain configuration, or agent instructions that could materially compromise users or their systems.

The agent is instruction content and does not itself provide a sandbox. Host tools and permissions remain controlled by the platform. Review all scripts and agent permissions before installation.
