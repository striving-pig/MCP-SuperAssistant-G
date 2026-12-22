$ErrorActionPreference = 'Stop'
$launcher = Join-Path $PSScriptRoot 'vendor\MCP-SuperAssistant-G\scripts\webcodex\start-mcp-webcodex.mjs'
if (-not (Get-Command node -ErrorAction SilentlyContinue)) { throw '未找到 Node.js，无法移除 WebCodex 自启动任务。' }
if (-not (Test-Path -LiteralPath $launcher)) { throw "找不到 WebCodex 启动器：$launcher" }
& node $launcher '--uninstall'
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$patterns = @('webcodex-server', 'webcodex-runner', 'mcp-superassistant-proxy')
Get-CimInstance Win32_Process -ErrorAction SilentlyContinue | Where-Object {
  $line = $_.CommandLine
  $line -and ($patterns | Where-Object { $line -match [regex]::Escape($_) })
} | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Write-Host 'WebCodex 自启动、Server、Runner 和 MCP Proxy 已停止。' -ForegroundColor Green
