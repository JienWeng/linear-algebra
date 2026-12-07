#import "../lib.typ": *

= Orthogonality and Least Squares

== Inner Product Spaces: Geometry in Abstract Spaces

=== Motivation and Context

In Chapter 1, we introduced the dot product as a tool for measuring lengths and angles in $RR^n$. However, now that we have generalized our view of "vectors" to include polynomials and functions, we need a way to measure "distance" and "perpendicularity" between these abstract objects. 

How do we define the angle between two polynomials? How do we measure the distance between two audio signals? The answer lies in the *inner product*. By defining an inner product, we turn a plain vector space into an *inner product space*, effectively "installing" a geometry into the space. This allows us to talk about the "best approximation" of a complex function using simpler ones, which is the mathematical engine behind Fourier series and modern data compression.

=== Definitions

#definition(title: "Inner Product")[
  An *inner product* on a vector space $V$ is a function that assigns to each pair of vectors $bold(u), bold(v)$ a scalar $chevron.l bold(u), bold(v) chevron.r$ such that for all $bold(u), bold(v), bold(w) in V$ and scalar $c$:
  1. $chevron.l bold(u), bold(v) chevron.r = chevron.l bold(v), bold(u) chevron.r$ (Symmetry).
  2. $chevron.l bold(u) + bold(v), bold(w) chevron.r = chevron.l bold(u), bold(w) chevron.r + chevron.l bold(v), bold(w) chevron.r$ (Additivity).
  3. $chevron.l c bold(u), bold(v) chevron.r = c chevron.l bold(u), bold(v) chevron.r$ (Homogeneity).
  4. $chevron.l bold(u), bold(u) chevron.r >= 0$, and $chevron.l bold(u), bold(u) chevron.r = 0 => bold(u) = bold(0)$ (Positivity).
]

#definition(title: "Norm and Orthogonality")[
  In an inner product space:
  1. The *norm* (length) of $bold(v)$ is $||bold(v)|| = sqrt((chevron.l bold(v), bold(v) chevron.r))$.
  2. Vectors $bold(u)$ and $bold(v)$ are *orthogonal* if $chevron.l bold(u), bold(v) chevron.r = 0$.
]

=== Concrete Examples

*Example 6.1* (Standard Dot Product). In $RR^n$, the dot product $bold(u) dot bold(v)$ is an inner product.

*Example 6.2* (Polynomial Inner Product). On $P_n$, we can define an inner product using evaluation at specific points $t_0, dots, t_n$:
$ chevron.l p, q chevron.r = p(t_0)q(t_0) + dots + p(t_n)q(t_n) $

*Example 6.3* (Integral Inner Product). On $C[a, b]$, the set of continuous functions, a common inner product is:
$ chevron.l f, g chevron.r = integral_a^b f(t)g(t) d t $

=== Theorems and Proofs

#theorem(title: "The Cauchy-Schwarz Inequality")[
  In any inner product space $V$, for all $bold(u), bold(v) in V$:
  $ |chevron.l bold(u), bold(v) chevron.r| <= ||bold(u)|| dot ||bold(v)|| $
]

#proof[
  The proof is identical to the one in $RR^n$ (Section 1.2), using only the four inner product axioms. This demonstrates the power of abstraction: proving it once proves it for functions, matrices, and numbers simultaneously.
]

#check_point[
  Using the integral inner product on $C[0, 1]$, compute $chevron.l f, g chevron.r$ for $f(t) = t$ and $g(t) = t^2$.
]

=== Application: Computer Science — Signal Correlation

*Context*: In telecommunications, a receiver needs to detect a specific "signature" signal within a noisy broadcast.

*Mathematical formulation*: The "similarity" between the received signal $f(t)$ and the signature $g(t)$ is measured by their inner product (correlation).

*Interpretation*: If the signals are orthogonal, the correlation is zero. If they are perfectly aligned, the inner product is maximized. This is how your phone distinguishes its data from other nearby devices.

