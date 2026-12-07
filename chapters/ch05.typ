#import "../lib.typ": *

= Vector Spaces and Subspaces

== The Axioms: Generalizing Beyond $RR^n$

=== Motivation and Context

In the first four chapters, we focused almost exclusively on $RR^n$—the space of ordered lists of $n$ real numbers. We discovered that we could add these lists and scale them, and that these operations followed a strict set of algebraic rules.

However, mathematicians in the late 19th century, led by Giuseppe Peano, noticed something remarkable: many other mathematical objects—such as polynomials, matrices, and even continuous functions—follow exactly the same rules of addition and scaling. If we can prove a theorem using only these rules, then that theorem must be true for *all* such objects, not just for lists of numbers.

This realization led to the abstract definition of a *vector space*. In this chapter, we "zoom out" from the specific components of $RR^n$ to study the underlying structure of linear algebra itself. By treating functions as vectors, we can use the tools of geometry to solve differential equations, compress audio files, and analyze complex systems in physics.

=== Definitions

#definition(title: "Vector Space")[
  A *vector space* $V$ is a set of objects, called vectors, on which are defined two operations, addition and scalar multiplication, subject to the following ten axioms which must hold for all $bold(u), bold(v), bold(w) in V$ and all scalars $c, d$:
  
  *Addition Axioms:*
  1. $bold(u) + bold(v)$ is in $V$ (Closure under addition).
  2. $bold(u) + bold(v) = bold(v) + bold(u)$ (Commutativity).
  3. $(bold(u) + bold(v)) + bold(w) = bold(u) + (bold(v) + bold(w))$ (Associativity).
  4. There is a *zero vector* $bold(0)$ in $V$ such that $bold(u) + bold(0) = bold(u)$.
  5. For each $bold(u)$ in $V$, there is a vector $-bold(u)$ in $V$ such that $bold(u) + (-bold(u)) = bold(0)$.

  *Scalar Multiplication Axioms:*
  6. $c bold(u)$ is in $V$ (Closure under scaling).
  7. $c(bold(u) + bold(v)) = c bold(u) + c bold(v)$ (Distributivity over vectors).
  8. $(c + d)bold(u) = c bold(u) + d bold(u)$ (Distributivity over scalars).
  9. $c(d bold(u)) = (c d)bold(u)$.
  10. $1 bold(u) = bold(u)$.
]

#definition(title: "Subspace")[
  A *subspace* of a vector space $V$ is a subset $H$ of $V$ that satisfies three properties:
  1. The zero vector $bold(0)$ of $V$ is in $H$.
  2. $H$ is closed under addition: for all $bold(u), bold(v) in H$, $bold(u) + bold(v) in H$.
  3. $H$ is closed under scalar multiplication: for all $bold(u) in H$ and scalar $c$, $c bold(u) in H$.
]

=== Concrete Examples

*Example 5.1* (The Space of Polynomials). Let $P_n$ be the set of all polynomials of degree at most $n$:
$ p(t) = a_0 + a_1 t + a_2 t^2 +  dots  + a_n t^n $
Adding two such polynomials or scaling them by a real number results in another polynomial of degree at most $n$. Thus, $P_n$ is a vector space.

*Example 5.2* (The Space of Matrices). The set $M_{m,n}$ of all $m times n$ matrices is a vector space under the standard matrix addition and scalar multiplication defined in Chapter 2.

*Example 5.3* (Recreational Mathematics — Number Grids). Consider the set of all $3 times 3$ grids of numbers where every row, every column, and both main diagonals sum to the exact same number (let's call it $s$). 
If you take two such "magic" grids and add their corresponding cells together, the new grid will also have rows, columns, and diagonals that sum to a constant (the sum of the two original constants). If you multiply a grid by 5, the new sums are just $5s$. Therefore, the set of all such grids forms a vector space! This means we can find a "basis" of fundamental grids to generate every possible $3 times 3$ magic square in existence.

*Example 5.4* (Non-example). Let $H$ be the set of vectors in $RR^2$ whose components are non-negative ($x_1 >= 0, x_2 >= 0$). This is *not* a subspace of $RR^2$ because it is not closed under scalar multiplication by negative numbers. For example, $vec(1, 1)$ is in $H$, but $(-1)vec(1, 1) = vec(-1, -1)$ is not.

=== Theorems and Proofs

#theorem(title: "The Zero Subspace")[
  For any vector space $V$, the set consisting only of the zero vector, $H = {bold(0)}$, is a subspace of $V$.
]

