$ErrorActionPreference = "Stop"

$Model = "deepseek-v4-pro[1m]"
$FastModel = "deepseek-v4-flash"
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"
$SettingsFile = Join-Path $ClaudeDir "settings.json"
$SecretFile = Join-Path $ClaudeDir "deepseek-api-key.secret"
$HelperPs1 = Join-Path $ClaudeDir "deepseek-api-key-helper.ps1"
$HelperCmd = Join-Path $ClaudeDir "deepseek-api-key-helper.cmd"

Write-Host "Claude Code + DeepSeek Windows setup"
Write-Host ""

Add-Type -AssemblyName System.Security

if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
  Write-Host "npm was not found. Please install Node.js LTS first:" -ForegroundColor Yellow
  Write-Host "https://nodejs.org/"
  exit 1
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "Installing Claude Code..."
  npm install -g "@anthropic-ai/claude-code"
} else {
  Write-Host "Claude Code detected:"
  claude --version
}

New-Item -ItemType Directory -Path $ClaudeDir -Force | Out-Null

Write-Host ""
$SecureKey = Read-Host "Paste your DeepSeek API Key. Input is hidden" -AsSecureString
if ($SecureKey.Length -eq 0) {
  Write-Host "API Key cannot be empty." -ForegroundColor Red
  exit 1
}

$Bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureKey)
try {
  $PlainKey = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($Bstr)
} finally {
  if ($Bstr -ne [IntPtr]::Zero) {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($Bstr)
  }
}

$KeyBytes = [Text.Encoding]::UTF8.GetBytes($PlainKey)
$ProtectedBytes = [Security.Cryptography.ProtectedData]::Protect(
  $KeyBytes,
  $null,
  [Security.Cryptography.DataProtectionScope]::CurrentUser
)
[Convert]::ToBase64String($ProtectedBytes) | Set-Content -Path $SecretFile -Encoding ASCII
$PlainKey = $null

$HelperPs1Lines = @(
  '$ErrorActionPreference = "Stop"',
  'Add-Type -AssemblyName System.Security',
  '$SecretFile = Join-Path $env:USERPROFILE ".claude\deepseek-api-key.secret"',
  '$ProtectedText = (Get-Content -Path $SecretFile -Raw).Trim()',
  '$ProtectedBytes = [Convert]::FromBase64String($ProtectedText)',
  '$KeyBytes = [Security.Cryptography.ProtectedData]::Unprotect(',
  '  $ProtectedBytes,',
  '  $null,',
  '  [Security.Cryptography.DataProtectionScope]::CurrentUser',
  ')',
  '[Text.Encoding]::UTF8.GetString($KeyBytes)'
)
$HelperPs1Lines | Set-Content -Path $HelperPs1 -Encoding ASCII

$HelperCmdLines = @(
  '@echo off',
  'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%USERPROFILE%\.claude\deepseek-api-key-helper.ps1"'
)
$HelperCmdLines | Set-Content -Path $HelperCmd -Encoding ASCII

if (Test-Path $SettingsFile) {
  $BackupFile = "$SettingsFile.bak.$(Get-Date -Format yyyyMMddHHmmss)"
  Copy-Item -Path $SettingsFile -Destination $BackupFile
  Write-Host "Existing settings backed up to: $BackupFile"
}

$Settings = [ordered]@{
  apiKeyHelper = $HelperCmd
  env = [ordered]@{
    ANTHROPIC_BASE_URL = "https://api.deepseek.com/anthropic"
    ANTHROPIC_MODEL = $Model
    ANTHROPIC_DEFAULT_OPUS_MODEL = $Model
    ANTHROPIC_DEFAULT_SONNET_MODEL = $Model
    ANTHROPIC_DEFAULT_HAIKU_MODEL = $FastModel
    CLAUDE_CODE_SUBAGENT_MODEL = $FastModel
    CLAUDE_CODE_EFFORT_LEVEL = "xhigh"
    API_TIMEOUT_MS = "3000000"
    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1"
  }
  model = $Model
}

$SettingsJson = $Settings | ConvertTo-Json -Depth 5
$SettingsJson | Set-Content -Path $SettingsFile -Encoding UTF8

Write-Host ""
Write-Host "Setup complete. Reopen PowerShell or Windows Terminal, then run:"
Write-Host ""
Write-Host "  claude"
Write-Host ""
Write-Host "Test command:"
Write-Host ""
Write-Host '  claude -p "hello, reply OK only"'
Write-Host ""
Write-Host "Default model: $Model"
Write-Host "Fast model: $FastModel"
