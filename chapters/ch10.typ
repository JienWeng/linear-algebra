#import "../lib.typ": *

= Systems of Differential Equations

== Linear Dynamical Systems: $bold(x)' = A bold(x)$

=== Motivation and Context

How do we predict the motion of planets, the temperature of a cooling engine, or the concentrations of chemicals in a reaction? These systems are described by *differential equations*, which relate the rate of change of a quantity to its current state.

When we have multiple quantities interacting—like the populations of predators and prey, or the voltages in different parts of a circuit—we get a *system of differential equations*. If the interactions are linear, we can write the system as $bold(x)'(t) = A bold(x)(t)$.

This is where the true beauty of linear algebra shines. By finding the eigenvalues and eigenvectors of the matrix $A$, we can "uncouple" these interacting variables, transforming a complex web of changes into a set of simple, independent growth or decay problems.

=== Definitions

#definition(title: "Linear System of ODEs")[
  A first-order linear system of ordinary differential equations (ODEs) has the form:
  $ bold(x)'(t) = A bold(x)(t) $
  where $A$ is an $n times n$ matrix and $bold(x)(t)$ is a vector-valued function of time.
]

#definition(title: "The Exponential Solution")[
  For a single equation $x'(t) = a x(t)$, the solution is $x(t) = C e^{a t}$. For a system, if $bold(v)$ is an eigenvector of $A$ with eigenvalue $lambda$, then:
  $ bold(x)(t) = e^{lambda t} bold(v) $
  is a solution to the system.
]

=== Concrete Examples

*Example 10.1* (Independent Equations). If $A$ is diagonal, $A = mat(3, 0; 0, -2)$, the system is:
$ x_1'(t) = 3 x_1(t) => x_1(t) = c_1 e^{3 t} $
$ x_2'(t) = -2 x_2(t) => x_2(t) = c_2 e^{-2 t} $
The variables don't interact. Each grows or decays on its own.

#check_point[
  Solve the system $bold(x)' = mat(5, 0; 0, -3)bold(x)$ with initial condition $bold(x)(0) = vec(1, 2)$.
]

== Solving via Diagonalization and Decoupling

=== Motivation and Context

If $A$ is not diagonal, the variables are "tangled." To solve the system, we use diagonalization to find a coordinate system where the matrix *becomes* diagonal. This allows us to solve for new, independent variables and then map them back to our original space.

=== Step-by-Step Walkthrough

*Example 10.2* (Step-by-Step Walkthrough: Solving $bold(x)' = A bold(x)$).
*Problem*: Solve the system $bold(x)' = mat(1, 1; 4, 1)bold(x)$ with initial condition $bold(x)(0) = vec(2, -1)$.

*Step 1: Find Eigenvalues and Eigenvectors of A*.
$ text("det") mat(1-lambda, 1; 4, 1-lambda) = (1-lambda)^2 - 4 = lambda^2 - 2 lambda - 3 = (lambda-3)(lambda+1) = 0 $.
Eigenvalues: $lambda_1 = 3, lambda_2 = -1$.

For $lambda_1=3$: $mat(-2, 1; 4, -2)bold(v)=0 => bold(v)_1 = vec(1, 2)$.
For $lambda_2=-1$: $mat(2, 1; 4, 2)bold(v)=0 => bold(v)_2 = vec(1, -2)$.

*Step 2: Write the General Solution*.
The general solution is a linear combination of the fundamental solutions:
$ bold(x)(t) = c_1 e^{3 t} vec(1, 2) + c_2 e^{-t} vec(1, -2) $

*Step 3: Apply the Initial Condition*.
At $t=0$, $e^0 = 1$:
$ vec(2, -1) = c_1 vec(1, 2) + c_2 vec(1, -2) $
This is a linear system: $c_1 + c_2 = 2$ and $2 c_1 - 2 c_2 = -1$.
Adding: $2 c_1 - 2 c_2 = -1 => c_1 - c_2 = -0.5$.
$(c_1 + c_2) + (c_1 - c_2) = 2 - 0.5 => 2 c_1 = 1.5 => c_1 = 0.75$.
$c_2 = 2 - 0.75 = 1.25$.

*Conclusion*: The specific solution is $bold(x)(t) = 0.75 e^{3 t} vec(1, 2) + 1.25 e^{-t} vec(1, -2)$.

#check_point[
  Find the general solution to $bold(x)' = mat(3, 4; 0, 2)bold(x)$. (Hint: find eigenvalues first).
]

== Stability, Attractors, and Phase Portraits

=== Motivation and Context

In many cases, we don't need the exact formula for $bold(x)(t)$. We just want to know: "Where is the system going?" Does it settle to a point (stable), fly off to infinity (unstable), or circle around (periodic)?

This behavior is entirely determined by the *real parts of the eigenvalues*. If all eigenvalues have negative real parts, the system is an *attractor*; everything decays to zero. If any eigenvalue has a positive real part, it is a *repellor*; the system explodes.