#proof[
  _Strategy_: Verify the three subspace properties.
  1. $bold(0)$ is in $H$ by definition.
  2. $bold(0) + bold(0) = bold(0)$, which is in $H$.
  3. $c bold(0) = bold(0)$ for any scalar $c$, which is in $H$.
  All properties hold.
]

#check_point[
  Let $V$ be the vector space of all continuous functions $C[0, 1]$. Is the set of functions $f$ such that $f(0) = 0$ a subspace?
]

=== Application: Computer Science — Signals and Filters

*Context*: In digital signal processing, an audio signal can be thought of as a vector in an infinite-dimensional space of functions.

*Mathematical formulation*: A digital filter is an operator that maps a signal vector $bold(s)$ to a new signal $bold(s)'$. If the filter is linear (e.g., a simple low-pass filter), it obeys the vector space axioms.

*Interpretation*: Because signals form a vector space, we can decompose a complex sound into a linear combination of simple sine waves (Fourier analysis). This is the basis for MP3 compression and noise cancellation.

== Spanning Sets and Linear Independence

=== Motivation and Context

In $RR^n$, we used the concepts of span and linear independence to describe the "reach" of a set of vectors and whether any of them were redundant. These concepts carry over perfectly to abstract vector spaces.

If we are working with polynomials, we might ask: "Can every polynomial of degree 2 be written as a combination of $1 + t$ and $t^2$?" Or if we are solving differential equations: "Are the solutions $e^t$ and $e^{-t}$ truly different, or is one just a shadow of the other?" Linear independence is the mathematical tool that detects redundancy in any system, regardless of whether the "vectors" are numbers, functions, or matrices.

=== Definitions

#definition(title: "Span in Abstract Spaces")[
  If $bold(v)_1,  dots , bold(v)_p$ are in a vector space $V$, then $text("span"){bold(v)_1,  dots , bold(v)_p}$ is the set of all linear combinations $c_1 bold(v)_1 +  dots  + c_p bold(v)_p$.
]

#definition(title: "Linear Independence")[
  A set of vectors $\{bold(v)_1,  dots , bold(v)_p\}$ is *linearly independent* if the vector equation:
  $ c_1 bold(v)_1 + c_2 bold(v)_2 +  dots  + c_p bold(v)_p = bold(0) $
  has only the trivial solution $c_1 = c_2 =  dots  = c_p = 0$. If there exists a non-trivial solution, the set is *linearly dependent*.
]

=== Concrete Examples

*Example 5.4* (Polynomials). The set $\{1, t, t^2\}$ is linearly independent in $P_2$ because $c_0(1) + c_1(t) + c_2(t^2) = 0$ implies $c_0 = c_1 = c_2 = 0$ (the only polynomial that is zero for all $t$ is the zero polynomial).

*Example 5.5* (Functions). The functions $text("sin")(t)$ and $text("cos")(t)$ are linearly independent in $C[0, 2 pi]$. There is no way to scale a sine wave to perfectly match a cosine wave for all $t$.

=== Theorems and Proofs

#theorem(title: "Spanning Set Theorem")[
  Let $S = {bold(v)_1,  dots , bold(v)_p}$ be a set in $V$, and let $H = text("span")(S)$.
  1. If one of the vectors in $S$, say $bold(v)_k$, is a linear combination of the remaining vectors in $S$, then the set formed from $S$ by removing $bold(v)_k$ still spans $H$.
  2. If $H != {bold(0)}$, some subset of $S$ is a basis for $H$.
]

