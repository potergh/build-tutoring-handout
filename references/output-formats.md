# Output formats and QA

Choose formats during the interview and record them in `讲义制作方案.md`. Separate **content versions** from **file formats**: a user may request a custom learner version and instructor version in Word plus derived PDFs, for example.

## Common rules

- The user may choose PDF, Word, LaTeX, PowerPoint classroom slides, or a combination.
- **Format priority when the user has no strong preference: DOCX first** (directly editable, no special toolchain, works for most tutoring teachers), PDF second (for printing/distribution, usually derived from DOCX), LaTeX and PPTX only when explicitly requested or implied by the supplied template.
- When several formats are requested, confirm one primary editable format whenever practical and derive the others from the same approved content source.
- Do not promise identical pagination or layout across different formats. Record approved differences.
- A template matching the primary format gives the highest fidelity. Cross-format references require reconstruction and explicit confirmation.
- **Do not recommend LaTeX to non-technical users.** If a user asks what LaTeX is or shows unfamiliarity, steer them to DOCX and explain that LaTeX requires installing a TeX distribution and compiling source files.

## Word (DOCX) — default recommended

- **DOCX is the default primary format** when the user has not specified otherwise. It is directly editable in Word/WPS, requires no compilation, and is the format most tutoring teachers use.
- Prefer an editable DOCX template when supplied. If no template is supplied, build a clean DOCX with consistent heading styles rather than starting from LaTeX.
- **Generation path**: maintain the canonical content in Markdown or a structured intermediate, then generate DOCX via a deterministic toolchain (e.g. pandoc, python-docx, or a template-driven script). Do not ask the user to manually convert from another format; do not claim "转 Word" is done if the result is a PDF renamed to .docx or an image-only document.
- Use named styles, stable headings, editable equations and tables, and controlled page breaks.
- **Embedded images**: insert extracted media assets as real inline images with proper wrapping, not as text descriptions or placeholders. Verify that every image referenced in the source appears in the DOCX.
- Render the DOCX and inspect every page. Check font substitution, table splitting, floating images, headers, footers, equations, and unexpected blank pages.
- Export PDF only when requested.

## PDF

- PDF may be the only requested delivery or a derivative of Word, LaTeX, or PowerPoint.
- When PDF is requested alongside an editable format, derive it from the approved primary editable source (usually DOCX) rather than generating independently.
- Confirm whether an editable source is also required; do not force one if the user requests PDF only.
- Render and inspect every page for clipping, overlap, missing glyphs, image clarity, page size, pagination, and version leakage.

## LaTeX (optional, technical users)

- **LaTeX is not the default.** Use it only when the user explicitly requests TeX output, supplies a TeX template, or has confirmed they can compile TeX source. Do not suggest LaTeX as a first resort to users who are unfamiliar with it.
- Prefer a TeX template with its assets, fonts, class files, and a compiled reference PDF when available.
- Preserve the selected class, packages, geometry, page style, title system, macros, numbering, and edition mechanism.
- Compile every requested entry file until references settle. Treat errors, missing figures or glyphs, undefined references, and meaningful overflow as failures.
- Deliver directly compilable TeX entry files and compiled PDFs only when approved.
- Read [template-guide.md](template-guide.md) only if the bundled example is intentionally used.

## PowerPoint classroom presentation

- PPTX means a classroom presentation, not a printable handout copied slide by slide.
- Confirm lesson flow, presentation duration, questioning points, progressive reveal, demonstrations, practice moments, answer reveal, and presenter notes.
- Prefer a real PPTX template that preserves masters and layouts. A PDF or image can guide appearance but cannot provide editable master structure.
- Keep audience-facing text concise and readable at classroom distance.
- Render and inspect every slide. Check overflow, overlap, font substitution, image crops, unresolved placeholders, answer timing, and narrative flow.
- Export PDF only when requested.

## Multiple formats

Record a delivery matrix:

| Version | Primary format | Derived format | Audience | Special content | QA |
|---|---|---|---|---|---|

If a format requires meaningful restructuring, treat it as an approved adaptation of the canonical content rather than a mechanical conversion.
