#import "../lib.typ": *

= Matrices and Linear Transformations

== Matrices as Operators: Addition and Scaling

=== Motivation and Context

In Chapter 1, we treated vectors as individual entities—arrows in space or lists of data. However, in the real world, we rarely deal with a single vector in isolation. Instead, we often encounter *collections* of vectors or operations that *transform* one vector into another.

Imagine a digital image. It is not just one color vector; it is a rectangular grid of thousands of color vectors arranged in rows and columns. To process this image—perhaps to brighten it or rotate it—we need a mathematical structure that can handle entire grids of numbers at once. This structure is the *matrix*.

Historically, matrices were developed in the mid-19th century by Arthur Cayley and James Joseph Sylvester as a shorthand for systems of linear equations. But they soon realized that a matrix is much more than a box of numbers; it is an *operator*. It represents a rule for moving every point in space simultaneously. In this section, we begin by defining the basic "arithmetic" of these operators, providing the foundation for the geometry of transformation.

=== Definitions

#definition(title: "Matrix")[
  An $m times n$ *matrix* $A$ is a rectangular array of real numbers arranged in $m$ horizontal rows and $n$ vertical columns:
  $ A = mat(a_{1,1}, a_{1,2}, dots, a_{1,n}; a_{2,1}, a_{2,2}, dots, a_{2,n}; dots, dots, dots, dots; a_{m,1}, a_{m,2}, dots, a_{m,n}) $
  The number $a_{i j}$ located in the $i$-th row and $j$-th column is called the *$(i, j)$-entry*.

  _Notation_: we write $A in RR^{m times n}$. If $m = n$, the matrix is called *square*.
]

#definition(title: "Special Matrices")[
  1. *Square Matrix*: A matrix where $m = n$.
  2. *Diagonal Matrix*: A square matrix where all entries off the main diagonal ($i != j$) are zero.
  3. *Identity Matrix*: A diagonal matrix denoted $I_n$ where all diagonal entries are 1. It acts as the "1" of matrix algebra.
  4. *Zero Matrix*: A matrix where all entries are zero, denoted by $0$. It acts as the "0" of matrix algebra.
]

#definition(title: "Matrix Addition and Scalar Multiplication")[
  1. *Addition*: If $A$ and $B$ are both $m times n$ matrices, their sum $A + B$ is the $m times n$ matrix whose entries are the sums of the corresponding entries: $(A + B)_{i j} = a_{i j} + b_{i j}$.
  2. *Scalar Multiplication*: If $c$ is a scalar and $A$ is a matrix, then $c A$ is the matrix whose entries are $c a_{i j}$.

  _Intuition_: Just like vector addition, matrix addition is "entry-wise." It only makes sense if the matrices have the same dimensions.
]

#definition(title: "The Transpose")[
  Given an $m times n$ matrix $A$, its *transpose* $A^T$ is the $n times m$ matrix whose columns are the rows of $A$. That is, $(A^T)_{i j} = a_{j i}$.

  _Intuition_: Transposing a matrix "flips" it over its main diagonal.
]

=== Concrete Examples

*Example 2.1* (Basic Arithmetic). Let $A = mat(1, 2; 3, 4)$ and $B = mat(5, 6; 7, 8)$.
$ A + B = mat(1+5, 2+6; 3+7, 4+8) = mat(6, 8; 10, 12) $
$ 2A = mat(2, 4; 6, 8) $

*Example 2.2* (Special Matrices). The $3 times 3$ identity matrix is:
$ I_3 = mat(1, 0, 0; 0, 1, 0; 0, 0, 1) $
A $2 times 3$ zero matrix is:
$ 0_{2,3} = mat(0, 0, 0; 0, 0, 0) $

*Example 2.3* (Transposition). Let $C = mat(1, 2, 3; 4, 5, 6)$.
$ C^T = mat(1, 4; 2, 5; 3, 6) $
Notice that $C$ is $2 times 3$, while $C^T$ is $3 times 2$.

=== Theorems and Proofs

#theorem(title: "Algebraic Properties of Matrix Arithmetic")[
  Let $A, B, C$ be matrices of the same size and $r, s$ be scalars.
  1. $A + B = B + A$ (Commutativity)
  2. $(A + B) + C = A + (B + C)$ (Associativity)
  3. $A + 0 = A$ (Additive Identity)
  4. $r(A + B) = r A + r B$ (Distributivity)
  5. $(r + s) A = r A + s A$
  6. $(A + B)^T = A^T + B^T$
  7. $(r A)^T = r(A^T)$
]

#proof[
  _Strategy_: To prove that two matrices are equal, we must show that they have the same dimensions and that every individual entry is identical. We will prove Property 6: $(A + B)^T = A^T + B^T$.

  *Step 1: Confirm dimensions*.
  Let $A$ and $B$ both be $m times n$ matrices. Their sum $(A + B)$ is also $m times n$.
  Taking the transpose of this sum, $(A + B)^T$, results in an $n times m$ matrix.
  On the right side, $A^T$ and $B^T$ are both $n times m$ matrices. Their sum, $A^T + B^T$, is also $n times m$. The dimensions match.

  *Step 2: Isolate the $(i, j)$-entry of the left side*.
  Let's look at a specific entry in the $i$-th row and $j$-th column of $(A + B)^T$.
  By the definition of the transpose, the $(i, j)$-entry of a transposed matrix is the $(j, i)$-entry of the original matrix:
  $ ((A + B)^T)_{i, j} = (A + B)_{j, i} $
  By the definition of matrix addition, the $(j, i)$-entry of the sum is the sum of the individual entries:
  $ (A + B)_{j, i} = a_{j, i} + b_{j, i} $

  *Step 3: Isolate the $(i, j)$-entry of the right side*.
  Now let's look at the $(i, j)$-entry of the matrix $A^T + B^T$.
  By the definition of matrix addition:
  $ (A^T + B^T)_{i, j} = (A^T)_{i, j} + (B^T)_{i, j} $
  By the definition of the transpose, $(A^T)_{i, j} = a_{j, i}$ and $(B^T)_{i, j} = b_{j, i}$. Substituting these in gives:
  $ (A^T)_{i, j} + (B^T)_{i, j} = a_{j, i} + b_{j, i} $

  *Step 4: Conclude equality*.
  Both the left side and the right side simplify to exactly the same scalar value: $a_{j, i} + b_{j, i}$. Since this is true for every possible row $i$ and column $j$, the two matrices are perfectly identical.
]

