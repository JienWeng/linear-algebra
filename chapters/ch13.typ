#import "../lib.typ": *

= Introduction to Quantum Linear Algebra

== Foundations: Why Linear Algebra?

=== Prerequisites

Before diving into the quantum world, ensure you are comfortable with the following concepts from previous chapters:
1.  *Complex Numbers*: Mastery of $i^2 = -1$, complex conjugates ($z^*$), and Euler's formula ($e^{i theta} = text("cos") theta + i text("sin") theta$).
2.  *Unitary Matrices*: Matrices where $U^dagger U = I$ (Chapter 2/6).
3.  *Eigenvalues & Eigenvectors*: Specifically the Spectral Theorem for Hermitian matrices (Chapter 7).
4.  *Tensor Products*: The way we combine independent vector spaces (Chapter 2).

=== Motivation and Context

For over a century, linear algebra has been the "secret language" of physics. While classical mechanics uses calculus to describe smooth trajectories, *Quantum Mechanics* uses linear algebra to describe discrete states and probabilities. 

At the subatomic scale, particles do not have definite positions or velocities. Instead, they exist in a "superposition" of many possible states at once. The math required to track these possibilities isn't just helpful—it is the *only* way to describe reality. In this chapter, we will see how the vectors and matrices you've studied become the fundamental building blocks of the universe.

== The Qubit: Vectors in Complex Space

=== Motivation and Context

In the previous chapters, we worked almost exclusively with real numbers ($RR$). However, nature at its most fundamental level operates on *Complex Hilbert Spaces*.

The simplest quantum system is the *Qubit*. While a classical bit is either 0 or 1, a qubit is a linear combination (superposition) of both. This is simply a unit vector in $CC^2$.

=== Definitions

#definition(title: "Dirac Notation (Bra-Ket)")[
  In quantum mechanics, we use special notation for vectors:
  - A column vector is a *Ket*: $|psi chevron.r = vec(alpha, beta)$
  - Its conjugate transpose is a *Bra*: $chevron.l psi|$ = [alpha^*, beta^*]
  - The inner product is a *Bra-Ket*: $chevron.l phi | psi chevron.r$
]

#definition(title: "The Qubit State")[
  A qubit state $|psi chevron.r$ is a vector in $CC^2$ such that:
  $ |psi chevron.r = alpha |0 chevron.r + beta |1 chevron.r = alpha vec(1, 0) + beta vec(0, 1) $
  where $|alpha|^2 + |beta|^2 = 1$ (Normalization).
]

=== The Geometry of Superposition

If we measure a qubit, we don't see the vector; we see a classical 0 or 1. The "Born Rule" tells us that the probability of seeing 0 is $|alpha|^2$. This is why the vector must have a length of 1—the total probability must sum to 100%.

== Quantum Gates: Unitary Operators

=== Motivation and Context

How do we compute with qubits? We apply *Quantum Gates*. In linear algebra terms, a gate is a matrix $U$ that preserves the length of the state vector (because probabilities must always sum to 1). These are called *Unitary Matrices*.

=== Definitions

#definition(title: "Unitary Matrix")[
  A complex matrix $U$ is *Unitary* if its conjugate transpose is its inverse:
  $ U^dagger U = I $
  Unitary matrices are the complex-space equivalent of orthogonal matrices. They represent "rotations" in $CC^n$.
]

=== Concrete Examples

*Example 13.1* (The Hadamard Gate). The Hadamard gate $H$ creates superposition:
$ H = 1/sqrt(2) mat(1, 1; 1, -1) $
If we apply $H$ to the $|0 chevron.r$ state:
$ H |0 chevron.r = 1/sqrt(2) mat(1, 1; 1, -1) vec(1, 0) = 1/sqrt(2) vec(1, 1) = 1/sqrt(2) |0 chevron.r + 1/sqrt(2) |1 chevron.r $
The result is a "fair coin" qubit: 50% chance of 0, 50% chance of 1.

#check_point[
  Apply the Pauli-X gate (the quantum NOT gate), $X = mat(0, 1; 1, 0)$, to the state $|psi chevron.r = 0.6 |0 chevron.r + 0.8 |1 chevron.r$. What is the new probability of measuring state 0?
]

== Entanglement and the Tensor Product

=== Motivation and Context

The most famous (and "spooky") feature of quantum mechanics is *Entanglement*. To describe two qubits together, we don't add their vectors; we use the *Tensor Product* ($times.o$).

