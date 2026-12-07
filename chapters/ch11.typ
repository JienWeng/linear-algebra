#import "../lib.typ": *

= Iterative Methods and Numerical Linear Algebra

== Iterative Methods for Solving $A bold(x) = bold(b)$

=== Motivation and Context

For small systems, Gaussian elimination is fast and perfect. But in modern physics simulations or climate models, we may need to solve systems with millions or even billions of variables. In such cases, the computational cost of "exact" methods like LU decomposition becomes overwhelming ($O(n^3)$). Furthermore, storing the entire matrix might be impossible if it is "sparse" (mostly zeros).

*Iterative Methods* provide an alternative. Instead of solving the system in one go, we start with a guess $bold(x)_0$ and repeatedly refine it until the error is small enough. This is the numerical equivalent of "walking" toward the solution. The *Jacobi* and *Gauss-Seidel* methods are the fundamental algorithms that power these massive-scale calculations.

=== Definitions

#definition(title: "The Jacobi Method")[
  To solve $A bold(x) = bold(b)$, we decompose $A$ into $A = D + L + U$ (Diagonal, Lower, and Upper parts). The Jacobi iteration is:
  $ bold(x)_{k+1} = D^{-1} (bold(b) - (L + U)bold(x)_k) $
  Each component $x_i$ is solved for using the previous values of the other components.
]

#definition(title: "Convergence")[
  An iterative method converges if $bold(x)_k -> bold(x)$ as $k -> infinity$. A sufficient condition for convergence is that $A$ is *strictly diagonally dominant*:
  $ |a_{i,i}| > sum_{j != i} |a_{i,j}| $
  for all $i$.
]

#check_point[
  Is the matrix $A = mat(3, 1; 2, 4)$ strictly diagonally dominant? Verify by checking each row.
]

=== Concrete Examples

*Example 11.1* (Step-by-Step Walkthrough: Jacobi Iteration).
*Problem*: Use one step of the Jacobi method to approximate the solution to:
$ 5 x_1 - 2 x_2 = 3 $
$ -x_1 + 10 x_2 = 9 $
Start with $bold(x)_0 = vec(0, 0)$.

*Step 1: Rewrite equations*.
$ x_1 = (3 + 2 x_2) / 5 $
$ x_2 = (9 + x_1) / 10 $

*Step 2: Plug in $bold(x)_0$*.
$ x_{1,1} = (3 + 2(0)) / 5 = 0.6 $
$ x_{2,1} = (9 + 0) / 10 = 0.9 $

*Conclusion*: After one iteration, $bold(x)_1 = vec(0.6, 0.9)$. 

#check_point[
  Using the same system as Example 11.1, perform the *second* Jacobi iteration to find $bold(x)_2$.
]

== The Power Method for Eigenvalues

=== Motivation and Context

Calculating the roots of a characteristic polynomial is efficient for $2 times 2$ matrices, but practically impossible for large matrices. However, in many applications (like PageRank), we only care about the *largest eigenvalue* and its corresponding eigenvector.

The *Power Method* is a simple yet brilliant algorithm that finds this "dominant" eigenvalue by repeatedly applying the matrix to a random starting vector. Because the matrix scales space most intensely along the axis of the largest eigenvalue, any vector will eventually align with that axis after enough multiplications.

=== Definitions

#definition(title: "The Power Method Algorithm")[
  1. Start with a non-zero vector $bold(x)_0$.
  2. For $k = 0, 1, 2, dots$:
     - Compute $bold(y)_k = A bold(x)_k$.
     - Set $bold(x)_{k+1} = bold(y)_k / ||bold(y)_k||$ (Normalization).
  3. The vector $bold(x)_k$ converges to the dominant eigenvector.
]

#check_point[
  Apply one step of the Power Method to $A = mat(2, 1; 1, 2)$ starting with $bold(x)_0 = vec(1, 0)$. Normalize your result using the Euclidean norm.
]

=== Application: Data Science — Finding the Principal Component

*Context*: We learned in Chapter 8 that the first principal component is the eigenvector of the covariance matrix corresponding to the largest eigenvalue.

