#import "../lib.typ": *

= Systems of Linear Equations

== Linear Equations: The Geometry of Intersecting Hyperplanes

=== Motivation and Context

Linear equations are the most basic building blocks of mathematical modeling. From the simple intersection of two lines on a graph to the complex balancing of chemical equations or the optimization of global supply chains, we are almost always looking for a set of values that satisfy multiple constraints simultaneously.

Geometrically, a single linear equation in two variables represents a line in $RR^2$. In three variables, it represents a plane in $RR^3$. In $n$ variables, it represents a *hyperplane* in $RR^n$. When we have a *system* of such equations, we are asking a geometric question: "Where do these hyperplanes intersect?"

The answer to this question defines the behavior of the system. They might meet at a single point (a unique solution), they might not meet at all (no solution), or they might overlap perfectly (infinitely many solutions). Understanding this geometry is the key to unlocking the algorithms we will use to solve them.

=== Definitions

#definition(title: "Linear Equation")[
  A *linear equation* in the variables $x_1, dots, x_n$ is an equation that can be written in the form:
  $ a_1 x_1 + a_2 x_2 + dots + a_n x_n = b $
  where $b$ and the *coefficients* $a_1, dots, a_n$ are real or complex numbers.
]

#definition(title: "System of Linear Equations")[
  A *system of linear equations* (or a linear system) is a collection of one or more linear equations involving the same variables. A *solution* is a list of numbers $(s_1, dots, s_n)$ that makes each equation a true statement when substituted for the variables.
]

#definition(title: "Solution Set and Equivalence")[
  The set of all possible solutions is called the *solution set*. Two linear systems are *equivalent* if they have the same solution set.
]

=== Concrete Examples

*Example 3.1* (Unique Solution). Consider the system:
$ x_1 - 2 x_2 = -1 $
$ -x_1 + 3 x_2 = 3 $
These two lines intersect at exactly one point: $(3, 2)$.

*Example 3.2* (No Solution). Consider:
$ x_1 - 2 x_2 = -1 $
$ x_1 - 2 x_2 = -3 $
These lines are parallel and never meet. The solution set is empty.

*Example 3.3* (Infinite Solutions). Consider:
$ x_1 - 2 x_2 = -1 $
$ -2 x_1 + 4 x_2 = 2 $
The second equation is just a multiple of the first. They describe the same line. Every point on the line is a solution.

=== Theorems and Proofs

#theorem(title: "The Three Possibilities")[
  A system of linear equations has either:
  1. No solution.
  2. Exactly one solution.
  3. Infinitely many solutions.
]

#proof[
  _Strategy_: We will prove this by contradiction and geometric construction. We want to show that if a system has more than one solution (i.e., at least two), it must automatically have infinitely many. There is no such thing as a system with exactly two or exactly three solutions.

  *Step 1: Assume two distinct solutions exist*.
  Let the system be written in matrix form as $A bold(x) = bold(b)$.
  Assume there are two different vectors, $bold(u)$ and $bold(v)$, that both solve the system. This means:
  $ A bold(u) = bold(b) $
  $ A bold(v) = bold(b) $
  with the condition that $bold(u) != bold(v)$.

  *Step 2: Construct a line between them*.
  In geometry, any point on the straight line connecting $bold(u)$ and $bold(v)$ can be written using a parameter $t$ (where $t$ is any real number):
  $ bold(w) = (1 - t)bold(u) + t bold(v) $
  If $t=0$, we are at $bold(u)$. If $t=1$, we are at $bold(v)$. For any other $t$, we are somewhere else on the line.

  *Step 3: Test the new points in the system*.
  Let's plug our generalized point $bold(w)$ into the original matrix equation to see if it is a solution:
  $ A bold(w) = A((1 - t)bold(u) + t bold(v)) $
  Using the distributive property of matrix multiplication:
  $ = A((1 - t)bold(u)) + A(t bold(v)) $
  Since scalars can be pulled out of matrix products:
  $ = (1 - t)A bold(u) + t A bold(v) $
  Now, substitute the facts from Step 1 ($A bold(u) = bold(b)$ and $A bold(v) = bold(b)$):
  $ = (1 - t)bold(b) + t bold(b) $
  $ = bold(b) - t bold(b) + t bold(b) = bold(b) $

  *Conclusion*.
  We have shown that $A bold(w) = bold(b)$ is true for *any* choice of the real number $t$. Since there are infinitely many real numbers, there are infinitely many points $bold(w)$ on the line, and every single one of them is a valid solution to the system. Therefore, if a system has more than one solution, it must have infinitely many.
]