#check_point[
  Are the polynomials $p_1(t) = 1 + t$ and $p_2(t) = 1 - t$ linearly independent?
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Abstract representation of Span
    // Vector space boundary
    circle((0,0), radius: 3, stroke: (paint: gray, dash: "dashed"))
    content((2, 2.5), $V$)

    // Subspace plane
    fill(blue.lighten(90%))
    line((-2, -1), (2, -0.5), (2.5, 1.5), (-1.5, 1), close: true, stroke: blue)
    content((1, -0.5), $H = text("span"){bold(v)_1, bold(v)_2}$)

    // Vectors
    line((0,0), (1, 0.2), stroke: blue, name: "v1")
    line((0,0), (0.5, 0.8), stroke: blue, name: "v2")
    content("v1.end", $bold(v)_1$, anchor: "west")
    content("v2.end", $bold(v)_2$, anchor: "south")
  }),
  caption: [The span of two linearly independent vectors $bold(v)_1, bold(v)_2$ forms a 2D "sheet" (subspace) within the larger vector space $V$.]
)

== Bases, Dimension, and Coordinates

=== Motivation and Context

A *basis* is the most efficient way to describe a vector space. It is a set of vectors that is large enough to reach every corner of the space (spans) but small enough to contain no redundant info (linearly independent).

The number of vectors in a basis is the *dimension*. It tells us the "degrees of freedom" in the space. In $RR^3$, the dimension is 3. In $P_2$, the dimension is 3 (corresponding to the coefficients of $1, t, t^2$). Finding a basis allows us to assign *coordinates* to abstract objects, effectively turning polynomials or functions into lists of numbers that we can process with a computer.

=== Definitions

#definition(title: "Basis")[
  A set of vectors $B = \{bold(b)_1,  dots , bold(b)_n\}$ in $V$ is a *basis* for $V$ if:
  1. $B$ is a linearly independent set.
  2. $B$ spans $V$.
]

#definition(title: "Dimension")[
  If $V$ is spanned by a finite set, then $V$ is said to be *finite-dimensional*, and the *dimension* of $V$, denoted $text("dim") V$, is the number of vectors in a basis for $V$.
]

#definition(title: "Coordinates")[
  Suppose $B = \{bold(b)_1,  dots , bold(b)_n\}$ is a basis for $V$. For each $bold(x)$ in $V$, the *coordinate vector of $bold(x)$ relative to $B$* is the vector $[bold(x)]_B = vec(c_1,  dots , c_n)$ such that $bold(x) = c_1 bold(b)_1 +  dots  + c_n bold(b)_n$.
]

=== Concrete Examples

*Example 5.6* (Standard Basis for $P_2$). The set $B = \{1, t, t^2\}$ is the standard basis for $P_2$. The polynomial $p(t) = 3 - 5t + 7t^2$ has coordinate vector $[p]_B = vec(3, -5, 7)$.

*Example 5.7* (Standard Basis for $M_{2,2}$). The set of matrices:
$ mat(1, 0; 0, 0), mat(0, 1; 0, 0), mat(0, 0; 1, 0), mat(0, 0; 0, 1) $
forms a basis for $M_{2,2}$. Thus, $text("dim") M_{2,2} = 4$.

=== Theorems and Proofs

#theorem(title: "The Basis Theorem")[
  Let $V$ be a $p$-dimensional vector space ($p >= 1$). 
  1. Any linearly independent set of exactly $p$ elements in $V$ is automatically a basis for $V$.
  2. Any set of exactly $p$ elements that spans $V$ is automatically a basis for $V$.
]

#check_point[
  What is the dimension of the vector space $P_n$? Be careful with the count!
]

== The Four Fundamental Subspaces of a Matrix

=== Motivation and Context

For every $m times n$ matrix $A$, there are four specific subspaces that tell us everything we need to know about the matrix as an operator. These subspaces—the *Column Space*, *Null Space*, *Row Space*, and *Left Null Space*—link the internal structure of the matrix to the solutions of $A bold(x) = bold(b)$ and $A^T bold(y) = bold(c)$.

