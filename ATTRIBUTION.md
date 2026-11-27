# ATTRIBUTION

本仓库**不是原创作品集**，是把以下 7 个开源仓库的文本资产按写作流水线重新编排后的合集。
每个上游的 `LICENSE` 原样保存在 `LICENSE-UPSTREAM/`，使用 / 分发 / 商用前请以该许可证为准。
逐文件的来源映射见 `MANIFEST.json`。

抓取时间：2026-11-27。

---

## 1. PenglongHuang/chinese-novelist-skill

- 链接：https://github.com/PenglongHuang/chinese-novelist-skill
- 分支：`master` ｜ 抓取时 star ≈ 5.6k
- 许可证：MIT（见 `LICENSE-UPSTREAM/PenglongHuang-chinese-novelist-skill.LICENSE`）
- 拿了什么：`SKILL.md`、`references/`（flows 四阶段 + guides 12 篇写作指南）、`scripts/writing/`（字数校验、章节摘要、项目校验）
- 用在哪：`skills/01-open/`（主用开书）、`skills/03-characters/PenglongHuang/`、`shared/PenglongHuang-guides/`
- 没搬：`scripts/visual/`（本地书房前端）、`assets/`（截图和二维码）

## 2. tance-mang/chinese-webnovel-skills

- 链接：https://github.com/tance-mang/chinese-webnovel-skills
- 分支：`main` ｜ 抓取时 star ≈ 171，39 个 skill
- 许可证：MIT
- 拿了什么：39 个 `skills/*/SKILL.md` 中的 30 个、`references/` 全部 40 篇知识库、`templates/`
- 用在哪：`02-outline`、`03-characters`、`04-drafting`（两条线都用）、`05-memory`、`06-de-ai`、`07-review`、`shared/tance-mang-*`
- 没搬：`cli/`（独立终端版）、`exports/`（打包导出）、`docs/`、`tests/`
- 说明：`references/` 是全仓库最值钱的东西——题材库、钩子库、爽点四拍、敏感词表、剧本格式、连续性检查，基本是一套中文网文写作教科书。

## 3. zenstory-ai/oh-story-claudecode

- 链接：https://github.com/zenstory-ai/oh-story-claudecode
- 分支：`main` ｜ 抓取时 star ≈ 9.0k，14 个 skill
- 许可证：MIT
- 拿了什么：`skills/story-long-scan`、`story-long-analyze`、`story-long-write`、`story`、`story-import`、`story-deslop`、`story-review`
- 用在哪：`01-open`（扫榜 / 拆文）、`04-drafting/novel`、`05-memory`、`06-de-ai`、`07-review`
- 没搬：`skills/story-setup`（135 个文件的 7 款 Agent 部署器，DSH 用不上）、`story-cover`、`story-publish`、`story-short-*`、`browser-cdp`、`.agents/notes/`（723 个内部架构笔记）
- 说明：它的记忆是「用文件系统当记忆」——`追踪/_tracking-state.json` 统管状态卡、伏笔、角色状态和「作者真相 / 读者已知」双时间线，是本仓库记忆环节的主用。

## 4. xiaofeng-928/chinese-longnovel-skill

- 链接：https://github.com/xiaofeng-928/chinese-longnovel-skill
- 分支：`master` ｜ 抓取时 star ≈ 76，v2.2.0
- 许可证：见 `LICENSE-UPSTREAM/xiaofeng-928-chinese-longnovel-skill.LICENSE`
- 拿了什么：`prompts/` 中的大纲 / 正文 / 审查提示词、`references/` 中的上下文与一致性四篇、`scripts/` 中的校验脚本、`evals/evals.json`
- 用在哪：`02-outline`、`04-drafting/novel`、`05-memory`、`07-review`
- 说明：唯一把「事实锁 + SHA-256 + 章节事务链」做进写作流程的仓库。`validate_chapter_candidate.py`（43 KB）和 `validate_project.py`（30 KB）是代码级一致性校验，比纯提示词审查硬得多。