#check_point[
  Compute $3A - B^T$ where $A = mat(1, 0; 2, 1)$ and $B = mat(1, 2; 0, 1)$.
]

#check_point[
  Find a $2 times 2$ matrix $X$ such that $2X + mat(1, 4; 0, 2) = mat(3, 0; 2, 6)$.
]

#check_point[
  Prove that for any square matrix $A$, the matrix $A - A^T$ is skew-symmetric ($S^T = -S$).
]

=== Application: Computer Science — Grayscale Image Representation

*Context*: In computer vision, a grayscale image is literally a matrix. Each entry (pixel) represents the intensity of light at that point, typically ranging from 0 (black) to 255 (white).

*Mathematical formulation*: Suppose we have two images $I_1$ and $I_2$ of the same size. We can "overlay" them using matrix addition. To adjust the "exposure," we can multiply the entire matrix by a scalar $k$.

*Solution*:
Suppose a $2 times 2$ image fragment is $I = mat(50, 100; 150, 200)$. If we double the brightness (capping at 255):
$ 2 I = mat(100, 200; 255, 255) $

*Interpretation*: Matrix arithmetic allows for extremely fast, parallel processing of visual data. Modern video games use these exact operations to render frames in real-time.

=== Illustrations

#figure(
  canvas({
    import draw: *
    
    // Matrix A
    let m_a = (0, 0)
    rect(m_a, (2, 2), stroke: blue)
    content((1, 1), $mat(a, b; c, d)$)
    content((1, -0.5), [Matrix $A$ ($2 times 2$)])
    
    // Arrow
    line((2.5, 1), (3.5, 1), mark: (end: ">"))
    content((3, 1.3), $T$)
    
    // Matrix A^T
    let m_t = (4, 0)
    rect(m_t, (6, 2), stroke: red)
    content((5, 1), $mat(a, c; b, d)$)
    content((5, -0.5), [Transpose $A^T$])
    
  }),
  caption: [The Transpose operation: rows become columns, effectively reflecting the entries across the main diagonal.]
)

== Matrix Multiplication: The Geometry of Composition

=== Motivation and Context

If matrices were only for addition and scaling, they would be little more than spreadsheets. The true power of matrices lies in *multiplication*. 

In Chapter 1, we learned that a vector is a point or a displacement. In Section 2.1, we hinted that a matrix is an operator. Matrix multiplication is the mathematical realization of *applying an operator to a vector* or *combining two operators into one*.

When you rotate a 3D model in a video game, and then scale it, you are performing two separate operations. Matrix multiplication allows us to "pre-calculate" the combined result of these operations into a single matrix. Applying this single matrix is mathematically identical to applying the rotation and then the scaling. This is why matrix multiplication is defined the way it is: it represents the *composition of functions*.

In this section, we move from entry-wise arithmetic to the algebra of composition. We will see that this algebra is strangely different from the arithmetic of numbers—most notably, that the order of operations matters.

=== Definitions

#definition(title: "Matrix-Vector Multiplication")[
  If $A$ is an $m times n$ matrix with columns $bold(a)_1, dots, bold(a)_n$, and $bold(x)$ is a vector in $RR^n$, then the *product* $A bold(x)$ is the *linear combination of the columns of $A$* using the corresponding entries in $bold(x)$ as weights:
  $ A bold(x) = x_1 bold(a)_1 + x_2 bold(a)_2 + dots + x_n bold(a)_n $

  _Intuition_: This is the "column view" of multiplication. It tells us that $A bold(x)$ is a point in the space spanned by the columns of $A$.
]

#definition(title: "Matrix-Matrix Multiplication")[
  If $A$ is an $m times n$ matrix and $B$ is an $n times p$ matrix with columns $bold(b)_1, dots, bold(b)_p$, then the product $A B$ is the $m times p$ matrix whose columns are $A bold(b)_1, dots, A bold(b)_p$:
  $ A B = mat(A bold(b)_1, A bold(b)_2, dots, A bold(b)_p) $

  _Row-Column Rule_: The entry in row $i$ and column $j$ of $A B$ is the dot product of the $i$-th row of $A$ and the $j$-th column of $B$:
  $ (A B)_{i j} = sum_{k=1}^n a_{i k} b_{k j} $
]

#definition(title: "Powers of a Matrix")[
  If $A$ is a square matrix, then $A^k$ denotes the product of $A$ with itself $k$ times:
  $ A^k = underbrace(A A dots A, k text(" times")) $
  By convention, $A^0 = I$.
]

=== Concrete Examples

*Example 2.4* (Column View). Let $A = mat(1, 2; 3, 4)$ and $bold(x) = vec(5, 6)$.
$ A bold(x) = 5 vec(1, 3) + 6 vec(2, 4) = vec(5, 15) + vec(12, 24) = vec(17, 39) $

