#!/usr/bin/env bash
set -euo pipefail
WORKSPACE_ROOT="$(cd -- "$(dirname -- "\${BASH_SOURCE[0]}")" && pwd)"
LAUNCHER="$WORKSPACE_ROOT/vendor/MCP-SuperAssistant-G/scripts/webcodex/start-mcp-webcodex.mjs"
if ! command -v node >/dev/null 2>&1; then
  echo '未找到 Node.js，无法移除 WebCodex 自启动任务。' >&2
  exit 1
fi
if [[ ! -f "$LAUNCHER" ]]; then
  echo "找不到 WebCodex 启动器：$LAUNCHER" >&2
  exit 1
fi
node "$LAUNCHER" --uninstall
pkill -f 'webcodex-server' 2>/dev/null || true
pkill -f 'webcodex-runner' 2>/dev/null || true
pkill -f 'mcp-superassistant-proxy' 2>/dev/null || true
echo 'WebCodex 自启动、Server、Runner 和 MCP Proxy 已停止。'
