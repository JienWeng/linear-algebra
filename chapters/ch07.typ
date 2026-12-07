#import "../lib.typ": *

= Eigenvalues and Eigenvectors

== The Characteristic Equation and Eigenspaces

=== Motivation and Context

When a matrix acts on a vector, it typically moves it to a new location and changes its length. However, for most square matrices, there exist special "characteristic" directions where the action of the matrix is remarkably simple: the vector is merely scaled, but its direction remains unchanged (or is exactly reversed).

These special vectors are *eigenvectors* (from the German *eigen*, meaning "own" or "characteristic"), and the scaling factors are *eigenvalues*. Understanding these characteristic directions is like finding the "resonance frequencies" of a system. 

In *Physics*, eigenvalues represent the energy levels of an atom or the principal axes of rotation for a solid object. In *Data Science*, they reveal the directions of maximum variance in a dataset (Principal Component Analysis). In *Dynamics*, they determine the stability of systems, telling us whether a small perturbation will grow into a storm or die away to peace.

=== Definitions

#definition(title: "Eigenvalues and Eigenvectors")[
  Let $A$ be an $n times n$ matrix. A non-zero vector $bold(x)$ in $RR^n$ is an *eigenvector* of $A$ if there exists a scalar $lambda$ such that:
  $ A bold(x) = lambda bold(x) $
  The scalar $lambda$ is called an *eigenvalue* of $A$ if there is a non-trivial solution $bold(x)$ to this equation.
]

#definition(title: "The Characteristic Equation")[
  The eigenvalues of $A$ are the roots of the *characteristic polynomial*:
  $ text("det")(A - lambda I) = 0 $
]

#definition(title: "Eigenspace")[
  For a given eigenvalue $lambda$, the set of all solutions to $(A - lambda I)bold(x) = bold(0)$ (the eigenvectors plus the zero vector) is called the *eigenspace* of $A$ corresponding to $lambda$.
]

== Multiplicity and the Geometry of Eigenspaces

=== Motivation and Context

When solving the characteristic equation $text("det")(A - lambda I) = 0$, we sometimes find roots that are repeated. For example, $(lambda - 2)^2 = 0$ means the eigenvalue $2$ appears twice. Does this mean we automatically get two independent directions in the eigenspace?

Not necessarily. The "number of times" a root appears is its *algebraic multiplicity*. However, the "number of independent directions" we can actually find is the *geometric multiplicity*. When these two numbers are equal, the matrix is well-behaved. When the geometric multiplicity is strictly less than the algebraic multiplicity, the matrix is "missing" directions. It is fundamentally broken in a way that prevents it from being perfectly diagonalized. These matrices are called *defective*.

=== Definitions

#definition(title: "Algebraic and Geometric Multiplicity")[
  Let $lambda$ be an eigenvalue of an $n times n$ matrix $A$.
  1. The *Algebraic Multiplicity* (am) of $lambda$ is the number of times $(t - lambda)$ appears as a factor in the characteristic polynomial.
  2. The *Geometric Multiplicity* (gm) of $lambda$ is the dimension of the eigenspace corresponding to $lambda$. That is, $text("gm")(lambda) = text("dim Null")(A - lambda I)$.
]

#theorem(title: "The Multiplicity Inequality")[
  For any eigenvalue $lambda$:
  $ 1 <= text("gm")(lambda) <= text("am")(lambda) $
]

=== Concrete Examples

*Example 7.3* (The Identity Matrix). Let $A = I_2 = mat(1, 0; 0, 1)$.
The characteristic polynomial is $(1-lambda)^2$.
- $text("am")(1) = 2$.
- $A - 1I = mat(0, 0; 0, 0)$. The null space has dimension 2.
- $text("gm")(1) = 2$.
Since $text("am") = text("gm")$, the matrix is perfectly diagonalizable (it is already diagonal!).

*Example 7.4* (A Defective Matrix). Let $A = mat(2, 1; 0, 2)$.
The characteristic polynomial is $(2-lambda)^2$.
- $text("am")(2) = 2$.
- $A - 2I = mat(0, 1; 0, 0)$. The null space is spanned by $vec(1, 0)$, so its dimension is 1.
- $text("gm")(2) = 1$.
Because $text("gm") < text("am")$, this matrix is *defective*. It is missing one eigenvector, and thus cannot be diagonalized. Geometrically, it performs a "shear" transformation that collapses the second potential eigen-direction onto the first.