This is the "Big Picture" of linear algebra. The *Fundamental Theorem of Linear Algebra* states how these spaces are related in terms of their dimensions, providing a deep geometric symmetry to every matrix operation.

=== Definitions

#definition(title: "Column Space and Null Space")[
  1. The *Column Space* of $A$, denoted $text("Col") A$, is the span of the columns of $A$. It lives in $RR^m$.
  2. The *Null Space* of $A$, denoted $text("Null") A$, is the set of all solutions to $A bold(x) = bold(0)$. It lives in $RR^n$.
]

#definition(title: "Rank")[
  The *rank* of a matrix $A$, denoted $text("rank") A$, is the dimension of its column space.
]

=== Theorems and Proofs

#theorem(title: "The Rank-Nullity Theorem")[
  If a matrix $A$ has $n$ columns, then:
  $ text("rank") A + text("dim Null") A = n $
]

#proof[
  _Strategy_: We will prove this theorem by examining the structure of the Reduced Row Echelon Form (RREF) of the matrix $A$.

  *Step 1: Relate Rank to Pivot Columns*.
  Let $A$ be an $m times n$ matrix (meaning it has $n$ columns).
  When we row reduce $A$ to its RREF, let's say we find exactly $r$ pivot positions. 
  By definition, the dimension of the Column Space is the number of pivot columns in the original matrix $A$.
  Therefore, $text("rank") A = r$.

  *Step 2: Relate Nullity to Free Variables*.
  The system $A bold(x) = bold(0)$ has a variable $x_j$ for every column of $A$. So there are exactly $n$ variables.
  In RREF, the variables corresponding to the pivot columns are the *basic variables*.
  The variables corresponding to the non-pivot columns are the *free variables*.
  Since there are $n$ total columns and $r$ pivot columns, there must be exactly $n - r$ non-pivot columns. Therefore, there are $n - r$ free variables.
  The dimension of the Null Space ($text("nullity")$) is equal to the number of free variables in the solution to $A bold(x) = bold(0)$.
  Therefore, $text("dim Null") A = n - r$.

  *Step 3: Combine the results*.
  We simply add the two quantities together:
  $ text("rank") A + text("dim Null") A = r + (n - r) = n $
  This completes the proof. It shows that every column of $A$ contributes to exactly one of two things: either it provides a pivot (adding to the rank) or it provides a free variable (adding to the nullity).
]

#check_point[
  If $A$ is a $5 times 8$ matrix and $text("rank") A = 3$, what is the dimension of the null space of $A$?
]

=== Classic Problem: Finding Bases for Fundamental Subspaces

*Example 5.8* (Step-by-Step Walkthrough: Finding Bases).
*Problem*: Find bases for $text("Col") A$ and $text("Null") A$ for the matrix:
$ A = mat(1, 2, 3; 2, 4, 6; 1, 2, 3) $

*Step 1: Row Reduce to RREF*.
- $R_2 -> R_2 - 2R_1$
- $R_3 -> R_3 - R_1$
$ R = mat(1, 2, 3; 0, 0, 0; 0, 0, 0) $
The matrix is now in RREF. There is only one pivot, located in Column 1.

*Step 2: Basis for the Column Space*.
The pivot columns of the *original* matrix $A$ form a basis for $text("Col") A$. Since the pivot is in column 1, we select the first column of $A$:
$ text("Basis for Col") A = \{vec(1, 2, 1)\} $
The column space is a 1-dimensional line in $RR^3$.

*Step 3: Basis for the Null Space*.
Set up the homogeneous equation $R bold(x) = bold(0)$:
$ 1 x_1 + 2 x_2 + 3 x_3 = 0 $
Here, $x_1$ is the basic variable, while $x_2$ and $x_3$ are free variables.
Express the basic variable in terms of the free ones:
$ x_1 = -2 x_2 - 3 x_3 $
Write the general solution in parametric vector form:
$ bold(x) = vec(x_1, x_2, x_3) = vec(-2 x_2 - 3 x_3, x_2, x_3) = x_2 vec(-2, 1, 0) + x_3 vec(-3, 0, 1) $
The vectors attached to the free variables form the basis:
$ text("Basis for Null") A = \{vec(-2, 1, 0), vec(-3, 0, 1)\} $
The null space is a 2-dimensional plane in $RR^3$.

