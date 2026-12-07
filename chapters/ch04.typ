#import "../lib.typ": *

= The Algebra of Inversion and Determinants

== Matrix Inverses and the Invertible Matrix Theorem

=== Motivation and Context

In elementary algebra, if we have an equation like $5x = 20$, we solve it by multiplying both sides by the reciprocal of 5, which is $1/5$. This operation "undoes" the multiplication by 5. In linear algebra, we often face the same problem: if we have a matrix equation $A bold(x) = bold(b)$, can we find a way to "undo" the action of $A$ to retrieve $bold(x)$?

The *inverse* of a matrix is the higher-dimensional analogue of a reciprocal. Not every matrix has an inverse—just as zero has no reciprocal—but when it does, it allows us to solve systems instantly and understand the transformation as being "reversible." An invertible matrix represents a transformation that doesn't "collapse" space; it can be perfectly mapped back to where it started.

=== Definitions

#definition(title: "Invertible Matrix")[
  An $n times n$ matrix $A$ is said to be *invertible* (or non-singular) if there exists an $n times n$ matrix $C$ such that:
  $ A C = I quad text("and") quad C A = I $
  where $I$ is the $n times n$  identity matrix. The matrix $C$ is unique and is denoted by $A^{-1}$.
]

#definition(title: "Determinant of a 2x2 Matrix")[
  For a $2 times 2$ matrix $A = mat(a, b; c, d)$, the quantity $a d - b c$ is called the *determinant* of $A$, denoted by $text("det") A$ or $|A|$.
]

=== Concrete Examples

*Example 4.1* (The 2x2 Inverse). Let $A = mat(a, b; c, d)$. If $text("det") A != 0$, then:
$ A^{-1} = 1 / (a d - b c) mat(d, -b; -c, a) $
If $A = mat(3, 4; 5, 6)$, then $text("det") A = 18 - 20 = -2$.
$ A^{-1} = 1 / (-2) mat(6, -4; -5, 3) = mat(-3, 2; 2.5, -1.5) $

*Example 4.2* (Step-by-Step Walkthrough: The Gauss-Jordan Method).
*Problem*: Find the inverse of $A = mat(1, 0, 2; 2, -1, 3; 4, 1, 8)$.

*Step 1: Augment with the Identity Matrix*.
We set up the super-augmented matrix $[A | I]$:
$ mat(1, 0, 2, |, 1, 0, 0; 2, -1, 3, |, 0, 1, 0; 4, 1, 8, |, 0, 0, 1) $

*Step 2: Forward Elimination (Get zeros below the diagonal)*.
- $R_2 -> R_2 - 2R_1$: $mat(1, 0, 2, |, 1, 0, 0; 0, -1, -1, |, -2, 1, 0; 4, 1, 8, |, 0, 0, 1)$
- $R_3 -> R_3 - 4R_1$: $mat(1, 0, 2, |, 1, 0, 0; 0, -1, -1, |, -2, 1, 0; 0, 1, 0, |, -4, 0, 1)$
- $R_3 -> R_3 + R_2$: $mat(1, 0, 2, |, 1, 0, 0; 0, -1, -1, |, -2, 1, 0; 0, 0, -1, |, -6, 1, 1)$

*Step 3: Backward Elimination (Get zeros above the diagonal)*.
- $R_1 -> R_1 + 2R_3$: $mat(1, 0, 0, |, -11, 2, 2; 0, -1, -1, |, -2, 1, 0; 0, 0, -1, |, -6, 1, 1)$
- $R_2 -> R_2 - R_3$: $mat(1, 0, 0, |, -11, 2, 2; 0, -1, 0, |, 4, 0, -1; 0, 0, -1, |, -6, 1, 1)$

*Step 4: Scale the Diagonal to 1*.
- $R_2 -> -R_2$, $R_3 -> -R_3$: $mat(1, 0, 0, |, -11, 2, 2; 0, 1, 0, |, -4, 0, 1; 0, 0, 1, |, 6, -1, -1)$

*Conclusion*: The right half is now $A^{-1} = mat(-11, 2, 2; -4, 0, 1; 6, -1, -1)$.

*Example 4.3* (A Singular Matrix). Let $B = mat(1, 2; 2, 4)$.
$ text("det") B = 1(4) - 2(2) = 0 $.
This matrix is *singular* (not invertible). Geometrically, it collapses all of $RR^2$ onto a single line, so information is lost and cannot be undone.

=== Theorems and Proofs