*Example 2.5* (Step-by-Step Walkthrough: Row-Column Rule).
*Problem*: Compute $A B$ where $A = mat(1, 2; 3, 4)$ and $B = mat(0, 1; 1, 0)$.

*Step 1: Dimensions Check*. $A$ is $2 times 2$ and $B$ is $2 times 2$. The inner dimensions match (2=2), so the product is defined and will be $2 times 2$.

*Step 2: Compute Entry (1, 1)*. Multiply Row 1 of $A$ by Column 1 of $B$:
$ (1)(0) + (2)(1) = 2 $

*Step 3: Compute Entry (1, 2)*. Multiply Row 1 of $A$ by Column 2 of $B$:
$ (1)(1) + (2)(0) = 1 $

*Step 4: Compute Entry (2, 1)*. Multiply Row 2 of $A$ by Column 1 of $B$:
$ (3)(0) + (4)(1) = 4 $

*Step 5: Compute Entry (2, 2)*. Multiply Row 2 of $A$ by Column 2 of $B$:
$ (3)(1) + (4)(0) = 3 $

*Conclusion*: $ A B = mat(2, 1; 4, 3) $

*Note*: Let's check $B A$:
$ B A = mat(0(1)+1(3), 0(2)+1(4); 1(1)+0(3), 1(2)+0(4)) = mat(3, 4; 1, 2) $
Clearly, $A B != B A$. Matrix multiplication is *not commutative*.

*Example 2.6* (Population Dynamics).
Suppose a species grows according to a simple rule: every month, each adult pair produces a new baby pair, and each baby pair from last month matures into an adult pair. 
Let $a_k$ be the number of adult pairs and $b_k$ be the number of baby pairs at month $k$.
The rules are:
$ a_{k+1} = a_k + b_k $ (adults survive and babies mature)
$ b_{k+1} = a_k $ (each adult pair produces one baby pair)

We can write this as a matrix equation:
$ vec(a_{k+1}, b_{k+1}) = mat(1, 1; 1, 0) vec(a_k, b_k) $

If we start with one baby pair ($a_0 = 0, b_0 = 1$), the sequence of population states is generated by powers of the matrix $mat(1, 1; 1, 0)$. The total number of pairs follows the sequence $1, 1, 2, 3, 5, 8, 13, dots$. By computing high powers of this matrix, we can predict the population far into the future instantly without calculating every intermediate month.

=== Theorems and Proofs

#theorem(title: "Properties of Matrix Multiplication")[
  Let $A$ be $m times n$, and $B, C$ have sizes such that the following are defined:
  1. $A(B C) = (A B)C$ (Associativity)
  2. $A(B + C) = A B + A C$ (Left Distributivity)
  3. $(B + C)A = B A + C A$ (Right Distributivity)
  4. $r(A B) = (r A)B = A(r B)$ for any scalar $r$
  5. $I_m A = A = A I_n$ (Identity)
  6. $(A B)^T = B^T A^T$ (Transpose of a Product)
]

#proof[
  _Strategy_: We will prove Property 6: $(A B)^T = B^T A^T$. This is one of the most famous and important proofs in linear algebra because of the "reverse order" behavior. We will track a single numerical entry through the multiplication and transposition.

  *Step 1: Check the dimensions*.
  Let $A$ be an $m times n$ matrix and $B$ be an $n times p$ matrix.
  The product $A B$ is an $m times p$ matrix. Its transpose, $(A B)^T$, is $p times m$.
  On the right side, $B^T$ is $p times n$ and $A^T$ is $n times m$. The product $B^T A^T$ is therefore $p times m$. The dimensions match perfectly.

  *Step 2: Track an entry on the left side*.
  Let's find the scalar value located at row $i$, column $j$ of the matrix $(A B)^T$.
  By the definition of the transpose, this is equal to the entry at row $j$, column $i$ of the original product $A B$:
  $ ((A B)^T)_{i, j} = (A B)_{j, i} $
  By the row-column rule for matrix multiplication, the $(j, i)$-entry of $A B$ is the dot product of the $j$-th row of $A$ and the $i$-th column of $B$:
  $ (A B)_{j, i} = a_{j, 1}b_{1, i} + a_{j, 2}b_{2, i} + dots + a_{j, n}b_{n, i} = sum_{k=1}^n a_{j, k} b_{k, i} $

  *Step 3: Track an entry on the right side*.
  Now let's find the entry at row $i$, column $j$ of the matrix $B^T A^T$.
  By the row-column rule, this is the dot product of the $i$-th row of $B^T$ and the $j$-th column of $A^T$:
  $ (B^T A^T)_{i, j} = sum_{k=1}^n (B^T)_{i, k} (A^T)_{k, j} $
  Now, apply the definition of the transpose to the individual elements:
  - $(B^T)_{i, k}$ is exactly the element $b_{k, i}$.
  - $(A^T)_{k, j}$ is exactly the element $a_{j, k}$.
  Substitute these back into the sum:
  $ (B^T A^T)_{i, j} = sum_{k=1}^n b_{k, i} a_{j, k} $

  *Step 4: Conclude*.
  Since scalar multiplication is commutative ($b_{k, i} a_{j, k} = a_{j, k} b_{k, i}$), the sum from Step 3 is perfectly identical to the sum from Step 2. Because every single $(i, j)$ entry is the same, the two matrices are equal.
]

#check_point[
  Let $A = mat(1, 1; 0, 1)$. Compute $A^2$, $A^3$, and $A^4$. Conjecture a formula for $A^n$.
]