*Verification*: By the Rank-Nullity Theorem, $text("rank") A + text("nullity") A = 1 + 2 = 3$, which exactly matches the number of columns $n$.

== Change of Basis and Coordinate Mappings

=== Motivation and Context

A vector is an object that exists in space independent of any coordinate system. However, to perform calculations or store data in a computer, we must choose a *basis*—a set of reference axes. The "state" of a system is often represented by its coordinate vector relative to such a basis.

The problem is that the "best" basis for one task may be terrible for another. In computer graphics, we might use a basis aligned with a character's body to animate their arm, but then switch to a "world basis" to place them in a scene. In data science, we might switch from the standard basis to a basis of eigenvectors (PCA) to reveal the "state" of the data's variance. 

Understanding how to translate between these different languages of "state" is called *Change of Basis*. It allows us to view the same mathematical reality through different lenses, often simplifying complex operators into simple diagonal scalings.

=== Definitions

#definition(title: "Coordinate Mapping")[
  Let $cal(B) = \{bold(b)_1, dots, bold(b)_n\}$ be a basis for $V$. The mapping $bold(x) |-> [bold(x)]_{cal(B)}$ is an isomorphism from $V$ to $RR^n$. It allows us to treat any $n$-dimensional vector space as if it were $RR^n$.
]

#definition(title: "Change-of-Basis Matrix")[
  Let $cal(B)$ and $cal(C)$ be two bases for a vector space $V$. There exists a unique $n times n$ matrix $P_{cal(C) <- cal(B)}$ such that:
  $ [bold(x)]_{cal(C)} = P_{cal(C) <- cal(B)} [bold(x)]_{cal(B)} $
  The columns of this matrix are the coordinate vectors of the "old" basis $cal(B)$ relative to the "new" basis $cal(C)$:
  $ P_{cal(C) <- cal(B)} = mat([bold(b)_1]_{cal(C)}, [bold(b)_2]_{cal(C)}, dots, [bold(b)_n]_{cal(C)}) $
]

=== Concrete Examples

*Example 5.9* (Change of Basis in $RR^2$).
Let $cal(B) = \{vec(1, 1), vec(2, 1)\}$ and let $cal(E)$ be the standard basis.
The change-of-basis matrix from $cal(B)$ to $cal(E)$ is simply the matrix with $cal(B)$ vectors as columns:
$ P_{cal(E) <- cal(B)} = mat(1, 2; 1, 1) $
To go the other way ($cal(E) -> cal(B)$), we use the inverse:
$ P_{cal(B) <- cal(E)} = (P_{cal(E) <- cal(B)})^{-1} = 1/(-1) mat(1, -2; -1, 1) = mat(-1, 2; 1, -1) $

=== Theorems and Proofs

#theorem(title: "The Invertibility of Basis Change")[
  The change-of-basis matrix $P_{cal(C) <- cal(B)}$ is always invertible, and its inverse is the matrix that performs the mapping in the opposite direction:
  $ (P_{cal(C) <- cal(B)})^{-1} = P_{cal(B) <- cal(C)} $
]

#check_point[
  If $[bold(x)]_{cal(B)} = vec(3, 2)$ and $P_{cal(C) <- cal(B)} = mat(1, 1; 0, 1)$, find $[bold(x)]_{cal(C)}$.
]

== Exercises

*Exercise 5.1* (Axioms). Show that the set of all $2 times 2$ singular matrices is *not* a vector space. (Hint: check closure under addition).

*Exercise 5.2* (Subspaces). Determine if the set of polynomials $p(t)$ such that $p(1) = 0$ is a subspace of $P_n$.

*Exercise 5.3* (Span). Does $p_1(t) = 1 + t^2$ and $p_2(t) = t - t^2$ span $P_2$? Explain using dimension.