=== Generalized Eigenvectors and Jordan Form

What do we do when a matrix is defective? We cannot diagonalize it, but we can still reach a "nearly diagonal" structure called the *Jordan Canonical Form*. This involves finding *generalized eigenvectors*. 

If we are missing an eigenvector for $lambda$, we solve $(A - lambda I)bold(v)_2 = bold(v)_1$ where $bold(v)_1$ is a standard eigenvector. This creates a "Jordan Block":
$ J_k(lambda) = mat(lambda, 1, 0; 0, lambda, 1; 0, 0, lambda) $
Every square matrix $A$ is similar to a block-diagonal matrix $J$ composed of these Jordan blocks. This is the ultimate "fingerprint" of a linear operator, revealing exactly how it stretches, rotates, and shears space.

#check_point[
  Find the algebraic and geometric multiplicity of the eigenvalue $lambda = 3$ for $A = mat(3, 1, 0; 0, 3, 0; 0, 0, 3)$.
]

=== Concrete Examples

*Example 7.1* (Verifying an Eigenvector). Let $A = mat(1, 6; 5, 2)$ and $bold(u) = vec(6, -5)$.
$ A bold(u) = mat(1, 6; 5, 2) vec(6, -5) = vec(6-30, 30-10) = vec(-24, 20) = -4 vec(6, -5) $
Thus $bold(u)$ is an eigenvector of $A$ with eigenvalue $lambda = -4$.

*Example 7.2* (Finding Eigenvalues). Let $A = mat(2, 3; 3, -6)$.
$ text("det")(A - lambda I) = text("det") mat(2-lambda, 3; 3, -6-lambda) = (2-lambda)(-6-lambda) - 9 $
$ = lambda^2 + 4 lambda - 12 - 9 = lambda^2 + 4 lambda - 21 = (lambda + 7)(lambda - 3) $
The eigenvalues are $lambda_1 = -7$ and $lambda_2 = 3$.

=== Theorems and Proofs

#theorem(title: "Eigenvalues of Triangular Matrices")[
  The eigenvalues of a triangular matrix are the entries on its main diagonal.
]

#proof[
  _Strategy_: Consider an upper triangular matrix $A$.
  The matrix $A - lambda I$ is also upper triangular, with diagonal entries $a_{1,1}-lambda, dots, a_{n,n}-lambda$.
  The determinant of a triangular matrix is the product of its diagonal entries:
  $ text("det")(A - lambda I) = (a_{1,1}-lambda)(a_{2,2}-lambda)dots(a_{n,n}-lambda) $
  The roots of this polynomial are precisely $lambda = a_{i,i}$.
]

#check_point[
  Find the eigenvalues of $mat(3, 0, 0; 2, 1, 0; 5, 4, 7)$.
]

#check_point[
  If $lambda$ is an eigenvalue of $A$, show that $lambda^2$ is an eigenvalue of $A^2$. (Hint: start with $A bold(x) = lambda bold(x)$ and multiply by $A$).
]

=== Application: Systems Over Time — The Steady State

*Context*: In Chapter 2, we looked at population dynamics and weather forecasting as matrix multiplications ($bold(x)_{k+1} = P bold(x)_k$). A major question in computer science and economics is: *Does this system ever settle down into an equilibrium?* 

*Mathematical formulation*: A "steady state" vector $bold(q)$ is a vector that does not change when the matrix $P$ is applied. That is, $P bold(q) = bold(q)$. Notice that this is exactly the eigenvector equation $P bold(q) = lambda bold(q)$ where the eigenvalue $lambda = 1$!

*Solution*:
For the weather matrix $P = mat(0.8, 0.4; 0.2, 0.6)$, we want to solve $P bold(q) = 1 bold(q)$, which is $(P - I)bold(q) = bold(0)$:
$ mat(-0.2, 0.4; 0.2, -0.4) vec(q_1, q_2) = vec(0, 0) $
This reduces to $-0.2 q_1 + 0.4 q_2 = 0 => q_1 = 2 q_2$. Since $q_1 + q_2 = 1$ (probabilities must sum to 100%), we get $3 q_2 = 1$, so $q_2 = 1/3$ and $q_1 = 2/3$.