#check_point[
  Given $A = mat(1, 2; 0, 0)$ and $B = mat(0, 0; 3, 4)$, compute $A B$. Is it possible for the product of two non-zero matrices to be the zero matrix?
]

#check_point[
  Let $bold(u) = vec(1, 2, 3)$ and $bold(v) = vec(4, 5, 6)$. Compute the *outer product* $bold(u) bold(v)^T$. What are the dimensions of the result?
]

=== Application: Systems over Time — The Dynamics of Change

*Context*: Many real-world systems evolve in discrete time steps, where the state of the system tomorrow depends only on its state today. This could represent voters switching parties, weather changing from sunny to rainy, or users navigating a website. 

*Mathematical formulation*: We represent the current state as a vector $bold(x)_t$. The transition rules are encoded in a square matrix $P$, where the columns sum to 1. The state at the next time step is simply the matrix-vector product: $bold(x)_{t+1} = P bold(x)_t$. 

*Solution*:
Suppose a city has two weather states: Sunny and Rainy. If it is Sunny today, there is an 80% chance it will be Sunny tomorrow and 20% Rainy. If it is Rainy today, there is a 60% chance it will be Rainy tomorrow and 40% Sunny. We encode this as a matrix $P$:
$ P = mat(0.8, 0.4; 0.2, 0.6) $
If today's weather is definitely Sunny, our state vector is $bold(x)_0 = vec(1, 0)$. 
Tomorrow's prediction: $bold(x)_1 = P bold(x)_0 = mat(0.8, 0.4; 0.2, 0.6) vec(1, 0) = vec(0.8, 0.2)$.
The day after tomorrow: $bold(x)_2 = P bold(x)_1 = mat(0.8, 0.4; 0.2, 0.6) vec(0.8, 0.2) = vec(0.64 + 0.08, 0.16 + 0.12) = vec(0.72, 0.28)$.

*Interpretation*: By repeatedly multiplying by $P$, we can forecast the system arbitrarily far into the future. This matrix formulation is the hidden engine behind some of the most famous algorithms in computer science and probability!

=== Application: Computer Science — Transformation Pipelines

*Context*: In 3D graphics (OpenGL, DirectX), every object is defined by a set of vertices (vectors). Moving an object involves multiplying every vertex by a "Transformation Matrix."

*Mathematical formulation*: To rotate by $theta$ and then scale by $s$, we define:
$ R = mat(text("cos") theta, -text("sin") theta; text("sin") theta, text("cos") theta), quad S = mat(s, 0; 0, s) $
The combined transformation is $M = S R$.

*Solution*:
Suppose we rotate $90 degree$ ($text("cos") 90 = 0, text("sin") 90 = 1$) and scale by $2$:
$ R = mat(0, -1; 1, 0), quad S = mat(2, 0; 0, 2) $
$ M = S R = mat(2, 0; 0, 2) mat(0, -1; 1, 0) = mat(0, -2; 2, 0) $

*Interpretation*: Multiplying a vertex $bold(v)$ by $M$ performs both operations in one step. This "pre-concatenation" is what allows modern GPUs to process millions of triangles per second.

=== Application: Signals — The Discrete Fourier Transform (DFT)

*Context*: How does your phone compress an audio file or recognize your voice? The secret is the *Fourier Transform*, which breaks a complex signal (like sound) into its individual frequencies.

*Mathematical formulation*: The DFT is simply a matrix-vector multiplication $bold(y) = F_n bold(x)$, where $bold(x)$ is the time-domain signal and $F_n$ is the "Fourier Matrix." The entries of $F_n$ are powers of the $n$-th root of unity $omega = e^{-2 pi i / n}$:
$ (F_n)_{j, k} = omega^{j k} $

*Interpretation*: Because $F_n$ has a highly repetitive structure, we can factor it into a product of very sparse matrices. This factorization is the **Fast Fourier Transform (FFT)**. It reduces the computational cost from $O(n^2)$ to $O(n text("log") n)$, a breakthrough that makes modern digital life possible.

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Domain
    let d = (0, 0)
    grid((-1,-1), (2,2), stroke: gray.lighten(70%))
    line((-1,0), (2,0), stroke: gray)
    line((0,-1), (0,2), stroke: gray)
    line((0,0), (1, 0.5), stroke: blue, name: "x")
    content("x.end", $bold(x)$, anchor: "west")
    content((0.5, -1.5), [Domain $RR^n$])

    // Operator A
    line((2.5, 0.5), (4.5, 0.5), stroke: black, mark: (end: ">"))
    content((3.5, 0.8), $A$)

    // Codomain
    let c = (6, 0)
    translate(c)
    grid((-1,-1), (2,2), stroke: gray.lighten(70%))
    line((-1,0), (2,0), stroke: gray)
    line((0,-1), (0,2), stroke: gray)
    // A transforms (1, 0.5) to something else, say (0.5, 1.5)
    line((0,0), (0.5, 1.5), stroke: purple, name: "ax")
    content("ax.end", $A bold(x)$, anchor: "south")
    content((0.5, -1.5), [Codomain $RR^m$])
  }),
  caption: [A matrix $A$ acts as a function, mapping a vector $bold(x)$ in $RR^n$ to a new vector $A bold(x)$ in $RR^m$.]
)

== Linear Transformations

=== Motivation and Context

Up until now, we have viewed a matrix as a static array of numbers. In Section 2.2, we began to see it as an *operator*—something that *does* something to a vector. This perspective is the most powerful in linear algebra.

