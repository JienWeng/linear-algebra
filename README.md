<p align="center"><img src="docs/banner.svg" alt="Linear Algebra" width="100%"></p>

<p align="center">
![Typst](https://img.shields.io/badge/Typst-book-239DAD?style=flat-square&logo=typst&logoColor=white) ![PDF](https://img.shields.io/badge/PDF-150_pages-EC1C24?style=flat-square&logo=adobeacrobatreader&logoColor=white) ![maths](https://img.shields.io/badge/maths-linear_algebra-7c3aed?style=flat-square) ![status](https://img.shields.io/badge/status-archived-6b7280?style=flat-square) ![year](https://img.shields.io/badge/year-2026-0ea5e9?style=flat-square)
</p>

> **Archived.** Finished and read-only. The compiled book is in [`main.pdf`](main.pdf).

## About

*Linear Algebra: A Theoretical and Applied Introduction* is a textbook I wrote in [Typst](https://typst.app). It starts from vectors and geometric intuition and works up to the Singular Value Decomposition and state-space control, pairing each idea with its geometric meaning and an application.

**[Read the PDF](main.pdf)**

## Contents

- Chapter 1: Vectors and Geometric Intuition
- Chapter 2: Matrices and Linear Transformations
- Chapter 3: Systems of Linear Equations
- Chapter 4: The Algebra of Inversion and Determinants
- Chapter 5: Vector Spaces and Subspaces
- Chapter 6: Orthogonality and Least Squares
- Chapter 7: Eigenvalues and Eigenvectors
- Chapter 8: Singular Value Decomposition (SVD)
- Chapter 9: Markov Chains
- Chapter 10: Systems of Differential Equations
- Chapter 11: Iterative Methods and Numerical Linear Algebra
- Chapter 12: State-Space Representations and Control

Plus chapter cheat sheets (`chapters/cheatsheets.typ`). The full section-level outline is in [`book-outline.md`](book-outline.md).

```mermaid
flowchart LR
    A[Vectors &<br/>matrices] --> B[Linear systems &<br/>determinants]
    B --> C[Vector spaces &<br/>orthogonality]
    C --> D[Eigenvalues &<br/>spectral theory]
    D --> E[SVD &<br/>applications]
```

## Build

```bash
typst compile main.typ main.pdf
```

## Structure

```
main.typ          book entry point
metadata.typ      title page and book details
lib.typ           shared styles and macros
chapters/ch*.typ  one file per chapter
refs.bib          references
chapter_*.md      early Markdown drafts
```
