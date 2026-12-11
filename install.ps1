# QGTM Creator Kit installer (Windows PowerShell).
#   powershell -ExecutionPolicy Bypass -File install.ps1            skills + connector
#   powershell -ExecutionPolicy Bypass -File install.ps1 -SkillsOnly
# The token is never printed. Without a keyboard (run by an AI agent), the script
# waits for the person to copy their token in QGTM and reads it from the clipboard.
param([switch]$SkillsOnly)
$ErrorActionPreference = 'Stop'
$Url = 'https://www.qgtmcontent.com/mcp'
$Site = 'https://www.qgtmcontent.com/'
$Name = 'qgtm-content'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$H = $env:USERPROFILE
$installed = @()

function Copy-Skills($target, $label) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Get-ChildItem -Directory (Join-Path $Here 'skills') | ForEach-Object {
    $dest = Join-Path $target $_.Name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $_.FullName $dest
  }
  $script:installed += $label
}
function Has($cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }

if ((Test-Path "$H\.claude") -or (Has 'claude')) { Copy-Skills "$H\.claude\skills" 'Claude Code' }
if (Test-Path "$H\.cursor") { Copy-Skills "$H\.cursor\skills" 'Cursor' }
if ((Test-Path "$H\.codex") -or (Has 'codex')) { Copy-Skills "$H\.codex\skills" 'Codex' }
if (Test-Path "$H\.gemini") {
  Copy-Skills "$H\.gemini\config\skills" 'Antigravity'
  if (Test-Path "$H\.gemini\antigravity") { Copy-Skills "$H\.gemini\antigravity\skills" 'Antigravity (legacy folder)' }
  Copy-Skills "$H\.gemini\skills" 'Gemini CLI'
}
Copy-Skills "$H\.agents\skills" 'Other agents'
Write-Host "Skills installed for: $($installed -join ', ')"
if ($SkillsOnly) { Write-Host 'Skipped the connector (-SkillsOnly).'; exit 0 }

$needs = (Has 'claude') -or (Has 'gemini') -or (Test-Path "$H\.cursor") -or (Test-Path "$H\.gemini\antigravity")
if (-not $needs) { Write-Host 'No token-based app found. Claude and ChatGPT connect by signing in - see README.md.'; exit 0 }

function Valid($t) { return ($t -is [string]) -and ($t -match '^ck_pat_[A-Za-z0-9._-]{16,}$') }
$Token = $env:QGTM_TOKEN
if (-not (Valid $Token)) {
  Write-Host ''
  Write-Host 'One step for you: in QGTM, open your account menu -> Connected apps -> Add an app,'
  Write-Host "name it (for example 'My computer'), select Create token, then select Copy."
  Start-Process $Site
  if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
    $sec = Read-Host 'Paste the token here (it stays hidden), or just copy it and press Enter' -AsSecureString
    $Token = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
    if (-not (Valid $Token)) { $Token = (Get-Clipboard -Raw) }
  } else {
    Write-Host 'Waiting up to 5 minutes for the token on the clipboard...'
    for ($i = 0; $i -lt 150; $i++) {
      $c = (Get-Clipboard -Raw)
      if ($c) { $c = $c.Trim() }
      if (Valid $c) { $Token = $c; break }
      Start-Sleep -Seconds 2
    }
  }
  if ($Token) { $Token = $Token.Trim() }
  if (-not (Valid $Token)) { Write-Host 'No QGTM token found. Run install.ps1 again when you have it.'; exit 1 }
  Set-Clipboard -Value ' '
  Write-Host 'Token received.'
}

$connected = @()
$Header = "Authorization: Bearer $Token"
if (Has 'claude') {
  claude mcp remove --scope user $Name 2>$null | Out-Null
  claude mcp add --scope user --transport http $Name $Url --header $Header | Out-Null
  $connected += 'Claude Code'
}
if (Has 'gemini') {
  gemini mcp remove --scope user $Name 2>$null | Out-Null
  gemini mcp add --scope user --transport http --header $Header $Name $Url | Out-Null
  $connected += 'Gemini CLI'
}
function Merge-Json($file, $key) {
  New-Item -ItemType Directory -Force -Path (Split-Path $file) | Out-Null
  $data = @{}
  if (Test-Path $file) {
    Copy-Item $file "$file.bak" -Force
    try { $data = Get-Content $file -Raw | ConvertFrom-Json -AsHashtable } catch { $data = @{} }
  }
  if (-not $data) { $data = @{} }
  if (-not $data.ContainsKey('mcpServers')) { $data['mcpServers'] = @{} }
  $data['mcpServers'][$Name] = @{ $key = $Url; headers = @{ Authorization = "Bearer $Token" } }
  $data | ConvertTo-Json -Depth 20 | Set-Content -Encoding UTF8 $file
}
if (Test-Path "$H\.cursor") { Merge-Json "$H\.cursor\mcp.json" 'url'; $connected += 'Cursor' }
if (Test-Path "$H\.gemini\antigravity") { Merge-Json "$H\.gemini\antigravity\mcp_config.json" 'serverUrl'; $connected += 'Antigravity' }

Write-Host "QGTM connector added to: $($connected -join ', ')"
Write-Host 'Restart those apps, then try: "What is my QGTM credit balance?"'
Write-Host 'Claude (web/desktop/phone), ChatGPT and Grok connect by signing in - see README.md.'