*Interpretation*: No matter what the weather is today, in the long run, 66.7% of days will be Sunny and 33.3% will be Rainy. This exact principle—finding the principal eigenvector of a massive transition matrix—is how Google's PageRank algorithm ranks the internet. The "steady state" of web surfing dictates the importance of a page!

=== Application: Engineering — Stability and Vibrations

*Context*: Why did the Tacoma Narrows Bridge collapse in 1940? The answer lies in eigenvalues. Every physical structure has "natural frequencies" of vibration.

*Mathematical formulation*: The motion of a bridge can be modeled by the second-order system $bold(M) bold(x)'' + bold(K) bold(x) = bold(0)$, where $bold(M)$ is the mass matrix and $bold(K)$ is the stiffness matrix. This can be rearranged into an eigenvalue problem $(bold(K) - omega^2 bold(M))bold(v) = bold(0)$.

*Interpretation*: The eigenvalues $omega^2$ are the squares of the natural frequencies. If external forces (like wind) push the bridge at one of these frequencies, the system enters *resonance*, and the amplitude of vibration grows until the structure fails. Engineers use eigenvalues to ensure that a bridge's natural frequencies are nowhere near the frequencies of common winds or traffic.

=== Application: Computer Vision — Eigenfaces

*Context*: How can a computer recognize a human face? One of the earliest successful methods was based on PCA.

*Mathematical formulation*: We treat each face image as a long vector of pixel values. By taking thousands of such vectors and finding the eigenvectors of their covariance matrix, we get "Eigenfaces."

*Interpretation*: These eigenvectors represent the "principal components" of human faces—some capture the shape of the nose, others the distance between eyes. Any face can then be represented as a simple linear combination of just a few dozen eigenfaces. Recognition becomes a matter of comparing these few weights rather than millions of pixels.

#theorem(title: "The Cayley-Hamilton Theorem")[
  Every square matrix $A$ satisfies its own characteristic equation. That is, if $p(lambda) = text("det")(A - lambda I)$, then $p(A) = 0$.
]

=== Motivation and Context

The Cayley-Hamilton theorem is one of the most surprising and powerful results in matrix algebra. It tells us that a matrix $A$ is deeply connected to the roots of its characteristic polynomial—not just as eigenvalues, but as a functional relationship. 

If we have a $2 times 2$ matrix with characteristic polynomial $p(lambda) = lambda^2 - 5 lambda + 6$, then $A^2 - 5 A + 6 I = 0$. This allows us to express high powers of $A$ (like $A^{100}$) as a linear combination of just $I, A, A^2, dots, A^{n-1}$. It also provides a way to calculate the inverse of a matrix using only addition and multiplication of the matrix itself.

#check_point[
  Verify the Cayley-Hamilton Theorem for $A = mat(1, 2; 0, 3)$. (Hint: find $p(lambda)$, then compute $p(A)$).
]

== Diagonalization and Matrix Powers

=== Motivation and Context

One of the most computationally expensive operations in linear algebra is calculating $A^k$ for large $k$. This occurs every time we model population growth over many years, or simulate the movement of heat over time.

However, if we can find a coordinate system where the matrix $A$ acts as a simple scaling along each axis, then $A^k$ becomes trivial—we just scale the axes $k$ times. This process of "uncoupling" the variables is called *diagonalization*. A diagonalizable matrix is one that can be decomposed into its eigenvalues and eigenvectors, providing a "highway" for fast calculations.

=== Definitions

#definition(title: "Similarity")[
  An $n times n$ matrix $A$ is *similar* to $B$ if there exists an invertible matrix $P$ such that $A = P B P^{-1}$. Similar matrices share the same eigenvalues.
]

#definition(title: "Diagonalizable Matrix")[
  A square matrix $A$ is *diagonalizable* if it is similar to a diagonal matrix $D$. That is, $A = P D P^{-1}$ for some invertible $P$ and diagonal $D$.
]

=== Theorems and Proofs

#theorem(title: "The Diagonalization Theorem")[
  An $n times n$ matrix $A$ is diagonalizable if and only if $A$ has $n$ linearly independent eigenvectors. 
  In this case, the columns of $P$ are the eigenvectors, and the diagonal entries of $D$ are the corresponding eigenvalues.
]