#check_point[
  Determine if the point $(1, 1)$ is a solution to the system:
  $ 2x + 3y = 5 $
  $ 4x - y = 3 $
]

#check_point[
  Give an example of a single linear equation in $RR^3$ and describe its geometry.
]

=== Application: Chemistry — Balancing Chemical Equations

*Context*: In chemistry, the Law of Conservation of Mass states that the number of atoms of each element must be the same before and after a reaction.

*Mathematical formulation*: We represent the number of molecules of each substance as variables $x_i$ and set up a system of linear equations where each equation represents one element.

*Solution*:
Balance the combustion of propane: $x_1 C_3 H_8 + x_2 O_2 -> x_3 C O_2 + x_4 H_2 O$.
- Carbon ($C$): $3 x_1 = x_3$
- Hydrogen ($H$): $8 x_1 = 2 x_4$
- Oxygen ($O$): $2 x_2 = 2 x_3 + x_4$

*Interpretation*: This is a system of 3 equations in 4 variables. Solving this leads to the ratio $1:5:3:4$, meaning 1 propane molecule reacts with 5 oxygen molecules to produce 3 carbon dioxide and 4 water molecules.

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Axes
    line((-1, 0), (4, 0), stroke: gray)
    line((0, -1), (0, 4), stroke: gray)

    // Three cases
    // 1. Unique
    line((-0.5, 0.5), (3.5, 2.5), stroke: blue)
    line((3, -0.5), (1, 3.5), stroke: red)
    circle((2, 1.75), radius: 0.05, fill: black)
    content((1.5, -1.5), [Unique Solution])

    // 2. No solution
    translate((6, 0))
    line((-1, 0), (4, 0), stroke: gray)
    line((0, -1), (0, 4), stroke: gray)
    line((0, 0.5), (3, 2), stroke: blue)
    line((0, 1.5), (3, 3), stroke: red)
    content((1.5, -1.5), [No Solution (Parallel)])

    // 3. Infinite
    translate((6, 0))
    line((-1, 0), (4, 0), stroke: gray)
    line((0, -1), (0, 4), stroke: gray)
    line((0, 1), (3, 3), stroke: (paint: blue, thickness: 3pt, cap: "round"))
    line((0, 1), (3, 3), stroke: (paint: red, thickness: 1pt))
    content((1.5, -1.5), [Infinite Solutions])
  }),
  caption: [The three geometric possibilities for a system of two linear equations in two variables.]
)

== Gaussian Elimination: The Algorithm of Row Operations

=== Motivation and Context

While geometry gives us intuition, we need a reliable, step-by-step procedure to solve systems with hundreds or thousands of variables. Trial and error—or simply looking at a graph—is impossible in higher dimensions.

In the early 19th century, Carl Friedrich Gauss (building on ancient Chinese techniques found in *The Nine Chapters on the Mathematical Art*) formalized a method of systematically eliminating variables until the solution becomes obvious. This algorithm, known as *Gaussian Elimination*, is the bedrock of numerical computing. It transforms a complex, "tangled" system into an equivalent "triangular" system where the variables can be solved one by one through back-substitution.

Today, every time a weather model is run or a structural analysis is performed on a new building, Gaussian elimination (or its optimized descendants) is at work under the hood.

=== Definitions

#definition(title: "Matrix Representation")[
  A linear system can be represented by its *augmented matrix*. For the system:
  $ a_{1,1} x_1 + a_{1,2} x_2 = b_1 $
  $ a_{2,1} x_1 + a_{2,2} x_2 = b_2 $
  The augmented matrix is:
  $ mat(a_{1,1}, a_{1,2}, |, b_1; a_{2,1}, a_{2,2}, |, b_2) $
]

