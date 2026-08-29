# Optional bundled LaTeX example guide

The repository contains `assets/latex/physics-handout-template.tex` as an optional public example. It is not the default for unrelated subjects, stages, or output formats. Use it only when the user deliberately selects it or asks for a similar LaTeX pattern.

## Requirements

- TeX Live with XeLaTeX
- `ctexart`, `geometry`, `amsmath`, `amssymb`, `graphicx`, `tabularx`, `booktabs`, `enumitem`, `fancyhdr`, `lastpage`, `xcolor`, `tikz`, `setspace`, `hyperref`, and `needspace`
- A CJK font configuration supported by the installed TeX Live distribution

## Edition switch example

The example defaults to a learner edition. Define `BuildTeacher` before input to show instructor material:

```tex
\def\BuildTeacher{1}
\input{physics-handout-template.tex}
```

This is an example of controlled versions, not a requirement that every handout have student and teacher editions.

## Main variables

```tex
\newcommand{\CourseTitle}{Course handout}
\newcommand{\TopicTitle}{Topic title}
\newcommand{\LessonCode}{COURSE-XX}
\newcommand{\RevisionDate}{YYYY-MM-DD}
```

## Useful example macros

- `\knowledgebox{label}{content}`: compact conclusions or procedures.
- `\example{title}` and `\examplequestion{stem}`: worked example structure.
- `\questionmeta{source}{difficulty}{id}`: subdued source label.
- `\thinkingcontent`, `\solutioncontent`, `\methodcontent`: version-aware content or workspace.
- `\exercise{stem}` and `\exerciseanswer{answer}`: immediate practice with controlled answers.
- `\teacherprompt{prompt}`: instructor-only questioning or board-work note.

When the user supplies another template or reference, preserve that selection instead of forcing this example.