#proof[
  _Strategy_: We will prove the "if" direction: if a matrix has $n$ linearly independent eigenvectors, it can be factored as $P D P^{-1}$. We do this by constructing the matrices $P$ and $D$ directly from the eigenvectors and eigenvalues.

  *Step 1: Construct the matrix P*.
  Let $bold(v)_1, bold(v)_2, dots, bold(v)_n$ be the $n$ linearly independent eigenvectors of $A$, with corresponding eigenvalues $lambda_1, lambda_2, dots, lambda_n$.
  We construct an $n times n$ matrix $P$ by placing these eigenvectors as its columns:
  $ P = mat(bold(v)_1, bold(v)_2, dots, bold(v)_n) $
  Because these $n$ columns are linearly independent, the Invertible Matrix Theorem guarantees that the matrix $P$ is invertible. Therefore, $P^{-1}$ exists.

  *Step 2: Compute AP*.
  Let's multiply the original matrix $A$ by our new matrix $P$. By the column-view of matrix multiplication, $A$ multiplies each column of $P$ individually:
  $ A P = A mat(bold(v)_1, bold(v)_2, dots, bold(v)_n) = mat(A bold(v)_1, A bold(v)_2, dots, A bold(v)_n) $
  Since we know that each $bold(v)_i$ is an eigenvector, we can substitute $A bold(v)_i = lambda_i bold(v)_i$:
  $ A P = mat(lambda_1 bold(v)_1, lambda_2 bold(v)_2, dots, lambda_n bold(v)_n) $

  *Step 3: Construct the diagonal matrix D*.
  We define $D$ as a diagonal matrix containing the eigenvalues of $A$ in the exact same order as the eigenvectors in $P$:
  $ D = mat(lambda_1, 0, dots, 0; 0, lambda_2, dots, 0; dots, dots, dots, dots; 0, 0, dots, lambda_n) $
  Now, let's multiply $P$ by $D$. Right-multiplying a matrix by a diagonal matrix scales the columns of the first matrix by the diagonal entries:
  $ P D = mat(bold(v)_1, bold(v)_2, dots, bold(v)_n) mat(lambda_1, 0, dots, 0; 0, lambda_2, dots, 0; dots, dots, dots, dots; 0, 0, dots, lambda_n) = mat(lambda_1 bold(v)_1, lambda_2 bold(v)_2, dots, lambda_n bold(v)_n) $

  *Step 4: Conclude the factorization*.
  Look at the results of Step 2 and Step 3. They are identical! Therefore, we have proven that:
  $ A P = P D $
  Since we established in Step 1 that $P$ is invertible, we can right-multiply both sides of this equation by $P^{-1}$:
  $ (A P) P^{-1} = (P D) P^{-1} $
  $ A I = P D P^{-1} $
  $ A = P D P^{-1} $
  This completes the proof. The matrix $A$ is diagonalizable, and its "DNA" is fully exposed in $P$ and $D$.
]

#check_point[
  If $A = P D P^{-1}$, prove that $A^k = P D^k P^{-1}$.
]

=== Classic Problem: Calculating Large Matrix Powers

*Example 7.3* (Step-by-Step Walkthrough: Diagonalization).
*Problem*: Compute $A^{10}$ for $A = mat(7, 2; -4, 1)$.

*Step 1: Find Eigenvalues*. 
Solve $text("det")(A - lambda I) = 0$:
$ (7-lambda)(1-lambda) - (-8) = lambda^2 - 8 lambda + 15 = 0 $
Factoring yields $(lambda-3)(lambda-5) = 0$. So, $lambda_1 = 3, lambda_2 = 5$.

*Step 2: Find Eigenvectors*.
For $lambda_1=3$: Solve $(A-3I)bold(x) = bold(0)$:
$ mat(4, 2; -4, -2) vec(x_1, x_2) = vec(0, 0) => 2x_1 + x_2 = 0 $
A basis vector is $bold(v)_1 = vec(1, -2)$.

For $lambda_2=5$: Solve $(A-5I)bold(x) = bold(0)$:
$ mat(2, 2; -4, -4) vec(x_1, x_2) = vec(0, 0) => x_1 + x_2 = 0 $
A basis vector is $bold(v)_2 = vec(1, -1)$.

*Step 3: Form P and D*.
Place the eigenvectors in $P$ and the eigenvalues in $D$ (in matching order!):
$ P = mat(1, 1; -2, -1), quad D = mat(3, 0; 0, 5) $
Calculate $P^{-1}$: $text("det") P = -1 - (-2) = 1$. So $P^{-1} = mat(-1, -1; 2, 1)$.

