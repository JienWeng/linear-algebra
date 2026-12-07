#import "lib.typ": *

#show: classicthesis.with(
  title: "Linear Algebra",
  subtitle: "A Theoretical and Applied Introduction",
  author: "Lai Jien Weng",
  date: "Feb 2026",
)

#include "metadata.typ"

// ── Global Spacing Rules ──────────────────────────────────────────────────
#set text(size: 10.5pt)
#set par(
  spacing: 1.1em,      // Slightly tighter spacing
  leading: 0.6em,
  justify: true,
  first-line-indent: 0pt,
)

// Increase spacing around headings
#show heading: set block(above: 2.5em, below: 1.5em)
#show heading.where(level: 1): set block(above: 3em, below: 2em)

// Reset theorem counter at each new chapter
#show heading.where(level: 1): it => {
  counter("mathblock").update(0)
  it
}

// ── Chapter Includes ──────────────────────────────────────────────────────
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"

#pagebreak()
#include "chapters/cheatsheets.typ"

// ── Synthesis: The Big Picture ────────────────────────────────────────────
= Synthesis: The Architecture of Space and Data

As we conclude this journey, it is vital to see linear algebra not as a collection of isolated tricks, but as a unified architecture for understanding space, time, and information. The concepts we have explored are the gears of modern civilization.

*   *The Chain of Approximation*: We start with the *Gram-Schmidt Process* (Chapter 6) to create orthogonal bases. This allows us to factor matrices into $A = Q R$, which provides the numerical stability needed to solve *Least Squares* problems (Chapter 6) in GPS navigation and scientific modeling.
*   *The Heart of Dynamics*: We use *Eigenvalues and Eigenvectors* (Chapter 7) to diagonalize systems ($A = P D P^{-1}$). This "uncoupling" of variables is what allows us to solve *Systems of Differential Equations* (Chapter 10) to predict planetary motion or model the spread of a pandemic. It is also the secret behind the convergence of *Markov Chains* (Chapter 9) used in Google's PageRank.
*   *The Master Decomposition*: Everything culminates in the *Singular Value Decomposition (SVD)* (Chapter 8). The SVD ($A = U Sigma V^T$) uses the Spectral Theorem for symmetric matrices to find the "principal components" of any dataset. It is the ultimate tool for *Image Compression* (Chapter 8), noise reduction, and modern Artificial Intelligence.
*   *From Prediction to Control*: By combining all these tools into *State-Space Representations* (Chapter 12), we move from merely describing the world to controlling it. Linear algebra is the language spoken by the microprocessors in your car's anti-lock brakes, the drones in our skies, and the algorithmic traders in our markets.

By mastering these fundamental structures—vectors, spaces, and operators—you have gained the ability to see the underlying patterns in any complex system. Linear algebra is the bridge from components to convergence.