#theorem(title: "Inverse of a Product")[
  If $A$ and $B$ are invertible $n times n$ matrices, then $A B$ is also invertible, and:
  $ (A B)^{-1} = B^{-1} A^{-1} $
]

#proof[
  _Strategy_: To prove that a matrix $C$ is the inverse of a matrix $M$, we must mathematically verify the definition of an inverse: we must show both $M C = I$ and $C M = I$. Here, our $M$ is the product $(A B)$, and our proposed inverse $C$ is $(B^{-1} A^{-1})$.

  *Step 1: Verify Right-Multiplication*.
  We must show that $(A B)(B^{-1} A^{-1}) = I$.
  By the associative property of matrix multiplication, we can regroup the parentheses:
  $ (A B)(B^{-1} A^{-1}) = A (B B^{-1}) A^{-1} $
  By the definition of the inverse of $B$, the term in the middle $(B B^{-1})$ simplifies to the identity matrix $I$:
  $ = A (I) A^{-1} $
  Multiplying any matrix by $I$ leaves it unchanged, so $A I = A$:
  $ = A A^{-1} $
  Finally, by the definition of the inverse of $A$, this simplifies to $I$:
  $ = I $

  *Step 2: Verify Left-Multiplication*.
  We must also show that $(B^{-1} A^{-1})(A B) = I$.
  Again, using associativity, we regroup the inner terms:
  $ (B^{-1} A^{-1})(A B) = B^{-1} (A^{-1} A) B $
  The inner term $(A^{-1} A)$ simplifies to $I$:
  $ = B^{-1} (I) B $
  Simplifying the identity matrix yields:
  $ = B^{-1} B $
  Which is, by definition, $I$.

  *Conclusion*: Since multiplying $(A B)$ by $(B^{-1} A^{-1})$ on either side produces the identity matrix, $(B^{-1} A^{-1})$ is mathematically proven to be the true inverse of $(A B)$. This reverse-order property is often called the "Socks and Shoes" rule: if you put your socks on first and then your shoes ($A B$), to undo the process, you must first take off your shoes and then your socks ($B^{-1} A^{-1}$).
]

#check_point[
  Compute the inverse of $A = mat(1, 2; 3, 5)$. Verify your answer by checking $A A^{-1}$.
]

#check_point[
  Use the algorithm $[A | I] -> [I | A^{-1}]$ to find the inverse of $mat(1, 0, 1; 0, 1, 0; 1, 1, 0)$.
]

=== Application: Computer Science — Cryptography (Hill Cipher)

*Context*: One of the earliest polygraphic substitution ciphers, the Hill Cipher, uses matrix multiplication to encrypt blocks of text.

*Mathematical formulation*: Each letter is assigned a number (A=0, B=1, ...). A block of text $bold(p)$ is encrypted as $bold(c) = A bold(p)  text(" mod ")  26$. To decrypt, the receiver needs $A^{-1}  text(" mod ")  26$.

*Solution*:
Let $A = mat(3, 3; 2, 5)$ be the key. To decrypt "HI", we convert letters to numbers, multiply by $A$, and to retrieve "HI", we multiply the ciphertext by $A^{-1}$.
$ text("det") A = 15 - 6 = 9 $. In modulo 26, $9^{-1} = 3$ (since $9 dot 3 = 27  equiv  1$).
$ A^{-1} = 3 mat(5, -3; -2, 3) = mat(15, -9; -6, 9)  equiv  mat(15, 17; 20, 9)  text(" mod ")  26 $.

*Interpretation*: Without the inverse matrix, the message remains a jumble of numbers. Linear algebra provides the "key" to both hiding and revealing information.

== LU Decomposition: Factoring the Elimination Process

=== Motivation and Context

Gaussian elimination is powerful, but in modern computing, we often need to solve the same system $A bold(x) = bold(b)$ for many different vectors $bold(b)$. Repeating the entire elimination process every time is wasteful.

*LU Decomposition* is a way of "recording" the steps of Gaussian elimination into two specialized matrices: a lower triangular matrix $L$ and an upper triangular matrix $U$. Once $A$ is factored as $A = L U$, solving $A bold(x) = bold(b)$ becomes a two-step process of "forward substitution" and "back substitution," which is significantly faster for large-scale simulations.

=== Definitions

#definition(title: "LU Factorization")[
  An $n times n$ matrix $A$ has an *LU Factorization* if it can be written as:
  $ A = L U $
  where $L$ is a unit lower triangular matrix (1s on the diagonal) and $U$ is an upper triangular matrix.
]

