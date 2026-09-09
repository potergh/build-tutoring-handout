# Changelog

## 1.2.0 — 2026-09-09

Based on user feedback from the skill discussion group:

- **Source parseability pre-check**: every source file is now classified into four tiers (directly parseable / needs OCR / needs media extraction / cannot be handled) before interviewing, so users know early which scanned PDFs or image-heavy Word files need extra processing.
- **Standardized OCR and image extraction**: added explicit workflows for OCR on scanned PDFs (tier 2) and extracting embedded images from DOCX/PPTX containers (tier 3), replacing the previous vague "OCR when needed" guidance. Extracted assets must be inserted as real images, not placeholders.
- **DOCX as default output format**: Word (DOCX) is now the recommended default primary format; LaTeX is explicitly marked as optional for technical users only. Added a deterministic DOCX generation path and warned against fake "转 Word" results.
- **Length budget and density control**: added target page count, per-section allocation, and three density modes (concise outline / standard explanation / dense practice) to prevent handouts from ballooning to dozens of pages. Drafts that exceed budget must compress content, not shrink fonts.
- **Fast draft mode**: optional mode that produces structure and question stems first, deferring images and full answers to a second pass.
- Updated `讲义制作方案.md` template to include length budget, source parseability summary, and production mode fields.

## 1.1.0 — 2026-08-26

- Generalized the workflow from junior-high physics and chemistry to subject handouts for user-defined audiences and stages.
- Added mixed source-bank and optional template support for PDF, Word, LaTeX, PowerPoint, images, tables, and text formats.
- Added mandatory multi-round interviews, an output-directory `讲义制作方案.md`, iterative review, and an explicit production approval gate.
- Made content versions and PDF, DOCX, TeX, and classroom PPTX outputs independently selectable.
- Added format-specific production and QA guidance and changed Git-managed projects to rely on version control instead of extra backups.

## 1.0.0 — 2026-08-23

- Initial public release.
- Added experience-first teaching interview and coverage matrix.
- Added source-grounded question and figure workflow.
- Added student/teacher edition requirements and visual QA.
- Added a reusable XeLaTeX template and an original density demo.