*Step 4: Calculate the Power*.
$ A^{10} = P D^{10} P^{-1} = mat(1, 1; -2, -1) mat(3^{10}, 0; 0, 5^{10}) mat(-1, -1; 2, 1) $
Since $D$ is diagonal, we simply raised its diagonal entries to the 10th power.

*What to remember*: Diagonalization turns a matrix power problem into a scalar power problem.

== The Spectral Theorem for Symmetric Matrices

=== Motivation and Context

Symmetric matrices ($A = A^T$) are the "royalty" of linear algebra. They appear everywhere in nature: in the stress tensors of engineering, the covariance matrices of statistics, and the energy operators of quantum mechanics.

Symmetric matrices possess a beautiful geometric property: their eigenvectors are always *orthogonal*. This means that every symmetric transformation can be understood as a set of scalings along mutually perpendicular directions. This is the *Spectral Theorem*, and it is the reason why we can always find "principal components" in data.

=== Theorems and Proofs

#theorem(title: "The Spectral Theorem")[
  An $n times n$ symmetric matrix $A$ has the following properties:
  1. $A$ has $n$ real eigenvalues, counting multiplicities.
  2. The dimension of the eigenspace for each eigenvalue $lambda$ equals the multiplicity of $lambda$ as a root of the characteristic equation.
  3. The eigenspaces are mutually orthogonal.
  4. $A$ is *orthogonally diagonalizable*: $A = P D P^T$ where $P$ is an orthogonal matrix ($P^{-1} = P^T$).
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Original Grid
    grid((-1,-1), (3,3), stroke: gray.lighten(80%))
    line((0,0), (1,0), stroke: blue, name: "e1")
    line((0,0), (0,1), stroke: red, name: "e2")
    
    // Diagonal Action
    translate((6, 0))
    grid((-1,-1), (3,3), stroke: gray.lighten(80%))
    // A = [2, 0; 0, 0.5]
    line((0,0), (2,0), stroke: blue, name: "ae1")
    line((0,0), (0,0.5), stroke: red, name: "ae2")
    
    content((-2.5, 1), [Diagonal Action])
    content((1, -1.5), [Scaling along Axes])
  }),
  caption: [The geometric meaning of diagonalization: $A$ behaves like a diagonal matrix when viewed through the "lens" of its eigenvectors.]
)

== Quadratic Forms and Optimization

=== Motivation and Context

In multivariable calculus, we often want to know if a point is a maximum, a minimum, or a "saddle point." Linear algebra provides the answer through *Quadratic Forms*. A quadratic form is a function $f(bold(x)) = bold(x)^T A bold(x)$. 

The "shape" of this function is entirely determined by the eigenvalues of $A$. If you imagine $f(bold(x))$ as a landscape, the eigenvalues tell you whether you are standing in a valley, on a peak, or at a mountain pass.

=== Definitions

#definition(title: "Positive Definite, Negative Definite, and Indefinite")[
  Let $A$ be a symmetric matrix and $lambda_i$ its eigenvalues.
  1. $A$ is *Positive Definite* if all $lambda_i > 0$. The landscape is a valley (Minimum).
  2. $A$ is *Negative Definite* if all $lambda_i < 0$. The landscape is a peak (Maximum).
  3. $A$ is *Indefinite* if there are both positive and negative eigenvalues. The landscape is a saddle point.
]

=== Application: Optimization — The Second Derivative Test

*Context*: In machine learning, we train models by minimizing a "loss function." To do this efficiently, we need to know the curvature of the loss landscape.

*Mathematical formulation*: The second-order approximation of a function $f$ at a point is given by the *Hessian matrix* $H$. 

*Interpretation*: If the Hessian is positive definite at a point where the gradient is zero, we have found a local minimum. If it is indefinite, we are at a saddle point and must keep searching. Eigenvalues are the "compass" that guides optimization algorithms toward the best possible model.

== Numerical Perspectives: The Power Method

=== Motivation and Context

For a $2 times 2$ matrix, we can solve the characteristic polynomial. For a $1000 times 1000$ matrix, finding the roots of a degree-1000 polynomial is practically impossible. Furthermore, in many applications (like PageRank), we only care about the *largest eigenvalue* and its corresponding eigenvector.

The *Power Method* is a simple yet brilliant algorithm that finds this "dominant" eigenvalue by repeatedly applying the matrix to a random starting vector. Because the matrix scales space most intensely along the axis of the largest eigenvalue, any vector will eventually align with that axis after enough multiplications.

