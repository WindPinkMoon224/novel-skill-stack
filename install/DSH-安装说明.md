# 装到 DSH

## 一、一条命令

在仓库根目录执行：

```powershell
powershell -ExecutionPolicy Bypass -File install\install.ps1
```

它会：

1. 递归找出 `skills/` 下所有直接含 `SKILL.md` 的目录（本仓库当前有 **44 个**）；
2. 按 `novel-<模块>-<上游>` 重命名，例如
   `skills/01-open/PenglongHuang-chinese-novelist-skill` → `%USERPROFILE%\.dsh\skills\novel-01-open-PenglongHuang-chinese-novelist-skill`
3. 拷进去。**已存在就跳过**，加 `-Force` 才覆盖。
4. 加 `-WhatIf` 只打印不执行。

装完**重启 DSH 或重载 profile**，它才会重新扫描 skills 目录。

## 二、先别全装

30 个 skill 一次性全塞进去，模型每次选 skill 都在 30 个里挑，命中率会掉。建议**分两批**：

**第一批（最小可用，7 个）**

| 环节 | 装这个 |
|---|---|
| 01 开书 | `skills/01-open/PenglongHuang-chinese-novelist-skill` |
| 02 大纲 | `skills/02-outline/xiaofeng-928`（拷它的 `prompts/` 进项目，不一定要做成 skill） |
| 03 人设 | `skills/03-characters/tance-mang/character` |
| 04 正文 | `skills/04-drafting/novel/chaserr-novel-write` 或 `04-drafting/manju/tance-mang/script` |
| 05 记忆 | `skills/05-memory/zenstory-story` |
| 06 去AI味 | `skills/06-de-ai/lieflat-less-ai-tone` |
| 07 审核 | `skills/07-review/tance-mang/review` |

第一批装完先跑一本书的 3 章，看流水线通不通，再决定第二批。

**第二批（补齐）**：`tance-mang` 的其余 skill、`zenstory` 的扫榜 / 拆文 / deslop、`xiaofeng` 的校验脚本（脚本不需要做成 skill，直接 `python scripts/validate_project.py <项目目录>` 跑）。

## 三、SKILL.md 的 frontmatter 要求

DSH 认的 skill 就是一个目录 + 一个 `SKILL.md`，开头必须是 YAML frontmatter：

```markdown
---
name: novel-04-drafting-novel-chaserr-novel-write
description: 中文长篇正文写作技法（B 线纯小说）。当需要写/续写/重写小说章节、需要运镜、感官、心理、信息密度控制时使用。触发词：写正文、写这一章、续写、改写章节。
---

（正文指令）
```

要点：

- `name` 只能小写字母、数字、连字符，**必须和目录名一致**（`install.ps1` 已经按这个规则改名）。
- `description` 决定模型会不会选中它，**写成"什么时候用 + 触发词"**，不要写"这是一个写作工具"这种没信息量的。
- 上游很多 `SKILL.md` 的 frontmatter 是给 Claude Code 用的，字段基本兼容；如果 `name` 带中文或大写，DSH 会拒，装完检查一遍。

## 四、常见问题

| 现象 | 原因 / 处理 |
|---|---|
| 重启后看不到新 skill | 目录层级错了。必须是 `.dsh\skills\<name>\SKILL.md`，不能是 `.dsh\skills\<name>\<name>\SKILL.md` |
| skill 列表里名字是乱码 | 上游 `SKILL.md` 的 `name` 带中文，改成纯 ASCII 和目录名一致 |
| 模型不选这个 skill | `description` 写太虚。改成"任务场景 + 触发词" |
| 一条命令装完报 `UnauthorizedAccess` | 用 `-ExecutionPolicy Bypass` 再跑；或手动 `Copy-Item` 那几个目录 |
| `install.ps1` 中文乱码 | 本脚本故意纯 ASCII，不会乱码；`.md` 文档是 UTF-8，用支持 UTF-8 的编辑器看 |

## 五、不装 skill 也能用

`shared/`、`references/`、`profiles/`、`schemas/` 都是纯 md，直接把这些文件内容贴进对话就能用，不需要任何安装。
**装 skill 只是让模型自己想起来去加载它们。**