== Orthogonal Sets and Bases

=== Motivation and Context

Coordinates are easiest to work with when the "axes" are perpendicular and have unit length. In $RR^3$, we love the standard basis $\{bold(i), bold(j), bold(k)\}$ because the vectors don't "interfere" with each other.

An *orthogonal basis* generalizes this idea. If we have a basis where every vector is perpendicular to every other vector, calculating coordinates becomes trivial—instead of solving a system of equations, we simply "project" our vector onto each axis using the inner product.

=== Definitions

#definition(title: "Orthogonal Set")[
  A set of vectors $\{bold(u)_1, dots, bold(u)_p\}$ is an *orthogonal set* if $chevron.l bold(u)_i, bold(u)_j chevron.r = 0$ for all $i != j$. If, in addition, each vector has norm 1, it is called an *orthonormal set*.
]

=== Theorems and Proofs

#theorem(title: "Linear Independence of Orthogonal Sets")[
  If $S = \{bold(u)_1, dots, bold(u)_p\}$ is an orthogonal set of non-zero vectors, then $S$ is linearly independent.
]

#proof[
  _Strategy_: To prove a set is linearly independent, we must start with the general linear combination set equal to the zero vector, and mathematically force all the scalar coefficients to be zero. We will use the inner product to "sift" out one coefficient at a time.

  *Step 1: Set up the dependence equation*.
  Suppose we have a linear combination that equals the zero vector:
  $ c_1 bold(u)_1 + c_2 bold(u)_2 + dots + c_p bold(u)_p = bold(0) $

  *Step 2: Take the inner product with $u_i$*.
  Choose an arbitrary index $i$ (from 1 to $p$). Take the inner product of both sides of the equation with the vector $bold(u)_i$:
  $ chevron.l (c_1 bold(u)_1 + c_2 bold(u)_2 + dots + c_p bold(u)_p), bold(u)_i chevron.r = chevron.l bold(0), bold(u)_i chevron.r $
  The inner product of the zero vector with any vector is 0, so the right side is 0.

  *Step 3: Distribute using inner product axioms*.
  Using the additivity and homogeneity (scaling) properties of the inner product, we can expand the left side:
  $ c_1 chevron.l bold(u)_1, bold(u)_i chevron.r + dots + c_i chevron.l bold(u)_i, bold(u)_i chevron.r + dots + c_p chevron.l bold(u)_p, bold(u)_i chevron.r = 0 $

  *Step 4: Apply the orthogonality property*.
  Because $S$ is an orthogonal set, $chevron.l bold(u)_j, bold(u)_i chevron.r = 0$ for every $j != i$. This means every single term in that massive sum evaluates to zero, *except* for the $i$-th term:
  $ 0 + dots + 0 + c_i chevron.l bold(u)_i, bold(u)_i chevron.r + 0 + dots + 0 = 0 $
  $ c_i chevron.l bold(u)_i, bold(u)_i chevron.r = 0 $

  *Step 5: Conclude the coefficient is zero*.
  We are given that the vectors in $S$ are non-zero. Therefore, by the positivity axiom, $chevron.l bold(u)_i, bold(u)_i chevron.r > 0$. The only way the product $c_i (text("positive number"))$ can equal 0 is if the scalar $c_i = 0$.

  *Conclusion*: Since $i$ was chosen arbitrarily, this process can be repeated for every vector in the set, proving that $c_1 = c_2 = dots = c_p = 0$. Because the trivial solution is the *only* solution, the set $S$ is mathematically proven to be linearly independent.
]

#check_point[
  Given an orthogonal basis $B = \{bold(u)_1, bold(u)_2\}$, write the formula for the coordinates $c_1, c_2$ of a vector $bold(y) = c_1 bold(u)_1 + c_2 bold(u)_2$.
]

== Orthogonal Projections and the Best Approximation