A *linear transformation* is a special kind of function between two vector spaces. It is "linear" because it respects the two fundamental operations of vector spaces: addition and scalar multiplication. If you double the input, the output doubles. If you add two inputs, the outputs add.

Most of the mappings we care about in science and engineering—rotations, reflections, projections, and scalings—are linear transformations. In fact, we will discover a beautiful truth: *every* linear transformation from $RR^n$ to $RR^m$ can be represented as a matrix. This means the geometry of space is perfectly encoded in the algebra of matrices.

=== Definitions

#definition(title: "Linear Transformation")[
  A *transformation* (or function or mapping) $T$ from $RR^n$ to $RR^m$, denoted $T: RR^n -> RR^m$, is a rule that assigns to each vector $bold(x)$ in $RR^n$ a vector $T(bold(x))$ in $RR^m$. $T$ is called *linear* if for all $bold(u), bold(v)$ in $RR^n$ and all scalars $c$:
  1. $T(bold(u) + bold(v)) = T(bold(u)) + T(bold(v))$
  2. $T(c bold(u)) = c T(bold(u))$

  _Intuition_: Linear transformations preserve the grid structure of space. Parallel lines remain parallel, and the origin is always mapped to the origin.
]

#definition(title: "Standard Matrix of a Linear Transformation")[
  Let $T: RR^n -> RR^m$ be a linear transformation. There exists a unique $m times n$ matrix $A$ such that $T(bold(x)) = A bold(x)$ for all $bold(x)$ in $RR^n$. This matrix $A$ is:
  $ A = mat(T(bold(e)_1), T(bold(e)_2), dots, T(bold(e)_n)) $
  where $bold(e)_j$ is the $j$-th column of the identity matrix $I_n$.
]

=== Concrete Examples

*Example 2.7* (Reflection). Let $T: RR^2 -> RR^2$ reflect vectors across the x-axis. 
$ T(bold(e)_1) = T(vec(1, 0)) = vec(1, 0) $
$ T(bold(e)_2) = T(vec(0, 1)) = vec(0, -1) $
The standard matrix is $A = mat(1, 0; 0, -1)$.

*Example 2.8* (Step-by-Step Walkthrough: Finding a Standard Matrix).
*Problem*: Find the standard matrix $A$ for the transformation $T: RR^2 -> RR^2$ that first reflects points through the y-axis, and then rotates them $90 degree$ counterclockwise.

*Step 1: Track the first basis vector $bold(e)_1 = vec(1, 0)$*.
- Reflect through y-axis: $vec(1, 0) -> vec(-1, 0)$.
- Rotate $90 degree$ CCW: $vec(-1, 0) -> vec(0, -1)$.
So, $T(bold(e)_1) = vec(0, -1)$. This is the first column of $A$.

*Step 2: Track the second basis vector $bold(e)_2 = vec(0, 1)$*.
- Reflect through y-axis: $vec(0, 1) -> vec(0, 1)$.
- Rotate $90 degree$ CCW: $vec(0, 1) -> vec(-1, 0)$.
So, $T(bold(e)_2) = vec(-1, 0)$. This is the second column of $A$.

*Conclusion*: The standard matrix is $A = mat(0, -1; -1, 0)$. 

*Note*: We can also solve this by multiplying the matrices for each individual transformation: $A = A_"rotate" A_"reflect" = mat(0, -1; 1, 0) mat(-1, 0; 0, 1) = mat(0, -1; -1, 0)$. The order matters!

=== Theorems and Proofs

#theorem(title: "The Superposition Principle")[
  If $T$ is a linear transformation, then:
  $ T(c_1 bold(v)_1 + dots + c_p bold(v)_p) = c_1 T(bold(v)_1) + dots + c_p T(bold(v)_p) $
]

#proof[
  _Strategy_: We will use Mathematical Induction on the number of vectors, $p$. We want to show that if a transformation satisfies the two basic rules of linearity, it automatically satisfies this generalized combination rule for any size $p$.

  *Step 1: Base Case ($p=1$)*.
  If there is only one vector, the equation reduces to:
  $ T(c_1 bold(v)_1) = c_1 T(bold(v)_1) $
  This is identically true because it is exactly the second axiom of a linear transformation (preservation of scalar multiplication).

  *Step 2: The Two-Vector Case ($p=2$)*.
  Let's look at a combination of two vectors: $c_1 bold(v)_1 + c_2 bold(v)_2$.
  By the first axiom of linearity (preservation of addition), we can split the transformation over the plus sign:
  $ T(c_1 bold(v)_1 + c_2 bold(v)_2) = T(c_1 bold(v)_1) + T(c_2 bold(v)_2) $
  Now, by the second axiom, we can pull the scalars out of each individual term:
  $ = c_1 T(bold(v)_1) + c_2 T(bold(v)_2) $
  This proves the principle holds for $p=2$.

  *Step 3: The Inductive Step*.
  Assume the principle holds for some integer $k$. That means we are allowed to write:
  $ T(c_1 bold(v)_1 + dots + c_k bold(v)_k) = c_1 T(bold(v)_1) + dots + c_k T(bold(v)_k) $
  Now, consider what happens when we have $k+1$ vectors. We can group the first $k$ vectors together into a single vector called $bold(u)$:
  $ bold(u) = c_1 bold(v)_1 + dots + c_k bold(v)_k $
  So our transformation is $T(bold(u) + c_{k+1} bold(v)_{k+1})$.
  Using the addition axiom, we split this:
  $ T(bold(u) + c_{k+1} bold(v)_{k+1}) = T(bold(u)) + T(c_{k+1} bold(v)_{k+1}) $
  Substitute our inductive assumption for $T(bold(u))$ and pull out the scalar for the last term:
  $ = (c_1 T(bold(v)_1) + dots + c_k T(bold(v)_k)) + c_{k+1} T(bold(v)_{k+1}) $
  
  *Conclusion*: Since it holds for $p=1$, and holding for $k$ means it holds for $k+1$, it must hold for all finite sums.
]

