#!/usr/bin/env python3
"""Validate manifests, source-of-truth parity, and required distribution payloads."""
from __future__ import annotations

import json
import logging
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOG = logging.getLogger("distribution-validator")
REQUIRED_REFERENCES = {
    "AGENT_SPECIFICATION.md",
    "AI_AGENT_INTEGRATION_CONTRACT.md",
    "accessibility_standards.md",
    "design_system_standards.md",
    "desktop_app_design.md",
    "mobile_app_design.md",
    "tablet_app_design.md",
    "ui_ux_principles.md",
    "web_app_design.md",
}
PRINCIPLES_VERSION = "1.3.0"
PLATFORM_SKILLS = (
    ROOT / ".claude/skills/ui-ux-design-agent",
    ROOT / "platforms/claude-plugin/skills/ui-ux-design-agent",
    ROOT / "skills/ui-ux-design-agent",
)


def load_json(path: Path) -> dict:
    """Load a JSON manifest and fail with a useful path-specific error."""
    LOG.info("Validating JSON manifest: %s", path.relative_to(ROOT))
    with path.open("r", encoding="utf-8") as handle:
        payload = json.load(handle)
    if not isinstance(payload, dict):
        raise ValueError(f"{path} must contain a JSON object")
    return payload


def require_file(path: Path) -> None:
    """Fail with a repository-relative path when a required file is absent."""
    if not path.is_file() or path.stat().st_size == 0:
        raise FileNotFoundError(f"Required file is missing or empty: {path.relative_to(ROOT)}")


def validate_skill_parity() -> None:
    """Ensure every platform copy matches the canonical skill and references."""
    canonical = ROOT / ".agents/skills/ui-ux-design-agent"
    canonical_skill = canonical / "SKILL.md"
    require_file(canonical_skill)
    canonical_text = canonical_skill.read_bytes()
    canonical_skill_text = canonical_text.decode("utf-8")
    if "Governing UI/UX principles baseline" not in canonical_skill_text:
        raise ValueError("Canonical skill does not declare the governing principles baseline")
    if "R-1" not in canonical_skill_text or "six-layer" not in canonical_skill_text.lower():
        raise ValueError("Canonical skill is missing the mandatory requirements workflow or six-layer model")

    canonical_refs = canonical / "references"
    principles_path = canonical_refs / "ui_ux_principles.md"
    require_file(principles_path)
    principles_text = principles_path.read_text(encoding="utf-8")
    if f"**Version:** {PRINCIPLES_VERSION}" not in principles_text:
        raise ValueError(f"Expected UI/UX Principles v{PRINCIPLES_VERSION} in canonical reference")
    actual_refs = {item.name for item in canonical_refs.glob("*.md")}
    missing = REQUIRED_REFERENCES - actual_refs
    if missing:
        raise FileNotFoundError(f"Canonical skill references missing: {sorted(missing)}")

    for platform in PLATFORM_SKILLS:
        skill = platform / "SKILL.md"
        require_file(skill)
        if skill.read_bytes() != canonical_text:
            raise ValueError(f"Skill copy is out of sync: {skill.relative_to(ROOT)}")
        refs = platform / "references"
        for name in sorted(REQUIRED_REFERENCES):
            source = canonical_refs / name
            target = refs / name
            require_file(target)
            if source.read_bytes() != target.read_bytes():
                raise ValueError(f"Reference copy is out of sync: {target.relative_to(ROOT)}")


def main() -> int:
    """Check all manifests, source parity, adapters, and installer payloads."""
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    version = (ROOT / "VERSION").read_text(encoding="utf-8").strip()
    if not version:
        raise ValueError("VERSION must not be empty")

    claude_manifest = load_json(ROOT / "platforms/claude-plugin/.claude-plugin/plugin.json")
    marketplace = load_json(ROOT / ".claude-plugin/marketplace.json")
    gemini_manifest = load_json(ROOT / "gemini-extension.json")

    if claude_manifest.get("name") != "ui-ux-design-agent":
        raise ValueError("Unexpected Claude plugin name")
    if claude_manifest.get("version") != version:
        raise ValueError("Claude plugin version does not match VERSION")
    registrations = [item for item in marketplace.get("plugins", []) if item.get("name") == "ui-ux-design-agent"]
    if not registrations or registrations[0].get("source") != "./platforms/claude-plugin":
        raise ValueError("Claude marketplace does not point to the isolated native plugin")
    if registrations[0].get("version") != version or marketplace.get("metadata", {}).get("version") != version:
        raise ValueError("Claude marketplace version does not match VERSION")
    if gemini_manifest.get("name") != "ui-ux-design-agent":
        raise ValueError("Unexpected Gemini extension name")
    if gemini_manifest.get("version") != version:
        raise ValueError("Gemini extension version does not match VERSION")
    if gemini_manifest.get("contextFileName") != "GEMINI.md":
        raise ValueError("Gemini extension context file is not configured")

    validate_skill_parity()

    claude_agent = ROOT / "platforms/claude-plugin/agents/ui-ux-design-agent.md"
    require_file(claude_agent)
    claude_workspace_agent = ROOT / ".claude/agents/ui-ux-design-agent.md"
    require_file(claude_workspace_agent)
    gemini_workspace_agent = ROOT / ".gemini/agents/ui-ux-design-agent.md"
    require_file(gemini_workspace_agent)
    gemini_agent = ROOT / "agents/ui-ux-design-agent.md"
    require_file(gemini_agent)
    if "kind: local" not in gemini_agent.read_text(encoding="utf-8"):
        raise ValueError("Gemini extension subagent is missing or malformed")
    for path in (claude_agent, claude_workspace_agent, gemini_workspace_agent, gemini_agent):
        agent_text = path.read_text(encoding="utf-8")
        if "UI/UX Principles v1.3.0" not in agent_text:
            raise ValueError(f"Agent adapter does not declare UI/UX Principles v1.3.0: {path.relative_to(ROOT)}")
    require_file(ROOT / "GEMINI.md")

    for path in (ROOT / "installers/install.ps1", ROOT / "installers/install.sh"):
        require_file(path)

    LOG.info("All manifests, source copies, adapters, and installer files are valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
