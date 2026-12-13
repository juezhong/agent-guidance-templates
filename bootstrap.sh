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

. "$WS/.venv/bin/activate"
EOF

mkdir -p .uv/cache .uv/tools .uv/bin .uv/python \
         .nvm .npm-cache .pnpm tools/bin .tmp

if [ ! -x .venv/bin/python ]; then
  # 只为这一条命令指定仓库内缓存与临时目录，避免写到仓库外；
  # 临时放开解释器安装目录，让 uv 复用已装的全局解释器，不触发下载。
  env -u UV_PYTHON_INSTALL_DIR \
      UV_CACHE_DIR="$PWD/.uv/cache" \
      TMPDIR="$PWD/.tmp" \
      uv venv .venv
fi

printf 'WS         %s\n' "$PWD"
printf 'python     %s  %s\n' "$("$PWD/.venv/bin/python" -V 2>&1)" "$PWD/.venv/bin/python"
printf 'node       %s\n' "$(node -v)"
printf 'npm        %s\n' "$(npm -v)"
printf 'uv cache   %s\n' "$PWD/.uv/cache"
printf 'uv python  %s\n' "$PWD/.uv/python"
printf 'TMPDIR     %s\n' "$PWD/.tmp"
