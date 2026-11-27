# novel-skill-stack

> 中文小说 / 漫剧底本 **双线** AI 创作 skill 合集。
> 7 个上游开源仓库合并、按「开书 → 大纲 → 人设 → 正文 → 记忆 → 去AI味 → 审核」七环节重新编排。
> 不是简单堆一起：每个环节都指定了**主用**和**备份**，交接物（角色卡 / 细纲 / 追踪状态）是打通的。

---

## 一、这是什么

一套给编程 Agent（DSH / Claude Code / Codex CLI / Cursor …）用的**写作流水线资产**，不是 SaaS，不是提示词合集。

- 上游全是能落到文件系统的 skill：`SKILL.md` + `references/` + 少量 `scripts/` 校验脚本。
- 合并时只搬文本资产，图片、二进制、`node_modules`、测试夹具全部剔除。
- 每个上游的 `LICENSE` 原样保留在 `LICENSE-UPSTREAM/`，每个环节目录里都能查到出处。

**能干什么**：从一句灵感开始，让 Agent 依次产出「立意 → 总纲 → 分章细纲 → 角色卡 → 正文 → 自检 → 人味改写」，长篇写到几十万字仍能靠文件系统记忆续上。

---

## 二、两条输出线（本仓库的核心设计）

| | **A 线 · 漫剧底本** | **B 线 · 纯小说** |
|---|---|---|
| 目标 | 直接能拆成分镜的画面文本 | 正常长篇小说的文本质感 |
| 段落 | 短句、一句一个动作 | 长段落叙述、从句铺陈 |
| 心理描写 | 砍到最低，靠动作和对白外化 | 内心独白是主菜 |
| 对白 | 带说话人 + 情绪提示 + 景别建议 | 常规引号对白，节奏优先 |
| 描写 | 只写镜头拍得到的（光、位、表情） | 气味、触感、隐喻、通感全上 |
| 交付物 | `scene.json`（见 `schemas/scene.json`） | `chapter.md` |
| 契约文件 | `profiles/manju.md` | `profiles/novel.md` |

**同一个 skill 池，两套输出契约。** 切换方式是换 profile，不是换仓库。

去 AI 味（06）和审核（07）两条线共用同一批 skill——人味和逻辑一致性跟写不写分镜无关。真正分家的只有**正文（04）**，加上一点大纲粒度差异：A 线细纲要细到「每场戏」，B 线细到「每章」。

---

## 三、目录结构

```
novel-skill-stack/
├─ README.md                 本文件
├─ ATTRIBUTION.md            7 个上游的出处 / 许可证 / 拿了什么
├─ MANIFEST.json             每个文件从哪个上游哪个路径来（可机器校验）
├─ LICENSE-UPSTREAM/         上游 LICENSE 原样保留 ×7
├─ skills/
│  ├─ 01-open/               开书：选题、扫榜、拆文、三层问答
│  ├─ 02-outline/            大纲：总纲、分卷、分章细纲、黄金三章
│  ├─ 03-characters/         人设：角色卡、命名、世界观、人物档案
│  ├─ 04-drafting/
│  │   ├─ novel/             B 线：纯小说正文
│  │   └─ manju/             A 线：漫剧底本正文
│  ├─ 05-memory/             记忆：追踪状态、伏笔、状态仓库、上下文组装
│  ├─ 06-de-ai/              去 AI 味：量化检测 + 最小改写 + 复测
│  └─ 07-review/             审核：连续性、一致性、敏感词、章节校验脚本
├─ shared/                   跨环节共用的知识库（题材库、钩子库、语感、技巧）
├─ profiles/
│  ├─ novel.md               B 线输出契约
│  └─ manju.md               A 线输出契约
├─ schemas/
│  ├─ character.json         角色卡模板
│  ├─ scene.json             A 线分镜单元模板
│  ├─ outline.md             细纲模板
│  └─ continuity.md          连续性 / 伏笔表模板
└─ install/
   ├─ install.ps1            拷进 DSH skills 目录
   └─ DSH-安装说明.md        SKILL.md frontmatter 要求 + 排错
```

---

## 四、七环节用哪个（主用 / 备份）

