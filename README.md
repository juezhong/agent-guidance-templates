# Agent Guidance Templates

给 coding agent 用的工作区引导文件模板：`AGENTS.md`（跨工具标准）+ `CLAUDE.md`（软引用指针）+ `bootstrap.sh`（一键建环境）。

## 快速开始

```bash
mkdir my-workspace && cd my-workspace
cp /path/to/agent-guidance-templates/{AGENTS.md,CLAUDE.md,bootstrap.sh} .
./bootstrap.sh
```

`bootstrap.sh` 的输出就是验收单：工作区路径、Python / Node / npm 版本、各缓存目录位置。

## 文件

| 文件 | 作用 |
|---|---|
| `AGENTS.md` | 唯一真源：密封边界、环境约定、目录约定、收尾自检 |
| `CLAUDE.md` | 一行 `@AGENTS.md`，Claude Code 的入口指针 |
| `bootstrap.sh` | 生成 `env.sh`、`.venv`，建好全部缓存目录 |

## bootstrap.sh 做了什么

1. 写 `env.sh`：uv 缓存、Python 安装目录、npm / pnpm 缓存、`TMPDIR` 全部指向工作区内
2. 建目录：`.uv/` `.nvm/` `.npm-cache/` `.pnpm/` `tools/` `.tmp/`
3. 建 `.venv`：优先复用 uv 已装的全局解释器，不触发下载
4. 打印路径与版本；重复执行安全

依赖：bash、uv、node。

## 两个设计约定

- **密封边界**：代码、依赖、缓存、临时文件全部落在工作区根目录内，根目录外只读；确需外写先征得同意
- **单真源**：`env.sh` 由 `bootstrap.sh` 生成，不手改；模板只维护这一份

## 版本历史

v1 → v2 → v3 的演进可直接看提交历史，现行文件始终是工作区里的那一份。

## 许可

[PolyForm Noncommercial 1.0.0](LICENSE)：允许个人使用、修改、分发；**禁止商业用途**。