#check_point[
  Is the transformation $T(x, y) = vec(x+1, y)$ linear? Test the scalar multiplication property with $c=0$.
]

#check_point[
  Find the standard matrix for $T: RR^2 -> RR^2$ that rotates vectors counterclockwise by $45 degree$.
]

=== Application: Computer Science — User Interface Scaling

*Context*: When you resize a window on your computer or zoom in on a mobile app, the system uses a linear transformation to map the original coordinates to the new display coordinates.

*Mathematical formulation*: A "Scale" transformation $T(bold(x)) = s bold(x)$ has standard matrix $A = s I$. If $s > 1$, it's a stretch; if $s < 1$, it's a shrink.

*Solution*:
To zoom into a $2D$ map by $150%$:
$ A = mat(1.5, 0; 0, 1.5) $
The coordinate $(10, 20)$ moves to $A vec(10, 20) = vec(15, 30)$.

=== Application: Artificial Intelligence — The Perceptron

*Context*: The simplest building block of a neural network is a single neuron, which takes multiple inputs, assigns them importance, and produces a single output. 

*Mathematical formulation*: If the inputs are $bold(x) = vec(x_1, x_2, x_3)$ and the neuron has weights $bold(w) = vec(w_1, w_2, w_3)$, the "activation" before the threshold is applied is a linear transformation from $RR^3$ to $RR^1$. This is written as a matrix multiplication: $a = W bold(x)$ where $W = mat(w_1, w_2, w_3)$.

*Solution*:
Suppose an AI is deciding whether to approve a loan based on Income ($x_1$), Debt ($x_2$), and Age ($x_3$). The learned weights might be $W = mat(0.5, -0.8, 0.1)$. For a person with $bold(x) = vec(100, 50, 30)$, the activation is:
$ a = mat(0.5, -0.8, 0.1) vec(100, 50, 30) = 50 - 40 + 3 = 13 $
If the threshold is 10, the loan is approved. 

*Interpretation*: A massive neural network with billions of parameters is fundamentally performing this exact linear transformation, repeated over and over with non-linear functions in between.

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Original Grid
    let grid_size = 1.5
    grid((-1,-1), (2,2), stroke: gray.lighten(80%))
    line((-1,0), (2,0), stroke: gray)
    line((0,-1), (0,2), stroke: gray)
    line((0,0), (1,0), stroke: blue, name: "e1")
    line((0,0), (0,1), stroke: red, name: "e2")
    content((0.5, -0.3), $bold(e)_1$, fill: blue)
    content((-0.3, 0.5), $bold(e)_2$, fill: red)
    content((0.5, -1.5), [Standard Basis in $RR^2$])

    // Transformation Arrow
    line((2.5, 0.5), (4.5, 0.5), stroke: black, mark: (end: ">"))
    content((3.5, 0.8), $T$)

    // Transformed Grid (e.g., a shear)
    translate((6, 0))
    // Skewed grid
    for i in range(-1, 3) {
      line((i - 1, -1), (i + 2, 2), stroke: gray.lighten(80%))
      line((-1 + i, i), (2 + i, i), stroke: gray.lighten(80%))
    }
    line((-1,0), (2,0), stroke: gray)
    line((0,-1), (0,2), stroke: gray)
    
    // T(e1) = (1, 0), T(e2) = (1, 1)
    line((0,0), (1,0), stroke: blue, name: "te1")
    line((0,0), (1,1), stroke: red, name: "te2")
    content((0.5, -0.3), $T(bold(e)_1))$, fill: blue)
    content((1.2, 0.5), $T(bold(e)_2))$, fill: red)
    content((0.5, -1.5), [Transformed Basis (Shear)])
  }),
  caption: [A linear transformation is completely determined by how it moves the standard basis vectors $bold(e)_1, dots, bold(e)_n$. Parallel lines in the domain map to parallel lines in the codomain.]
)

== Exercises

*Exercise 2.1* (Addition). Let $A = mat(1, 2, 3; 0, -1, 4)$. Compute $2 A$ and $A^T$.

*Exercise 2.2* (Symmetry). A matrix is *symmetric* if $A = A^T$. Is $mat(1, 2; 2, 3)$ symmetric?

*Exercise 2.3* (Skew-Symmetry). A matrix is *skew-symmetric* if $A^T = -A$. Show that $mat(0, 1; -1, 0)$ is skew-symmetric.

*Exercise 2.4* (Basic Product). Compute $mat(1, 2; 3, 4) mat(0, 1; 2, 3)$.

*Exercise 2.5* (Dimensions). If $A$ is $5 times 3$, $B$ is $3 times 2$, and $C$ is $2 times 5$, what are the dimensions of $A B C$?

*Exercise 2.6* (Commutativity). Let $A = mat(1, 0; 0, 0)$ and $B = mat(0, 1; 0, 0)$. Compute $A B$ and $B A$.

*Exercise 2.7* (Zero Divisors). Find $A B$ for $A = mat(1, 0; 0, 0)$ and $B = mat(0, 0; 1, 0)$.

*Exercise 2.8* (Diagonal Commutativity). Prove that if $D$ is a diagonal matrix, then $D A$ scales the rows of $A$, and $A D$ scales the columns of $A$.

