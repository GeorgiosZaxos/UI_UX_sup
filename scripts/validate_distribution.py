#!/usr/bin/env python3
"""Validate native UI/UX agent distribution manifests and required payloads."""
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


def load_json(path: Path) -> dict:
    """Load a JSON manifest and fail with a useful path-specific error."""
    LOG.info("Validating JSON manifest: %s", path.relative_to(ROOT))
    with path.open("r", encoding="utf-8") as handle:
        payload = json.load(handle)
    if not isinstance(payload, dict):
        raise ValueError(f"{path} must contain a JSON object")
    return payload


def main() -> int:
    """Check all manifests and self-contained Claude plugin payload files."""
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    claude_manifest = load_json(ROOT / "platforms/claude-plugin/.claude-plugin/plugin.json")
    marketplace = load_json(ROOT / ".claude-plugin/marketplace.json")
    gemini_manifest = load_json(ROOT / "gemini-extension.json")

    if claude_manifest.get("name") != "ui-ux-design-agent":
        raise ValueError("Unexpected Claude plugin name")
    registrations = [item for item in marketplace.get("plugins", []) if item.get("name") == "ui-ux-design-agent"]
    if not registrations or registrations[0].get("source") != "./platforms/claude-plugin":
        raise ValueError("Claude marketplace does not point to the isolated native plugin")
    if gemini_manifest.get("name") != "ui-ux-design-agent":
        raise ValueError("Unexpected Gemini extension name")
    if gemini_manifest.get("contextFileName") != "GEMINI.md":
        raise ValueError("Gemini extension context file is not configured")

    skill = ROOT / "platforms/claude-plugin/skills/ui-ux-design-agent/SKILL.md"
    agent = ROOT / "platforms/claude-plugin/agents/ui-ux-design-agent.md"
    if not skill.is_file() or not agent.is_file():
        raise FileNotFoundError("Claude plugin skill or agent payload is missing")
    skill_text = skill.read_text(encoding="utf-8")
    if "name: ui-ux-design-agent" not in skill_text:
        raise ValueError("Claude skill frontmatter name is invalid")

    references = ROOT / "platforms/claude-plugin/skills/ui-ux-design-agent/references"
    actual = {path.name for path in references.glob("*.md")}
    missing = REQUIRED_REFERENCES - actual
    if missing:
        raise FileNotFoundError(f"Claude plugin references missing: {sorted(missing)}")

    gemini_skill = ROOT / "skills/ui-ux-design-agent/SKILL.md"
    if not gemini_skill.is_file():
        raise FileNotFoundError("Gemini extension skill is missing")
    gemini_references = ROOT / "skills/ui-ux-design-agent/references"
    gemini_missing = REQUIRED_REFERENCES - {path.name for path in gemini_references.glob("*.md")}
    if gemini_missing:
        raise FileNotFoundError(f"Gemini extension references missing: {sorted(gemini_missing)}")

    gemini_agent = ROOT / "agents/ui-ux-design-agent.md"
    if not gemini_agent.is_file() or "kind: local" not in gemini_agent.read_text(encoding="utf-8"):
        raise FileNotFoundError("Gemini extension subagent is missing or malformed")

    for path in (ROOT / "installers/install.ps1", ROOT / "installers/install.sh"):
        if not path.is_file() or path.stat().st_size == 0:
            raise FileNotFoundError(f"Installer missing or empty: {path}")

    LOG.info("All distribution manifests and required payloads are valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