## 5. chaserr/novel-craft

- 链接：https://github.com/chaserr/novel-craft
- 分支：`main` ｜ 抓取时 star ≈ 7
- 许可证：见 `LICENSE-UPSTREAM/chaserr-novel-craft.LICENSE`
- 拿了什么：`skills/novel-write`（含 `reference/` 11 篇技法）、`novel-plan`、`novel-review`、`novel-sync`、`zh-novel-polish`、`templates/`、`agents/`（architect / auditor / memory）、`GUIDE.md`
- 用在哪：`02-outline`、`03-characters`、`04-drafting/novel`（主用正文）、`04-drafting/manju`（运镜 4 篇）、`05-memory`、`07-review`、`shared/`
- 说明：star 少但内容质量高。11 篇正文技法（运镜 / 感官 / 细节 / 心理 / 场景四字诀 / 信息密度 / 章末结构 / 画面感 / 期待值 / 情绪控制 / 把情节写厚）是**唯一同时适合两条线**的素材，A 线挑其中 4 篇做镜头化。

## 6. MrGeDiao/shuorenhua（说人话）

- 链接：https://github.com/MrGeDiao/shuorenhua
- 分支：`main` ｜ 抓取时 star ≈ 2.8k
- 许可证：见 `LICENSE-UPSTREAM/MrGeDiao-shuorenhua.LICENSE`
- 拿了什么：`skills/shuorenhua/SKILL.md`、`AGENTS.md`
- 用在哪：`06-de-ai/`
- 说明：偏「删套话、保事实、保口气」，适合把草稿改成能直接发出去的中文。对小说正文略偏公文味，所以只当**备份改法**，主力是下面这个。

## 7. larashero3-dotcom/lieflat-less-ai-tone

- 链接：https://github.com/larashero3-dotcom/lieflat-less-ai-tone
- 分支：`main` ｜ 抓取时 star ≈ 8.9k
- 许可证：见 `LICENSE-UPSTREAM/larashero3-dotcom-lieflat-less-ai-tone.LICENSE`
- 拿了什么：`SKILL.md`（28 KB）、`DETECT.md`、`references/semantic-criteria.md`、`scripts/`（`detect.py` 25 KB、`report.py` 22 KB、`check-structure.py`、`check-translationese.py`、`compare-human-ai.py`）、`RESEARCH.md`
- 用在哪：`06-de-ai/`（主用）
- 说明：两轮实测语料（1169 篇 / 约 520 万汉字 / 100+ 项指标）撑起来的去 AI 味 skill，流程是「先出带指标的检测报告 → 用户确认 → 最小改写 → 复测」。比禁用词表靠谱的地方在于它区分「该改的 AI 腔」和「不能误伤的正常表达」。

---

## 明确**没有**并入的上游

| 仓库 | 原因 |
|---|---|
| `zy-zmc/tianming-skill` | 许可证 CC BY-NC-SA 4.0（禁止商业使用），并进 MIT 合集会造成许可证混用；另外作者已转移主线到 `tianyan`。想用请单独装。 |
| `lornshrimp/Lorn.NovelWriteSkills` | 2145 个文件，主体是「AI科幻」一个题材的全套平台输出口径（18 个平台的版本），对本仓库通用性太低；想写科幻再单独 clone。 |
| `WindXRan/fanqie-radar` | 番茄榜单数据 MCP Server，是数据源不是写作 skill，且依赖外部接口。需要真实榜单数据时单独装。 |
| `blader/humanizer`（74k★） | 英文向的 AI 味清除，中文语感迁移效果差，中文场景用 6 / 7 号更准。英文创作时再上。 |
| `LifelongLazyLearner/qu-ai-wei`、`Hyacehila/humanizer-zh-next` | 中文去 AI 味的备选，功能与 shuorenhua / lieflat 重叠，留作替换件。 |