#definition(title: "Elementary Row Operations")[
  There are three operations that change a matrix but preserve the solution set:
  1. *Replacement*: Add to one row a multiple of another row.
  2. *Interchange*: Swap two rows.
  3. *Scaling*: Multiply all entries in a row by a non-zero constant.
]

#definition(title: "Row Equivalence")[
  Two matrices are *row equivalent* if one can be transformed into the other by a sequence of elementary row operations.
]

=== Concrete Examples

*Example 3.4* (Step-by-Step Walkthrough: Gaussian Elimination).
*Problem*: Solve the following system:
$ x_1 - 2 x_2 + x_3 = 0 $
$ 2 x_1 - 3 x_2 = 3 $
$ -x_1 + 3 x_2 - 2 x_3 = -2 $

*Step 1: Write the Augmented Matrix*.
$ mat(1, -2, 1, |, 0; 2, -3, 0, |, 3; -1, 3, -2, |, -2) $

*Step 2: Eliminate $x_1$ from Rows 2 and 3*.
Use the top-left 1 as a pivot.
- $R_2 -> R_2 - 2R_1$: $mat(1, -2, 1, |, 0; 0, 1, -2, |, 3; -1, 3, -2, |, -2)$
- $R_3 -> R_3 + R_1$: $mat(1, -2, 1, |, 0; 0, 1, -2, |, 3; 0, 1, -1, |, -2)$

*Step 3: Eliminate $x_2$ from Row 3*.
Use the 1 in the second row as a pivot.
- $R_3 -> R_3 - R_2$: $mat(1, -2, 1, |, 0; 0, 1, -2, |, 3; 0, 0, 1, |, -5)$
The matrix is now in Row Echelon Form (REF).

*Step 4: Back-Substitution*.
From Row 3: $x_3 = -5$.
From Row 2: $x_2 - 2(-5) = 3 => x_2 + 10 = 3 => x_2 = -7$.
From Row 1: $x_1 - 2(-7) + (-5) = 0 => x_1 + 14 - 5 = 0 => x_1 = -9$.

*Conclusion*: The unique solution is $(-9, -7, -5)$.

=== Theorems and Proofs

#theorem(title: "Row Operations Preserve Solutions")[
  If the augmented matrices of two linear systems are row equivalent, then the two systems have the same solution set.
]

#proof[
  _Strategy_: To prove that two systems are equivalent, we must show that any solution to the first system is also a solution to the second, and vice-versa. Since there are three types of row operations (interchange, scaling, and replacement), we must verify this for each type. 
  
  Let $(s_1, dots, s_n)$ be a specific list of numbers (a vector $bold(s)$) that is a solution to the original system. This means that for every equation $i$ in the system, plugging in $bold(s)$ results in a true statement: $L_i(bold(s)) = b_i$.

  *Case 1: Interchange*. 
  Swapping two rows just changes the order in which the equations are written down. If $bold(s)$ made both equations true before the swap, it still makes both equations true after the swap. This operation is trivially reversible (swap them back).

  *Case 2: Scaling*.
  Suppose we multiply the $i$-th equation by a non-zero scalar $k$, resulting in the new equation $k L_i(bold(x)) = k b_i$.
  Since $L_i(bold(s)) = b_i$ is a true statement, multiplying both sides of that true numerical equation by $k$ results in another true statement: $k L_i(bold(s)) = k b_i$. So $bold(s)$ solves the new system.
  To reverse this, we simply scale the row by $1/k$, proving that any solution to the new system also solves the old one.

  *Case 3: Replacement*.
  This is the crucial step. Suppose we replace row $i$ with (Row $i$ + $k$ times Row $j$). The new equation is:
  $ (L_i + k L_j)(bold(x)) = b_i + k b_j $
  Let's test our solution $bold(s)$ in this new equation. We know that $L_i(bold(s)) = b_i$ and $L_j(bold(s)) = b_j$.
  Substitute $bold(s)$ into the left side of the new equation:
  $ L_i(bold(s)) + k L_j(bold(s)) $
  Substitute the known values:
  $ = b_i + k(b_j) $
  This perfectly matches the right side of the new equation. Thus, $bold(s)$ is a solution to the new system.
  To reverse this operation, we apply the replacement (Row $i$ - $k$ times Row $j$), proving the solution sets are exactly identical.
]