=== The Algorithm

#definition(title: "The Power Method")[
  1. Start with a non-zero vector $bold(x)_0$.
  2. For $k = 0, 1, 2, dots$:
     - Compute $bold(y)_k = A bold(x)_k$.
     - Set $bold(x)_{k+1} = bold(y)_k / ||bold(y)_k||$ (Normalization).
  3. The vector $bold(x)_k$ converges to the dominant eigenvector.
]

#check_point[
  Apply one step of the Power Method to $A = mat(2, 1; 1, 2)$ starting with $bold(x)_0 = vec(1, 0)$. Normalize your result using the Euclidean norm.
]

#theorem(title: "The Ratio of Dominance")[
  The speed of convergence of the Power Method is determined by the ratio of the two largest eigenvalues, $|lambda_2 / lambda_1|$. If this ratio is close to 1, the convergence will be slow. If it is close to 0, the convergence will be very fast.
]

=== Application: Web Ranking — The Principal Eigenvector

*Context*: Google's PageRank algorithm treats the entire internet as a massive matrix $P$. A surfer's probability of being on a page is given by the steady-state vector $bold(q)$, which satisfies $P bold(q) = 1 bold(q)$.

*Interpretation*: Because $P$ is a stochastic matrix, its largest eigenvalue is $lambda = 1$. The Power Method is used to find this "principal eigenvector" $bold(q)$ by repeatedly simulating millions of random walks across the web. The final coordinate of each page in this vector becomes its rank.

== Exercises

*Exercise 7.1* (Verification). Is $lambda = 2$ an eigenvalue of $mat(3, 2; 3, 8)$?

*Exercise 7.2* (Characteristic Polynomial). Find the characteristic polynomial of $mat(5, -2; 1, 3)$.

*Exercise 7.3* (Eigenvalues). Find the eigenvalues of $mat(1, 2, 3; 0, 5, 6; 0, 0, 9)$.

*Exercise 7.4* (Eigenspace). Find a basis for the eigenspace of $mat(4, -1, 6; 2, 1, 6; 2, -1, 8)$ corresponding to $lambda = 2$.

*Exercise 7.5* (Diagonalization). Diagonalize $A = mat(1, 0; 6, -1)$.

*Exercise 7.6* (Symmetry). Show that $mat(1, 1; 1, 1)$ is orthogonally diagonalizable. Find the orthogonal matrix $P$.

*Exercise 7.7* (Markov Chains). A car rental company has two locations, A and B. Each week, 80% of cars rented at A are returned to A, and 20% to B. 30% of cars rented at B are returned to A, and 70% to B. Find the steady-state distribution of cars.

*Exercise 7.8* (Trace and Det). Prove that the sum of the eigenvalues of $A$ equals the trace of $A$, and the product of the eigenvalues equals $text("det") A$. (Check for a $2 times 2$ matrix).

*Exercise 7.9* (Computer Science - Physics Engines). A game engine models a damped spring using the differential equation $bold(x)'(t) = A bold(x)(t)$ where $A = mat(0, 1; -k, -c)$. Find the eigenvalues of $A$ when stiffness $k=2$ and damping $c=3$. Since the eigenvalues are negative, what happens to the spring over time?

*Exercise 7.10* (Finance - Risk Axes). A covariance matrix representing the risk between two stocks is $S = mat(4, 2; 2, 4)$. Since $S$ is symmetric, find its eigenvalues and orthogonal eigenvectors to determine the independent "principal axes" of risk.

*Exercise 7.11* (Challenge). Prove that if $A$ is invertible, then $lambda$ is an eigenvalue of $A$ if and only if $1/lambda$ is an eigenvalue of $A^{-1}$.

*Exercise 7.12* (Proving - Eigenvectors of Distinct Eigenvalues). Prove that if $bold(v)_1, dots, bold(v)_k$ are eigenvectors corresponding to distinct eigenvalues $lambda_1, dots, lambda_k$, then the set $\{bold(v)_1, dots, bold(v)_k\}$ is linearly independent.