*Interpretation*: In practice, PCA is often computed using the Power Method because we only need the first few principal components, not the entire SVD.

== Large-Scale Systems: Krylov Subspaces

=== Motivation and Context

For systems with millions of variables (like simulating airflow over a wing), even the Jacobi method is too slow. Modern solvers don't just update variables one by one; they look for the solution in a growing sequence of subspaces called *Krylov Subspaces*.

=== Definitions

#definition(title: "Krylov Subspace")[
  The $k$-th Krylov subspace $cal(K)_k(A, bold(b))$ is the span of the vectors:
  $ text("span") \{bold(b), A bold(b), A^2 bold(b), dots, A^{k-1} bold(b)\} $
]

=== The Conjugate Gradient Method

The **Conjugate Gradient (CG)** method is the most famous Krylov subspace solver. For a symmetric positive definite matrix, CG is guaranteed to find the exact solution in at most $n$ steps (in exact arithmetic). In practice, it often finds a nearly perfect solution in just a few dozen steps, even when $n$ is in the millions. This efficiency is why Krylov methods are the "gold standard" in supercomputing and weather prediction.

== Exercises

*Exercise 11.1* (Diagonally Dominant). Is $mat(4, 2, 1; 1, 5, 2; 0, 1, 3)$ strictly diagonally dominant?

*Exercise 11.2* (Jacobi). Perform two steps of the Jacobi method for $3 x + y = 5, x + 2y = 5$ starting at $(0,0)$.

*Exercise 11.3* (Power Method). Given $A = mat(2, 1; 1, 2)$ and $bold(x)_0 = vec(1, 0)$, compute $A bold(x)_0$ and normalize it. What is the approximate largest eigenvalue?

*Exercise 11.4* (Challenge). Prove that if $A$ is strictly diagonally dominant, the Jacobi method is guaranteed to converge.

== Solutions to Check Points

#solution_box[
  *Solution to CP 11.1*:
  Row 1: $|3| = 3$, which is greater than the sum of the absolute values of the other entries in that row, which is $|1| = 1$.
  Row 2: $|4| = 4$, which is greater than $|2| = 2$.
  Since $|3| > |1|$ and $|4| > |2|$, the matrix is strictly diagonally dominant.

  *Solution to CP 11.2*:
  From the first iteration: $x_{1,1} = 0.6$ and $x_{2,1} = 0.9$.
  Using the formula from Step 1:
  $x_{1,2} = (3 + 2(0.9)) / 5 = 4.8 / 5 = 0.96$.
  $x_{2,2} = (9 + 0.6) / 10 = 9.6 / 10 = 0.96$.
  Thus, $bold(x)_2 = vec(0.96, 0.96)$.

  *Solution to CP 11.3*:
  $bold(y)_0 = A bold(x)_0 = mat(2, 1; 1, 2) vec(1, 0) = vec(2, 1)$.
  Using the Euclidean norm: $||bold(y)_0|| = sqrt(2^2 + 1^2) = sqrt(5)$.
  $bold(x)_1 = 1/sqrt(5) vec(2, 1) approx vec(0.894, 0.447)$.
]

== Solutions to Chapter 11

#solution_box[
  *Solution 11.1*: 
  Row 1: $4 > |2| + |1| = 3$. (Yes)
  Row 2: $5 > |1| + |2| = 3$. (Yes)
  Row 3: $3 > |0| + |1| = 1$. (Yes)
  It is strictly diagonally dominant.

  *Solution 11.2*:
  Iter 1: $x_1 = 5/3, y_1 = 5/2$.
  Iter 2: $x_2 = (5 - 2.5)/3 = 5/6 approx 0.833, y_2 = (5 - 1.667)/2 approx 1.667$.

  *Solution 11.3*: 
  $A bold(x)_0 = vec(2, 1)$. $||A bold(x)_0|| = sqrt(5) approx 2.236$. 
  $bold(x)_1 = vec(0.894, 0.447)$. 
  $A bold(x)_1 = vec(2.235, 1.788)$. Ratio of components suggests $lambda approx 2.5$. (Exact is 3).
]
