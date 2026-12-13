# AGENTS.md

## 密封边界

代码、依赖、缓存、临时文件、下载的工具，全部落在本仓库根目录以内；根目录以外默认只读。
确需写到根目录外（`~`、`/opt/homebrew`、`/usr/local`、`/etc`、系统 Python）时，先说明原因、征得用户同意再动手。

## 环境

首次进入仓库或环境缺失时执行：

```bash
./bootstrap.sh
```

它生成 `env.sh`、`.venv` 与全部缓存目录，末尾打印路径与版本——输出即验收，重复执行安全。`env.sh` 由脚本生成，不手改。

解释器：建 venv 时复用 uv 已装的全局解释器（如 3.12）；`uv python install` 等新下载落在 `.uv/python/`。

之后 shell 状态不跨命令保留，**每条 Bash 命令都必须以 `. ./env.sh && ` 开头**。需要 Python 时用 `python`，不用 `python3`；Python 包一律 `uv pip install <pkg>`。环境只靠这条前缀，不用 hook 或 `~/.zshenv`。

## Node 环境

node / npm 已在 PATH，直接用。

## 目录约定

- Python 环境与包：`.venv/`
- uv 缓存、解释器与全局工具：`.uv/`
- Node 版本：`.nvm/versions/node/`
- npm / pnpm 缓存：`.npm-cache/`、`.pnpm/`
- 第三方工具：`tools/<name>/`
- 临时文件：`$TMPDIR`
- 任务产出：根目录下该任务自己的文件夹

其他工具装到 `$WS` 子目录，路径写进 `bootstrap.sh` 里的 env.sh 模版。

## 收尾自检

任务结束、交付前逐条核对；任一为"否"，先修正再继续。

1. 密封边界：本轮所有写入都在根目录内，或已征得用户同意？
2. 环境：需要环境的命令都先 `. ./env.sh`，Python 只装在 `.venv/`？
3. 缓存与工具：都落在 `.uv/`、`.nvm/`、`.npm-cache/`、`.pnpm/`、`tools/`？
4. 临时文件：只写在 `$TMPDIR`，且不再需要的已清理？
5. 产出：放在根目录下本任务自己的文件夹？
6. 命令前缀：每条 Bash 命令都以 `. ./env.sh &&` 开头，且没有裸 `python3`？