=== Concrete Examples

*Example 4.4* (Step-by-Step Walkthrough: LU Decomposition). 
*Problem*: Find the LU factorization of $A = mat(2, 4, -2; 4, 9, -3; -2, -3, 7)$.

*Step 1: Setup L and U*.
We start with $U$ as a copy of $A$, and $L$ as the identity matrix. As we apply row operations to make $U$ upper triangular, we will record the *multipliers* in $L$.
$ U = mat(2, 4, -2; 4, 9, -3; -2, -3, 7), quad L = mat(1, 0, 0; 0, 1, 0; 0, 0, 1) $

*Step 2: Eliminate below $u_{1,1}$*.
- To eliminate the 4 in row 2: $R_2 -> R_2 - 2 R_1$. The multiplier is $2$. We place this $2$ in the $l_{2,1}$ position of $L$.
- To eliminate the -2 in row 3: $R_3 -> R_3 - (-1) R_1$. The multiplier is $-1$. We place this $-1$ in the $l_{3,1}$ position of $L$.
$ U = mat(2, 4, -2; 0, 1, 1; 0, 1, 5), quad L = mat(1, 0, 0; 2, 1, 0; -1, 0, 1) $

*Step 3: Eliminate below $u_{2,2}$*.
- To eliminate the 1 in row 3: $R_3 -> R_3 - 1 R_2$. The multiplier is $1$. We place this $1$ in the $l_{3,2}$ position of $L$.
$ U = mat(2, 4, -2; 0, 1, 1; 0, 0, 4), quad L = mat(1, 0, 0; 2, 1, 0; -1, 1, 1) $

*Conclusion*: We have successfully factored $A$. You can verify that $L U = A$.

=== Theorems and Proofs

#theorem(title: "Efficiency of LU")[
  Once $A = L U$ is found, the system $A bold(x) = bold(b)$ is solved by:
  1. Solving $L bold(y) = bold(b)$ for $bold(y)$ (Forward Substitution).
  2. Solving $U bold(x) = bold(y)$ for $bold(x)$ (Back Substitution).
]

#proof[
  _Strategy_: We will mathematically demonstrate how substituting the factorization $A = L U$ naturally breaks the complex system $A bold(x) = bold(b)$ into two simpler, triangular systems.

  *Step 1: Substitute the Factorization*.
  We begin with the original linear system we wish to solve:
  $ A bold(x) = bold(b) $
  Since we are given the factorization $A = L U$, we can substitute $L U$ in place of $A$:
  $ (L U) bold(x) = bold(b) $

  *Step 2: Group the Variables*.
  By the associative property of matrix multiplication, we can regroup the left side. We group the upper triangular matrix $U$ with the unknown vector $bold(x)$:
  $ L (U bold(x)) = bold(b) $

  *Step 3: Define an Intermediate Vector*.
  The product $(U bold(x))$ is simply another vector. Let us define a new intermediate vector variable called $bold(y)$ such that:
  $ bold(y) = U bold(x) $
  Substituting $bold(y)$ back into the equation from Step 2, we get a new system:
  $ L bold(y) = bold(b) $

  *Conclusion*.
  We have now transformed the single hard problem $A bold(x) = bold(b)$ into two easier problems that must be solved in sequence:
  1. Solve the lower-triangular system $L bold(y) = bold(b)$ for the intermediate vector $bold(y)$. Because $L$ is triangular, this is solved quickly using simple "forward substitution" (solving from the top equation down).
  2. Take that known $bold(y)$ and solve the upper-triangular system $U bold(x) = bold(y)$ for our final answer $bold(x)$. Because $U$ is triangular, this is solved quickly using "back substitution" (solving from the bottom equation up).
]

#check_point[
  Solve $mat(1, 0; 2, 1) vec(y_1, y_2) = vec(5, 13)$.
]

=== Application: Engineering — Structural Analysis

*Context*: Engineers use Finite Element Analysis (FEA) to simulate how bridges or skyscrapers react to wind and gravity. This involves solving $K bold(u) = bold(f)$, where $K$ is a stiffness matrix with millions of entries.

*Interpretation*: The stiffness matrix $K$ is factored into $L U$ once. Then, for every possible load $bold(f)$ (wind from North, wind from South, heavy traffic), the displacement $bold(u)$ is calculated instantly using substitution.

== Determinants: Scaling Factors of Area and Volume

