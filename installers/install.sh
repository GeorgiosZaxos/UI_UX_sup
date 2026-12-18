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

install_claude(){
  need claude
  local scope='user'
  [[ "$SCOPE" == workspace ]] && scope='project'
  local marketplaces
  marketplaces="$(claude plugin marketplace list)"
  if ! grep -q 'ui-ux-design-agent-marketplace' <<<"$marketplaces"; then
    log 'Adding remote Claude Code marketplace.'
    claude plugin marketplace add "$REPO"
  else
    claude plugin marketplace update ui-ux-design-agent-marketplace
  fi
  log "Updating or installing Claude plugin (scope: $scope)."
  if ! claude plugin update "ui-ux-design-agent@ui-ux-design-agent-marketplace" --scope "$scope"; then
    claude plugin install "ui-ux-design-agent@ui-ux-design-agent-marketplace" --scope "$scope"
  fi
}

install_gemini(){
  need gemini
  local installed
  installed="$(gemini extensions list)"
  if grep -q 'ui-ux-design-agent' <<<"$installed"; then
    log 'Updating Gemini CLI extension.'
    gemini extensions update ui-ux-design-agent
  else
    log 'Installing Gemini CLI extension; review and approve the host consent prompt.'
    # Do not pass --consent: users must see the host's extension security prompt.
    gemini extensions install "$REPO" --ref "$REF" --auto-update
  fi
}

install_portable(){
  need git
  local temp destination parent staging backup backup_created=0
  temp="$(mktemp -d)"
  trap 'rm -rf "$temp"' RETURN
  log "Cloning $REPO ($REF) for portable skill installation."
  git clone --depth 1 --branch "$REF" "$REPO" "$temp/source"

  if [[ "$SCOPE" == user ]]; then
    destination="$HOME/.agents/skills/ui-ux-design-agent"
  else
    destination="$PWD/.agents/skills/ui-ux-design-agent"
  fi
  parent="$(dirname "$destination")"
  mkdir -p "$parent"
  staging="$parent/.ui-ux-agent-stage.$$"
  backup="$parent/.ui-ux-agent-backup.$$"
  rm -rf "$staging" "$backup"

  # Prepare the complete replacement before touching the current installation.
  cp -R "$temp/source/.agents/skills/ui-ux-design-agent" "$staging"
  if [[ -e "$destination" ]]; then
    mv "$destination" "$backup"
    backup_created=1
  fi
  if mv "$staging" "$destination"; then
    rm -rf "$backup"
    log "Installed portable Agent Skill at $destination"
  else
    if (( backup_created )) && [[ -e "$backup" ]] && [[ ! -e "$destination" ]]; then
      mv "$backup" "$destination"
    fi
    rm -rf "$staging"
    return 1
  fi
}

[[ "$TARGET" == claude || "$TARGET" == all ]] && install_claude
[[ "$TARGET" == gemini || "$TARGET" == all ]] && install_gemini
[[ "$TARGET" == skills || "$TARGET" == all ]] && install_portable
log 'Installation/update completed. Restart active CLI sessions if required.'