*Exercise 7.13* (n-Dimensions - Spectral Decomposition). Let $A$ be an $n times n$ symmetric matrix with orthonormal eigenvectors $bold(u)_1, dots, bold(u)_n$ and eigenvalues $lambda_1, dots, lambda_n$. Prove that $A$ can be written as $A = sum_{i=1}^n lambda_i bold(u)_i bold(u)_i^T$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 7.1*:
  The matrix is lower triangular. For triangular matrices, the eigenvalues are simply the entries on the main diagonal.
  Thus, the eigenvalues are $lambda_1 = 3, lambda_2 = 1, lambda_3 = 7$.

  *Solution to CP 7.2*:
  Given $A bold(x) = lambda bold(x)$. Multiplying by $A$ from the left:
  $ A(A bold(x)) = A(lambda bold(x)) $
  $ A^2 bold(x) = lambda (A bold(x)) = lambda (lambda bold(x)) = lambda^2 bold(x) $.
  Thus, $lambda^2$ is an eigenvalue of $A^2$ with the same eigenvector.

  *Solution to CP 7.3*:
  $A^k = (P D P^{-1})^k$.
  $A^k = (P D P^{-1}) (P D P^{-1}) dots (P D P^{-1})$
  Notice the adjacent $P^{-1} P$ terms cancel out to become the identity matrix $I$:
  $A^k = P D (I) D (I) dots D P^{-1} = P D^k P^{-1}$.

  *Solution to CP 7.4 (Jordan Form)*:
  $A - 3 I = mat(0, 1, 0; 0, 0, 0; 0, 0, 0)$.
  The characteristic polynomial is $(3 - lambda)^3$, so $text("am")(3) = 3$.
  The null space of $A - 3 I$ has two free variables ($x_1$ and $x_3$ are free, $x_2 = 0$).
  Thus, $text("gm")(3) = 2$.
  Since $text("gm") < text("am")$, the matrix is defective. Its Jordan form would contain one $2 times 2$ block and one $1 times 1$ block.

  *Solution to CP 7.5 (Power Method)*:
  $bold(y)_0 = A bold(x)_0 = mat(2, 1; 1, 2) vec(1, 0) = vec(2, 1)$.
  $||bold(y)_0|| = sqrt(2^2 + 1^2) = sqrt(5)$.
  $bold(x)_1 = 1/sqrt(5) vec(2, 1) approx vec(0.894, 0.447)$.

  *Solution to CP 7.6 (Cayley-Hamilton)*:
  For $A = mat(1, 2; 0, 3)$, the characteristic polynomial is $p(lambda) = (1 - lambda)(3 - lambda) = lambda^2 - 4 lambda + 3$.
  First, compute $A^2$:
  $ A^2 = mat(1, 2; 0, 3) mat(1, 2; 0, 3) = mat(1, 2+6; 0, 9) = mat(1, 8; 0, 9) $.
  Now, substitute $A$ into the polynomial $p(A) = A^2 - 4 A + 3 I$:
  $ p(A) = mat(1, 8; 0, 9) - 4 mat(1, 2; 0, 3) + 3 mat(1, 0; 0, 1) $
  $ p(A) = mat(1, 8; 0, 9) - mat(4, 8; 0, 12) + mat(3, 0; 0, 3) = mat(1-4+3, 8-8+0; 0-0+0, 9-12+3) = mat(0, 0; 0, 0) $.
  The theorem is verified.
]

== Solutions to Chapter 7

