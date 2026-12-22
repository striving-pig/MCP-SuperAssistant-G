# MCP SuperAssistant G + WebCodex 一键部署教程

本文从空目录开始，完成以下流程：

1. 克隆带 WebCodex 项目切换功能的分支。
2. 安装 Node.js、pnpm 和项目依赖。
3. 打包 Chrome 扩展。
4. 安装并登录 WebCodex Desktop。
5. 添加本地项目。
6. 启动 WebCodex Server、Runner 和本地 MCP Proxy。
7. 在 Gemini 网页中连接扩展。

WebCodex Desktop 使用官方安装包，本仓库只修改 MCP SuperAssistant Chrome 扩展和本地启动脚本。

## 一、准备工作

### 账号和软件

- GitHub 账号需要有仓库读取权限。
- Google Chrome。
- Gemini 账号，并能打开 `https://gemini.google.com/`。
- WebCodex Desktop，下载地址为 <https://github.com/yyjeqhc/webcodex/releases>。
- Node.js 22.13 或更高版本。仓库的 `package.json` 已声明此版本要求。

首次使用 WebCodex 时，必须打开 Desktop、完成登录，并添加至少一个本地 Git 项目。

### 克隆仓库

当前功能分支是 `feat/webcodex-project-switching`。

```bash
git clone -b feat/webcodex-project-switching \
  git@github-striving-pig:striving-pig/MCP-SuperAssistant-G.git
cd MCP-SuperAssistant-G
```

如果本机没有 `github-striving-pig` SSH 别名，使用标准地址：

```bash
git clone -b feat/webcodex-project-switching \
  git@github.com:striving-pig/MCP-SuperAssistant-G.git
cd MCP-SuperAssistant-G
```

确认分支：

```bash
git branch --show-current
```

输出应为：

```text
feat/webcodex-project-switching
```

## 二、安装依赖和打包扩展

### macOS

安装 Node.js 后，在仓库目录执行：

```bash
node --version
corepack enable
corepack prepare pnpm@9.15.1 --activate
pnpm --version
pnpm install
pnpm zip
```

如果 `corepack` 不可用，改用 npm 安装指定版本的 pnpm：

```bash
npm install --global pnpm@9.15.1
pnpm install
pnpm zip
```

### Windows PowerShell

在 PowerShell 中执行：

```powershell
node --version
corepack enable
corepack prepare pnpm@9.15.1 --activate
pnpm --version
pnpm install
pnpm zip
```

如果 `corepack` 不可用，改用 npm 安装指定版本的 pnpm：

```powershell
npm install --global pnpm@9.15.1
pnpm install
pnpm zip
```

打包成功后，在 `dist-zip/` 目录找到最新的扩展 ZIP。把它解压到固定目录，后面在 Chrome 中加载解压后的目录。

如果只需要重新打包扩展，后续在仓库目录执行：

```bash
pnpm zip
```

## 三、安装 WebCodex Desktop 并添加项目

1. 从 <https://github.com/yyjeqhc/webcodex/releases> 下载与你的系统匹配的安装包。
2. 安装并启动 WebCodex Desktop。
3. 登录 Gemini 或 WebCodex 要求的账号。
4. 点击“添加本机项目”，选择要交给 MCP 工具操作的本地 Git 项目。
5. 确认项目在 WebCodex Desktop 的项目列表中出现。

可以添加多个项目。Gemini 侧栏的项目选择器会从 WebCodex Desktop 的项目清单读取这些项目。

## 四、macOS 一键启动

### 推荐方式：无界面自启动

在仓库根目录执行：

```bash
node scripts/webcodex/start-mcp-webcodex.mjs --install-headless
```

第一次运行前，必须先打开 WebCodex Desktop 完成登录并添加项目。之后可以退出 Desktop，使用这个无界面模式。

该命令会注册 `launchd` 后台任务，在登录 macOS 后启动 WebCodex Server、Runner 和本地 Proxy。默认 Proxy 地址为：

```text
http://localhost:3006/sse
```

仓库路径需要保持不变，因为后台任务会记录脚本路径。

### 前台启动

调试或临时使用时执行：

```bash
node scripts/webcodex/start-mcp-webcodex.mjs
```

保持当前终端窗口打开。

### 只让 Proxy 后台启动

如果 WebCodex Desktop 自己负责启动 Server 和 Runner，执行：

```bash
node scripts/webcodex/start-mcp-webcodex.mjs --install-proxy
```

### 取消 macOS 自启动

```bash
node scripts/webcodex/start-mcp-webcodex.mjs --uninstall
```

日志目录：

```text
~/Library/Logs/mcp-superassistant/
```

如果脚本找不到 WebCodex 运行时，可以指定 Desktop 路径：

```bash
WEBCODEX_RUNTIME_DIR="/Applications/WebCodex Desktop.app" \
node scripts/webcodex/start-mcp-webcodex.mjs --install-headless
```

## 五、Windows 一键启动

### 推荐方式：登录后后台自启动

在 PowerShell 中进入仓库根目录：

```powershell
cd C:\Tools\MCP-SuperAssistant-G
```

