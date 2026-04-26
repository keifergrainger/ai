param(
  [string]$InstallRoot = "$env:USERPROFILE\plugins",
  [string]$MarketplacePath = "$env:USERPROFILE\.agents\plugins\marketplace.json"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourcePlugin = Join-Path $repoRoot "plugins\shopify-agent"
$targetPlugin = Join-Path $InstallRoot "shopify-agent"

if (-not (Test-Path $sourcePlugin)) {
  throw "Plugin source not found: $sourcePlugin"
}

New-Item -ItemType Directory -Force -Path $InstallRoot | Out-Null
if (Test-Path $targetPlugin) {
  Remove-Item -Recurse -Force -LiteralPath $targetPlugin
}
Copy-Item -Recurse -Force -LiteralPath $sourcePlugin -Destination $targetPlugin

$marketplaceDir = Split-Path -Parent $MarketplacePath
New-Item -ItemType Directory -Force -Path $marketplaceDir | Out-Null

if (Test-Path $MarketplacePath) {
  $marketplace = Get-Content -Raw -LiteralPath $MarketplacePath | ConvertFrom-Json
  if (-not $marketplace.plugins) {
    $marketplace | Add-Member -NotePropertyName plugins -NotePropertyValue @()
  }
} else {
  $marketplace = [pscustomobject]@{
    name = "local"
    interface = [pscustomobject]@{
      displayName = "Local Plugins"
    }
    plugins = @()
  }
}

$entry = [pscustomobject]@{
  name = "shopify-agent"
  source = [pscustomobject]@{
    source = "local"
    path = "./plugins/shopify-agent"
  }
  policy = [pscustomobject]@{
    installation = "AVAILABLE"
    authentication = "ON_INSTALL"
  }
  category = "Productivity"
}

$existing = @($marketplace.plugins | Where-Object { $_.name -ne "shopify-agent" })
$marketplace.plugins = @($existing + $entry)
$marketplace | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $MarketplacePath -Encoding UTF8

Write-Host "Installed Shopify Agent plugin to $targetPlugin"
Write-Host "Updated marketplace at $MarketplacePath"
Write-Host ""
Write-Host "Environment check:"

foreach ($command in @("node", "git", "shopify")) {
  $found = Get-Command $command -ErrorAction SilentlyContinue
  if ($found) {
    Write-Host "  OK $command -> $($found.Source)"
  } else {
    Write-Host "  MISSING $command"
  }
}

$npmCmd = Get-Command "npm.cmd" -ErrorAction SilentlyContinue
if ($npmCmd) {
  Write-Host "  OK npm.cmd -> $($npmCmd.Source)"
} else {
  Write-Host "  MISSING npm.cmd"
}

Write-Host ""
Write-Host "Restart Codex after installing."

