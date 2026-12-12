#!/usr/bin/env bash
# 把本仓库的运行环境建好：env.sh、.venv、各缓存目录。重复执行安全。
set -euo pipefail
cd "$(dirname "$0")"

cat > env.sh <<'EOF'
WS="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
mkdir -p "$WS/.tmp"

export UV_CACHE_DIR="$WS/.uv/cache"
export UV_TOOL_DIR="$WS/.uv/tools"
export UV_TOOL_BIN_DIR="$WS/.uv/bin"
export UV_PYTHON_INSTALL_DIR="$WS/.uv/python"
export NVM_DIR="$WS/.nvm"
export npm_config_cache="$WS/.npm-cache"
# pnpm 的 store 目录；npm 会因此多打一行 unknown config 警告，可忽略
export npm_config_store_dir="$WS/.pnpm"
export TMPDIR="$WS/.tmp"
export PATH="$UV_TOOL_BIN_DIR:$WS/tools/bin:$PATH"
EOF

mkdir -p .uv/cache .uv/tools .uv/bin .uv/python \
         .nvm .npm-cache .pnpm tools/bin .tmp

. ./env.sh
if [ ! -x .venv/bin/python ]; then
  # 建 venv 这一步临时放开解释器安装目录：uv 才能看到你已装的全局解释器
  # （如 3.12）直接复用，不触发下载；之后的新解释器仍装进 .uv/python。
  env -u UV_PYTHON_INSTALL_DIR uv venv .venv
fi
. .venv/bin/activate

printf 'WS         %s\n' "$WS"
printf 'python     %s  %s\n' "$(python -V 2>&1)" "$(command -v python)"
printf 'node       %s\n' "$(node -v)"
printf 'npm        %s\n' "$(npm -v)"
printf 'uv cache   %s\n' "$UV_CACHE_DIR"
printf 'uv python  %s\n' "$UV_PYTHON_INSTALL_DIR"
printf 'TMPDIR     %s\n' "$TMPDIR"