If one qubit is in $RR^2$ and another is in $RR^2$, their combined state is in $RR^4$. This exponential growth ($2^n$) is why quantum computers can outperform classical ones for certain problems.

=== Definitions

#definition(title: "Tensor Product of Vectors")[
  $ vec(a, b) times.o vec(c, d) = vec(a c, a d, b c, b d) $
]

#definition(title: "Entangled State")[
  A state of multiple qubits is *entangled* if it cannot be written as a tensor product of individual qubit states. 
  
  _Example_: The Bell State $|Phi^+ chevron.r = 1/sqrt(2) vec(1, 0, 0, 1)$ is entangled. You cannot find two 2D vectors whose tensor product yields this result.
]

== Measurement and Eigenvalues

=== Motivation and Context

We conclude where Chapter 7 began: *Eigenvalues*. In quantum mechanics, every physical quantity we can measure (position, momentum, spin) is represented by a *Hermitian matrix* ($A = A^dagger$).

#theorem(title: "The Measurement Postulate")[
  1. The only possible results of a measurement are the *eigenvalues* of the measurement matrix $A$.
  2. After measurement, the state vector "collapses" into the corresponding *eigenvector*.
]

*Conclusion*: Quantum mechanics is simply linear algebra performed in complex space with unit vectors and unitary transformations.

== Quantum Algorithms and the Speedup

=== Motivation and Context

Why are companies like Google, IBM, and Microsoft investing billions in quantum computers? It isn't because they are "faster" versions of our current computers. It's because they can solve certain linear algebra problems that are fundamentally impossible for classical silicon.

=== The Power of Parallelism

A classical computer with 300 bits can be in only one of $2^{300}$ states at a time. A quantum computer with 300 qubits exists in a superposition of **all** $2^{300}$ states simultaneously. To simulate this on a classical computer, you would need a vector with more components than there are atoms in the observable universe.

=== Key Algorithms

1.  **Shor's Algorithm (Factoring)**:
    - *The Problem*: Finding the prime factors of a large number (e.g., a 2048-bit RSA key).
    - *The Speedup*: Classical computers take trillions of years. Shor's algorithm uses the Quantum Fourier Transform to find the period of a function, solving it in minutes.
    - *Impact*: It will eventually render all current internet encryption (HTTPS, Bitcoin wallets) obsolete.

2.  **Grover's Algorithm (Search)**:
    - *The Problem*: Searching for a specific item in an unstructured database of $N$ items.
    - *The Speedup*: Classical search takes $O(N)$ steps. Grover's algorithm uses "Amplitude Amplification" (rotating the state vector toward the solution) to solve it in $O(sqrt(N))$ steps.
    - *Impact*: A quadratic speedup for every optimization and search problem in existence.

#check_point[
  If a database has 1000000 items, how many steps does Grover's algorithm take to find an item, compared to a classical random search?
]

== Algorithms in Action: Step-by-Step Walkthroughs

=== Grover's Algorithm: The Locked Safe (Search)

*Context*: Imagine a safe with 4 possible combinations (indices 0, 1, 2, and 3). Only one combination is correct (the "Target"). Classically, you have to try them one by one. In the worst case, it takes 3-4 tries. Grover's algorithm finds it in just *one* step using linear algebra.

*Goal*: Find the target at index 3 (binary state $|11 chevron.r$).

*Step 1: Superposition (The "Try Everything" State)*. 
We start by putting the safe into all 4 states at once with equal probability:
$ |s chevron.r = 1/2 vec(1, 1, 1, 1) $
Each amplitude is $1/2$, so each probability is $(1/2)^2 = 25\%$.

*Step 2: The Oracle (Identify the Winner)*. 
The Oracle is a diagonal matrix $U_w$ that "marks" the target by flipping its sign. For index 3:
$ U_w = mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, -1) $
Applying $U_w$ to $|s chevron.r$ gives: $|psi_1 chevron.r = 1/2 vec(1, 1, 1, -1)$.
*Key Insight*: The vector hasn't changed its probabilities yet (all are still 25%), but the "target" vector is now pointing in the opposite direction from the others.

