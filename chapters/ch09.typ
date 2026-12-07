#import "../lib.typ": *

= Markov Chains

== Stochastic Matrices and Probability Vectors

=== Motivation and Context

In many real-world systems, the future depends only on the present, not the past. This "memoryless" property is the hallmark of a *Markov Chain*. Whether we are modeling the movement of a stock price, the spread of a virus, or the path of a user clicking through web pages, we can often describe the system using a set of states and the probabilities of transitioning between them.

The *transition matrix* of a Markov chain is a powerful tool. It allows us to compute the probability of being in any given state after any number of time steps using nothing more than matrix multiplication. This section formalizes the structure of these matrices and the vectors that represent the state of the system.

=== Definitions

#definition(title: "Probability Vector")[
  A vector $bold(x)$ in $RR^n$ is a *probability vector* if all its entries are non-negative and their sum is exactly 1:
  $ sum_{i=1}^n x_i = 1, quad x_i >= 0 $
]

#definition(title: "Stochastic Matrix")[
  A square matrix $P$ is a *stochastic matrix* (or Markov matrix) if its columns are all probability vectors. 
  
  _Note_: In some textbooks, the rows sum to 1. In this book, we follow the column-stochastic convention common in linear algebra applications where $bold(x)_{k+1} = P bold(x)_k$.
]

#definition(title: "Markov Chain")[
  A *Markov Chain* is a sequence of probability vectors $bold(x)_0, bold(x)_1, bold(x)_2, dots$, together with a stochastic matrix $P$, such that:
  $ bold(x)_{k+1} = P bold(x)_k quad text("for") k = 0, 1, 2, dots $
  The vector $bold(x)_k$ is called the *state vector* at time $k$.
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.1))
    
    // Nodes
    circle((0, 0), radius: 0.5, name: "S")
    content("S", [S])
    circle((3, 0), radius: 0.5, name: "R")
    content("R", [R])
    
    // Transitions
    // S to S
    arc((0.35, 0.35), start: 45deg, stop: 315deg, radius: 0.4, name: "ss", mark: (end: ">"))
    content((-0.8, 0.8), [0.9])
    
    // R to R
    arc((3.35, 0.35), start: -45deg, stop: 225deg, radius: 0.4, name: "rr", mark: (end: ">"))
    content((3.8, 0.8), [0.5])
    
    // S to R
    line("S.north-east", "R.north-west", stroke: black, mark: (end: ">"))
    content((1.5, 0.8), [0.1])
    
    // R to S
    line("R.south-west", "S.south-east", stroke: black, mark: (end: ">"))
    content((1.5, -0.8), [0.5])
  }),
  caption: [State Transition Diagram for the Weather Markov Chain. The arrows represent the probability of moving from one state to another.]
)

== Steady-State Vectors and Equilibrium

=== Motivation and Context

As a Markov chain evolves ($bold(x)_k = P^k bold(x)_0$), we often observe that the state vectors approach a specific vector that never changes. This is the *steady-state vector* (or stationary distribution). It represents the long-term equilibrium of the system. 

Finding this equilibrium is the key to answering questions like: "What is the long-term market share of this product?" or "Which web page is the most important?"

=== Definitions

#definition(title: "Steady-State Vector")[
  A probability vector $bold(q)$ is a *steady-state vector* for a stochastic matrix $P$ if:
  $ P bold(q) = bold(q) $
  In other words, $bold(q)$ is an eigenvector of $P$ corresponding to the eigenvalue $lambda = 1$.
]

=== Concrete Examples

*Example 9.2* (Social Mobility). Sociologists model the economic status of families across generations using three states: Lower (L), Middle (M), and Upper (U).
Suppose the transition matrix $P$ is:
$ P = mat(0.6, 0.2, 0.1; 0.3, 0.6, 0.3; 0.1, 0.2, 0.6) $
- A child of a Lower-class family has a 60% chance of staying Lower, 30% of moving to Middle, and 10% to Upper.
- A child of an Upper-class family has a 60% chance of staying Upper, but a 10% chance of falling to Lower.

#check_point[
  Using the Social Mobility matrix from Example 9.2, if a family starts in the Middle class ($bold(x)_0 = vec(0, 1, 0)$), what is the probability that the grandchild (time $k=2$) will be in the Upper class?
]

