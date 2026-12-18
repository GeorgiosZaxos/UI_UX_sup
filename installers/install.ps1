#requires -Version 5.1
<#
.SYNOPSIS
  Install or update the UI/UX Design Agent for Claude Code, Gemini CLI, or portable Agent Skills hosts.
.DESCRIPTION
  Uses native platform installers for remote installs and clones the repository only for portable skill copies.
#>
[CmdletBinding()]
param(
  [ValidateSet('claude','gemini','skills','all')][string]$Target = 'all',
  [ValidateSet('user','workspace')][string]$Scope = 'user',
  [string]$Workspace = (Get-Location).Path,
  [string]$Repository = 'https://github.com/GeorgiosZaxos/UI_UX_sup.git',
  [string]$Ref = 'main'
)
$ErrorActionPreference = 'Stop'
function Write-Log([string]$Message) { Write-Host "[ui-ux-agent] $Message" }
function Require-Command([string]$Name) {
  if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) { throw "Required command '$Name' was not found on PATH." }
}
function Get-Source {
  $temp = Join-Path ([IO.Path]::GetTempPath()) ("ui-ux-agent-" + [guid]::NewGuid().ToString('N'))
  Write-Log "Cloning $Repository ($Ref) for portable skill installation."
  Require-Command git
  git clone --depth 1 --branch $Ref $Repository $temp
  if ($LASTEXITCODE -ne 0) { throw 'Git clone failed. Check repository access and authentication.' }
  return $temp
}
function Install-Claude {
  Require-Command claude
  $claudeScope = if ($Scope -eq 'workspace') { 'project' } else { 'user' }
  $marketplaces = claude plugin marketplace list 2>&1 | Out-String
  if ($LASTEXITCODE -ne 0) { throw 'Unable to list Claude Code marketplaces.' }
  if ($marketplaces -notmatch 'ui-ux-design-agent-marketplace') {
    Write-Log 'Adding the remote Claude Code marketplace.'
    claude plugin marketplace add $Repository
    if ($LASTEXITCODE -ne 0) { throw 'Claude marketplace registration failed.' }
  }
  else {
    claude plugin marketplace update ui-ux-design-agent-marketplace
    if ($LASTEXITCODE -ne 0) { throw 'Claude marketplace refresh failed.' }
  }
  Write-Log "Updating or installing Claude plugin (scope: $claudeScope)."
  claude plugin update "ui-ux-design-agent@ui-ux-design-agent-marketplace" --scope $claudeScope
  if ($LASTEXITCODE -ne 0) {
    claude plugin install "ui-ux-design-agent@ui-ux-design-agent-marketplace" --scope $claudeScope
    if ($LASTEXITCODE -ne 0) { throw 'Claude plugin installation failed.' }
  }
}
function Install-Gemini {
  Require-Command gemini
  $installed = gemini extensions list 2>&1 | Out-String
  if ($LASTEXITCODE -ne 0) { throw 'Unable to list Gemini CLI extensions.' }
  if ($installed -match 'ui-ux-design-agent') {
    Write-Log 'Updating Gemini CLI extension.'
    gemini extensions update ui-ux-design-agent
  }
  else {
    Write-Log 'Installing Gemini CLI extension with automatic updates enabled.'
    gemini extensions install $Repository --ref $Ref --auto-update --consent
  }
  if ($LASTEXITCODE -ne 0) { throw 'Gemini extension install/update failed.' }
}
function Install-Portable([string]$Source) {
  $destination = if ($Scope -eq 'user') { Join-Path $HOME '.agents/skills/ui-ux-design-agent' } else { Join-Path $Workspace '.agents/skills/ui-ux-design-agent' }
  New-Item -ItemType Directory -Force -Path (Split-Path $destination) | Out-Null
  if (Test-Path $destination) { Remove-Item -Recurse -Force $destination }
  Copy-Item -Recurse (Join-Path $Source '.agents/skills/ui-ux-design-agent') $destination
  Write-Log "Installed portable Agent Skill at $destination"
}
$source = $null
try {
  if ($Target -in @('claude','all')) { Install-Claude }
  if ($Target -in @('gemini','all')) { Install-Gemini }
  if ($Target -in @('skills','all')) {
    $source = Get-Source
    Install-Portable $source
  }
  Write-Log 'Installation/update completed. Restart active CLI sessions if required.'
}
catch {
  Write-Error $_
  exit 1
}
finally {
  if ($source -and (Test-Path $source)) { Remove-Item -Recurse -Force $source -ErrorAction SilentlyContinue }
}
