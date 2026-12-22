$ErrorActionPreference = 'Stop'
$workspaceRoot = $PSScriptRoot
$repoRoot = Join-Path $workspaceRoot 'vendor\MCP-SuperAssistant-G'
$launcher = Join-Path $repoRoot 'scripts\webcodex\start-mcp-webcodex.mjs'
$mode = if ($env:MCP_WEBCODEX_MODE) { $env:MCP_WEBCODEX_MODE } else { 'headless' }
if (-not (Get-Command node -ErrorAction SilentlyContinue)) { throw '未找到 Node.js 22.13 或更高版本。' }
if (-not (Test-Path -LiteralPath $launcher)) { throw "找不到 WebCodex 启动器：$launcher" }
switch ($mode) {
  'headless' { & node $launcher '--install-headless' }
  'proxy' { & node $launcher '--install-proxy' }
  'foreground' { & node $launcher; exit $LASTEXITCODE }
  default { throw 'MCP_WEBCODEX_MODE 只能是 headless、proxy 或 foreground。' }
}
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Start-Process 'https://gemini.google.com/app'
Write-Host '启动完成。Gemini MCP 连接地址：http://localhost:3006/sse' -ForegroundColor Green