*Exercise 2.9* (Linearty). Determine if $T(x, y) = vec(x, y^2)$ is a linear transformation.

*Exercise 2.10* (Standard Matrix). Find the standard matrix for $T: RR^2 -> RR^2$ that reflects across the line $y = x$.

*Exercise 2.11* (Trace). Show that $text("tr")(A B) = text("tr")(B A)$ for any $2 times 2$ matrices.

*Exercise 2.12* (Challenge). A matrix $A$ is *idempotent* if $A^2 = A$. Show that $A = mat(1, 0; 0, 0)$ is idempotent.

*Exercise 2.13* (Population Modeling). Let $A = mat(1, 1; 1, 0)$ from the population dynamics example. Compute $A^2, A^3, A^4$ and $A^5$. What famous sequence of numbers do you see in the top left entry?

*Exercise 2.14* (Neural Networks). A network layer has a weight matrix $W = mat(0.2, 0.5; -0.3, 0.8)$. Compute the activation $bold(y) = W bold(x)$ for an input vector $bold(x) = vec(10, 5)$.

*Exercise 2.15* (Finance - Transition Matrix). A credit rating agency models the probability of a company's rating changing from AAA to AA using a transition matrix $P$. If $P = mat(0.9, 0.1; 0.2, 0.8)$ and today's state is $bold(x)_0 = vec(1, 0)$, what is the state after 2 periods ($bold(x)_2 = P^2 bold(x)_0$)?

*Exercise 2.16* (Cryptography - Hill Cipher). To encrypt a vector of two letters $bold(p) = vec(7, 8)$ (representing "HI"), we multiply it by a key matrix $K = mat(2, 3; 1, 4)$. Calculate the encrypted vector $bold(c) = K bold(p)$.

*Exercise 2.17* (Proving - Matrix Expansion). Prove that the identity $(A+B)(A-B) = A^2 - B^2$ holds if and only if $A$ and $B$ commute (i.e., $A B = B A$). Provide a full end-to-end derivation.

*Exercise 2.18* (n-Dimensions - The Trace of Identity). Let $I_n$ be the $n times n$ identity matrix. Calculate $text("tr")(I_n)$. What does this value represent in terms of the "degrees of freedom" of the space $RR^n$?

*Exercise 2.19* (Applied - Electrical Engineering). In a circuit, the voltages $bold(v)$ and currents $bold(i)$ are related by $bold(v) = R bold(i)$, where $R$ is the resistance matrix. If $R = mat(10, 2; 2, 5)$ and the current is $bold(i) = vec(2, 4)$, find the voltage vector.

*Exercise 2.20* (Proving - Transpose of a Product in n-Dim). Using summation notation, prove that for any $m times n$ matrix $A$ and $n times p$ matrix $B$, $(A B)^T = B^T A^T$. 

*Exercise 2.21* (Warm-up - Scalar Scaling). If $A = mat(1, 2; 3, 4)$, find $5 A - 2 I$.

*Exercise 2.22* (Harder - Commuting with Diagonal). Prove that a square matrix $A$ commutes with every $n times n$ diagonal matrix $D$ ($A D = D A$) if and only if $A$ is itself a diagonal matrix.

== Solutions to Check Points

#solution_box[
  *Solution to CP 2.1*:
  $3A - B^T = 3 mat(1, 0; 2, 1) - mat(1, 2; 0, 1)^T = mat(3, 0; 6, 3) - mat(1, 0; 2, 1) = mat(2, 0; 4, 2)$.

  *Solution to CP 2.2*:
  $2X = mat(3, 0; 2, 6) - mat(1, 4; 0, 2) = mat(2, -4; 2, 4) => X = mat(1, -2; 1, 2)$.

  *Solution to CP 2.3*:
  Let $S = A - A^T$. Then $S^T = (A - A^T)^T = A^T - (A^T)^T = A^T - A = -(A - A^T) = -S$.
  Thus, $S$ is skew-symmetric.

  *Solution to CP 2.4*:
  $A^2 = mat(1, 2; 0, 1)$, $A^3 = mat(1, 3; 0, 1)$, $A^4 = mat(1, 4; 0, 1)$.
  Conjecture: $A^n = mat(1, n; 0, 1)$.

  *Solution to CP 2.5*:
  $A B = mat(1, 2; 0, 0) mat(0, 0; 3, 4) = mat(1(0)+2(3), 1(0)+2(4); 0(0)+0(3), 0(0)+0(4)) = mat(6, 8; 0, 0)$.
  Yes, it is possible for non-zero matrices to have a zero product. For example, $mat(1, 0; 0, 0) mat(0, 0; 0, 1) = mat(0, 0; 0, 0)$.

  *Solution to CP 2.6*:
  $bold(u) bold(v)^T = vec(1, 2, 3) mat(4, 5, 6) = mat(4, 5, 6; 8, 10, 12; 12, 15, 18)$.
  Dimensions: $(3 times 1) times (1 times 3) = 3 times 3$.

  *Solution to CP 2.7*:
  No. For any linear transformation, $T(bold(0))$ must be $bold(0)$.
  Here $T(0, 0) = vec(1, 0) != bold(0)$. Thus, $T$ is not linear.

  *Solution to CP 2.8*:
  $A = mat(text("cos") 45 degree, -text("sin") 45 degree; text("sin") 45 degree, text("cos") 45 degree) = 1/sqrt(2) mat(1, -1; 1, 1)$.
]

== Solutions to Chapter 2