*Step 3: Diffusion (Amplify the Winner)*. 
We now reflect all amplitudes around their average. The average amplitude is $(1+1+1-1)/4 = 0.5$.
The Diffusion Matrix $D$ is:
$ D = mat(-0.5, 0.5, 0.5, 0.5; 0.5, -0.5, 0.5, 0.5; 0.5, 0.5, -0.5, 0.5; 0.5, 0.5, 0.5, -0.5) $
Applying $D$ to our "marked" state $|psi_1 chevron.r$:
$ D vec(0.5, 0.5, 0.5, -0.5) = vec(0, 0, 0, 1) $

*Conclusion*: The probability of state 3 is now $1^2 = 100\%$. By using a sign flip and a reflection, we have "pushed" all the probability into the correct answer.

=== Shor's Algorithm: Breaking RSA (Factoring)

*Context*: Modern encryption (RSA) relies on the fact that factoring a large number like $N = 15$ into primes ($3 times 5$) is hard for classical computers. Shor's algorithm solves this by turning factoring into a **Period Finding** problem.

*Step 1: Choose a random number*. Let $N = 15$ and pick $a = 7$.
*Step 2: Find the period*. We look at the sequence $f(x) = a^x mod N$:
- $7^1 mod 15 = 7$
- $7^2 mod 15 = 4$
- $7^3 mod 15 = 13$
- $7^4 mod 15 = 1$ (The sequence repeats!)
The *period* is $r = 4$.

*The Linear Algebra Link*:
A quantum computer finds this period $r$ by creating a superposition of all $x$ and applying the **Quantum Fourier Transform (QFT)**. The QFT is a change of basis that identifies the "frequency" of the repetition (the period).

*Step 3: Extract the Factors*. Once we have the even period $r=4$, the factors of $N$ are the Greatest Common Divisors (GCD) of:
$ text("GCD")(a^{r/2} - 1, N) = text("GCD")(7^2 - 1, 15) = text("GCD")(48, 15) = 3 $
$ text("GCD")(a^{r/2} + 1, N) = text("GCD")(7^2 + 1, 15) = text("GCD")(50, 15) = 5 $

*Conclusion*: We found the factors 3 and 5! Shor's algorithm uses linear algebra to see the "hidden rhythm" in numbers that classical math cannot detect.

=== Application: Chemistry and Medicine — Drug Discovery

*Context*: Simulating how a new medicine binds to a protein is a linear algebra problem. The "state" of the molecule is a vector, and the "energy" is an eigenvalue of a massive matrix called the Hamiltonian.

*Interpretation*: For even simple molecules (like caffeine), the matrix is too big for any supercomputer. Quantum computers can map the molecule's qubits directly onto their own qubits, allowing us to find the "lowest eigenvalue" (the most stable state) instantly. This will lead to a new era of personalized medicine and renewable energy materials.

== Exercises

*Exercise 13.1* (Normalization). Is the state $|psi chevron.r = 1/2 |0 chevron.r + i/2 |1 chevron.r$ a valid quantum state? If not, what must you multiply it by to normalize it?

*Exercise 13.2* (Unitary Check). Show that the Pauli-Y gate $Y = mat(0, -i; i, 0)$ is unitary.

*Exercise 13.3* (Tensor Product). Compute $|1 chevron.r times.o |0 chevron.r$.

*Exercise 13.4* (Challenge). Prove that the eigenvalues of a Hermitian matrix ($A = A^dagger$) must be real. (This is why physical measurements return real numbers, not complex ones!).

*Exercise 13.5* (Grover - Unitarity of Diffusion). Show that the Grover Diffusion Operator $D = 2|s chevron.r chevron.l s| - I$ is unitary (i.e., $D^dagger D = I$). Hint: Use the fact that $|s chevron.r$ is a unit vector ($chevron.l s | s chevron.r = 1$).

*Exercise 13.6* (Shor - Periodicity). If a signal has period 1 in 4D space, $|psi chevron.r = vec(1, 0, 0, 0)$, what is its QFT? Compare this to the result of CP 13.3.

