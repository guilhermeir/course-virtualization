# Virtualized Communications

Course material: 3 lectures and 4 labs on Linux networking, virtualization (KVM, QEMU, virtio), overlays (VXLAN) and Kubernetes networking.

## Slides

Three Beamer decks, one per lecture, in `slides/`, using the IRIT template (16:9). They share the same sections, styles and bibliography.

- `lecture1.tex`: Lecture 1, Linux and virtualization fundamentals (sections 00-05)
- `lecture2.tex`: Lecture 2, virtual networking from virtio to VXLAN (sections 06-10)
- `lecture3.tex`: Lecture 3, overlays and Kubernetes networking (sections 11-15)
- `preamble.tex`: settings shared by the three lectures (style, author, date)
- `sections/`: one file per section
- `vcstyle.sty`: shared diagram styles (TikZ), code listing style, helper macros
- `iritslides.cls`: trimmed IRIT class
- `references.bib`: bibliography

Build one lecture in `slides/`: `pdflatex lectureN`, `bibtex lectureN`, then `pdflatex lectureN` twice (or `latexmk -pdf lectureN.tex`). In Overleaf, choose the lecture to compile under Menu > Settings > Main document. It compiles with no warnings and no overfull or underfull boxes; please keep it that way.
