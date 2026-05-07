# Claude Code 接入 DeepSeek：新手安装说明

这套脚本适合不想登录 Anthropic 账号、只想用自己的 DeepSeek API Key 跑 Claude Code 的朋友。

配置后，直接输入：

```bash
claude
```

就会走 DeepSeek 官方 Anthropic 兼容接口：

```text
https://api.deepseek.com/anthropic
```

默认模型：

- 主模型：`deepseek-v4-pro[1m]`
- 快速/子任务模型：`deepseek-v4-flash`

## 安装前准备

先安装 Node.js LTS：

```text
https://nodejs.org/
```

安装后重新打开终端，确认能运行：

```bash
npm --version
```

## macOS 安装

把 `install-mac.sh` 发给朋友。

朋友在脚本所在目录运行：

```bash
chmod +x install-mac.sh
./install-mac.sh
```

脚本会让他输入一次 DeepSeek API Key。输入时屏幕不会显示，这是正常的。

配置完成后，重新打开终端，运行：

```bash
claude
```

测试命令：

```bash
claude -p "你好，只回答 OK"
```

macOS 会把 API Key 保存到 Keychain，不会明文写进 shell 配置。

## Windows 安装

把 `install-windows.ps1` 发给朋友。

朋友在脚本所在目录打开 PowerShell，运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

脚本会让他输入一次 DeepSeek API Key。输入时屏幕不会显示，这是正常的。

配置完成后，重新打开 PowerShell 或 Windows Terminal，运行：

```powershell
claude
```

测试命令：

```powershell
claude -p "你好，只回答 OK"
```

Windows 会把 API Key 用当前用户的 DPAPI 加密后保存到：

```text
%USERPROFILE%\.claude\deepseek-api-key.secret
```

这个文件只能由当前 Windows 用户解密。

如果 Windows 报 `ParserError`、`UnexpectedToken`，或者脚本里的中文显示成乱码，说明拿到的是旧版脚本。请重新使用新版 `install-windows.ps1`。新版脚本本体是纯英文/ASCII，专门避开 Windows PowerShell 5.1 的中文编码解析问题。

如果运行 `claude` 时看到：

```text
apiKeyHelper failed
ConvertTo-SecureString
```

也说明拿到的是旧版脚本生成的 key 文件。请重新使用新版 `install-windows.ps1` 跑一遍，它会覆盖坏掉的 `%USERPROFILE%\.claude\deepseek-api-key.secret`。

## 常见问题

### 1. 提示找不到 npm

说明还没安装 Node.js LTS，或者安装后没有重新打开终端。

下载地址：

```text
https://nodejs.org/
```

### 2. 提示模型不存在

通常是 `~/.claude/settings.json` 或 `%USERPROFILE%\.claude\settings.json` 里残留了别的平台配置。

重新运行本脚本会自动备份旧配置并写入 DeepSeek 配置。

### 3. 出现 Auth conflict 黄色提示

说明同时设置了 `ANTHROPIC_AUTH_TOKEN` 和 `apiKeyHelper`。

删除终端环境变量里的 `ANTHROPIC_AUTH_TOKEN`，或者重新打开终端后再试：

```bash
unset ANTHROPIC_AUTH_TOKEN
```

Windows PowerShell：

```powershell
Remove-Item Env:ANTHROPIC_AUTH_TOKEN
```

### 4. 想换 API Key

macOS 重新运行：

```bash
./install-mac.sh
```

Windows 重新运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

脚本会覆盖保存的新 key。
