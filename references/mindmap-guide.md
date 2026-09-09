# Mindmap guide for visual discussion drafts

## Purpose

Mindmaps are **discussion drafts**, not final handout content. They are generated after source analysis (Round 2) and before teaching design (Round 4), so the user can see the planned knowledge structure and question distribution at a glance and mark changes directly — before any explanation, example, or practice item is written.

Two mindmaps are required:

1. **Knowledge-point mindmap** (`知识点导图`) — the structure of what will be taught.
2. **Question-distribution mindmap** (`题目导图`) — the structure of how practice is organized.

## When to generate

- Trigger: after Round 2 (source-analysis decisions) is confirmed and before Round 4 (teaching design) begins.
- Input: confirmed source scope, priorities, exclusions, difficulty target, and question-type mix from Round 2.
- Output: `知识点导图.md` and `题目导图.md` in the output directory, plus embedded final versions in `讲义制作方案.md`.

## Format rules

### Primary format: Markdown nested list

The Markdown nested list is the **canonical, authoritative version**. It is editable in any text editor and is what the user modifies directly. Mermaid is a rendering aid derived from it; if the two diverge, the Markdown list wins.

Indentation rules:

- Root: level-1 heading or top-level bullet.
- Each deeper level uses one additional indent (two spaces or one tab — be consistent within the file).
- Node text may include inline tags in parentheses or brackets.

### Supplementary format: Mermaid `mindmap`

Include a Mermaid code block when the user's viewing tool supports Mermaid rendering. Keep it in sync with the Markdown list after every revision.

Mermaid syntax essentials:

```mermaid
mindmap
  root((Lesson Title))
    Section A
      Concept 1
        Sub-point
      Concept 2
    Section B
      Concept 3
```

- `root((text))` renders the root as a circle; plain text uses rectangles.
- Indentation defines hierarchy, same as the Markdown list.
- Mermaid mindmap does not support inline color or priority icons natively; encode priority in the node text, e.g. `★核心 - 概念名`.
- If a node is too long, keep Mermaid labels short and put full detail in the Markdown list.

## Knowledge-point mindmap specification

### Structure

- **Root**: lesson topic or unit title.
- **Level 1**: major sections / knowledge modules in proposed teaching order.
- **Level 2**: specific knowledge points, concepts, formulas, methods, or skills.
- **Level 3** (optional): prerequisites, common errors, key representations, cross-point links, or real-world connections.

### Node tags

Every level-2 node should carry a priority tag:

- `★核心` — must be taught and practiced; central to the lesson.
- `☆重点` — important; gets explanation and at least one example.
- `○了解` — brief mention; no dedicated practice.
- `△待确认` — user must decide whether to include.

Prerequisites are noted in parentheses, e.g. `(前置: 一元一次方程)`.

### Markdown example

```markdown
# 知识点导图：密度

- 密度
  - 一、质量与体积的关系 ★核心
    - 同种物质质量与体积成正比 (前置: 比例概念)
    - 不同物质比值一般不同 ☆重点
    - 实验探究：天平和量筒的使用 ○了解
  - 二、密度的概念 ★核心
    - 定义：单位体积的某种物质的质量
    - 公式：ρ = m / V ★核心
    - 单位：kg/m³ 与 g/cm³ 的换算 ☆重点 (易错: 10³ 换算)
    - 密度是物质的一种特性 ○了解
  - 三、密度的测量 ★核心
    - 测量原理：ρ = m / V
    - 固体密度测量 (常规法 / 排水法)
    - 液体密度测量 (剩余法 / 标记法)
    - 常见误差分析 ☆重点
  - 四、密度的应用 ☆重点
    - 鉴别物质
    - 计算质量或体积
    - 判断空心实心 △待确认
```

### Mermaid example

```mermaid
mindmap
  root((密度))
    一质量与体积的关系
      ★核心 同种物质质量与体积成正比
      ☆重点 不同物质比值一般不同
      ○了解 天平和量筒的使用
    二密度的概念
      ★核心 定义 单位体积的质量
      ★核心 公式 ρ=m/V
      ☆重点 单位换算 kgm3与gcm3
      ○了解 密度是物质的特性
    三密度的测量
      ★核心 测量原理
      ★核心 固体密度测量
      ★核心 液体密度测量
      ☆重点 常见误差分析
    四密度的应用
      ☆重点 鉴别物质
      ☆重点 计算质量或体积
      △待确认 判断空心实心
```

## Question-distribution mindmap specification

### Structure

- **Root**: lesson topic.
- **Level 1**: question types or practice modules (e.g. 概念辨析, 基础计算, 综合应用, 易错题, 拓展题).
- **Level 2**: specific question groups or individual candidate questions.
- **Level 3** (optional): intended teaching function.

### Node tags