运行：

```powershell
node .\scripts\webcodex\start-mcp-webcodex.mjs --install-headless
```

第一次运行前，必须先打开 WebCodex Desktop 完成登录并添加项目。之后可以退出 Desktop，使用这个无界面模式。

如果 PowerShell 脚本策略影响 Node 命令，不需要修改系统策略。直接使用上面的 `node` 命令即可。

该命令会注册 Windows 计划任务，在登录后启动 WebCodex Server、Runner 和本地 Proxy。仓库目录需要保持不变。

### 前台启动

调试或临时使用时执行：

```powershell
node .\scripts\webcodex\start-mcp-webcodex.mjs
```

保持当前 PowerShell 窗口打开。

### 只让 Proxy 后台启动

如果 WebCodex Desktop 自己负责启动 Server 和 Runner，执行：

```powershell
node .\scripts\webcodex\start-mcp-webcodex.mjs --install-proxy
```

### 取消 Windows 自启动

```powershell
node .\scripts\webcodex\start-mcp-webcodex.mjs --uninstall
```

日志目录：

```text
%USERPROFILE%\mcp-superassistant\
```

## 六、Chrome 扩展和 Gemini 连接

1. 打开 Chrome 的 `chrome://extensions/`。
2. 打开右上角“开发者模式”。
3. 点击“加载已解压的扩展程序”。
4. 选择从 `dist-zip/` 中解压出来的扩展目录。
5. 打开 <https://gemini.google.com/> 并刷新页面。
6. 打开 MCP SuperAssistant 侧栏。
7. 在服务器连接设置中选择 `SSE`。
8. 填入：

   ```text
   http://localhost:3006/sse
   ```

9. 点击 Connect。
10. 在 Tools 页面确认 WebCodex 工具已经出现。
11. 保持工具调用确认模式为手动确认。

## 七、选择和切换本地项目

连接成功后，侧栏的 WebCodex 项目区域会显示：

- 当前项目名称。
- 当前项目完整本地路径。
- 可选项目列表。

切换步骤：

1. 打开项目下拉框。
2. 选择另一个 WebCodex 项目。
3. 等待 MCP 自动重连。
4. 确认侧栏名称和完整路径已经更新。
5. 使用只读工具验证，例如 `list_projects` 或读取文件。

如果刚在 WebCodex Desktop 中新增了项目，重新启动 Proxy 或刷新扩展连接，让 Proxy 重新读取项目清单。

## 八、连接验证

### 检查 Proxy 端口

macOS：

```bash
nc -z 127.0.0.1 3006 && echo 'Proxy 正在监听 3006'
```

Windows PowerShell：

```powershell
Test-NetConnection 127.0.0.1 -Port 3006
```

SSE 是长连接接口，直接用 `curl` 或 `Invoke-WebRequest` 访问可能一直等待。端口检查成功后，再以 Gemini 侧栏的 Connect 结果作为 MCP 连接验证。

浏览器侧栏连接成功后，Tools 页面应当出现 WebCodex 工具。

### 检查 Windows 计划任务

```powershell
Get-ScheduledTask -TaskPath '\' -TaskName 'McpSuperAssistantWebCodex' -ErrorAction SilentlyContinue | Select-Object TaskName,State
Get-ScheduledTaskInfo -TaskPath '\' -TaskName 'McpSuperAssistantWebCodex' -ErrorAction SilentlyContinue | Select-Object LastRunTime,LastTaskResult
```

### 检查 macOS LaunchAgent

```bash
launchctl list | grep -i mcpsuperassistant
```

## 九、常见问题

### 侧栏没有项目

确认 WebCodex Desktop 已登录并添加项目，然后重启 Proxy：

```bash
node scripts/webcodex/start-mcp-webcodex.mjs
```

Windows 使用对应的 PowerShell 路径。

### 扩展显示 `Extension context invalidated`

在 `chrome://extensions/` 点击扩展的“重新加载”，然后刷新 Gemini 标签页。

### 页面反复刷新或请求频率很高

只保留一个 Proxy 实例和一种自启动方式。不要同时运行前台 Proxy、`--install-headless` 任务和 `--install-proxy` 任务。

### WebCodex 工具调用失败

按以下顺序检查：

1. WebCodex Desktop 已登录。
2. 项目仍在 Desktop 项目列表中。
3. 本地 Proxy 正在监听 `3006`。
4. Gemini 侧栏连接地址为 `http://localhost:3006/sse`。
5. 项目切换后侧栏显示的路径是目标项目。
6. 查看 macOS 的 `~/Library/Logs/mcp-superassistant/` 或 Windows 的 `%USERPROFILE%\mcp-superassistant\` 日志。

## 十、每日使用

完成 `--install-headless` 后，通常只需要：

1. 登录系统。
2. 打开 Chrome 和 Gemini。
3. 确认扩展侧栏已连接。
4. 选择 WebCodex 项目。
5. 通过 Gemini 对话操作当前项目。

Gemini 负责对话，MCP SuperAssistant 负责网页侧栏和工具转发，WebCodex 负责本地项目、命令执行和权限控制。