*Example 9.3* (Step-by-Step Walkthrough: Finding Steady State).
*Problem*: Find the steady state for $P = mat(0.6, 0.3; 0.4, 0.7)$.

*Step 1: Set up the equation $(P - I)bold(q) = bold(0)$*.
$ mat(0.6-1, 0.3; 0.4, 0.7-1) vec(q_1, q_2) = mat(-0.4, 0.3; 0.4, -0.3) vec(q_1, q_2) = vec(0, 0) $

*Step 2: Solve the system*.
The two rows are redundant. From the first row:
$-0.4 q_1 + 0.3 q_2 = 0 => 4 q_1 = 3 q_2 => q_1 = 0.75 q_2$.

*Step 3: Use the probability constraint $q_1 + q_2 = 1$*.
$ 0.75 q_2 + q_2 = 1 => 1.75 q_2 = 1 => q_2 = 1/1.75 = 4/7 $.
$ q_1 = 1 - 4/7 = 3/7 $.

*Conclusion*: The steady-state vector is $bold(q) = vec(3/7, 4/7) approx vec(0.429, 0.571)$.

#check_point[
  Find the steady-state vector for $P = mat(0.8, 0.3; 0.2, 0.7)$. (Check your answer against the sum-to-one constraint).
]

== Convergence and the Perron-Frobenius Theorem

=== Motivation and Context

Does every Markov chain reach a steady state? Not necessarily. Some might cycle forever (e.g., $P = mat(0, 1; 1, 0)$). However, if the matrix is "regular"—meaning there is some power $P^k$ where every entry is strictly positive—then the system is guaranteed to converge to a *unique* steady state from *any* starting point. This beautiful result is a special case of the *Perron-Frobenius Theorem*.

=== Theorems and Proofs

#theorem(title: "Convergence of Regular Markov Chains")[
  If $P$ is a regular stochastic matrix, then:
  1. $P$ has a unique steady-state vector $bold(q)$.
  2. For any initial probability vector $bold(x)_0$, the sequence $bold(x)_k = P^k bold(x)_0$ converges to $bold(q)$ as $k -> infinity$.
  3. $P^k$ approaches a matrix where every column is $bold(q)$.
]

=== Application: Computer Science — The PageRank Eigenvector

*Context*: We've discussed PageRank as a linear system. More formally, the internet is a Markov chain where "surfers" move between pages.

*Interpretation*: The PageRank of page $i$ is exactly the $i$-th component of the steady-state vector $bold(q)$. It represents the probability that a long-term surfer is on that page at any given time.

=== Application: De-Fi — Modeling Liquidation Risk

*Context*: In De-Fi lending protocols like Aave or Compound, users deposit collateral to borrow other assets. If the value of the collateral drops too much relative to the loan, the position is "liquidated."

*Mathematical formulation*: We can model the health of a loan as a Markov chain. Let's define three states:
1. *Healthy*: Collateral is well above the limit.
2. *Warning*: Collateral is near the limit.
3. *Liquidated*: The position has been closed (Absorbing State).

Suppose the transition matrix $P$ is reordered into canonical form:
$ P = mat(0.7, 0.4, |, 0; 0.2, 0.3, |, 0; 0.1, 0.3, |, 1) $
Here, $Q = mat(0.7, 0.4; 0.2, 0.3)$ and $R = mat(0.1, 0.3)$.

*Solution*:
To find the probability of eventually being liquidated, we use the matrix $B = R (I-Q)^{-1}$.
$ I - Q = mat(0.3, -0.4; -0.2, 0.7) $. $text("det") = 0.21 - 0.08 = 0.13$.
$ (I-Q)^{-1} approx 1/0.13 mat(0.7, 0.4; 0.2, 0.3) approx mat(5.38, 3.08; 1.54, 2.31) $.
$ B = mat(0.1, 0.3) mat(5.38, 3.08; 1.54, 2.31) approx mat(0.538 + 0.462, 0.308 + 0.693) = mat(1, 1) $.

*Interpretation*: Because there is only one absorbing state, the probability of eventually being liquidated is 100% if the borrower never adds more collateral. The fundamental matrix $N$ would tell the protocol how many days on average a loan stays "Warning" before failing.

== Absorbing Markov Chains: The Traps of Probability

=== Motivation and Context

In many systems, there are certain states from which it is impossible to leave. These are called *absorbing states*. A gambler who runs out of money is in an absorbing state. A customer who cancels their subscription (churns) is in an absorbing state. 