*Exercise 13.7* (Applied - Shor's Algorithm). You want to factor $N = 21$. You choose $a = 2$.
1. Find the period $r$ by calculating $2^x mod 21$ until you hit 1.
2. Use the GCD method to find the two prime factors.

== Solutions to Check Points

#solution_box[
  *Solution to CP 13.1*:
  The original state is $|psi chevron.r = vec(0.6, 0.8)$.
  Applying the $X$ gate:
  $ X |psi chevron.r = mat(0, 1; 1, 0) vec(0.6, 0.8) = vec(0.8, 0.6) $.
  The new state is $0.8 |0 chevron.r + 0.6 |1 chevron.r$.
  The probability of measuring state 0 is $|0.8|^2 = 0.64$ (64%).

  *Solution to CP 13.2 (Grover)*:
  - Classical search: On average, you must check $N/2$ items. For $N = 1000000$, this is 500,000 steps.
  - Grover's algorithm: The number of steps is proportional to $sqrt(N)$. $sqrt(1000000) = 1000$ steps.
  - Conclusion: Quantum is approximately 500 times faster for this specific task.

  *Solution to CP 13.3 (QFT of Constant State)*:
  $|psi chevron.r = 1/2 vec(1, 1, 1, 1)$.
  $F_4 |psi chevron.r = 1/2 mat(1, 1, 1, 1; 1, i, -1, -i; 1, -1, 1, -1; 1, -i, -1, i) 1/2 vec(1, 1, 1, 1) = 1/4 vec(1+1+1+1, 1+i-1-i, 1-1+1-1, 1-i-1+i) = vec(1, 0, 0, 0)$.
  The resulting vector is $|0 chevron.r$. This makes sense: a constant signal has a frequency of 0!
]

== Solutions to Chapter 13

#solution_box[
  *Solution 13.1*: $||vec(1/2, i/2)||^2 = (1/2)^2 + |i/2|^2 = 1/4 + 1/4 = 1/2$. No, length is $1/sqrt(2)$. Multiply by $sqrt(2)$ to get $1/sqrt(2)|0 chevron.r + i/sqrt(2)|1 chevron.r$.

  *Solution 13.2*: $Y^dagger = mat(0, -i; i, 0) = Y$. $Y Y = mat(0, -i; i, 0) mat(0, -i; i, 0) = mat((-i)(i), 0; 0, (i)(-i)) = mat(1, 0; 0, 1) = I$. Unitary.

  *Solution 13.3*: $vec(0, 1) times.o vec(1, 0) = vec(0(1), 0(0), 1(1), 1(0)) = vec(0, 0, 1, 0)$.

  *Solution 13.4*: $A bold(x) = lambda bold(x)$. Multiply by $bold(x)^dagger$: $bold(x)^dagger A bold(x) = lambda bold(x)^dagger bold(x)$.
  Take conjugate transpose: $(bold(x)^dagger A bold(x))^dagger = bold(x)^dagger A^dagger bold(x) = bold(x)^dagger A bold(x)$ (since $A$ is Hermitian).
  The left side is real. $lambda ||bold(x)||^2$ must be real. Since $||bold(x)||^2$ is real and positive, $lambda$ must be real.

  *Solution 13.5 (Diffusion Unitarity)*:
  $D = 2|s chevron.r chevron.l s| - I$. Since $|s chevron.r$ is real, $D^dagger = D$.
  $D^dagger D = (2|s chevron.r chevron.l s| - I)(2|s chevron.r chevron.l s| - I)$
  $= 4|s chevron.r chevron.l s| |s chevron.r chevron.l s| - 2|s chevron.r chevron.l s| - 2|s chevron.r chevron.l s| + I$
  Since $chevron.l s | s chevron.r = 1$:
  $= 4|s chevron.r (1) chevron.l s| - 4|s chevron.r chevron.l s| + I = I$.
  Thus, $D$ is unitary.

  *Solution 13.6 (Shor Periodicity)*:
  $|psi chevron.r = vec(1, 0, 0, 0)$.
  $F_4 |psi chevron.r = 1/2 mat(1, 1, 1, 1; 1, i, -1, -i; 1, -1, 1, -1; 1, -i, -1, i) vec(1, 0, 0, 0) = 1/2 vec(1, 1, 1, 1)$.
  This is the uniform superposition state $|s chevron.r$. 
  Notice the duality: the QFT of a "spike" ($|0 chevron.r$) is a "flat" state ($|s chevron.r$), and vice versa (from CP 13.3). This is the Uncertainty Principle in linear algebra form!

  *Solution 13.7 (Shor Walkthrough)*:
  1. Sequence $2^x mod 21$: $2, 4, 8, 16, 32 equiv 11, 64 equiv 1$.
     The period is $r = 6$.
  2. Factors are $text("GCD")(2^{6/2} - 1, 21) = text("GCD")(7, 21) = 7$.
     And $text("GCD")(2^{6/2} + 1, 21) = text("GCD")(9, 21) = 3$.
     Factors are 3 and 7.
]