=== Motivation and Context

In many real-world problems, we cannot find an exact solution to $A bold(x) = bold(b)$. For example, in a science experiment, we might have 100 data points but only 2 variables to solve for. The system is "overdetermined."

Instead of giving up, we look for the *best possible solution*. This means finding a vector $hat(bold(y))$ in the subspace spanned by the columns of $A$ that is as "close" as possible to the target $bold(b)$. Geometrically, this closest point is the *orthogonal projection*. This principle is the foundation of *Least Squares Regression*, used in every field from economics to physics to "fit" a model to data.

=== Definitions

#definition(title: "The Orthogonal Decomposition Theorem")[
  Let $W$ be a subspace of $V$. Every vector $bold(y) in V$ can be uniquely written in the form:
  $ bold(y) = hat(bold(y)) + bold(z) $
  where $hat(bold(y))$ is in $W$ and $bold(z)$ is in $W^perp$ (orthogonal to every vector in $W$).
  $hat(bold(y))$ is called the *orthogonal projection of $bold(y)$ onto $W$*.
]

=== Concrete Examples

*Example 6.4* (Projecting onto a Plane). 
If $\{bold(u)_1, bold(u)_2\}$ is an orthogonal basis for $W$, then:
$ hat(bold(y)) = (chevron.l bold(y), bold(u)_1 chevron.r / chevron.l bold(u)_1, bold(u)_1 chevron.r))bold(u)_1 + (chevron.l bold(y), bold(u)_2 chevron.r / chevron.l bold(u)_2, bold(u)_2 chevron.r))bold(u)_2 $

=== Theorems and Proofs

#theorem(title: "The Best Approximation Theorem")[
  Let $W$ be a subspace of $V$ and $bold(y)$ any vector in $V$. Then $hat(bold(y)) = text("proj")_W bold(y)$ is the unique point in $W$ closest to $bold(y)$, meaning:
  $ ||bold(y) - hat(bold(y))|| < ||bold(y) - bold(v)|| $
  for all $bold(v) in W$ such that $bold(v) != hat(bold(y))$.
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Subspace W (a plane)
    fill(gray.lighten(90%))
    line((-2, -1), (2, -0.5), (3, 1.5), (-1, 1), close: true, stroke: gray)
    content((2, 0), $W$)

    // Vector y
    line((0,0), (1, 2.5), stroke: (thickness: 1.5pt, paint: red), name: "y")
    content("y.end", $bold(y)$, anchor: "south")

    // Projection hat(y)
    line((0,0), (1, 0.5), stroke: (thickness: 2pt, paint: blue), name: "yhat")
    content("yhat.end", $hat(bold(y))$, anchor: "north", padding: 5pt)

    // Error vector z
    line((1, 0.5), (1, 2.5), stroke: (paint: purple, dash: "dashed"), name: "z")
    content("z.mid", $bold(z) perp W$, anchor: "west", padding: 5pt)
    
    // Right angle mark
    line((1, 0.7), (1.2, 0.7), (1.2, 0.5), stroke: gray)
  }),
  caption: [The Best Approximation: $hat(bold(y))$ is the unique point in $W$ that minimizes the distance to $bold(y)$.]
)

== The Gram Determinant: Volume in n-Dimensions

=== Motivation and Context

In Chapter 1, we learned that the area of a parallelogram in $RR^3$ is given by the magnitude of the cross product, and the volume of a parallelepiped is given by the triple product. But what if we have a 2D parallelogram embedded in 10-dimensional space? Or a 4-dimensional "hyper-volume" in $RR^n$?

Since the cross product only exists in 3D, we need a more general tool. The *Gram Determinant* is that tool. It allows us to calculate the $k$-dimensional volume of any parallelotope spanned by vectors $\{bold(v)_1, dots, bold(v)_k\}$ in any space $RR^n$.

=== Definitions

