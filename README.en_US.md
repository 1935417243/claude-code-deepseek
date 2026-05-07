# Claude Code + DeepSeek

English | [简体中文](README.md)

Run Claude Code with DeepSeek's official Anthropic-compatible API.

No Anthropic account login is required. You only need a DeepSeek API Key.

---

# Features

- Supports Claude Code
- Uses DeepSeek's official Anthropic-compatible API
- No Claude / Anthropic account required
- Securely stores the API Key in macOS Keychain
- Securely stores the API Key with Windows DPAPI
- Automatically generates Claude Code configuration
- Ready to use after setup

Default models:

| Type | Model |
|---|---|
| Main model | `deepseek-v4-pro[1m]` |
| Fast model | `deepseek-v4-flash` |

DeepSeek Platform:

```text
https://platform.deepseek.com/api_keys
```

---

# Requirements

Install Node.js LTS:

https://nodejs.org/

After installation, reopen your terminal and verify:

```bash
npm --version
```

---

# Install Claude Code

If Claude Code is not installed yet:

```bash
npm install -g @anthropic-ai/claude-code
```

Verify the installation:

```bash
claude --version
```

---

# macOS Installation

## 1. Download the Script

Download:

```text
install-mac.sh
```

---

## 2. Run the Script

### Option 1: Double-click to Run (Recommended)

On macOS, you can double-click:

```text
install-mac.sh
```

If macOS blocks the script the first time:

- Open System Settings
- Go to Privacy & Security
- Allow the script to run

---

### Option 2: Run from Terminal

Go to the script directory:

```bash
cd path/to/script-folder
```

Run:

```bash
chmod +x install-mac.sh
./install-mac.sh
```

---

## 3. Enter Your DeepSeek API Key

The script will ask for your API Key once.

Your input will not be displayed in the terminal. This is normal.

---

## 4. Start Claude Code

Reopen your terminal:

```bash
claude
```

Test:

```bash
claude -p "Hello, reply with OK only"
```

---

## macOS Security Notes

The API Key is stored in macOS Keychain:

- It is not written in plain text to your shell configuration
- It is not exposed as an environment variable

---

# Windows Installation

## 1. Download the Script

Download:

```text
install-windows.ps1
```

---

## 2. Open PowerShell

Do not double-click the `.ps1` file directly.

Recommended method:

In the script directory:

- Hold `Shift`
- Right-click
- Click:

```text
Open PowerShell window here
```

Or:

```text
Open in Terminal
```

---

## 3. Run the Installation Script

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

If your current PowerShell is not in the script directory:

Change directory first:

```powershell
cd D:\your-folder
```

Then run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

---

## 4. Enter Your DeepSeek API Key

The script will ask for your API Key once.

Your input will not be displayed in the terminal. This is normal.

---

## 5. Start Claude Code

Reopen:

- PowerShell
- Windows Terminal

Run:

```powershell
claude
```

Test:

```powershell
claude -p "Hello, reply with OK only"
```

---

## Windows Security Notes

The API Key is encrypted and stored with Windows DPAPI:

```text
%USERPROFILE%\.claude\deepseek-api-key.secret
```

Only the current Windows user can decrypt this file.

---

# FAQ

---

## npm: command not found

This means Node.js is not installed, or the terminal was not reopened after installation.

Download:

https://nodejs.org/

---

## Windows PowerShell Execution Policy Issue

If Windows PowerShell shows:

```text
Cannot load file xxx.ps1 because running scripts is disabled on this system
```

Or:

```text
npm.ps1 cannot be loaded
```

This is caused by Windows PowerShell's Execution Policy. It does not mean the script is broken.

When running this project's installation script, use the temporary bypass command:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

This only applies to the current command and does not permanently change your system policy.

If you see the `npm.ps1` issue when running `npm`, you can use:

```powershell
npm.cmd --version
```

Or reopen `cmd` / Windows Terminal and try again.

---

## Model does not exist / model not found

This is usually caused by old configuration left on your machine.

Run the installer again to overwrite the configuration automatically:

macOS:

```text
~/.claude/settings.json
```

Windows:

```text
%USERPROFILE%\.claude\settings.json
```

---

## Auth conflict

If you see a yellow warning:

```text
Auth conflict
```

It means both of the following are configured:

- `ANTHROPIC_AUTH_TOKEN`
- `apiKeyHelper`

Remove the environment variable.

macOS / Linux:

```bash
unset ANTHROPIC_AUTH_TOKEN
```

Windows:

```powershell
Remove-Item Env:ANTHROPIC_AUTH_TOKEN
```

---

## ParserError / UnexpectedToken

If Windows shows:

```text
ParserError
UnexpectedToken
```

Or the script displays garbled Chinese characters:

You are using an old version of the script.

The latest script:

- Uses ASCII-only content
- Is compatible with Windows PowerShell 5.1

Please download the latest script again.

---

## ConvertTo-SecureString Error

If running:

```powershell
claude
```

shows:

```text
apiKeyHelper failed
ConvertTo-SecureString
```

An old script generated an invalid secret file.

Run the latest installer again:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

It will fix the issue automatically.

---

## Change API Key

Run the installer again to overwrite the old API Key.

macOS:

```bash
./install-mac.sh
```

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

---

## Change Reasoning Effort

The installer currently writes this default value:

```json
"CLAUDE_CODE_EFFORT_LEVEL": "xhigh"
```

You can later change it to any supported level:

```text
low
medium
high
xhigh
max
```

macOS:

```bash
nano ~/.claude/settings.json
```

Find `CLAUDE_CODE_EFFORT_LEVEL` and change it to the level you want, for example:

```json
"CLAUDE_CODE_EFFORT_LEVEL": "max"
```

Windows:

Open PowerShell , then run:

```powershell
$settings = Join-Path $env:USERPROFILE ".claude\settings.json"
$json = Get-Content $settings -Raw | ConvertFrom-Json
$json.env.CLAUDE_CODE_EFFORT_LEVEL = "max"
$json | ConvertTo-Json -Depth 10 | Set-Content $settings -Encoding UTF8
```

You do not need to run this from the installer script directory, because it directly updates the current Windows user's:

```text
%USERPROFILE%\.claude\settings.json
```

Replace `"max"` in the examples with the level you want to use. After changing it, reopen your terminal or run `claude` again.

---

# Uninstall

## macOS

Delete the Claude configuration:

```bash
rm -rf ~/.claude
```

To delete the API Key stored in Keychain:

Open:

```text
Keychain Access
```

Search for:

```text
deepseek
```

Manually delete the matching item.

---

## Windows

Delete the configuration directory:

```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.claude"
```

---

# Disclaimer

This project is only used to:

- Configure Claude Code
- Route requests to DeepSeek's official Anthropic-compatible API

Users are responsible for their own API usage costs.

This project is not affiliated with Anthropic or DeepSeek.