#check_point[
  A system $bold(x)' = A bold(x)$ has eigenvalues $lambda_1 = -2 + i$ and $lambda_2 = -2 - i$. Is the origin a stable attractor or an unstable repellor?
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Attractor (lambda < 0)
    grid((-1,-1), (1,1), stroke: gray.lighten(80%))
    for i in range(0, 8) {
      let angle = i * 45deg
      line((1.5 * calc.cos(angle), 1.5 * calc.sin(angle)), (0.1 * calc.cos(angle), 0.1 * calc.sin(angle)), stroke: blue)
    }
    circle((0,0), radius: 0.05, fill: black)
    content((0, -1.5), [Stable (Attractor)])

    // Repellor (lambda > 0)
    translate((6, 0))
    grid((-1,-1), (1,1), stroke: gray.lighten(80%))
    for i in range(0, 8) {
      let angle = i * 45deg
      line((0.1 * calc.cos(angle), 0.1 * calc.sin(angle)), (1.5 * calc.cos(angle), 1.5 * calc.sin(angle)), stroke: red)
    }
    circle((0,0), radius: 0.05, fill: black)
    content((0, -1.5), [Unstable (Repellor)])
  }),
  caption: [Phase Portraits: The stability of a system at the origin is determined by the signs of its eigenvalues.]
)

== Non-Homogeneous Systems and Control

=== Motivation and Context

What if there is an external force acting on our system? A bridge being shaken by wind, or a government injecting stimulus into an economy? These are *non-homogeneous systems*, written as $bold(x)'(t) = A bold(x)(t) + bold(f)(t)$.

=== Step-by-Step Walkthrough

*Example 10.3* (Step-by-Step Walkthrough: Undetermined Coefficients).
*Problem*: Solve $bold(x)' = mat(1, 1; 4, 1)bold(x) + vec(3, -2)$.

*Step 1: Find the Homogeneous Solution*.
Found in Example 10.2: $bold(x)_h(t) = c_1 e^{3 t} vec(1, 2) + c_2 e^{-t} vec(1, -2)$.

*Step 2: Find a Particular Solution*.
Guess a constant $bold(x)_p = vec(a, b)$. Then $bold(x)'_p = 0$.
$ mat(1, 1; 4, 1) vec(a, b) = vec(-3, 2) $.
Solving gives $a = 5/3, b = -14/3$.

== The Matrix Exponential: The Ultimate Linkage

=== Motivation and Context

The *Matrix Exponential* $e^{A t}$ is the bridge between discrete and continuous dynamics. If $A = V D V^{-1}$, then $e^{A t} = V e^{D t} V^{-1}$. This allows us to solve any linear system as easily as a single scalar equation.

== Exercises

*Exercise 10.1* (Verification). Verify that $bold(x)(t) = e^{3 t} vec(1, 2)$ is a solution to $bold(x)' = mat(1, 1; 4, 1)bold(x)$.

*Exercise 10.2* (Solving). Solve $bold(x)' = mat(2, 3; 0, 4)bold(x)$ with $bold(x)(0) = vec(1, 1)$.

*Exercise 10.3* (Stability). Determine the stability of $bold(x)' = mat(-5, 2; 1, -4)bold(x)$.

*Exercise 10.4* (Applied - Predator-Prey). Let $x$ be rabbits and $y$ be wolves. $x' = x - y$ and $y' = x + y$. Will the populations oscillate or explode?

*Exercise 10.5* (Proving - Decoupling). Let $A = P D P^{-1}$. Show that if $bold(y) = P^{-1} bold(x)$, then $bold(y)' = D bold(y)$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 10.1*:
  The system is $x_1'(t) = 5 x_1(t)$ and $x_2'(t) = -3 x_2(t)$.
  The general solution is $x_1(t) = c_1 e^{5 t}$ and $x_2(t) = c_2 e^{-3 t}$.
  Given initial condition $x_1(0)=1, x_2(0)=2$:
  $c_1 = 1$ and $c_2 = 2$.
  The specific solution is $bold(x)(t) = vec(e^{5 t}, 2 e^{-3 t})$.

  *Solution to CP 10.2*:
  The matrix is triangular, so the eigenvalues are $lambda_1 = 3$ and $lambda_2 = 2$.
  For $lambda_1 = 3$: Solve $(A - 3 I)bold(v) = 0 => mat(0, 4; 0, -1) vec(v_1, v_2) = vec(0, 0) => v_2 = 0$. $bold(v)_1 = vec(1, 0)$.
  For $lambda_2 = 2$: Solve $(A - 2 I)bold(v) = 0 => mat(1, 4; 0, 0) vec(v_1, v_2) = vec(0, 0) => v_1 + 4 v_2 = 0$. $bold(v)_2 = vec(-4, 1)$.
  General solution: $bold(x)(t) = c_1 e^{3 t} vec(1, 0) + c_2 e^{2 t} vec(-4, 1)$.

  *Solution to CP 10.3*:
  The real part of both eigenvalues is -2. Since the real parts are negative, the solution involves $e^{-2t}$, which decays to zero as $t -> infinity$. The origin is thus a stable attractor.
]

== Solutions to Chapter 10

#solution_box[
  *Solution 10.1*: $bold(x)'(t) = 3 e^{3 t} vec(1, 2) = vec(3 e^{3 t}, 6 e^{3 t})$.
  $A bold(x)(t) = mat(1, 1; 4, 1) vec(e^{3 t}, 2 e^{3 t}) = vec(3 e^{3 t}, 6 e^{3 t})$. Match.

  *Solution 10.3*: Eigenvalues are $-3, -6$. Stable attractor.

  *Solution 10.4*: Eigenvalues $1 plus.minus i$. Real part is positive (+1), so populations explode (unstable spiral).
]