Unlike regular Markov chains which reach a balanced equilibrium, absorbing chains eventually "trap" every walker in one of these terminal states. The mathematical goal here is to answer: "What is the probability of ending up in a specific trap?" and "How long, on average, does it take to get there?"

=== Definitions

#definition(title: "Absorbing State and Chain")[
  1. A state $i$ is *absorbing* if $p_{i,i} = 1$.
  2. A Markov chain is *absorbing* if it has at least one absorbing state and it is possible to reach an absorbing state from every non-absorbing state.
]

#definition(title: "Canonical Form")[
  For an absorbing chain, we reorder states so that absorbing states come last. The transition matrix $P$ takes the form:
  $ P = mat(Q, 0; R, I) $
  where $Q$ describes transitions between transient states and $R$ describes transitions from transient to absorbing states.
]

=== Theorems and Proofs

#theorem(title: "The Fundamental Matrix")[
  For an absorbing Markov chain, the matrix $N = (I - Q)^{-1}$ is called the *fundamental matrix*.
  1. The entry $n_{i,j}$ is the expected number of times the chain is in transient state $i$ if it starts in transient state $j$.
  2. The sum of the $j$-th column of $N$ is the *expected time to absorption* starting from state $j$.
  3. The matrix $B = R N$ gives the *probabilities of absorption*.
]

=== Step-by-Step Walkthrough

*Example 9.5* (Step-by-Step Walkthrough: The Race to the Finish).
*Problem*: In a simple board game, a player starts at Square 1. Each turn, they flip a coin. On Heads (50%), they move forward one square. On Tails (50%), they stay put. If they reach Square 3, they win (Absorbing State). How many turns on average does it take to win?

*Step 1: Set up the states and transition matrix*.
Transient states: Square 1 ($T_1$), Square 2 ($T_2$). Absorbing state: Square 3 ($A_3$).
$ P = mat(0.5, 0, |, 0; 0.5, 0.5, |, 0; 0, 0.5, |, 1) $
Reordering to canonical form $mat(Q, 0; R, I)$:
$ Q = mat(0.5, 0; 0.5, 0.5), quad R = mat(0, 0.5) $

*Step 2: Compute the Fundamental Matrix $N = (I-Q)^{-1}$*.
$ I - Q = mat(0.5, 0; -0.5, 0.5) $.
$ N = (I - Q)^{-1} = 1/0.25 mat(0.5, 0; 0.5, 0.5) = mat(2, 0; 2, 2) $.

*Step 3: Analyze the results*.
- The entry $n_{1,1} = 2$ means the player spends 2 turns at Square 1 on average.
- The entry $n_{2,1} = 2$ means the player spends 2 turns at Square 2 on average, starting from Square 1.
- The sum of the first column: $2 + 2 = 4$.

*Conclusion*: Starting from Square 1, it takes an average of 4 turns to reach the finish line. 

#check_point[
  What happens to the expected time to win in Example 9.5 if the player uses a 6-sided die instead of a coin? (Assume they move 1 square on any roll > 1, and stay on a 1).
]

== Matrix Powers via Diagonalization

=== Motivation and Context

How do we compute $P^{100}$ efficiently? If $P = V D V^{-1}$, then $P^k = V D^k V^{-1}$. This allows us to find exact formulas for the probability of being in a state at any time $k$.

=== Concrete Examples

*Example 9.4* (Closed-form Solution). For $P = mat(0.9, 0.5; 0.1, 0.5)$, the eigenvalues are $lambda = 1, 0.4$. 
The eigenvectors are $bold(v)_1 = vec(5, 1)$ and $bold(v)_2 = vec(1, -1)$.
As $k -> infinity$, the $(0.4)^k$ term decays, and we reach the steady state $vec(5/6, 1/6)$ for any starting point.

== Exercises

*Exercise 9.1* (Verification). Show that $P = mat(1/2, 1/4; 1/2, 3/4)$ is a stochastic matrix.

*Exercise 9.2* (Steady State). Find the steady-state vector for $P = mat(0.8, 0.3; 0.2, 0.7)$.

*Exercise 9.3* (Convergence). Let $P = mat(0, 1; 1, 0)$. Is this matrix regular? Does it have a steady state?

*Exercise 9.4* (Finance - Brand Loyalty). Customers switch between Brand A and Brand B. Each year, 20% of A's customers switch to B, and 10% of B's switch to A. What is the long-term market share of Brand A?