#definition(title: "The Gram Matrix")[
  Let $A$ be a matrix whose columns are the vectors $\{bold(v)_1, dots, bold(v)_k\}$. The *Gram Matrix* $G$ is the symmetric matrix of all possible inner products:
  $ G = A^T A = mat(chevron.l bold(v)_1, bold(v)_1 chevron.r, dots, chevron.l bold(v)_1, bold(v)_k chevron.r; dots, dots, dots; chevron.l bold(v)_k, bold(v)_1 chevron.r, dots, chevron.l bold(v)_k, bold(v)_k chevron.r) $
]

#theorem(title: "The Volume Formula")[
  The $k$-dimensional volume $V$ of the parallelotope spanned by $\{bold(v)_1, dots, bold(v)_k\}$ is:
  $ V = sqrt(text("det")(A^T A)) $
]

#proof[
  _Intuition_: If the vectors are orthonormal, $A^T A = I$, and the volume is $sqrt(1) = 1$, which makes sense for a unit hyper-cube. If the vectors are linearly dependent, the determinant is 0, meaning the $k$-dimensional volume has collapsed, also making sense. The Gram determinant effectively "squares" the volume to remove the dependence on the surrounding $n$-dimensional coordinate system.
]

#check_point[
  Find the area of the 2D parallelogram in $RR^3$ spanned by $bold(v)_1 = vec(1, 1, 0)$ and $bold(v)_2 = vec(0, 1, 1)$ using the Gram determinant.
]

== The Gram-Schmidt Process and QR Decomposition

=== Motivation and Context

We have seen that orthogonal bases are incredibly convenient. But what if we are handed a "messy," non-orthogonal basis? The *Gram-Schmidt Process* is a geometric algorithm that "straightens out" any basis, transforming it into an orthogonal one without changing the space it spans.

In numerical linear algebra, this process is used to factor a matrix $A$ into $A = Q R$, where $Q$ has orthonormal columns and $R$ is upper triangular. This factorization is the secret to stable and fast computations in modern software.

=== Definitions

#definition(title: "The Gram-Schmidt Process")[
  Given a basis $\{bold(x)_1, dots, bold(x)_p\}$ for a subspace $W$, define:
  1. $bold(v)_1 = bold(x)_1$
  2. $bold(v)_2 = bold(x)_2 - text("proj")_{bold(v)_1} bold(x)_2$
  3. $bold(v)_3 = bold(x)_3 - text("proj")_{bold(v)_1} bold(x)_3 - text("proj")_{bold(v)_2} bold(x)_3$
  The set $\{bold(v)_1, dots, bold(v)_p\}$ is an orthogonal basis for $W$.
]

=== Concrete Examples

*Example 6.5* (Step-by-Step Walkthrough: Gram-Schmidt).
*Problem*: Find an orthogonal basis for the subspace spanned by $bold(x)_1 = vec(1, 1, 1, 1)$ and $bold(x)_2 = vec(0, 1, 1, 1)$.

*Step 1: Set the first vector*.
$ bold(v)_1 = bold(x)_1 = vec(1, 1, 1, 1) $

*Step 2: Subtract the projection of $x_2$ onto $v_1$*.
First, compute the projection:
$ text("proj")_{bold(v)_1} bold(x)_2 = ( (bold(x)_2 dot bold(v)_1) / (bold(v)_1 dot bold(v)_1) ) bold(v)_1 = ( 3 / 4 ) vec(1, 1, 1, 1) = vec(3/4, 3/4, 3/4, 3/4) $
Next, subtract this from $bold(x)_2$:
$ bold(v)_2 = vec(0, 1, 1, 1) - vec(3/4, 3/4, 3/4, 3/4) = vec(-3/4, 1/4, 1/4, 1/4) $

*Step 3: Optional Scaling*.
To avoid fractions, we can scale $bold(v)_2$ by 4 (this preserves orthogonality).
$ bold(v)'_2 = vec(-3, 1, 1, 1) $

