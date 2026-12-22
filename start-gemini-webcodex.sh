#!/usr/bin/env bash
set -euo pipefail
WORKSPACE_ROOT="$(cd -- "$(dirname -- "\${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$WORKSPACE_ROOT/vendor/MCP-SuperAssistant-G"
LAUNCHER="$REPO_ROOT/scripts/webcodex/start-mcp-webcodex.mjs"
MODE="\${MCP_WEBCODEX_MODE:-headless}"
if ! command -v node >/dev/null 2>&1; then echo '未找到 Node.js 22.13 或更高版本。' >&2; exit 1; fi
if [[ ! -f "$LAUNCHER" ]]; then echo "找不到 WebCodex 启动器：$LAUNCHER" >&2; exit 1; fi
case "$MODE" in
  headless) node "$LAUNCHER" --install-headless ;;
  proxy) node "$LAUNCHER" --install-proxy ;;
  foreground) node "$LAUNCHER" ; exit 0 ;;
  *) echo 'MCP_WEBCODEX_MODE 只能是 headless、proxy 或 foreground。' >&2; exit 2 ;;
esac
if command -v open >/dev/null 2>&1; then open 'https://gemini.google.com/app' >/dev/null 2>&1 || true; fi
echo '启动完成。Gemini MCP 连接地址：http://localhost:3006/sse'