=== Motivation and Context

The determinant is often taught as a dry formula, but its geometric meaning is profound. The *determinant* of a matrix $A$ measures how much the transformation $T(bold(x)) = A bold(x)$ stretches or shrinks space.

If $text("det") A = 2$, it means the transformation doubles the area of any shape. If $text("det") A = 0.5$, it halves it. If $text("det") A = 0$, it collapses the area to zero (making the matrix singular). The sign of the determinant tells us whether the orientation of space was preserved or flipped (like looking in a mirror).

=== Definitions

#definition(title: "Determinant (Axiomatic)")[
  The *determinant* is the unique function $text("det"): M_{n,n} -> RR$ that satisfies three fundamental properties:
  1. *Linearity in each row*: If one row is multiplied by $c$, the determinant is multiplied by $c$. If one row is a sum, the determinant is a sum.
  2. *Alternating*: Swapping any two rows flips the sign of the determinant.
  3. *Normalization*: The determinant of the Identity matrix is 1 ($text("det") I = 1$).
]

#definition(title: "Determinant (Laplace Expansion)")[
  For practical calculation, the *determinant* can be computed using *Laplace Expansion* along any row $i$:
  $ text("det") A = sum_{j=1}^n a_{i,j} C_{i,j} $
  where $C_{i,j} = (-1)^{i+j} text("det") M_{i,j}$ is the *cofactor*, and $M_{i,j}$ is the *minor* matrix formed by deleting row $i$ and column $j$.
]

=== The Deep Meaning: Orientation and Signed Volume

Why does the alternating property (Property 2) matter? It captures the concept of *orientation*.

In $RR^2$, the determinant of $mat(bold(v)_1, bold(v)_2)$ is the "signed area" of the parallelogram. If you swap the vectors, you flip the order of "rotation" from the first vector to the second, which is represented by a sign change. In $RR^3$, the determinant is the "signed volume." 

A positive determinant means the transformation preserves the "handedness" of space. A negative determinant means space has been "reflected" (like in a mirror). A zero determinant means the transformation is so destructive that it has flattened a volume into an area, or an area into a line, losing a dimension entirely.

=== Concrete Examples

*Example 4.4* (3x3 Determinant).
$ text("det") mat(1, 5, 0; 2, 4, -1; 0, -2, 0) $
Expand along Row 3 (it has the most zeros!):
$ 0(C_{3,1}) + (-2)C_{3,2} + 0(C_{3,3}) $
$ = -(-2) text("det") mat(1, 0; 2, -1) = 2(-1 - 0) = -2 $.

=== Theorems and Proofs

#theorem(title: "Multiplicative Property")[
  For any $n times n$ matrices $A$ and $B$:
  $ text("det")(A B) = (text("det") A)(text("det") B) $
]

#theorem(title: "Determinant of a Transpose")[
  $ text("det")(A^T) = text("det") A $
]

#check_point[
  Compute $text("det") mat(1, 2, 3; 0, 4, 5; 0, 0, 6)$. What do you notice about the determinant of a triangular matrix?
]

=== Application: Data Science — Curve Fitting

*Context*: If you have $n$ distinct data points $(x_i, y_i)$, there is always exactly one polynomial of degree $n-1$ that passes through all of them. But how do we know this is mathematically guaranteed?

*Mathematical formulation*: Suppose we have 3 points: $(x_1, y_1), (x_2, y_2), (x_3, y_3)$. We want a parabola $y = a + b x + c x^2$. Plugging in the points gives a system of equations:
$ mat(1, x_1, x_1^2; 1, x_2, x_2^2; 1, x_3, x_3^2) vec(a, b, c) = vec(y_1, y_2, y_3) $

*Solution*:
Does this system always have a unique solution? Yes, if the matrix is invertible. The determinant of this specific matrix (called a *Vandermonde matrix*) has a beautiful factorization:
$ text("det") V = (x_2 - x_1)(x_3 - x_1)(x_3 - x_2) $

*Interpretation*: As long as the $x$-coordinates are distinct (no two are the same), the differences are non-zero, so the determinant is non-zero. The matrix is invertible, guaranteeing our polynomial exists and is unique!

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Original Square
    rect((0,0), (1,1), stroke: blue)
    content((0.5, 0.5), [Area = 1])
    
    // Transformation Arrow
    line((1.5, 0.5), (2.5, 0.5), mark: (end: ">"))
    content((2, 0.8), $A$)

    // Transformed Parallelogram
    // A = [2, 1; 0, 1.5] -> det A = 3
    translate((3, 0))
    line((0,0), (2, 0), (3, 1.5), (1, 1.5), close: true, stroke: red)
    content((1.5, 0.75), [Area = 3])
    content((1.5, -0.5), [$text("det") A = 3$])
  }),
  caption: [The determinant as a scaling factor. The unit square is transformed into a parallelogram with area equal to $|text("det") A|$.]
)