#check_point[
  Write the augmented matrix for the system:
  $ x + y + z = 6 $
  $ 2y + 5z = -4 $
  $ 2x + 5y - z = 27 $
]

#check_point[
  Perform one row operation to create a zero in the $(2, 1)$ position:
  $ mat(1, 3; 2, 5) $
]

=== Application: Finance — Arbitrage Detection

*Context*: In quantitative finance, arbitrage is the possibility of making a risk-free profit by exploiting price differences in different markets.

*Mathematical formulation*: We can model prices of different assets and their payoffs as a system of linear equations. If the system is inconsistent, it may indicate an arbitrage opportunity.

*Solution*:
Suppose three assets have prices $p_1, p_2, p_3$. In state A, they pay $(1, 2, 3)$; in state B, they pay $(1, 1, 1)$. If we want to construct a portfolio that pays $10$ in state A and $5$ in state B:
$ 1 x_1 + 2 x_2 + 3 x_3 = 10 $
$ 1 x_1 + 1 x_2 + 1 x_3 = 5 $

*Interpretation*: Gaussian elimination helps find the "replicating portfolio" $x$. If no such $x$ exists for a certain price level, the market may be inefficient.

=== Application: Economics — The Interconnected Economy

*Context*: In a modern economy, industries are highly interconnected. The agriculture sector needs electricity, the electricity sector needs coal, and the coal sector needs agriculture (to feed miners). How much should each sector produce to satisfy both internal demands and outside consumer demand?

*Mathematical formulation*: Let $bold(x)$ be the total production vector. Let $C$ be the "consumption matrix" where $c_{i,j}$ is the amount of output from sector $i$ needed to produce one unit of sector $j$. Let $bold(d)$ be the outside demand. The balance equation is:
$ bold(x) = C bold(x) + bold(d) $
Rearranging, we get a linear system: $(I - C)bold(x) = bold(d)$.

*Solution*:
Suppose we have a 2-sector economy (Manufacturing and Services).
$ C = mat(0.1, 0.5; 0.3, 0.2) $, $bold(d) = vec(100, 50)$
We must solve $(I - C)bold(x) = bold(d)$:
$ mat(0.9, -0.5; -0.3, 0.8) vec(x_1, x_2) = vec(100, 50) $
Using Gaussian elimination, we find $x_1  approx  184, x_2  approx  132$.

*Interpretation*: To satisfy an outside demand of 100 manufactured goods and 50 services, the economy must internally produce 184 and 132 units, respectively, due to the loop of dependencies. This Nobel-prize winning formulation is called the Leontief Input-Output Model.

== Row Echelon Form and Reduced Row Echelon Form

=== Motivation and Context

Gaussian elimination doesn't just stop at any triangular form. To achieve maximum clarity and a truly unique representation of a system, we aim for a specific "staircase" structure.

The *Row Echelon Form (REF)* tells us about the *existence* and *uniqueness* of solutions. The *Reduced Row Echelon Form (RREF)* goes even further—it provides the solution set directly. Every matrix, no matter how messy, is row equivalent to exactly one RREF matrix. This uniqueness makes RREF the "DNA" of a matrix, revealing its rank and the dependencies between its columns.

=== Definitions

#definition(title: "Row Echelon Form (REF)")[
  A matrix is in *Row Echelon Form* if:
  1. All non-zero rows are above any rows of all zeros.
  2. Each leading entry (pivot) of a row is in a column to the right of the leading entry of the row above it.
  3. All entries in a column below a leading entry are zero.
]

