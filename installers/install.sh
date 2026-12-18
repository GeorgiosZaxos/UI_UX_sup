#!/usr/bin/env bash
# Install or update the UI/UX Design Agent for Claude Code, Gemini CLI, or portable Agent Skills hosts.
set -Eeuo pipefail
TARGET="${1:-all}"
SCOPE="${2:-user}"
REPO="${UI_UX_AGENT_REPOSITORY:-https://github.com/GeorgiosZaxos/UI_UX_sup.git}"
REF="${UI_UX_AGENT_REF:-main}"
log(){ printf '[ui-ux-agent] %s\n' "$*"; }
need(){ command -v "$1" >/dev/null 2>&1 || { log "Required command not found: $1"; exit 127; }; }
[[ "$TARGET" =~ ^(claude|gemini|skills|all)$ ]] || { echo 'Usage: install.sh [claude|gemini|skills|all] [user|workspace]' >&2; exit 2; }
[[ "$SCOPE" =~ ^(user|workspace)$ ]] || { echo 'Scope must be user or workspace.' >&2; exit 2; }
WORKDIR="$(mktemp -d)"
cleanup(){ rm -rf "$WORKDIR"; }
trap cleanup EXIT
need git
log "Cloning $REPO ($REF)"
git clone --depth 1 --branch "$REF" "$REPO" "$WORKDIR/source"
SRC="$WORKDIR/source"
if [[ "$TARGET" == claude || "$TARGET" == all ]]; then
  need claude
  claude plugin marketplace add "$SRC"
  claude plugin install 'ui-ux-design-agent@ui-ux-design-agent-marketplace'
fi
if [[ "$TARGET" == gemini || "$TARGET" == all ]]; then
  need gemini
  gemini extensions install "$SRC" --consent
  gemini skills install "$SRC/.agents/skills/ui-ux-design-agent"
fi
if [[ "$TARGET" == skills || "$TARGET" == all ]]; then
  if [[ "$SCOPE" == user ]]; then DEST="$HOME/.agents/skills/ui-ux-design-agent"; else DEST="$PWD/.agents/skills/ui-ux-design-agent"; fi
  mkdir -p "$(dirname "$DEST")"
  rm -rf "$DEST"
  cp -R "$SRC/.agents/skills/ui-ux-design-agent" "$DEST"
  log "Installed portable skill at $DEST"
fi
log 'Installation completed. Restart active CLI sessions if required.'
