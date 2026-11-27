# skills/ 索引（44 个）

`A` = 漫剧底本向 · `B` = 纯小说向 · `AB` = 两条都能用

## 01-open 开书（5）

| 路径 | 线 | 干什么 |
|---|---|---|
| `01-open/PenglongHuang-chinese-novelist-skill` | AB | 开书主流程。三层递进问答定题材/主角/爽点 → 生成大纲 → 逐章写 → 自动校验。v2.4.0，含 12 篇 writes guides（章节指南 33KB、扩写 39KB、钩子 20KB） |
| `01-open/zenstory-story-long-scan` | AB | 扫榜。抓榜单热题材、标签、开局套路，产出选题候选 |
| `01-open/zenstory-story-long-analyze` | AB | 拆文。把一本对标书拆成结构/节奏/爽点密度报告 |

## 02-outline 大纲（9）

| 路径 | 线 | 干什么 |
|---|---|---|
| `02-outline/chaserr-novel-plan` | B | 卷/章两级大纲，偏传统长篇结构 |
| `02-outline/tance-mang/start` | AB | 立项：题材定位、目标平台、核心卖点 |
| `02-outline/tance-mang/idea` | AB | 一句话故事与核心创意打磨 |
| `02-outline/tance-mang/outline` | AB | 分层大纲（总纲/卷纲/章纲） |
| `02-outline/tance-mang/spark` | AB | 灵感发散，卡开头时用 |
| `02-outline/tance-mang/shuangdian` | B | 爽点节拍表，按章排布打脸/升级/翻盘 |
| `02-outline/tance-mang/hook` | AB | 章末钩子配方（每章结尾那一句） |
| `02-outline/tance-mang/goldfinger` | B | 金手指设定（系统/异能/重生）的规则与限制 |
| `02-outline/tance-mang/title` | AB | 书名/章节名生成 |

> `02-outline/xiaofeng-928/` 是**提示词包**不是 skill：大纲生成、分阶段大纲细化（35KB）、黄金三章微操细纲、规划窗口准备。没有 `SKILL.md`，直接把 md 内容贴进对话用。

## 03-characters 人设（5）

| 路径 | 线 | 干什么 |
|---|---|---|
| `03-characters/tance-mang/character` | AB | 人设卡：欲望/恐惧/缺陷/口癖/关系 |
| `03-characters/tance-mang/dialogue` | AB | 对话量身：让每个角色说话方式不同 |
| `03-characters/tance-mang/world` | AB | 世界观设定（规则/势力/地理） |
| `03-characters/tance-mang/name` | AB | 人名/地名生成，避免出戏 |
| `03-characters/tance-mang/genre-style` | B | 分题材文风画像（都市/玄幻/悬疑…） |

## 04-drafting 正文（9）

| 路径 | 线 | 干什么 |
|---|---|---|
| `04-drafting/manju/tance-mang/script` | **A 主用** | 小说 → 剧本格式。场次头、出场人物、对白、动作分列，直接能拿去分镜 |
| `04-drafting/novel/chaserr-novel-write` | **B 主用** | 正文技法 11 篇：运镜、感官、细节、心理、场景四字诀、信息密度、章末结构、画面感、期待值、情绪控制、把情节写厚 |
| `04-drafting/novel/zenstory-story-long-write` | B | 长篇正文流水线（38 文件，最完整的一套） |
| `04-drafting/novel/tance-mang/draft` | B | 单章起草 |
| `04-drafting/novel/tance-mang/cowrite` | AB | 人机接力写：你给一句，它接一段 |
| `04-drafting/novel/tance-mang/expand` | AB | 扩写：把细纲一格扩成正文 |
| `04-drafting/novel/tance-mang/emotion` | AB | 情绪放大与压住，防止全程一个调 |
| `04-drafting/novel/tance-mang/warmth` | B | 温情/日常向质感 |
| `04-drafting/novel/tance-mang/annotate` | AB | 给正文加批注（哪里该删、哪里该补） |

