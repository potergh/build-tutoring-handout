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

## Round 3: teaching design

Confirm:

- central teaching line and section order;
- preferred explanations, analogies, notation, board order, questioning sequence, or demonstration style;
- common learner errors and diagnostic questions;
- example count, immediate practice, independent practice, variants, and progression;
- image and media needs;
- answer depth, solution style, teacher prompts, and workspace requirements for every requested version;
- acceptance criteria for classroom use.

## Round 4 and later: plan review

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
## 五、讲义整体框架
## 六、篇幅预算（各章节页数分配表）
## 七、例题、练习与难度设计
## 八、版本设计
## 九、模板与视觉规范
## 十、输出格式与文件清单
## 十一、答案、题源与素材处理
## 十二、验收标准
## 十三、风险、缺失材料与待确认事项
## 十四、修改记录与最终批准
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