#solution_box[
  *Solution 7.1*: $text("det")(A - 2I) = text("det") mat(1, 2; 3, 6) = 6 - 6 = 0$. Yes, 2 is an eigenvalue.
  
  *Solution 7.2*: $(5-lambda)(3-lambda) + 2 = lambda^2 - 8 lambda + 17$.
  
  *Solution 7.3*: The matrix is triangular, so eigenvalues are the diagonal: $1, 5, 9$.
  
  *Solution 7.4*: $A - 2I = mat(2, -1, 6; 2, -1, 6; 2, -1, 6) -> mat(2, -1, 6; 0, 0, 0; 0, 0, 0)$. 
  $2 x_1 - x_2 + 6 x_3 = 0 => x_2 = 2 x_1 + 6 x_3$.
  Basis: $\{vec(1, 2, 0), vec(0, 6, 1)\}$.
  
  *Solution 7.5*: $lambda = 1, -1$. $bold(v)_1 = vec(1, 3)$ for $lambda=1$. $bold(v)_2 = vec(0, 1)$ for $lambda=-1$. $P = mat(1, 0; 3, 1)$, $D = mat(1, 0; 0, -1)$.
  
  *Solution 7.6*: $A = mat(1, 1; 1, 1)$. $lambda = 0, 2$. 
  $bold(v)_1 = vec(-1, 1)$, $bold(v)_2 = vec(1, 1)$. Normalize them: $bold(u)_1 = 1/sqrt(2) vec(-1, 1)$, $bold(u)_2 = 1/sqrt(2) vec(1, 1)$.
  $P = 1/sqrt(2) mat(-1, 1; 1, 1)$. Since columns are orthonormal, $P$ is orthogonal.
  
  *Solution 7.7*: Transition matrix $P = mat(0.8, 0.3; 0.2, 0.7)$. Solve $(P - I)bold(q) = 0$.
  $mat(-0.2, 0.3; 0.2, -0.3) vec(q_1, q_2) = vec(0, 0) => -0.2 q_1 + 0.3 q_2 = 0 => 2 q_1 = 3 q_2 => q_1 = 1.5 q_2$.
  Since $q_1 + q_2 = 1$, $2.5 q_2 = 1 => q_2 = 0.4$, so $q_1 = 0.6$. The steady state is 60% at A and 40% at B.

  *Solution 7.8*: Let $A = mat(a, b; c, d)$. Char poly: $lambda^2 - (a+d)lambda + (a d - b c) = 0$.
  Sum of roots $= -(-(a+d)) = a+d = text("tr")(A)$.
  Product of roots $= a d - b c = text("det") A$.
  
  *Solution 7.9*: $A = mat(0, 1; -2, -3)$. Characteristic polynomial is $(-lambda)(-3-lambda) - (-2) = lambda^2 + 3 lambda + 2 = (lambda+1)(lambda+2) = 0$. The eigenvalues are $-1$ and $-2$. Since they are negative, the solution involves $e^{-t}$ and $e^{-2t}$, meaning the spring's motion decays to zero (it comes to rest).

  *Solution 7.10*: Characteristic polynomial is $(4-lambda)^2 - 4 = lambda^2 - 8 lambda + 12 = (lambda-6)(lambda-2) = 0$. Eigenvalues are $6$ and $2$.
  For $lambda=6$, $S-6I = mat(-2, 2; 2, -2) => bold(v)_1 = vec(1, 1)$.
  For $lambda=2$, $S-2I = mat(2, 2; 2, 2) => bold(v)_2 = vec(-1, 1)$.
  These two orthogonal vectors define the independent axes of risk in the portfolio.
  
  *Solution 7.11*: $A bold(x) = lambda bold(x)$. Multiply by $A^{-1}$ and divide by $lambda$: $1/lambda bold(x) = A^{-1} bold(x)$.

  *Solution 7.12*:
  Assume the set is dependent. Let $p$ be the smallest index such that $bold(v)_p$ is a combination of its predecessors: $bold(v)_p = c_1 bold(v)_1 + dots + c_{p-1} bold(v)_{p-1})$.
  Multiply by $A$: $lambda_p bold(v)_p = c_1 lambda_1 bold(v)_1 + dots + c_{p-1} lambda_{p-1} bold(v)_{p-1})$.
  Multiply the first equation by $lambda_p$: $lambda_p bold(v)_p = c_1 lambda_p bold(v)_1 + dots + c_{p-1} lambda_p bold(v)_{p-1})$.
  Subtracting the two: $bold(0) = c_1 (lambda_1 - lambda_p)bold(v)_1 + dots + c_{p-1} (lambda_{p-1} - lambda_p)bold(v)_{p-1}$.
  Since $v_1, dots, v_{p-1}$ are independent and $lambda_i != lambda_p$, all $c_i = 0$, implying $v_p = 0$, a contradiction.

  *Solution 7.13*:
  We know $A = P D P^T$ where $P = mat(bold(u)_1, dots, bold(u)_n)$ and $D$ is diagonal with $lambda_i$.
  By the column-row expansion of matrix multiplication:
  $A = mat(bold(u)_1, dots, bold(u)_n) mat(lambda_1, dots, 0; dots, dots, dots; 0, dots, lambda_n) mat(bold(u)_1^T; dots; bold(u)_n^T)$
  $= mat(lambda_1 bold(u)_1, dots, lambda_n bold(u)_n) mat(bold(u)_1^T; dots; bold(u)_n^T) = sum_{i=1}^n lambda_i bold(u)_i bold(u)_i^T$.
]
