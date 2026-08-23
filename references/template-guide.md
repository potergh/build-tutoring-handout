# Bundled LaTeX template guide

The fallback template is `assets/latex/physics-handout-template.tex`.

## Requirements

- TeX Live with XeLaTeX
- `ctexart`, `geometry`, `amsmath`, `amssymb`, `graphicx`, `tabularx`, `booktabs`, `enumitem`, `fancyhdr`, `lastpage`, `xcolor`, `tikz`, `setspace`, `hyperref`, and `needspace`
- A CJK font configuration supported by the installed TeX Live distribution

## Edition switch

The template defaults to the student edition. Define `BuildTeacher` before input to show teacher material:

```tex
\def\BuildTeacher{1}
\input{physics-handout-template.tex}
```

The public demo uses thin wrapper files that demonstrate this pattern.

## Main variables

Override these before input when using the template as a shared asset:

```tex
\newcommand{\CourseTitle}{Junior-high physics handout}
\newcommand{\TopicTitle}{Chapter title}
\newcommand{\LessonCode}{PHY-08-XX}
\newcommand{\RevisionDate}{YYYY-MM-DD}
```

## Useful macros

- `\knowledgebox{label}{content}`: compact conclusions or procedures.
- `\example{title}` and `\examplequestion{stem}`: worked example structure.
- `\questionmeta{source}{difficulty}{id}`: subdued source label for examples.
- `\thinkingcontent`, `\solutioncontent`, `\methodcontent`: teacher content or student workspace.
- `\exercise{stem}` and `\exerciseanswer{answer}`: immediate practice with edition-aware answers.
- `\teacherprompt{prompt}`: teacher-only questioning or board-work note.

When a user supplies another exact template, preserve that template instead of forcing this one.
