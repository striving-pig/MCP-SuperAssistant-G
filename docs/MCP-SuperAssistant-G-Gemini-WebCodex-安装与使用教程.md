# MCP SuperAssistant G + Gemini + WebCodex 使用教程

## 组件关系

Gemini 网页端 -> MCP SuperAssistant G Chrome 扩展 -> 本地 MCP Proxy -> WebCodex Server / Runner -> 当前选中的本地 Git 项目。

Gemini 网页负责对话，扩展负责显示和确认工具调用，WebCodex 负责项目文件、命令和权限。WebCodex Desktop 负责登录和维护项目清单。

## 一键启动

首次启动前安装 Node.js 22.13 或更高版本、Google Chrome 和 WebCodex Desktop。打开 WebCodex Desktop，完成登录，并添加至少一个本地 Git 项目。

macOS 或 Linux：

    cd /path/to/mcp
    ./start-gemini-webcodex.sh

Windows PowerShell：

    cd C:\\Tools\\mcp
    Set-ExecutionPolicy -Scope Process Bypass
    .\\start-gemini-webcodex.ps1

脚本默认调用仓库内 scripts/webcodex/start-mcp-webcodex.mjs --install-headless，不会读取旧版固定路径，也不会把 token 写入工作空间。

如果 WebCodex Desktop 自己负责启动 Server 和 Runner，只启动 Proxy：

    MCP_WEBCODEX_MODE=proxy ./start-gemini-webcodex.sh

## 打包 Chrome 扩展

源码位于 vendor/MCP-SuperAssistant-G。从源码打包：

    cd vendor/MCP-SuperAssistant-G
    corepack enable
    corepack prepare pnpm@9.15.1 --activate
    pnpm install
    pnpm zip

如果 Corepack 不可用：

    npm install --global pnpm@9.15.1
    pnpm install
    pnpm zip

把 dist-zip/ 中最新 ZIP 解压，在 Chrome 的 chrome://extensions/ 打开开发者模式，选择“加载已解压的扩展程序”。

## 连接 Gemini

打开 https://gemini.google.com/app，刷新页面，在扩展侧栏连接设置中选择 SSE，填入 http://localhost:3006/sse。

点击 Connect，确认 Tools 页面出现 WebCodex 工具，并保持手动确认工具调用。

## 项目选择

WebCodex Desktop 中添加的项目会出现在 Gemini 侧栏的 WebCodex 项目选择器中。选择项目后，侧栏应显示项目名称和完整路径，扩展会发送项目标识并重新连接 MCP。切换后先调用 list_projects 或读取文件验证路径，再执行修改。

如果新项目没有出现，重新启动 Proxy 或刷新扩展连接。扩展重新加载后必须刷新 Gemini 标签页。

## 停止和排障

取消后台自启动：

    node vendor/MCP-SuperAssistant-G/scripts/webcodex/start-mcp-webcodex.mjs --uninstall

只保留一种启动方式，避免同时运行多个 Proxy。扩展出现 Extension context invalidated 时，在 chrome://extensions/ 重新加载扩展并刷新 Gemini。
