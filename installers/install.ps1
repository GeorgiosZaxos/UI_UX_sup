#requires -Version 5.1
<#
.SYNOPSIS
  Install or update the UI/UX Design Agent for Claude Code, Gemini CLI, or portable Agent Skills hosts.
.DESCRIPTION
  Uses native platform installers where available. Supports user or workspace scope.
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
  Write-Log "Cloning $Repository ($Ref)"
  Require-Command git
  git clone --depth 1 --branch $Ref $Repository $temp
  if ($LASTEXITCODE -ne 0) { throw 'Git clone failed. Check repository access and authentication.' }
  return $temp
}
function Install-Claude([string]$Source) {
  Require-Command claude
  Write-Log 'Registering the local Claude Code plugin marketplace.'
  claude plugin marketplace add $Source
  if ($LASTEXITCODE -ne 0) { throw 'Claude marketplace registration failed.' }
  Write-Log 'Installing the UI/UX Design Agent plugin.'
  claude plugin install 'ui-ux-design-agent@ui-ux-design-agent-marketplace'
  if ($LASTEXITCODE -ne 0) { throw 'Claude plugin installation failed.' }
}
function Install-Gemini([string]$Source) {
  Require-Command gemini
  Write-Log 'Installing the Gemini CLI extension.'
  gemini extensions install $Source --consent
  if ($LASTEXITCODE -ne 0) { throw 'Gemini extension installation failed.' }
  Write-Log 'Installing the portable skill in Gemini CLI.'
  gemini skills install (Join-Path $Source '.agents/skills/ui-ux-design-agent')
  if ($LASTEXITCODE -ne 0) { throw 'Gemini skill installation failed.' }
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
  $source = Get-Source
  if ($Target -in @('claude','all')) { Install-Claude $source }
  if ($Target -in @('gemini','all')) { Install-Gemini $source }
  if ($Target -in @('skills','all')) { Install-Portable $source }
  Write-Log 'Installation completed. Restart active CLI sessions if required by the host.'
}
catch {
  Write-Error $_
  exit 1
}
finally {
  if ($source -and (Test-Path $source)) { Remove-Item -Recurse -Force $source -ErrorAction SilentlyContinue }
}
