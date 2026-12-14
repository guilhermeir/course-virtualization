# Virtualized Communications

Course material: 3 lectures and 4 labs on Linux networking, virtualization (KVM, QEMU, virtio), overlays (VXLAN) and Kubernetes networking.

## Slides

One Beamer deck for the whole course, in `slides/`, using the IRIT template (16:9).

- `virtualized-communications.tex`: main file (title, order of the sections, references)
- `sections/`: one file per section; Part I = Lectures 1-2, Part II = Lecture 3
- `vcstyle.sty`: shared diagram styles (TikZ), code listing style, helper macros
- `iritslides.cls`: trimmed IRIT class
- `references.bib`: bibliography

Build in `slides/`: `pdflatex`, `bibtex`, then `pdflatex` twice (or `latexmk -pdf`, or open the project in Overleaf). It compiles with no warnings and no overfull or underfull boxes; please keep it that way.