#definition(title: "Reduced Row Echelon Form (RREF)")[
  A matrix is in *Reduced Row Echelon Form* if it is in REF AND:
  1. The leading entry in each non-zero row is 1.
  2. Each leading 1 is the only non-zero entry in its column.
]

#definition(title: "Pivot Positions")[
  A *pivot position* in a matrix $A$ is a location that corresponds to a leading 1 in the RREF of $A$. A *pivot column* is a column that contains a pivot position.
]

=== Concrete Examples

*Example 3.5* (Step-by-Step Walkthrough: Finding RREF).
*Problem*: Convert the following matrix to RREF:
$ A = mat(1, 2, -1, |, 4; 2, 4, 3, |, 18; -1, -2, 2, |, -6) $

*Step 1: Forward Phase (Get to REF)*.
Use $a_{1,1}=1$ to clear the first column.
- $R_2 -> R_2 - 2R_1$: $mat(1, 2, -1, |, 4; 0, 0, 5, |, 10; -1, -2, 2, |, -6)$
- $R_3 -> R_3 + R_1$: $mat(1, 2, -1, |, 4; 0, 0, 5, |, 10; 0, 0, 1, |, -2)$

Use the next available pivot. The $(2,2)$ entry is 0, so we move right to $(2,3)$, which is 5. Let's swap $R_2$ and $R_3$ to make the math easier (pivot becomes 1).
- $R_2 <-> R_3$: $mat(1, 2, -1, |, 4; 0, 0, 1, |, -2; 0, 0, 5, |, 10)$
- $R_3 -> R_3 - 5R_2$: $mat(1, 2, -1, |, 4; 0, 0, 1, |, -2; 0, 0, 0, |, 20)$
The matrix is now in REF. Notice the bottom row corresponds to $0 = 20$. This system is *inconsistent* (no solution).

*Step 2: Backward Phase (Get to RREF)*.
We must continue to satisfy the definition of RREF, even for an inconsistent system. The pivots are in columns 1, 3, and 4.
Scale $R_3$ so its pivot is 1.
- $R_3 -> 1/20 R_3$: $mat(1, 2, -1, |, 4; 0, 0, 1, |, -2; 0, 0, 0, |, 1)$
Clear above the pivot in column 4.
- $R_2 -> R_2 + 2R_3$: $mat(1, 2, -1, |, 4; 0, 0, 1, |, 0; 0, 0, 0, |, 1)$
- $R_1 -> R_1 - 4R_3$: $mat(1, 2, -1, |, 0; 0, 0, 1, |, 0; 0, 0, 0, |, 1)$
Clear above the pivot in column 3.
- $R_1 -> R_1 + R_2$: $mat(1, 2, 0, |, 0; 0, 0, 1, |, 0; 0, 0, 0, |, 1)$
This is the unique RREF of the matrix.

*Example 3.6* (Solving with RREF: Infinite Solutions).
Suppose a consistent system's augmented matrix is reduced to:
$ mat(1, 0, -5, |, 1; 0, 1, 4, |, -1; 0, 0, 0, |, 0) $
Variables $x_1, x_2$ correspond to pivot columns (*basic variables*).
Variable $x_3$ has no pivot (*free variable*).
The solution is:
$ x_1 = 1 + 5 x_3 $
$ x_2 = -1 - 4 x_3 $
$ x_3 text(" is free") $

=== Theorems and Proofs

#theorem(title: "Uniqueness of RREF")[
  Each matrix is row equivalent to one and only one reduced row echelon matrix.
]

#proof[
  _Strategy_: This is a deep result. Suppose $A$ is equivalent to both $R_1$ and $R_2$ in RREF. We show that $R_1 = R_2$ by considering the column spaces and the linear dependencies between columns, which are preserved by row operations. (Detailed proof omitted here).
]

#check_point[
  Is the following matrix in RREF? If not, why?
  $ mat(1, 0, 3; 0, 1, 2; 0, 0, 1) $
]

#check_point[
  Identify the pivot columns in:
  $ mat(1, 2, 4, 5; 0, 1, 3, 6; 0, 0, 0, 0) $
]