*Conclusion*: The orthogonal basis is $\{vec(1, 1, 1, 1), vec(-3, 1, 1, 1)\}$.

*Example 6.6* (Advanced: Legendre Polynomials).
*Problem*: Find an orthogonal basis for $P_2$ on the interval $[-1, 1]$ starting from the standard basis $\{1, t, t^2\}$ using the integral inner product.

*Step 1: First vector*.
$ p_0(t) = 1 $

*Step 2: Orthogonalize $t$ against $p_0$*.
$ chevron.l t, 1 chevron.r = integral_{-1}^1 t d t = [1/2 t^2]_{-1}^1 = 0 $
Since $t$ and $1$ are already orthogonal on this symmetric interval, $p_1(t) = t$.

*Step 3: Orthogonalize $t^2$ against $p_0$ and $p_1$*.
$ chevron.l t^2, 1 chevron.r = integral_{-1}^1 t^2 d t = 2/3, quad chevron.l 1, 1 chevron.r = integral_{-1}^1 1 d t = 2 $
$ chevron.l t^2, t chevron.r = integral_{-1}^1 t^3 d t = 0 $
$ p_2(t) = t^2 - (2/3 / 2)(1) - (0)(t) = t^2 - 1/3 $

*Conclusion*: The orthogonal basis is $\{1, t, t^2 - 1/3\}$. These are the (unscaled) *Legendre Polynomials*, vital in physics for solving the Schrödinger and Laplace equations.

#check_point[
  Find the QR decomposition of $A = mat(3, 1; 0, 2)$ using the result from Example 6.5.
]

== Positive Definite Matrices and Cholesky Decomposition

=== Motivation and Context

In many physical and economic systems, we encounter matrices that represent "energy" or "cost." These values must always be positive. A *Positive Definite Matrix* is the higher-dimensional version of a positive number. These matrices are the backbone of optimization, as they guarantee that a function has a unique minimum point.

Because positive definite matrices are so well-behaved, they can be factored much faster than general matrices. The *Cholesky Decomposition* is a specialized LU factorization ($A = L L^T$) that is twice as fast and much more stable, making it the industry standard for solving large-scale engineering problems.

=== Definitions

#definition(title: "Positive Definite Matrix")[
  A symmetric matrix $A$ is *positive definite* if for every non-zero vector $bold(x)$, the quadratic form is strictly positive:
  $ bold(x)^T A bold(x) > 0 $
  _Eigenvalue Test_: A symmetric matrix is positive definite if and only if all its eigenvalues are strictly positive ($lambda_i > 0$).
]

#definition(title: "Cholesky Decomposition")[
  Every positive definite matrix $A$ can be uniquely factored as:
  $ A = L L^T $
  where $L$ is a lower triangular matrix with positive diagonal entries.
]

=== Concrete Examples

*Example 6.7* (Checking Positive Definiteness). Let $A = mat(2, -1; -1, 2)$.
The eigenvalues are found from $(2-lambda)^2 - 1 = 0$, giving $lambda = 3, 1$.
Since both eigenvalues are positive, $A$ is positive definite. 
Its Cholesky factor is $L = mat(sqrt(2), 0; -1/sqrt(2), sqrt(3/2))$.

== Least Squares Problems

=== Motivation and Context

When we try to solve $A bold(x) = bold(b)$ and $bold(b)$ is not in the column space of $A$, Gaussian elimination will simply say "No solution." But in data science, we need an answer.

The *Least Squares* solution $hat(bold(x))$ is the vector that makes $A hat(bold(x))$ as close to $bold(b)$ as possible. This is equivalent to solving the *Normal Equations*:
$ A^T A hat(bold(x)) = A^T bold(b) $
This simple equation is the engine behind linear regression, used to predict trends, analyze risks, and "clean" noisy data.

=== Application: Data Science — Linear Regression

