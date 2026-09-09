# Multi-round interview, approval plan, and coverage

## Principle

The core task is to understand the user's real need before producing anything. A new handout must use multiple distinct checkpoints. Do not repeat answered questions, but do not treat a vague confirmation as approval to produce.

## Round 1: purpose and delivery

Confirm only what materially changes the project:

- subject, stage or audience, current level, and teaching scenario;
- one-to-one, class, self-study, review, or classroom presentation;
- lesson count, duration, required scope, prerequisites, and exclusions;
- desired versions, including any custom names and audience for each version;
- primary output format, optional derived formats, output directory, and editable-source expectations; **if the user has not chosen a format, recommend DOCX as the default and explain that LaTeX requires a TeX toolchain**;
- **target page count or length range, and handout density: concise outline (key points only), standard explanation (concept + example + practice), or dense practice (heavy exercise volume)**;
- **whether a fast draft mode is desired: produce structure and question stems first, defer images and full answers to a second pass**;
- whether a supplied template is mandatory, adaptable, or only a visual reference.

## Round 2: source-analysis decisions

Present findings from the source bank before asking the user to decide:

- available and missing content;
- question types, representations, difficulty spread, repetition, and typical traps;
- answer coverage and reliability;
- images, OCR, formulas, tables, diagrams, or media requirements;
- **source parseability tier summary: which files are directly parseable, which need OCR (tier 2), which need embedded-media extraction (tier 3), and which cannot be handled reliably (tier 4); for each tier-2 and tier-3 file, state the planned handling and ask the user to confirm or supply an alternative format**;
- strong candidates, weak candidates, source conflicts, and copyright constraints.

Ask the user to confirm priorities, exclusions, preferred source types, difficulty target, question mix, and how to handle missing or uncertain material.

## Round 3: visual draft (mindmaps)

After the source scope and priorities are confirmed in Round 2, generate two mindmaps as **discussion drafts** — not final content. Their purpose is to let the user see the planned structure at a glance and mark changes directly, before any teaching design or writing begins.

### Two required mindmaps

1. **Knowledge-point mindmap (`知识点导图`)**:
   - Root: the lesson topic or unit title.
   - Level 1: major sections / knowledge modules in proposed teaching order.
   - Level 2: specific knowledge points, concepts, formulas, methods, or skills under each module.
   - Level 3 (where useful): prerequisites, common errors, key representations, or cross-point links.
   - Mark each node with priority: `★核心` / `☆重点` / `○了解` / `△待确认`.
   - Note prerequisites as dashed links or parenthetical tags, e.g. `(前置: 一元一次方程)`.

2. **Question-distribution mindmap (`题目导图`)**:
   - Root: the lesson topic.
   - Level 1: question types or practice modules (e.g. 概念辨析, 基础计算, 综合应用, 易错题).
   - Level 2: specific question groups or individual candidate questions, tagged with difficulty `[易]/[中]/[难]` and source locator.
   - Level 3 (where useful): intended teaching function — `例题` / `即时练习` / `独立练习` / `变式` / `拓展`.
   - Show count and difficulty spread per branch so the user can spot imbalance.

### Format

- **Primary format: Markdown nested list.** This is universally editable in any text editor and is the canonical version the user modifies.
- **Supplementary format: Mermaid `mindmap` code block.** Include it when the user's viewing tool supports Mermaid rendering. The Mermaid version is generated from the same nested-list content; if they diverge, the Markdown list is authoritative.
- Save the drafts to the output directory as `知识点导图.md` and `题目导图.md`, and also embed the final approved versions in `讲义制作方案.md`.

### Revision loop

1. Present both mindmaps and ask the user to review for: missing points, extra points, wrong order, merges/splits, difficulty imbalance, and priority mislabeling.
2. The user may mark changes directly on the Markdown list (e.g. strikethrough, comments, reordering) or describe them in chat.
3. Apply all marked changes, summarize what changed, and present the revised version.
4. Repeat until the user confirms the structure is correct. **Do not proceed to teaching design (Round 4) until both mindmaps are approved.**

Read [references/mindmap-guide.md](references/mindmap-guide.md) for detailed format rules, Mermaid syntax, and worked examples.

## Round 4: teaching design

Confirm:

- central teaching line and section order;
- preferred explanations, analogies, notation, board order, questioning sequence, or demonstration style;
- common learner errors and diagnostic questions;
- example count, immediate practice, independent practice, variants, and progression;
- image and media needs;
- answer depth, solution style, teacher prompts, and workspace requirements for every requested version;
- acceptance criteria for classroom use.

## Round 5 and later: plan review

Write `讲义制作方案.md` to the output directory and set status to `等待批准`. Show the user the complete framework and exact file list. Ask what needs modification.

For every revision:

1. update the same Markdown file;
2. summarize changed sections and remaining open decisions;
3. ask whether any further modification is needed;
4. revisit earlier analysis when a major constraint changes.

Continue until the user confirms that requirements, structure, versions, formats, and files are all correct. Then ask separately for explicit production approval.

## `讲义制作方案.md` structure

```markdown
# 讲义制作方案

- 状态：草案 / 等待批准 / 已批准制作
- 制作内容：
- 学科与受众：
- 使用场景与课时：
- 输出目录：
- 目标篇幅与密度：
- 生产模式：标准 / 快速草稿

## 一、使用者需求确认
## 二、题库与材料清单（含可解析性分级与 OCR/图片抽取计划）
## 三、内容和题型分析
## 四、教学目标与内容边界
## 五、知识结构与题目分布思维导图（已批准版本）
## 六、讲义整体框架
## 七、篇幅预算（各章节页数分配表）
## 八、例题、练习与难度设计
## 九、版本设计
## 十、模板与视觉规范
## 十一、输出格式与文件清单
## 十二、答案、题源与素材处理
## 十三、验收标准
## 十四、风险、缺失材料与待确认事项
## 十五、修改记录与最终批准
```

## Coverage matrix after approval

Maintain at least:

| Content point | Learner action | Explanation | Example | Immediate practice | Media need | Common error | Depth | Source status |
|---|---|---|---|---|---|---|---|---|

Use these tests:

- Mentioned does not mean practiced.
- Source frequency does not determine teaching priority.
- Important procedural, visual, experimental, proof, calculation, or expression skills normally need demonstration and an immediate check.
- Simple recall can stay light; difficult or easily confused actions deserve broader coverage.
- Repeated questions must add progression, a new representation, a useful variant, or a correction function.