=== Application: Computer Science — PageRank (Simplified)

*Context*: Google's PageRank algorithm determines the importance of web pages by solving a massive system of linear equations.

*Mathematical formulation*: The importance $x_i$ of page $i$ is the sum of the importance of pages that link to it, divided by their out-degree. This leads to a system $(I - M)bold(x) = 0$.

*Solution*:
For a 3-page web:
$ x_1 = 0.5 x_2 + 0.5 x_3 $
$ x_2 = 0.5 x_1 + 0.5 x_3 $
$ x_3 = 0.5 x_1 + 0.5 x_2 $

*Interpretation*: RREF reveals the "steady state" importance of each page. If all pages are equally linked, the RREF will show $x_1 = x_2 = x_3$.

=== Application: De-Fi — Automated Market Makers (AMM)

*Context*: In decentralized finance (De-Fi), platforms like Uniswap use a "constant product" formula $x y = k$ to allow users to trade assets without a centralized order book. While the formula is non-linear, small trades can be modeled using linear approximations.

*Mathematical formulation*: Suppose a pool has 1000 ETH ($x$) and 2,000,000 USDC ($y$). The current price is $y/x = 2000$. For small trades, the change in USDC ($delta y$) and ETH ($delta x$) follows the linear relation:
$ delta y + (y/x) delta x = 0 $ (where $delta x$ is ETH added to the pool and $delta y$ is USDC removed).

*Solution*:
If a user adds 5 ETH ($delta x = 5$), how much USDC should they receive ($delta y$)?
$ delta y + 2000(5) = 0 => delta y = -10,000 $
The user receives 10,000 USDC.

*Interpretation*: Solving systems of linearized trade equations allows De-Fi protocols to calculate "slippage" and "impermanent loss" instantly.

== Exercises

*Exercise 3.1* (Geometry). Sketch the lines $x + y = 3$ and $x - y = 1$. Find their intersection.

*Exercise 3.2* (Row Operations). Apply row operations to $mat(1, 1, |, 5; 3, 3, |, 15)$ to reach RREF. How many solutions exist?

*Exercise 3.3* (Pivot Selection). Find the pivots of $mat(1, 2, 3; 2, 4, 6)$.

*Exercise 3.4* (Solving). Solve the system using Gaussian elimination:
$ x_1 + 2 x_2 + x_3 = 8 $
$ x_2 + 3 x_3 = 7 $
$ x_1 + x_3 = 1 $

*Exercise 3.5* (Consistency). For what value of $h$ is the following system consistent?
$ x_1 + h x_2 = 4 $
$ 3 x_1 + 6 x_2 = 8 $

*Exercise 3.6* (Free Variables). A system has 5 variables and 3 equations. What is the minimum number of free variables it must have?

*Exercise 3.7* (Network Flow). Water flows through a pipe network. At every junction, flow in = flow out. Set up the equations for a simple triangle network where nodes A, B, and C are connected. A receives 10 units from outside, B outputs 5, and C outputs 5. Let $x_1$ be flow A to B, $x_2$ be B to C, and $x_3$ be C to A.

*Exercise 3.8* (Economics - Leontief). Using the Leontief Input-Output model, suppose the consumption matrix is $C = mat(0.5, 0.4; 0.2, 0.5)$ and the outside demand is $bold(d) = vec(50, 30)$. Find the production vector $bold(x)$ required to meet the demand.

*Exercise 3.9* (Cryptography - Secret Sharing). A secret number $s$ is encoded as the y-intercept of a line $y = m x + s$. Two keys are distributed as points on this line: $(1, 5)$ and $(3, 11)$. Set up and solve the linear system to find the secret $s$.

*Exercise 3.10* (Computer Science - Resource Allocation). A data center uses two types of servers to process two types of tasks. Server type A processes 100 web requests and 50 database queries per second. Server type B processes 50 web requests and 150 database queries per second. To exactly process 1000 web requests and 1500 database queries per second, set up the linear system to find the required number of each server type.

*Exercise 3.11* (Warm-up - Zero System). Solve the system $x + y = 0, x - y = 0$.