*Context*: You have a set of points $(x_i, y_i)$ and want to find the line $y = m x + b$ that "best fits" the data.

*Mathematical formulation*: This leads to an overdetermined system $A bold(v) = bold(y)$ where $bold(v) = vec(m, b)$. We solve the normal equations to find the line that minimizes the sum of squared errors.

=== Application: Engineering — The Impossible Intersection

*Context*: Imagine you are standing in a field with a GPS receiver. Your receiver gets distance signals from four different satellites. In a perfect world, drawing spheres around these satellites would result in them intersecting at exactly one point in 3D space: your location. 

However, because the signals travel through the atmosphere and the clocks on the satellites aren't perfectly synchronized with your phone, the four spheres *do not intersect*. The system of equations describing your location has *no solution*.

*Mathematical formulation*: If we linearize the sphere equations, we get an overdetermined system $A bold(x) = bold(b)$ where $A$ is a $4 times 3$ matrix and $bold(x)$ is your $(x, y, z)$ position. Since no true $bold(x)$ exists, your phone's processor automatically sets up the normal equations:
$ A^T A hat(bold(x)) = A^T bold(b) $

*Interpretation*: By solving this, your phone finds the point $hat(bold(x))$ that is the "least wrong" regarding the four conflicting satellite signals. Every time you open a map app, it is running a least squares algorithm to resolve this impossible geometric paradox!

== Exercises

*Exercise 6.1* (Inner Product). Verify that $chevron.l f, g chevron.r = integral_0^1 f(t)g(t) d t$ satisfies the positivity axiom.

*Exercise 6.2* (Orthogonality). Are $p_1(t) = 1$ and $p_2(t) = t - 1/2$ orthogonal under the inner product in Exercise 6.1?

*Exercise 6.3* (Coordinates). Given orthogonal basis $\{vec(1, 1), vec(1, -1)\}$, find the coordinates of $vec(5, 3)$.

*Exercise 6.4* (Projection). Project $bold(y) = vec(1, 7)$ onto the line spanned by $bold(u) = vec(1, 1)$.

*Exercise 6.5* (Gram-Schmidt). Apply the Gram-Schmidt process to the basis $\{vec(3, 0), vec(1, 2)\}$ to find an orthogonal basis.

*Exercise 6.6* (QR Decomposition). Using the results of Exercise 6.5, write the matrix $A = mat(3, 1; 0, 2)$ as $A = Q R$, where $Q$ has orthonormal columns and $R$ is upper triangular.

*Exercise 6.7* (Normal Equations). Solve the least squares problem for $mat(1, 1; 1, 2; 1, 3) bold(x) = vec(0, 1, 2)$.

*Exercise 6.8* (Navigation). A GPS system receives inconsistent linearized signals leading to the system $x = 1$, $x = 2$, and $x = 3.5$. Formulate this as $A bold(x) = bold(b)$ and find the least squares estimate for the position $x$.

*Exercise 6.9* (Economics - Trend Line). A startup's revenue over 3 months is given by the points $(1, 10), (2, 15), (3, 30)$ (in thousands). Set up the design matrix $A$ and observation vector $bold(y)$ to find the line of best fit $y = m x + b$.

*Exercise 6.10* (Computer Science - Fourier Approximation). Let $V$ be the space of continuous functions on $[0, 2 pi]$ with the standard integral inner product. The function $text("sin")(t)$ is a basis for a 1D subspace. Set up the formula to find the orthogonal projection of the signal $f(t) = t$ onto this subspace.

*Exercise 6.11* (Challenge). Prove the Pythagorean Theorem for any orthogonal vectors $bold(u), bold(v)$ in an inner product space.

*Exercise 6.12* (Proving - Cauchy-Schwarz Equality). Prove that $|chevron.l bold(u), bold(v) chevron.r| = ||bold(u)|| dot ||bold(v)||$ if and only if $bold(u)$ and $bold(v)$ are linearly dependent (i.e., one is a scalar multiple of the other). 