*Exercise 5.4* (Independence). Use the Wronskian or direct testing to show that $\{e^t, t e^t\}$ is linearly independent.

*Exercise 5.5* (Rank). Find the rank of a $4 times 4$ matrix whose rows sum to zero.

*Exercise 5.6* (Null Space). Find a basis for the null space of $mat(1, -2, 1; 0, 0, 0)$.

*Exercise 5.7* (Dimension). What is the dimension of the subspace of $RR^3$ defined by $x + 2y + 3z = 0$?

*Exercise 5.8* (Magic Squares). Consider the vector space of all $3 times 3$ magic squares (where rows, columns, and diagonals sum to 0). By placing variables $a, b, c, d$ in the corners, write down the system of equations that enforces the zero-sum rules. What is the dimension of this subspace?

*Exercise 5.9* (Challenge). Prove that $text("rank")(A B) <= text("min"){text("rank") A, text("rank") B}$.

*Exercise 5.10* (Computer Science - Parity). Let $V$ be the vector space of all bit strings of length $n$ over the binary field $ZZ_2$ (where addition is XOR). Show that the set of all bit strings with an even number of 1s (even parity) forms a subspace of $V$. What is its dimension?

*Exercise 5.11* (Finance - Market Neutrality). Let $V = RR^3$ represent portfolios of 3 assets. A "market neutral" portfolio has weights that sum to zero ($w_1 + w_2 + w_3 = 0$). Does the set of all market neutral portfolios form a subspace? If so, find a basis for it.

*Exercise 5.12* (Proving - Interinterion of Subspaces). Let $H$ and $K$ be subspaces of a vector space $V$. Prove that the interinterion $H inter K$ is also a subspace of $V$. Is the union $H union K$ always a subspace?

*Exercise 5.13* (n-Dimensions - The Basis of $RR^n$). Prove that the set of standard basis vectors $\{bold(e)_1, bold(e)_2, dots, bold(e)_n\}$ forms a basis for $RR^n$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 5.1*:
  The zero function $f(t) = 0$ satisfies $f(0) = 0$.
  If $f, g$ satisfy $f(0)=0$ and $g(0)=0$, then $(f+g)(0) = f(0) + g(0) = 0 + 0 = 0$.
  If $f$ satisfies $f(0)=0$, then $(c f)(0) = c f(0) = c(0) = 0$.
  Since all three subspace axioms hold, the set is a subspace.

  *Solution to CP 5.2*:
  Consider the equation $c_1(1+t) + c_2(1-t) = 0$.
  Rearranging: $(c_1 + c_2) + (c_1 - c_2)t = 0$.
  For this to hold for all $t$, we must have $c_1 + c_2 = 0$ and $c_1 - c_2 = 0$.
  Solving this system gives $c_1 = 0$ and $c_2 = 0$. Thus, they are linearly independent.

  *Solution to CP 5.3*:
  A basis for $P_n$ is $\{1, t, t^2, dots, t^n\}$.
  The number of vectors in this set is $n+1$ (from $t^0$ to $t^n$).
  Therefore, $text("dim") P_n = n+1$.

  *Solution to CP 5.4*:
  By the Rank-Nullity Theorem: $text("rank") A + text("dim Null") A = n$.
  Substituting the given values: $3 + text("dim Null") A = 8$.
  Thus, $text("dim Null") A = 5$.

  *Solution to CP 5.5*:
  $[bold(x)]_{cal(C)} = P_{cal(C) <- cal(B)} [bold(x)]_{cal(B)} = mat(1, 1; 0, 1) vec(3, 2) = vec(5, 2)$.
]

== Solutions to Chapter 5