*Exercise 3.12* (n-Dimensions - General Consistency). Let $A$ be an $m times n$ matrix. Prove that the system $A bold(x) = bold(b)$ is consistent if and only if $bold(b)$ is a linear combination of the columns of $A$. 

*Exercise 3.13* (Economics - Market Equilibrium). In a market with $n$ commodities, let $p_i$ be the price of commodity $i$. The excess demand for commodity $i$ is a linear function $e_i(bold(p)) = sum_{j=1}^n a_{i,j} p_j$. Equilibrium occurs when $e_i(bold(p)) = 0$ for all $i$. For $n=2$ and $A = mat(-2, 1; 1, -1)$, find the equilibrium price ratio $p_1/p_2$.

*Exercise 3.14* (De-Fi - Multi-Asset Pool). A liquidity pool has three assets: USDC, DAI, and USDT. The exchange rates are assumed to be 1:1:1. If a user wants to swap a total of 3000 units such that the pool remains balanced (meaning they contribute equal parts of USDC and DAI and receive USDT), set up the system to find how much of each they should trade.

*Exercise 3.15* (Harder - Rank of Sum). Prove that $text("rank")(A + B) <= text("rank")(A) + text("rank")(B)$. (Hint: Consider the column spaces).

== Solutions to Check Points

#solution_box[
  *Solution to CP 3.1*:
  $2(1) + 3(1) = 5$ (True).
  $4(1) - (1) = 3$ (True).
  Since the point satisfies both equations, it is a solution.

  *Solution to CP 3.2*:
  An example is $x + y + z = 1$. Geometrically, this represents a plane in $RR^3$ that intersects the axes at $(1, 0, 0)$, $(0, 1, 0)$, and $(0, 0, 1)$.

  *Solution to CP 3.3*:
  The augmented matrix is $mat(1, 1, 1, |, 6; 0, 2, 5, |, -4; 2, 5, -1, |, 27)$.

  *Solution to CP 3.4*:
  The operation is $R_2 -> R_2 - 2R_1$:
  $ mat(1, 3; 2, 5) -> mat(1, 3; 0, -1) $.

  *Solution to CP 3.5*:
  No. For a matrix to be in RREF, each leading 1 must be the only non-zero entry in its column. Here, the third column has 3 and 2 above the pivot.

  *Solution to CP 3.6*:
  The pivot positions are at $(1, 1)$ and $(2, 2)$. Thus, the pivot columns are columns 1 and 2.
]

== Solutions to Chapter 3