*Exercise 6.13* (n-Dimensions - Distance in $RR^n$). Let $bold(u), bold(v) in RR^n$. Prove that $||bold(u) - bold(v)||^2 = ||bold(u)||^2 + ||bold(v)||^2 - 2(bold(u) dot bold(v))$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 6.1*:
  $chevron.l f, g chevron.r = integral_0^1 t dot t^2 d t = integral_0^1 t^3 d t = [1/4 t^4]_0^1 = 1/4$.

  *Solution to CP 6.2*:
  By the properties of orthogonal bases:
  $c_1 = (bold(y) dot bold(u)_1) / (bold(u)_1 dot bold(u)_1)$ and $c_2 = (bold(y) dot bold(u)_2) / (bold(u)_2 dot bold(u)_2)$.

  *Solution to CP 6.3*:
  Set $bold(v)_1 = vec(1, 1)$.
  $bold(v)_2 = vec(0, 1) - ( (vec(0, 1) dot vec(1, 1)) / (vec(1, 1) dot vec(1, 1)) ) vec(1, 1) = vec(0, 1) - 1/2 vec(1, 1) = vec(-1/2, 1/2)$.
  The orthogonal basis is $\{vec(1, 1), vec(-1/2, 1/2)\}$.

  *Solution to CP 6.4 (Gram Determinant)*:
  The matrix $A$ has columns $bold(v)_1, bold(v)_2$: $A = mat(1, 0; 1, 1; 0, 1)$.
  The Gram matrix is $G = A^T A = mat(1, 1, 0; 0, 1, 1) mat(1, 0; 1, 1; 0, 1) = mat(2, 1; 1, 2)$.
  The determinant is $text("det") G = (2)(2) - (1)(1) = 3$.
  The area is $V = sqrt(text("det") G) = sqrt(3)$.

  *Solution to CP 6.5 (QR Decomposition)*:
  From Example 6.5, we have orthogonal basis $bold(v)_1 = vec(3, 0)$ and $bold(v)_2 = vec(0, 2)$.
  To find $Q$, we normalize these: $bold(u)_1 = vec(1, 0)$ and $bold(u)_2 = vec(0, 1)$.
  $Q = mat(1, 0; 0, 1)$.
  Then $R = Q^T A = mat(1, 0; 0, 1) mat(3, 1; 0, 2) = mat(3, 1; 0, 2)$.

  *Solution to CP 6.6 (Cholesky)*:
  For $A = mat(4, 2; 2, 10)$, the characteristic polynomial is $(4 - lambda)(10 - lambda) - 4 = lambda^2 - 14 lambda + 36 = 0$.
  The eigenvalues are $lambda = (14 plus.minus sqrt(196 - 144)) / 2 = 7 plus.minus sqrt(13)$.
  Since $sqrt(13) < 7$, both eigenvalues are positive. Thus, $A$ is positive definite.
]

== Solutions to Chapter 6

