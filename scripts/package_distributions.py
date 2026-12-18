#!/usr/bin/env python3
"""Build reproducible ZIP distributions for supported UI/UX agent hosts."""
from __future__ import annotations

import argparse
import logging
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
LOG = logging.getLogger("distribution-packager")


def archive(
    output: Path,
    archive_name: str,
    paths: list[str],
    prefix: str,
    *,
    flatten_directories: bool = False,
) -> Path:
    """Create an archive with a predictable, host-appropriate directory layout."""
    destination = output / archive_name
    destination.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(destination, "w", compression=ZIP_DEFLATED, compresslevel=9) as bundle:
        for relative in paths:
            source = ROOT / relative
            if source.is_dir():
                entries = sorted(item for item in source.rglob("*") if item.is_file())
                for item in entries:
                    # ChatGPT requires SKILL.md and references/ at archive root.
                    base = item.relative_to(source) if flatten_directories else item.relative_to(ROOT)
                    arcname = Path(prefix) / base
                    bundle.write(item, arcname.as_posix())
            elif source.is_file():
                arcname = Path(prefix) / source.relative_to(ROOT)
                bundle.write(source, arcname.as_posix())
            else:
                raise FileNotFoundError(f"Distribution input does not exist: {relative}")
    LOG.info("Created %s (%d bytes)", destination, destination.stat().st_size)
    return destination


def main() -> int:
    """Build ChatGPT skill, Claude plugin, and Gemini extension archives."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "dist")
    args = parser.parse_args()
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    output = args.output.resolve()

    archive(
        output,
        "ui-ux-design-agent-chatgpt-skill.zip",
        [".agents/skills/ui-ux-design-agent"],
        "",
        flatten_directories=True,
    )
    archive(
        output,
        "ui-ux-design-agent-claude-marketplace.zip",
        [".claude-plugin/marketplace.json", "platforms/claude-plugin"],
        "ui-ux-design-agent",
    )
    archive(
        output,
        "ui-ux-design-agent-gemini-extension.zip",
        ["gemini-extension.json", "GEMINI.md", "skills", "agents"],
        "ui-ux-design-agent",
    )
    LOG.info("All installable packages built successfully.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