#solution_box[
  *Solution 3.1*: Intersection at $(2, 1)$.
  
  *Solution 3.2*: RREF is $mat(1, 1, |, 5; 0, 0, |, 0)$. Infinite solutions ($x_1 = 5 - x_2$).
  
  *Solution 3.3*: Pivot is at $(1, 1)$. The second row is a multiple of the first, so the $(2, 2)$ entry becomes 0.
  
  *Solution 3.4*: $x_3 = 2, x_2 = 1, x_1 = -1$.
  
  *Solution 3.5*: $3(4 - h x_2) + 6 x_2 = 8 => 12 - 3 h x_2 + 6 x_2 = 8 => (6 - 3 h)x_2 = -4$. Consistent if $6 - 3 h != 0$, so $h != 2$.
  
  *Solution 3.6*: Max rank is 3. Variables - pivots = $5 - 3 = 2$ free variables minimum.
  
  *Solution 3.7*: 
  Node A: $10 + x_3 = x_1$
  Node B: $x_1 = 5 + x_2$
  Node C: $x_2 = 5 + x_3$
  System: $x_1 - x_3 = 10, x_1 - x_2 = 5, x_2 - x_3 = 5$. Notice the third equation is just the first minus the second. There are infinite solutions (a loop flow can be added indefinitely).
  
  *Solution 3.8*:
  We must solve $(I - C)bold(x) = bold(d)$.
  $I - C = mat(0.5, -0.4; -0.2, 0.5)$.
  Solving $mat(0.5, -0.4; -0.2, 0.5) vec(x_1, x_2) = vec(50, 30)$:
  $0.5 x_1 - 0.4 x_2 = 50 => 5 x_1 - 4 x_2 = 500$
  $-0.2 x_1 + 0.5 x_2 = 30 => -2 x_1 + 5 x_2 = 300$
  Multiply first by 2, second by 5:
  $10 x_1 - 8 x_2 = 1000$
  $-10 x_1 + 25 x_2 = 1500$
  Adding gives $17 x_2 = 2500 => x_2 approx 147.06$.
  Then $5 x_1 - 4(147.06) = 500 => 5 x_1 = 1088.24 => x_1 approx 217.65$.
  Production vector $bold(x) = vec(217.65, 147.06)$.

  *Solution 3.9*:
  The equations are $m(1) + s = 5$ and $m(3) + s = 11$. 
  Subtracting the first from the second gives $2m = 6 => m = 3$.
  Substituting back gives $3 + s = 5 => s = 2$. The secret is 2.

  *Solution 3.10*:
  Let $x_1$ be the number of Server type A, and $x_2$ be Server type B.
  Web requests: $100 x_1 + 50 x_2 = 1000 => 2 x_1 + x_2 = 20$.
  Database queries: $50 x_1 + 150 x_2 = 1500 => x_1 + 3 x_2 = 30$.
  From first, $x_2 = 20 - 2 x_1$. Sub into second: $x_1 + 3(20 - 2 x_1) = 30 => -5 x_1 = -30 => x_1 = 6, x_2 = 8$.

  *Solution 3.11*:
  Adding the equations: $2x = 0 => x = 0$. Subtracting: $2y = 0 => y = 0$. Unique solution $(0, 0)$.

  *Solution 3.12*:
  By the column-view of matrix multiplication, $A bold(x) = x_1 bold(a)_1 + x_2 bold(a)_2 + dots + x_n bold(a)_n$. 
  The equation $A bold(x) = bold(b)$ says that $bold(b)$ is equal to a linear combination of the columns of $A$ with weights $x_i$. 
  If such $x_i$ exist (the system is consistent), then $bold(b)$ is in the span of the columns. Conversely, if $bold(b)$ is in the span, the weights $x_i$ provide a solution.

  *Solution 3.13*:
  Solve $mat(-2, 1; 1, -1) vec(p_1, p_2) = vec(0, 0)$.
  $-2 p_1 + p_2 = 0 => p_2 = 2 p_1$.
  $p_1 - p_2 = 0 => p_1 - 2 p_1 = 0 => p_1 = 0$. 
  Wait, for $A = mat(-2, 1; 1, -1)$, the only solution is $bold(0)$. For a non-trivial equilibrium, the matrix must be singular. If $A = mat(-1, 1; 1, -1)$, then $p_1 = p_2$, ratio is 1. With the given $A$, the only equilibrium is zero prices.

  *Solution 3.14*:
  Let $x_1$ be USDC, $x_2$ be DAI, $x_3$ be USDT.
  Constraint 1 (Total): $x_1 + x_2 + x_3 = 3000$.
  Constraint 2 (Balance): $x_1 = x_2$.
  Since USDT is received (negative contribution to balance), and they are in 1:1:1 ratio, the equation for pool value is $x_1 + x_2 - x_3 = 0$.
  Sub $x_1=x_2$ into value: $2x_1 - x_3 = 0 => x_3 = 2x_1$.
  Sub into total: $x_1 + x_1 + 2x_1 = 3000 => 4x_1 = 3000 => x_1=750, x_2=750, x_3=1500$.

  *Solution 3.15*:
  The column space of $A + B$, $text("Col")(A + B)$, is a subspace of the sum of the column spaces $text("Col")(A) + text("Col")(B)$.
  The dimension of the sum of two subspaces satisfies $text("dim")(W_1 + W_2) <= text("dim")(W_1) + text("dim")(W_2)$.
  Therefore, $text("rank")(A + B) <= text("rank")(A) + text("rank")(B)$.
]