#solution_box[
  *Solution 5.1*: Let $A = mat(1, 0; 0, 0)$ and $B = mat(0, 0; 0, 1)$. Both are singular ($text("det") = 0$). But $A+B = I$, which is invertible (not singular). Not closed under addition.
  
  *Solution 5.2*: Yes. $0(1) = 0$. $(p+q)(1) = p(1)+q(1) = 0+0 = 0$. $(c p)(1) = c p(1) = c(0) = 0$.
  
  *Solution 5.3*: No. $text("dim") P_2 = 3$. Two vectors can span at most a 2D subspace.
  
  *Solution 5.4*: Assume $c_1 e^t + c_2 t e^t = 0$. Divide by $e^t$: $c_1 + c_2 t = 0$ for all $t$. Setting $t=0$ gives $c_1 = 0$. Setting $t=1$ gives $c_2 = 0$. They are independent.

  *Solution 5.5*: If rows sum to zero, the vector $bold(1) = vec(1, 1, 1, 1)$ is in the null space ($A bold(1) = bold(0)$). Thus $text("nullity") >= 1$, so $text("rank") <= 3$.
  
  *Solution 5.6*: $x_1 - 2 x_2 + x_3 = 0 => x_1 = 2 x_2 - x_3$. Basis: $\{vec(2, 1, 0), vec(-1, 0, 1)\}$.
  
  *Solution 5.7*: This is a single equation in 3 variables. 1 pivot, 2 free variables. Dimension is 2 (it's a plane).
  
  *Solution 5.8*: If the top row is $a, x, b$ and bottom is $c, y, d$, the center must be 0 (since the sum is 0 and any line through the center plus the opposite line must balance). The constraints force the grid to be completely determined by just the top-left $a$ and top-right $b$. The dimension is 2.

  *Solution 5.9*: The columns of $A B$ are linear combinations of the columns of $A$, so $text("Col")(A B)$ is a subspace of $text("Col") A$. Thus $text("rank")(A B) <= text("rank") A$. By symmetry on rows (using transpose), it is also $<= text("rank") B$.

  *Solution 5.10*: Yes, it is a subspace. The zero vector (all 0s) has even parity. Adding (XORing) two vectors with even parity results in a vector with even parity. Scalar multiplication by 0 gives the zero vector, and by 1 leaves it unchanged. The subspace is the null space of the $1 times n$ matrix $mat(1, 1, dots, 1)$ over $ZZ_2$. Its dimension is $n - 1$.

  *Solution 5.11*: Yes, it is a subspace because it is the null space of the matrix $mat(1, 1, 1)$. Solving $w_1 + w_2 + w_3 = 0$ gives $w_1 = -w_2 - w_3$. The general solution is $w_2 vec(-1, 1, 0) + w_3 vec(-1, 0, 1)$. Thus, a basis is $\{vec(-1, 1, 0), vec(-1, 0, 1)\}$.

  *Solution 5.12*:
  1. $bold(0)$ is in $H$ and $bold(0)$ is in $K$. So $bold(0)$ is in $H inter K$.
  2. If $bold(u), bold(v)$ are in $H inter K$, then they are in both $H$ and $K$. Since $H, K$ are subspaces, $bold(u)+bold(v)$ is in $H$ and $bold(u)+bold(v)$ is in $K$. Thus $bold(u)+bold(v)$ is in $H inter K$.
  3. If $bold(u)$ is in $H inter K$, then $c bold(u)$ is in $H$ and $c bold(u)$ is in $K$ for any scalar $c$. Thus $c bold(u)$ is in $H inter K$.
  The union is NOT always a subspace. For example, in $RR^2$, the x-axis and y-axis are subspaces, but their union is not closed under addition (e.g., $vec(1, 0) + vec(0, 1) = vec(1, 1)$ is not on either axis).

  *Solution 5.13*:
  1. *Linear Independence*: $c_1 bold(e)_1 + dots + c_n bold(e)_n = vec(c_1, c_2, dots, c_n)$. If this equals $bold(0)$, then every $c_i = 0$.
  2. *Span*: Any vector $bold(x) = vec(x_1, dots, x_n)$ in $RR^n$ can be written as $x_1 bold(e)_1 + dots + x_n bold(e)_n$.
  Since the set is linearly independent and spans $RR^n$, it is a basis.
]