#solution_box[
  *Solution 6.2*: $chevron.l 1, t - 1/2 chevron.r = integral_0^1 (t - 1/2) d t = [1/2 t^2 - 1/2 t]_0^1 = (1/2 - 1/2) - 0 = 0$. Yes, they are orthogonal.
  
  *Solution 6.3*: $c_1 = (bold(y) dot bold(u)_1) / (bold(u)_1 dot bold(u)_1) = (5+3)/2 = 4$. $c_2 = (bold(y) dot bold(u)_2) / (bold(u)_2 dot bold(u)_2) = (5-3)/2 = 1$. Coordinates: $(4, 1)$.
  
  *Solution 6.4*: $hat(bold(y)) = ((1+7)/2) vec(1, 1) = 4 vec(1, 1) = vec(4, 4)$.
  
  *Solution 6.5*: $bold(v)_1 = vec(3, 0)$. $text("proj")_{bold(v)_1} bold(x)_2 = ( (vec(1, 2) dot vec(3, 0)) / 9 ) vec(3, 0) = (3/9) vec(3, 0) = vec(1, 0)$. $bold(v)_2 = vec(1, 2) - vec(1, 0) = vec(0, 2)$. Orthogonal basis is $\{vec(3, 0), vec(0, 2)\}$.
  
  *Solution 6.6*: Normalize the vectors: $bold(u)_1 = vec(1, 0)$, $bold(u)_2 = vec(0, 1)$. So $Q = mat(1, 0; 0, 1) = I$. Since $A = Q R$, $R = Q^T A = I A = A = mat(3, 1; 0, 2)$.
  
  *Solution 6.7*: $A^T A = mat(3, 6; 6, 14)$. $A^T bold(b) = vec(3, 8)$. Solving $mat(3, 6; 6, 14) vec(x_1, x_2) = vec(3, 8) => x_1 = -1, x_2 = 1$.
  
  *Solution 6.8*: $A = vec(1, 1, 1)$, $bold(b) = vec(1, 2, 3.5)$. $A^T A = 3$. $A^T bold(b) = 1 + 2 + 3.5 = 6.5$. The normal equation is $3 x = 6.5 => x = 6.5 / 3  approx  2.167$. This is the average of the signals!
  
  *Solution 6.9*: The equations are $m(1) + b = 10$, $m(2) + b = 15$, $m(3) + b = 30$.
  The design matrix $A = mat(1, 1; 2, 1; 3, 1)$ and observation vector is $bold(y) = vec(10, 15, 30)$. We would solve $A^T A vec(m, b) = A^T bold(y)$.

  *Solution 6.10*: The projection formula is $hat(f) = (chevron.l f, text("sin") chevron.r / chevron.l text("sin"), text("sin") chevron.r) text("sin")(t)$.
  Here, $chevron.l f, text("sin") chevron.r = integral_0^(2 pi) t text("sin")(t) d t$ and $chevron.l text("sin"), text("sin") chevron.r = integral_0^(2 pi) text("sin")^2(t) d t$.

  *Solution 6.11*: $||bold(u)+bold(v)||^2 = chevron.l bold(u)+bold(v), bold(u)+bold(v) chevron.r = ||bold(u)||^2 + 2 chevron.l bold(u), bold(v) chevron.r + ||bold(v)||^2$. If $bold(u) perp bold(v)$, then $chevron.l bold(u), bold(v) chevron.r = 0$, so $||bold(u)+bold(v)||^2 = ||bold(u)||^2 + ||bold(v)||^2$.

  *Solution 6.12*:
  In the proof of Cauchy-Schwarz (Sec 1.2/6.1), we considered $f(t) = ||bold(u) - t bold(v)||^2$.
  Equality $|chevron.l bold(u), bold(v) chevron.r| = ||bold(u)|| dot ||bold(v)||$ occurs if and only if the discriminant of the quadratic $f(t)$ is zero.
  A zero discriminant means the quadratic has exactly one real root $t_0$, such that $f(t_0) = 0$.
  $f(t_0) = ||bold(u) - t_0 bold(v)||^2 = 0 => bold(u) - t_0 bold(v) = bold(0) => bold(u) = t_0 bold(v)$.
  This means $bold(u)$ is a multiple of $bold(v)$, so they are linearly dependent.

  *Solution 6.13*:
  $||bold(u) - bold(v)||^2 = (bold(u) - bold(v)) dot (bold(u) - bold(v))$
  Using distributivity: $= bold(u) dot (bold(u) - bold(v)) - bold(v) dot (bold(u) - bold(v))$
  $= bold(u) dot bold(u) - bold(u) dot bold(v) - bold(v) dot bold(u) + bold(v) dot bold(v)$
  $= ||bold(u)||^2 - 2(bold(u) dot bold(v)) + ||bold(v)||^2$.
]
