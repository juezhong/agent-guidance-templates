# AGENTS.md

工作区是密封的：代码、依赖、缓存、临时文件、下载的工具全部落在仓库根目录以内，根目录以外只读。

## 开 shell

```bash
. ./env.sh
```

## env.sh 丢了

```bash
cat > env.sh <<'EOF'
WS="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
mkdir -p "$WS/.tmp"

export UV_CACHE_DIR="$WS/.uv/cache"
export UV_TOOL_DIR="$WS/.uv/tools"
export UV_TOOL_BIN_DIR="$WS/.uv/bin"
export NVM_DIR="$WS/.nvm"
export npm_config_cache="$WS/.npm-cache"
export npm_config_store_dir="$WS/.pnpm"
export TMPDIR="$WS/.tmp"
export PATH="$UV_TOOL_BIN_DIR:$WS/tools/bin:$PATH"
EOF
```

## Python

```bash
. ./env.sh
uv venv .venv
. .venv/bin/activate
uv pip install <pkg>
```

## Node

node / npm 已在 PATH，直接用。

## 放哪

- Python 环境与包：`.venv/`
- uv 缓存与全局工具：`.uv/`
- Node 版本：`.nvm/versions/node/`
- npm / pnpm 缓存：`.npm-cache/`、`.pnpm/`
- 第三方工具：`tools/<name>/`
- 临时文件：`$TMPDIR`
- 任务产出：根目录下该任务自己的文件夹

其他工具装到 `$WS` 子目录，路径写进 `env.sh`。

## 根目录外只读

不写 `~`、`/opt/homebrew`、`/usr/local`、`/etc`、系统 Python。系统级安装先问用户。
