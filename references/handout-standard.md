# Subject handout standard

## Purpose

A handout is a classroom-ready or self-study-ready learning artifact, not a miniature textbook or an unfiltered pile of source questions. Its structure must follow the approved learner actions, teaching sequence, versions, and output format.

## Sources and content

- Prefer user-designated materials. Enumerate the relevant source range before selecting content.
- **Classify every source file by parseability before content selection:**
  - **Tier 1 — directly parseable**: native text PDF, DOCX with extractable text, PPTX, LaTeX, Markdown, plain text, spreadsheets.
  - **Tier 2 — needs OCR**: scanned PDF, image-only PDF, photos. Run OCR and save recognized text; flag low-confidence passages.
  - **Tier 3 — needs media extraction**: DOCX/PPTX with embedded images, diagrams, or apparatus. Extract media binaries from the source container into the workspace before production.
  - **Tier 4 — cannot be handled reliably**: corrupted, DRM-protected, or unsupported formats. Report and ask for an alternative.
- Record files that cannot be parsed, require OCR, lack answers, or conflict with another source. Never silently skip a tier-2 or tier-3 file.
- Select examples and exercises by teaching function, not by source frequency or fixed quotas.
- Use different sources or variants only when they add a representation, trap, method, difficulty step, or assessment function.
- Never label adapted content as an unchanged original. Keep source and adaptation status traceable.
- If an answer is absent, derive and cross-check it, substitute verified content, or flag the uncertainty. Do not guess.

Suggested source-ledger fields:

`location,type,source_file,source_locator,original_or_adapted,answer,media,verification,notes`

## Media and extraction

- Use authorized source media. Do not replace authentic evidence, diagrams, apparatus, graphs, or screenshots with invented approximations.
- **OCR standard (tier 2):**
  - Run OCR on every scanned or image-only page before content selection.
  - Save the recognized text as a sidecar file alongside the original; do not overwrite the source.
  - Record OCR engine, language, and confidence. Flag passages below a reasonable confidence threshold for manual review.
  - Treat OCR output as a draft: verify formulas, units, names, and numbers against the original image before using them in the handout.
- **Image extraction standard (tier 3):**
  - Extract embedded images from DOCX/PPTX by unpacking the source container (e.g. `word/media/` inside a `.docx`) rather than screenshotting or re-rendering.
  - Save extracted assets to a workspace media directory with stable filenames that map back to the source file and location.
  - Keep the original resolution and format; convert only when the target output format requires it, and preserve a copy of the original.
  - In the final handout, insert extracted assets as real images — never as text descriptions, placeholders, or "见原图" notes.
- Extract editable text when practical and keep only essential visual information in raster crops.
- Verify numbers, units, notation, labels, scales, options, formulas, and reference answers.
- Inspect every crop or media frame at its final display or print size.

## Versions

- Versions are optional and user-defined. Do not force student and teacher editions.
- Define the audience, visible content, hidden content, answer depth, prompts, and workspace for every approved version.
- When several versions share most content, keep one canonical content source and apply controlled version differences.
- Check that restricted answers, prompts, or notes do not leak into the wrong version.

## Templates and layout

- Preserve the exact editable template or named reference selected by the user within the approved adaptation limits.
- If the template is only a PDF or image, treat it as a visual reference and document reconstruction differences.
- Do not shrink text merely to reduce page or slide count. Shorten, restructure, or select a more suitable layout.
- Keep related stems, figures, options, explanations, and answers together where the chosen format permits.
- Match the delivery medium: printable handouts, editable documents, LaTeX output, and classroom slides require different pacing and layout decisions.

## Length and density

- **Honor the approved length budget.** The plan must state a target page/word count and a per-section allocation; production must track actual length against it.
- **Three density modes**, confirmed during interview:
  - **Concise outline**: key points, minimal examples, light practice — suitable for review or quick reference.
  - **Standard explanation**: concept + worked example + immediate practice — the default for most lessons.
  - **Dense practice**: heavy exercise volume with brief explanations — suitable for drill sessions or exam prep.
- If a draft exceeds the budget, compress by reducing redundant explanations, merging similar practice items, or cutting lower-priority content — **never by shrinking font size, margins, or line spacing**.
- One-to-one lessons and large-class lessons need different density: a four-hour one-to-one session should not automatically produce dozens of pages. Confirm the expected in-class usage ratio (how much is taught vs. left for independent work).
- Record any length deviation from the approved budget in the plan and the completion report.

## Acceptance

- Content matches the approved `讲义制作方案.md` or any deviation is explicitly recorded.
- Every requested version and format opens correctly and contains the approved sections.
- Answers, formulas, notation, units, sources, media, and adaptation status are verified.
- Layout is inspected for clipping, overlap, broken pagination, unreadable media, abnormal whitespace, and answer leakage.
- Editable deliverables remain editable where requested.
- Source ledger, coverage record, figures or media, and the approved plan are delivered when requested.
