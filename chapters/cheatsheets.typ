#import "../lib.typ": *

= Quick Reference & Cheatsheets

#set text(size: 9pt)
#show heading.where(level: 2): set block(above: 1.5em, below: 1em)

== Part I: Fundamentals (Ch 1 - 3)

#grid(
  columns: (1fr, 1fr),
  gutter: 2em,
  [
    *Chapter 1: Vectors*
    - *Dot Product*: $bold(u) dot bold(v) = sum u_i v_i = ||bold(u)|| ||bold(v)|| text("cos") theta$
    - *Norm*: $||bold(v)|| = sqrt(bold(v) dot bold(v))$
    - *Cross Product* ($RR^3$): $||bold(u) times bold(v)|| = text("Area")$
    - *Triangle Inequality*: $||bold(u) + bold(v)|| <= ||bold(u)|| + ||bold(v)||$
    - *Cauchy-Schwarz*: $|bold(u) dot bold(v)| <= ||bold(u)|| ||bold(v)||$
  ],
  [
    *Chapter 2: Matrices*
    - *Product*: $(A B)_{i,j} = sum A_{i,k} B_{k,j}$
    - *Transpose*: $(A B)^T = B^T A^T$
    - *Linear Map*: $T(c bold(u) + d bold(v)) = c T(bold(u)) + d T(bold(v))$
    - *Rotation*: $mat(cos theta, -sin theta; sin theta, cos theta)$
  ]
)

#v(1em)
*Chapter 3: Systems of Equations*
- *Gaussian Elimination*: Use Row Ops (Swap, Scale, Replace) to reach RREF.
- *Rank*: Number of pivot columns in RREF.
- *Consistency*: System $A bold(x) = bold(b)$ is consistent iff $text("rank")(A) = text("rank")([A|bold(b)])$.

== Part II: Algebra & Spaces (Ch 4 - 6)

#grid(
  columns: (1fr, 1fr),
  gutter: 2em,
  [
    *Chapter 4: Determinants & Inverses*
    - *Invertibility*: $A$ is invertible iff $text("det") A != 0$.
    - *$2 times 2$ Inverse*: $1/(a d - b c) mat(d, -b; -c, a)$
    - *Properties*: $text("det")(A B) = text("det")(A) text("det")(B)$
    - *Product Rule*: $(A B)^{-1} = B^{-1} A^{-1}$
  ],
  [
    *Chapter 5: Vector Spaces*
    - *Subspace*: Must contain $bold(0)$, closed under $+$ and scaling.
    - *Basis*: Linearly independent and spans the space.
    - *Rank-Nullity*: $text("rank")(A) + text("dim Null")(A) = n$
  ]
)

#v(1em)
*Chapter 6: Orthogonality*
- *Projection*: $text("proj")_W bold(y) = sum ((bold(y) dot bold(u)_i)/(bold(u)_i dot bold(u)_i)) bold(u)_i$
- *Gram-Schmidt*: $bold(v)_k = bold(x)_k - sum_{j < k} text("proj")_{bold(v)_j} bold(x)_k$
- *Normal Equations*: $A^T A hat(bold(x)) = A^T bold(b)$
- *Cholesky*: $A = L L^T$ (for positive definite $A$).

== Part III: Dynamics & Decomposition (Ch 7 - 8)

#grid(
  columns: (1fr, 1fr),
  gutter: 2em,
  [
    *Chapter 7: Eigen-Theory*
    - *Char Equation*: $text("det")(A - lambda I) = 0$
    - *Diagonalization*: $A = P D P^{-1}$ ($P$ is eigenvectors).
    - *Spectral Theorem*: Symmetric $A$ is orthogonally diagonalizable ($A = P D P^T$).
    - *Cayley-Hamilton*: $p(A) = 0$
  ],
  [
    *Chapter 8: SVD*
    - *Factorization*: $A = U Sigma V^T$
    - *$U, V$*: Orthogonal matrices (singular vectors).
    - *$Sigma$*: Diagonal matrix of singular values $sigma_i = sqrt(lambda_i)$.
    - *PCA*: Data variance captured by $sigma_i^2$.
  ]
)

== Part IV: Applied Perspectives (Ch 9 - 13)

#grid(
  columns: (1fr, 1fr),
  gutter: 2em,
  [
    *Chapter 9: Markov Chains*
    - *Transition*: $bold(x)_{k+1} = P bold(x)_k$
    - *Steady State*: $P bold(q) = bold(q)$
    - *Absorbing*: $N = (I - Q)^{-1}$ (Fundamental Matrix).
  ],
  [
    *Chapter 10: Diff Equations*
    - *Linear System*: $bold(x)' = A bold(x)$
    - *Solution*: $bold(x)(t) = c_1 e^{lambda_1 t} bold(v)_1 + dots$
    - *Stability*: Stable if $text("Re")(lambda_i) < 0$.
  ]
)

#v(1em)
#grid(
  columns: (1fr, 1fr),
  gutter: 2em,
  [
    *Chapter 11: Numerical Linear Algebra*
    - *Jacobi*: $x_i^{(k+1)} = (b_i - sum_{j!=i} a_{i,j} x_j^{(k)}) / a_{i,i}$
    - *Power Method*: $bold(x)_{k+1} = A bold(x)_k / ||A bold(x)_k||$
    - *Krylov Space*: $text("span")\{bold(b), A bold(b), A^2 bold(b), dots\}$
  ],
  [
    *Chapter 12: Control*
    - *State-Space*: $bold(x)_{k+1} = A bold(x)_k + B u_k$
    - *Controllability*: $cal(C) = [B, A B, dots]$ has rank $n$.
    - *Observability*: $cal(O) = [C; C A; dots]$ has rank $n$.
  ]
)

#v(1em)
*Chapter 13: Quantum Foundations*
- *Ket*: $|psi chevron.r$, *Bra*: $chevron.l psi|$
- *Normalization*: $angle.l psi | psi angle.r = 1$
- *Unitary Gate*: $U^dagger U = I$ (Preserves probability).
- *Superposition*: $alpha |0 chevron.r + beta |1 chevron.r$
- *Entanglement*: Multiple qubits combined via Tensor Product $times.o$.
