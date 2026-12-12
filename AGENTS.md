# AGENTS.md

## 密封边界

代码、依赖、缓存、临时文件、下载的工具，全部落在本仓库根目录以内；根目录以外默认只读。
确需写到根目录外（`~`、`/opt/homebrew`、`/usr/local`、`/etc`、系统 Python）时，先说明原因、征得用户同意再动手。

## 每条命令先 `. ./env.sh`

每条需要环境的命令前先执行 `. ./env.sh`（shell 状态不跨命令保留）。

### 重建 env.sh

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

## Python 环境

```bash
. ./env.sh
uv venv .venv
. .venv/bin/activate
uv pip install <pkg>
```

## Node 环境

node / npm 已在 PATH，直接用。

## 目录约定

- Python 环境与包：`.venv/`
- uv 缓存与全局工具：`.uv/`
- Node 版本：`.nvm/versions/node/`
- npm / pnpm 缓存：`.npm-cache/`、`.pnpm/`
- 第三方工具：`tools/<name>/`
- 临时文件：`$TMPDIR`
- 任务产出：根目录下该任务自己的文件夹

其他工具装到 `$WS` 子目录，路径写进 `env.sh`。

## 收尾自检

任务结束、交付前逐条核对；任一为"否"，先修正再继续。

1. 密封边界：本轮所有写入都在根目录内，或已征得用户同意？
2. 环境：需要环境的命令都先 `. ./env.sh`，Python 只装在 `.venv/`？
3. 缓存与工具：都落在 `.uv/`、`.nvm/`、`.npm-cache/`、`.pnpm/`、`tools/`？
4. 临时文件：只写在 `$TMPDIR`，且不再需要的已清理？
5. 产出：放在根目录下本任务自己的文件夹？