== Exercises
 
 *Exercise 4.1* (Inverses). Find the inverse of $mat(2, 5; 1, 3)$.
 
 *Exercise 4.2* (Product Inverses). If $A^{-1} = mat(1, 2; 0, 1)$ and $B^{-1} = mat(2, 0; 3, 1)$, find $(A B)^{-1}$.
 
 *Exercise 4.3* (LU). Find the LU factorization of $mat(3, -1; 6, 1)$.
 
 *Exercise 4.4* (Determinants). Compute the determinant of $mat(1, 2, 3; 2, 4, 6; 1, 1, 1)$. (Hint: look at the rows).
 
 *Exercise 4.5* (Scaling). If $A$ is $3 times 3$ and $text("det") A = 5$, what is $text("det")(2 A)$?
 
 *Exercise 4.6* (Triangular). Prove that the determinant of an upper triangular matrix is the product of its diagonal entries.
 
 *Exercise 4.7* (Adjugate). For a $2 times 2$ matrix $A$, the *adjugate* is $text("adj") A = mat(d, -b; -c, a)$. Show that $A(text("adj") A) = (text("det") A) I$.
 
 *Exercise 4.8* (Cramer's Rule). Use Cramer's Rule to solve $x_1 + 2 x_2 = 5, 3 x_1 + 4 x_2 = 11$.
 
 *Exercise 4.9* (Area). Find the area of the triangle with vertices $(0,0), (4,1), (2,5)$ using a determinant.
 
 *Exercise 4.10* (Vandermonde). Compute the determinant of the $3 times 3$ Vandermonde matrix where $x_1 = 1$, $x_2 = 2$, $x_3 = 3$. Verify the factorization formula $(x_2 - x_1)(x_3 - x_1)(x_3 - x_2)$.
 
 *Exercise 4.11* (Computer Graphics). A rotation matrix is given by $R = mat(text("cos") theta, -text("sin") theta; text("sin") theta, text("cos") theta)$. Calculate the determinant of $R$. Does rotating an image change its area?
 
 *Exercise 4.12* (Cryptography). In the Hill Cipher, a key matrix $K$ is only valid if its determinant is coprime to 26 (meaning it does not share any prime factors with 26, specifically 2 or 13). Is the matrix $K = mat(3, 4; 5, 6)$ a valid encryption key?
 
 *Exercise 4.13* (Challenge). Prove that if $A^n = 0$ for some $n > 0$ (a nilpotent matrix), then $text("det") A = 0$.
 
 *Exercise 4.14* (Proving - Determinant of Inverse). Prove that for any invertible matrix $A$, $text("det")(A^{-1}) = 1 / (text("det") A)$.
 
 *Exercise 4.15* (n-Dimensions - Scaling). Let $A$ be an $n times n$ matrix and $c$ be a scalar. Prove that $text("det")(c A) = c^n text("det") A$.
 
== Solutions to Check Points

#solution_box[
  *Solution to CP 4.1*:
  $text("det") A = (1)(5) - (2)(3) = -1$.
  $A^{-1} = 1/(-1) mat(5, -2; -3, 1) = mat(-5, 2; 3, -1)$.
  Check: $mat(1, 2; 3, 5) mat(-5, 2; 3, -1) = mat(-5+6, 2-2; -15+15, 6-5) = mat(1, 0; 0, 1)$.

  *Solution to CP 4.2*:
  $[A | I] = mat(1, 0, 1, |, 1, 0, 0; 0, 1, 0, |, 0, 1, 0; 1, 1, 0, |, 0, 0, 1)$
  $R_3 -> R_3 - R_1: mat(1, 0, 1, |, 1, 0, 0; 0, 1, 0, |, 0, 1, 0; 0, 1, -1, |, -1, 0, 1)$
  $R_3 -> R_3 - R_2: mat(1, 0, 1, |, 1, 0, 0; 0, 1, 0, |, 0, 1, 0; 0, 0, -1, |, -1, -1, 1)$
  $R_3 -> -R_3: mat(1, 0, 1, |, 1, 0, 0; 0, 1, 0, |, 0, 1, 0; 0, 0, 1, |, 1, 1, -1)$
  $R_1 -> R_1 - R_3: mat(1, 0, 0, |, 0, -1, 1; 0, 1, 0, |, 0, 1, 0; 0, 0, 1, |, 1, 1, -1)$
  $A^{-1} = mat(0, -1, 1; 0, 1, 0; 1, 1, -1)$.

  *Solution to CP 4.3*:
  $y_1 = 5$.
  $2 y_1 + y_2 = 13 => 10 + y_2 = 13 => y_2 = 3$.
  The solution is $vec(5, 3)$.

  *Solution to CP 4.4*:
  $text("det") = 1 dot 4 dot 6 = 24$.
  For a triangular matrix, the determinant is always the product of its diagonal entries.
]