*Exercise 9.5* (Absorbing Chains). A simple board game has states 1, 2, 3. State 3 is the winner (absorbing). From 1, you have 50% to stay and 50% to move to 2. From 2, you have 50% to move to 1 and 50% to move to 3. Find the expected number of turns to win starting from state 1.

*Exercise 9.6* (Challenge). Prove that $lambda = 1$ is always an eigenvalue of any stochastic matrix $P$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 9.1*:
  $bold(x)_1 = P bold(x)_0 = mat(0.9, 0.5; 0.1, 0.5) vec(1, 0) = vec(0.9, 0.1)$.
  $bold(x)_2 = P bold(x)_1 = mat(0.9, 0.5; 0.1, 0.5) vec(0.9, 0.1) = vec(0.81 + 0.05, 0.09 + 0.05) = vec(0.86, 0.14)$.
  Thus, there is an 86% chance it will be Sunny two days from now.

  *Solution to CP 9.2*:
  Solve $(P - I)bold(q) = bold(0)$:
  $ mat(-0.2, 0.3; 0.2, -0.3) vec(q_1, q_2) = vec(0, 0) => -0.2 q_1 + 0.3 q_2 = 0 => 2 q_1 = 3 q_2 $.
  Substituting $q_1 = 1.5 q_2$ into $q_1 + q_2 = 1$:
  $ 1.5 q_2 + q_2 = 1 => 2.5 q_2 = 1 => q_2 = 0.4 $.
  $q_1 = 0.6$. The steady-state vector is $vec(0.6, 0.4)$.

  *Solution to CP 9.3*:
  $I - Q = mat(0.5, 0; 0, 0.5)$.
  The fundamental matrix $N = (I - Q)^{-1} = mat(2, 0; 0, 2)$.
  Starting from state 1 (first column), the entry $n_{1,1}$ is 2. This means you expect to stay in state 1 for exactly 2 turns on average before being absorbed.

  *Solution to CP 9.4 (Social Mobility)*:
  Middle class starts at $bold(x)_0 = vec(0, 1, 0)$.
  After 1 generation: $bold(x)_1 = P bold(x)_0 = vec(0.2, 0.6, 0.2)$.
  Grandchild (2nd generation): $bold(x)_2 = P bold(x)_1 = mat(0.6, 0.2, 0.1; 0.3, 0.6, 0.3; 0.1, 0.2, 0.6) vec(0.2, 0.6, 0.2) = vec(0.12+0.12+0.02, 0.06+0.36+0.06, 0.02+0.12+0.12) = vec(0.26, 0.48, 0.26)$.
  The probability of being in the Upper class is 26%.

  *Solution to CP 9.5 (Board Game with Die)*:
  The probability of staying put is $1/6$, and moving forward is $5/6$.
  The $Q$ matrix is $mat(1/6, 0; 5/6, 1/6)$.
  $I - Q = mat(5/6, 0; -5/6, 5/6)$.
  The fundamental matrix $N = (I - Q)^{-1} = mat(6/5, 0; 6/5, 6/5) = mat(1.2, 0; 1.2, 1.2)$.
  Expected time $= 1.2 + 1.2 = 2.4$ turns.
  The better odds of moving (5/6 vs 1/2) reduced the expected time from 4 turns to 2.4.
]

== Solutions to Chapter 9

#solution_box[
  *Solution 9.1*: Both columns sum to 1. Stochastic.

  *Solution 9.2*: Solve $(P-I)bold(q)=0 => 2 q_1 = 3 q_2$. $bold(q) = vec(0.6, 0.4)$.

  *Solution 9.3*: Not regular (alternates). Steady state exists ($vec(0.5, 0.5)$) but no general convergence.

  *Solution 9.4*: $P = mat(0.8, 0.1; 0.2, 0.9)$. Solve $(P-I)bold(q)=0 => q_2 = 2 q_1$. $q_1 = 1/3$. Market share is 33.3%.

  *Solution 9.5*: $Q = mat(0.5, 0.5; 0.5, 0)$. $N = (I-Q)^{-1} = mat(4, 2; 2, 2)$. Turns from state 1: $4+2=6$.

  *Solution 9.6*: $P^T bold(1) = bold(1)$. Since $P$ and $P^T$ share eigenvalues, 1 is an eigenvalue of $P$.
]