| 环节 | 主用 | 备份 / 补充 | 为什么 |
|---|---|---|---|
| 01 开书 | `01-open/PenglongHuang-chinese-novelist-skill` | `zenstory-story-long-scan`（扫榜）、`zenstory-story-long-analyze`（拆文） | 三层递进问答 + 偏好记忆 + 中断续写，是全市场最完整的「从零开书」 |
| 02 大纲 | `02-outline/xiaofeng-928`（分阶段细化 + 黄金三章微操） | `chaserr-novel-plan`、`tance-mang/outline + hook + shuangdian` | 每 50 章一批，防「把 200 章的爽点压缩进前 20 章」 |
| 03 人设 | `03-characters/tance-mang/character + world` | `chaserr/templates/人物档案`、`PenglongHuang/character-building.md` | 角色卡 + 关系网 + 世界观三层分开存 |
| 04 正文 B 线 | `04-drafting/novel/chaserr-novel-write`（11 篇技法） | `zenstory-story-long-write`、`tance-mang/draft + expand` | 运镜/感官/细节/心理/信息密度拆成独立 reference，按需加载 |
| 04 正文 A 线 | `04-drafting/manju/tance-mang/script` | `04-drafting/manju/chaserr-reference/*`（运镜 / 画面感 / 场景四字诀） | 有现成的剧本格式规范 `script-format.md` |
| 05 记忆 | `05-memory/zenstory-story`（追踪状态机） | `xiaofeng-928`（状态仓库 + 事实锁）、`tance-mang/memory` | `追踪/_tracking-state.json` 落盘，压缩上下文 / 换会话都不丢 |
| 06 去 AI 味 | `06-de-ai/lieflat-less-ai-tone`（520 万字语料量化） | `shuorenhua`（说人话，删套话）、`zenstory-story-deslop` | 先出检测报告再改写，避免「为了去 AI 味把好句子拆碎」 |
| 07 审核 | `07-review/tance-mang/review + continuity` | `xiaofeng-928/scripts/validate_*.py`（代码级校验）、`chaserr-novel-review` | 提示词审 + 脚本审两条腿，敏感词库也在 |

---

## 五、快速开始

### 装到 DSH（本机）

```powershell
# 在仓库根目录执行，把 skill 拷进 DSH 全局 skills 目录
powershell -ExecutionPolicy Bypass -File install\install.ps1
```

细节和排错见 `install/DSH-安装说明.md`。

### 装到 Claude Code / Codex CLI

```bash
# 方式一：直接引用本仓库（如果已发布到 GitHub）
npx skills add <你的用户名>/novel-skill-stack

# 方式二：手动拷
cp -r skills/01-open/* ~/.claude/skills/
```

### 跑一本书的最小步骤

1. **开书**：把 `skills/01-open/PenglongHuang-chinese-novelist-skill/SKILL.md` 交给 Agent，说「用这个帮我开书」，走完三层问答，拿到**立意 + 题材 + 卖点**。
2. **大纲**：加载 `02-outline/xiaofeng-928/prompts/分阶段大纲细化提示词.md`，一次只展开 50 章，产出「总大纲 + 第 1-50 章细纲」。
3. **人设**：按 `schemas/character.json` 填角色卡，主角 / 对手 / 关键配角各一张。
4. **正文**：挑一条线——
   - B 线：`profiles/novel.md` + `04-drafting/novel/chaserr-novel-write/SKILL.md`
   - A 线：`profiles/manju.md` + `04-drafting/manju/tance-mang/script/SKILL.md`
5. **记忆**：每写完一章，按 `schemas/continuity.md` 更新伏笔表和人物状态表；长篇用 `05-memory/zenstory-story` 的追踪状态机。
6. **去 AI 味**：`06-de-ai/lieflat-less-ai-tone/SKILL.md` 走「检测 → 报告 → 改写 → 复测」四步。
7. **审核**：`07-review/tance-mang/review` 过一遍，再用 `07-review/xiaofeng-928/scripts/validate_project.py` 做机器校验。

---

## 六、约定

- **编号即顺序**：`01-` 到 `07-` 就是流水线顺序，目录名不要改，脚本和文档都按这个找到对方。
- **交接物落盘**：每个环节必须产出文件（md / json），不许只留在对话里——下一环节只认文件。
- **两个 `reference/` 不要混**：`skills/04-drafting/manju/chaserr-reference/` 是从 B 线技法里挑出来给镜头用的 4 篇，改 B 线时别顺手改这里。

---

## 七、上游

7 个上游仓库、许可证、以及「从哪拿了什么」，全部记在 [ATTRIBUTION.md](ATTRIBUTION.md)。
机器可读的逐文件来源见 [MANIFEST.json](MANIFEST.json)。
