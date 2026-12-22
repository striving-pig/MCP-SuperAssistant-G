# Gemini WebCodex 工作空间

这个工作空间包含 MCP SuperAssistant G Chrome 扩展源码、WebCodex 启动器和部署文档。扩展源码位于 vendor/MCP-SuperAssistant-G。

## 一键启动

首次启动前，请安装 Node.js 22.13 或更高版本、Google Chrome 和 WebCodex Desktop。打开 WebCodex Desktop，完成登录，并添加至少一个本地 Git 项目。

macOS 或 Linux：

    ./start-gemini-webcodex.sh

Windows PowerShell：

    Set-ExecutionPolicy -Scope Process Bypass
    .\\start-gemini-webcodex.ps1

默认模式会注册并启动 WebCodex Server、Runner 和本地 MCP Proxy。Gemini 侧栏连接地址是 http://localhost:3006/sse。

## 完整部署文档

请阅读 vendor/MCP-SuperAssistant-G/DEPLOY_WINDOWS_MACOS.md。

## 启动模式

    MCP_WEBCODEX_MODE=headless ./start-gemini-webcodex.sh
    MCP_WEBCODEX_MODE=proxy ./start-gemini-webcodex.sh
    MCP_WEBCODEX_MODE=foreground ./start-gemini-webcodex.sh

Windows PowerShell：

    $env:MCP_WEBCODEX_MODE = 'proxy'
    .\\start-gemini-webcodex.ps1

工作空间不会提交 WebCodex token、运行日志、PID 文件、Node 依赖或构建产物。