Every level-2 node carries:

- **Difficulty**: `[易]` / `[中]` / `[难]`.
- **Source locator**: brief reference to where the question comes from, e.g. `(题库P12-3)`, `(教材例题)`, `(改编)`.
- **Count**: if a node represents a group, note the number of questions, e.g. `×5`.

Every level-3 node (teaching function) uses one of:

- `例题` — worked example in class.
- `即时练习` — immediate check after the example.
- `独立练习` — student works alone.
- `变式` — variant of a previous question.
- `拓展` — enrichment, optional.

### Markdown example

```markdown
# 题目导图：密度

- 密度
  - 一、概念辨析 [易] ×4 (题库P10-1~4)
    - 质量与体积的关系判断 → 例题
    - 密度概念理解 → 即时练习
    - 单位换算辨析 → 独立练习
    - 密度特性判断 → 变式
  - 二、基础计算 [中] ×6 (题库P11-1~6)
    - 直接代入公式 ρ=m/V → 例题
    - 已知密度求质量 → 即时练习
    - 已知密度求体积 → 独立练习
    - 单位换算后计算 → 变式
    - 比例问题 → 独立练习
    - 图像问题 (m-V 图) → 变式
  - 三、密度测量 [中] ×5 (题库P12-1~5)
    - 固体密度测量步骤 → 例题
    - 液体密度测量步骤 → 即时练习
    - 排水法测体积 → 独立练习
    - 误差分析 (仰视/俯视) → 变式
    - 缺量筒测密度 → 拓展
  - 四、综合应用 [难] ×3 (题库P13-1~3)
    - 鉴别物质 → 例题
    - 判断空心实心 → 独立练习
    - 混合物质密度 → 拓展
  - 五、易错题 [中] ×3 (题库P14-1~3)
    - 单位换算错误 → 即时练习
    - 公式变形错误 → 独立练习
    - 实验步骤顺序错误 → 变式
```

### Distribution check

After generating the question mindmap, compute and report:

- Total question count and per-branch count.
- Difficulty spread (易/中/难 ratio).
- Teaching-function spread (例题/即时练习/独立练习/变式/拓展 count).
- Any branch with zero questions or obvious imbalance — flag for the user.

Example summary:

```
题目分布汇总：共 21 题
- 易: 4 (19%) | 中: 14 (67%) | 难: 3 (14%)
- 例题: 5 | 即时练习: 5 | 独立练习: 6 | 变式: 4 | 拓展: 2
- 注意：综合应用题量较少(3题)，是否需要增加？
```

## User revision workflow

1. **Present**: show both Markdown mindmaps and the Mermaid renderings (if supported).
2. **Ask for marks**: invite the user to mark changes directly on the Markdown list. Accepted mark conventions:
   - `+新增` before a node to add it.
   - `~删除~` (strikethrough) or `-删除` to remove a node.
   - `→移动到 X` to reorder or re-parent a node.
   - `合并 A+B` to merge two nodes.
   - `拆分 A 为 A1, A2` to split a node.
   - Change priority tag in place, e.g. `○了解` → `☆重点`.
   - Free-text comments after a node, e.g. `(这里要不要加实验？)`.
3. **Apply and summarize**: apply all marks, then list what was added, removed, reordered, merged, split, or re-prioritized.
4. **Re-present**: show the revised version.
5. **Repeat** until the user says the structure is correct.
6. **Freeze**: once approved, copy the final Markdown mindmaps into `讲义制作方案.md` section "知识结构与题目分布思维导图（已批准版本）" and do not change them during production without revisiting the plan.

## Relationship to other artifacts

| Artifact | Relationship to mindmaps |
|---|---|
| `讲义制作方案.md` | Embeds the final approved mindmaps in a dedicated section. |
| Coverage matrix | Derived from the knowledge-point mindmap: every level-2 node with priority `★核心` or `☆重点` must have a coverage row. |
| Section outline | Derived from the level-1 nodes of the knowledge-point mindmap, in order. |
| Question selection | Drawn from the question-distribution mindmap; every approved question group must be represented in the handout. |
| Length budget | Allocated proportionally to the priority-weighted knowledge-point mindmap nodes. |

## Common pitfalls

- **Do not write explanations or answers in the mindmap.** It is a structure map, not the handout itself.
- **Do not skip the question-distribution mindmap.** Even if the user only asks for a knowledge map, the question map is needed to detect practice imbalance before production.
- **Do not let Mermaid drift from the Markdown list.** After every revision, regenerate the Mermaid block from the updated list.
- **Do not proceed to teaching design before both mindmaps are approved.** The mindmaps are the structural contract; teaching design fills in the content.
- **Do not over-nest.** Keep to at most 3–4 levels. If a branch needs more depth, it probably belongs in the handout body, not the mindmap.