> `04-drafting/novel/xiaofeng-928/` 也是提示词包：正文生成（20KB）、项目文风规范、范文结构与文风分析。

## 05-memory 记忆（4）

| 路径 | 线 | 干什么 |
|---|---|---|
| `05-memory/zenstory-story` | **AB 主用** | 记忆核心。`追踪/_tracking-state.json` 存状态卡/伏笔/角色状态/双时间线（作者真相 vs 读者已知） |
| `05-memory/zenstory-story-import` | AB | 把已有稿件导入成记忆基线（老书续写用） |
| `05-memory/tance-mang/memory` | AB | 项目记忆：书圣经、进度表、术语表 |
| `05-memory/chaserr-novel-sync` | AB | 章节写完回写同步（前情梳理、伏笔清单） |

> `05-memory/xiaofeng-928/` 是提示词包 + 脚本：长篇上下文与一致性、状态与总结、规划窗口与防抢跑（4 篇 md + `count_chars.py`）。

## 06-de-ai 去 AI 味（5）

| 路径 | 线 | 干什么 |
|---|---|---|
| `06-de-ai/lieflat-less-ai-tone` | **AB 主用** | 检测→报告→最小改写→复测。基于 1169 篇 / 520 万汉字 / 100+ 指标，附 `detect.py`、`report.py`、`check-translationese.py` |
| `06-de-ai/shuorenhua` | AB | 说人话。删套话、重复铺垫、绕弯句式，保事实与口气 |
| `06-de-ai/zenstory-story-deslop` | AB | 长篇专用 deslop，按章节批次处理 |
| `06-de-ai/tance-mang/deslop` | B | 网文向去味（中文网文腔） |
| `06-de-ai/tance-mang/human` | B | 人味：句长节奏、口语、留白 |

## 07-review 审核（7）

| 路径 | 线 | 干什么 |
|---|---|---|
| `07-review/zenstory-story-review` | AB | 章节评审（20 文件），结构化打分 + 修改建议 |
| `07-review/chaserr-novel-review` | B | 文学性评审：视角、节奏、逻辑、人物一致性 |
| `07-review/chaserr-zh-novel-polish` | AB | 中文润色（11.7KB 单文件，最轻） |
| `07-review/tance-mang/review` | AB | 综合审核（含敏感词与平台合规） |
| `07-review/tance-mang/continuity` | **AB 必用** | 连续性检查：时间/地点/物件/谁知道什么 |
| `07-review/tance-mang/proofread` | AB | 校对：错别字、标点、重复词 |
| `07-review/tance-mang/aidetect` | AB | AI 味检测打分（配合 06 环节用） |

> `07-review/xiaofeng-928/scripts/` 是硬校验脚本，不进 skill：
> `python validate_chapter_candidate.py <章节.md>` / `python validate_project.py <项目目录>` / `原文重合检查.py` / `文风统计.py`。
> 这组脚本是**唯一能做客观拦截**的东西（字数、视角、原文重合、禁用词），建议当 CI 跑。

## shared/ 共享参考（51）

不装成 skill，写作时按需贴：
- `shared/PenglongHuang-guides/` 11 篇（章节指南、扩写、钩子、人物模板、大纲模板、对话、情节结构、书名、摘要）
- `shared/tance-mang-references/` 40 篇（剧本格式 `script-format.md`、敏感词 `sensitive-words.md`、连续性检查、AI 检测清单、人味、句长节奏、题材库、套路库、钩子库、对话库、名字库、视角指南、平台画像…）
- `shared/tance-mang-templates/` 3 篇（书圣经、进度、投稿记录）
- `shared/chaserr-novel-craft-GUIDE.md`（30KB 总纲）
- `shared/lieflat-ai-tone-RESEARCH.md`（25KB 去 AI 味方法论）