== Solutions to Chapter 4
 
 #solution_box[
   *Solution 4.1*: $text("det") = 6 - 5 = 1$. $A^{-1} = mat(3, -5; -1, 2)$.
   
   *Solution 4.2*: $(A B)^{-1} = B^{-1} A^{-1} = mat(2, 0; 3, 1) mat(1, 2; 0, 1) = mat(2, 4; 3, 7)$.
   
   *Solution 4.3*: $R_2 -> R_2 - 2 R_1$. $U = mat(3, -1; 0, 3)$. $L = mat(1, 0; 2, 1)$.
   
   *Solution 4.4*: Row 2 is $2 times$ Row 1. The rows are linearly dependent, so the matrix is singular and $text("det") A = 0$.
   
   *Solution 4.5*: For an $n times n$ matrix, $text("det")(c A) = c^n text("det") A$. Here $2^3 dot 5 = 8 dot 5 = 40$.
   
   *Solution 4.7*: $mat(a, b; c, d) mat(d, -b; -c, a) = mat(a d - b c, -a b + b a; c d - d c, -c b + d a) = mat(a d - b c, 0; 0, a d - b c) = (text("det") A) I$.
   
   *Solution 4.8*: $text("det") A = 4 - 6 = -2$. $text("det") A_1 = text("det") mat(5, 2; 11, 4) = 20 - 22 = -2$. $text("det") A_2 = text("det") mat(1, 5; 3, 11) = 11 - 15 = -4$.
   $x_1 = -2 / -2 = 1, x_2 = -4 / -2 = 2$.
   
   *Solution 4.9*: Area $= 1/2 |text("det") mat(4, 1; 2, 5)| = 1/2 |20 - 2| = 9$.
   
   *Solution 4.10*: $V = mat(1, 1, 1; 1, 2, 4; 1, 3, 9)$. $text("det") V = 1(18-12) - 1(9-4) + 1(3-2) = 6 - 5 + 1 = 2$. Factorization: $(2-1)(3-1)(3-2) = (1)(2)(1) = 2$. It matches.
   
   *Solution 4.11*: $text("det") R = text("cos")^2 theta - (-text("sin")^2 theta) = text("cos")^2 theta + text("sin")^2 theta = 1$. Since the determinant is 1, the area of the image is preserved.
   
   *Solution 4.12*: $text("det") K = 18 - 20 = -2$. Since $-2$ shares the factor 2 with 26, it is not coprime to 26. Therefore, $K$ is NOT a valid key (it would lose information during encryption).
   
   *Solution 4.13*: $text("det")(A^n) = (text("det") A)^n$. If $A^n = 0$, then $(text("det") A)^n = text("det")(0) = 0$. This implies $text("det") A = 0$.

   *Solution 4.14*:
   We know that $A A^{-1} = I$.
   Taking the determinant of both sides: $text("det")(A A^{-1}) = text("det") I = 1$.
   Using the multiplicative property of determinants: $(text("det") A)(text("det") A^{-1}) = 1$.
   Since $A$ is invertible, $text("det") A != 0$, so we can divide: $text("det") A^{-1} = 1 / text("det") A$.

   *Solution 4.15*:
   Multiplying a matrix $A$ by $c$ means multiplying every row by $c$.
   By the properties of determinants, multiplying one row of a matrix by $c$ scales the determinant by $c$.
   Since there are $n$ rows in an $n times n$ matrix, and we multiply each of them by $c$, we have:
   $text("det")(c A) = underbrace(c dot c dot dots dot c, n text(" times")) text("det") A = c^n text("det") A$.
 ]