#solution_box[
  *Solution 2.1*:
  $2 A = mat(2, 4, 6; 0, -2, 8)$.
  $A^T = mat(1, 0; 2, -1; 3, 4)$.

  *Solution 2.2*:
  $mat(1, 2; 2, 3)^T = mat(1, 2; 2, 3)$. Symmetric.

  *Solution 2.3*:
  $mat(0, 1; -1, 0)^T = mat(0, -1; 1, 0) = -mat(0, 1; -1, 0)$.

  *Solution 2.4*:
  $mat(1(0)+2(2), 1(1)+2(3); 3(0)+4(2), 3(1)+4(3)) = mat(4, 7; 8, 15)$.

  *Solution 2.5*:
  $(A B)$ is $5 times 2$. $(A B) C$ is $5 times 5$.

  *Solution 2.6*:
  $A B = mat(0, 1; 0, 0)$, $B A = mat(0, 0; 0, 0)$.

  *Solution 2.7*:
  $A B = mat(0, 0; 0, 0)$.

  *Solution 2.8*:
  Let $D = mat(d_1, 0; 0, d_2)$. $D A = mat(d_1 a_{1,1}, d_1 a_{1,2}; d_2 a_{2,1}, d_2 a_{2,2})$.
  $A D = mat(d_1 a_{1,1}, d_2 a_{1,2}; d_1 a_{2,1}, d_2 a_{2,2})$.

  *Solution 2.9*:
  No. $T(0, 2) = vec(0, 4)$, but $2 T(0, 1) = 2 vec(0, 1) = vec(0, 2)$. $T(c bold(v)) != c T(bold(v))$ for $c=2$.

  *Solution 2.10*:
  $T(bold(e)_1) = T(1, 0) = vec(0, 1)$.
  $T(bold(e)_2) = T(0, 1) = vec(1, 0)$.
  $A = mat(0, 1; 1, 0)$.

  *Solution 2.11*:
  $text("tr")(A B) = a e + b g + c f + d h$. $text("tr")(B A) = e a + f c + g b + h d$. Equal.

  *Solution 2.12*:
  $A^2 = mat(1, 0; 0, 0) mat(1, 0; 0, 0) = mat(1, 0; 0, 0) = A$.

  *Solution 2.13*:
  $A^2 = mat(2, 1; 1, 1)$, $A^3 = mat(3, 2; 2, 1)$, $A^4 = mat(5, 3; 3, 2)$, $A^5 = mat(8, 5; 5, 3)$. 
  The top left entries are $2, 3, 5, 8$. This generates the Fibonacci sequence.

  *Solution 2.14*:
  $bold(y) = mat(0.2, 0.5; -0.3, 0.8) vec(10, 5) = vec(2 + 2.5, -3 + 4) = vec(4.5, 1)$.

  *Solution 2.15*:
  $bold(x)_1 = P bold(x)_0 = mat(0.9, 0.1; 0.2, 0.8) vec(1, 0) = vec(0.9, 0.2)$.
  $bold(x)_2 = P bold(x)_1 = mat(0.9, 0.1; 0.2, 0.8) vec(0.9, 0.2) = vec(0.81 + 0.02, 0.18 + 0.16) = vec(0.83, 0.34)$.

  *Solution 2.16*:
  $bold(c) = mat(2, 3; 1, 4) vec(7, 8) = vec(14 + 24, 7 + 32) = vec(38, 39)$.

  *Solution 2.17*:
  Expand the left side using the distributive property:
  $(A+B)(A-B) = A(A-B) + B(A-B) = A^2 - A B + B A - B^2$.
  For this to equal $A^2 - B^2$, the middle terms must cancel:
  $- A B + B A = 0 => B A = A B$.
  Thus, the identity holds if and only if $A$ and $B$ commute.

  *Solution 2.18*:
  $I_n$ has 1s on the diagonal and 0s elsewhere.
  $text("tr")(I_n) = sum_{i=1}^n (I_n)_{i,i} = sum_{i=1}^n 1 = n$.
  This represents the dimension of the space $RR^n$.

  *Solution 2.19*:
  $bold(v) = mat(10, 2; 2, 5) vec(2, 4) = vec(20 + 8, 4 + 20) = vec(28, 24)$.

  *Solution 2.20*:
  Let $C = A B$. The $(i, j)$-entry of $C^T$ is $C_{j,i}$:
  $(C^T)_{i,j} = sum_{k=1}^n a_{j,k} b_{k,i}$.
  Now consider $D = B^T A^T$. Its $(i, j)$-entry is:
  $D_{i,j} = sum_{k=1}^n (B^T)_{i,k} (A^T)_{k,j}$.
  By definition of transpose, $(B^T)_{i,k} = b_{k,i}$ and $(A^T)_{k,j} = a_{j,k}$.
  Substituting: $D_{i,j} = sum_{k=1}^n b_{k,i} a_{j,k} = sum_{k=1}^n a_{j,k} b_{k,i}$.
  The expressions are identical for all $i, j$.

  *Solution 2.21*:
  $5 mat(1, 2; 3, 4) - 2 mat(1, 0; 0, 1) = mat(5, 10; 15, 20) - mat(2, 0; 0, 2) = mat(3, 10; 15, 18)$.

  *Solution 2.22*:
  If $A D = D A$ for all $D$, choose $D$ such that all diagonal entries are distinct.
  $(A D)_{i,j} = a_{i,j} d_j$ and $(D A)_{i,j} = d_i a_{i,j}$.
  Equality implies $a_{i,j} d_j = d_i a_{i,j} => a_{i,j}(d_j - d_i) = 0$.
  For $i != j$, $d_j - d_i != 0$, so $a_{i,j} = 0$. Thus $A$ is diagonal.
]
