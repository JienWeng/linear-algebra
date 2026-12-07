#import "../lib.typ": *

= State-Space Representations and Control

== The State of a System: $bold(x)_{k+1} = A bold(x)_k + B bold(u)_k$

=== Motivation and Context

In our study of Markov chains and differential equations, we looked at how a system's "state" evolves on its own. But in engineering and economics, we rarely just watch a system; we try to *control* it.

A *State-Space Model* represents the status of a system (the "state") as a vector $bold(x)_k$. We influence this state using an *input* vector $bold(u)_k$. For example, the state of a car might be its position and velocity, and the input is the pressure on the accelerator. In economics, the state is the national GDP and inflation, and the input is the interest rate set by the central bank.

Linear algebra provides the framework for answering the two most important questions in control theory: "Can we reach a desired state?" (*Controllability*) and "Can we figure out the internal state just by watching the outputs?" (*Observability*).

=== Definitions

#definition(title: "Linear Discrete-Time State-Space Model")[
  A system is described by the equations:
  $ bold(x)_{k+1} = A bold(x)_k + B bold(u)_k $
  $ bold(y)_k = C bold(x)_k + D bold(u)_k $
  where:
  - $A$ is the *system matrix* (internal dynamics).
  - $B$ is the *input matrix* (how control affects state).
  - $C$ is the *output matrix* (how state is observed).
  - $D$ is the *feedforward matrix*.
]

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.15))
    
    // Nodes
    rect((0, -0.5), (2, 0.5), name: "Controller")
    content("Controller", [Controller])
    
    rect((4, -0.5), (6, 0.5), name: "Plant")
    content("Plant", [Plant / System])
    
    circle((-2, 0), radius: 0.2, name: "Sum")
    content("Sum", [$+$])
    
    // Paths
    line((-4, 0), "Sum", mark: (end: ">"))
    content((-3.5, 0.3), [Reference $r_k$])
    
    line("Sum", "Controller", mark: (end: ">"))
    content((-1, 0.3), [Error $e_k$])
    
    line("Controller", "Plant", mark: (end: ">"))
    content((3, 0.3), [Input $u_k$])
    
    line("Plant", (8, 0), mark: (end: ">"))
    content((7.5, 0.3), [Output $y_k$])
    
    // Feedback
    line((7, 0), (7, -1.5), (-2, -1.5), "Sum", mark: (end: ">"))
    content((2.5, -1.2), [Feedback])
  }),
  caption: [The Anatomy of a Control System. A controller adjusts the input $u_k$ to drive the system toward a desired reference state based on observed output.]
)

== Controllability and the Reachable State

=== Motivation and Context

A system is *controllable* if we can move it from *any* starting state to *any* target state in a finite number of steps using only our inputs $bold(u)_k$. This is a question of whether our "control handles" (the matrix $B$) can eventually influence every direction in the vector space.

=== Theorems and Proofs

#theorem(title: "The Controllability Criterion")[
  An $n$-dimensional system $(A, B)$ is controllable if and only if the *Controllability Matrix*:
  $ cal(C) = mat(B, A B, A^2 B, dots, A^{n-1} B) $
  has rank $n$.
]

#proof[
  _Strategy_: The state at time $n$ is $bold(x)_n = A^n bold(x)_0 + A^{n-1} B bold(u)_0 + dots + B bold(u)_{n-1}$.
  The set of all reachable states is the span of the columns of the matrices $B, A B, dots, A^{n-1} B$.
  If the rank of this collection is $n$, then the span is the entire space $RR^n$.
]

#check_point[
  Determine the controllability of the system $A = mat(1, 0; 0, 1), B = vec(1, 0)$. Can you reach the state $vec(0, 1)$?
]

#check_point[
  Is the system $A = mat(0, 1; 0, 0), B = vec(0, 1)$ controllable? Compute $cal(C) = mat(B, A B)$.
]

=== Application: Economics — Monetary Policy

*Context*: A central bank wants to steer the "state" of the economy (Output $y$ and Inflation $pi$) to a specific target.

*Interpretation*: If the system is controllable, the bank can achieve any combination of $y$ and $pi$ by adjusting the interest rate. If the system is not controllable, certain "states" are physically impossible to achieve regardless of the policy.

#check_point[
  A system has $A = mat(1, 1; 0, 1)$ and $C = mat(1, 0)$. Can you determine the value of $x_2$ if you only observe $y = C bold(x) = x_1$? Compute the observability matrix $cal(O) = mat(C; C A)$.
]

== Exercises

*Exercise 12.1* (State Update). Let $A = mat(1, 1; 0, 1)$ and $B = vec(0, 1)$. If $bold(x)_0 = vec(1, 0)$ and we apply input $u_0 = 5$, what is $bold(x)_1$?

*Exercise 12.2* (Controllability). Determine if $A = mat(1, 0; 0, 2), B = vec(1, 1)$ is controllable.

*Exercise 12.3* (Observability). A system is *observable* if the matrix $cal(O) = mat(C; C A; dots; C A^{n-1})$ has rank $n$. Test observability for $A = mat(1, 1; 0, 1), C = mat(1, 0)$.

*Exercise 12.4* (Challenge). Prove that similarity transformations $A -> P A P^{-1}$ do not change the controllability of a system.

== Solutions to Check Points

#solution_box[
  *Solution to CP 12.1*:
  $bold(x)_1 = A bold(x)_0 + B u_0 = mat(1, 1; 0, 1) vec(10, 0) + vec(0, 1)(-2) = vec(10, 0) - vec(0, 2) = vec(10, -2)$.

  *Solution to CP 12.2*:
  $cal(C) = mat(B, A B) = mat(1, 1 dot 1 + 0 dot 0; 0, 0 dot 1 + 1 dot 0) = mat(1, 1; 0, 0)$.
  The rank is 1. Since the rank is not equal to $n=2$, the system is not controllable.
  You cannot reach the state $vec(0, 1)$ because it is not in the span of the columns of the controllability matrix.

  *Solution to CP 12.3*:
  $cal(C) = mat(B, A B) = mat(0, 0 dot 0 + 1 dot 1; 1, 0 dot 0 + 0 dot 1) = mat(0, 1; 1, 0)$.
  The rank is 2. Thus, the system is controllable.

  *Solution to CP 12.4*:
  $cal(O) = mat(C; C A) = mat(1, 0; 1, 1)$.
  The determinant is 1, so the matrix has full rank (2). Thus, the system is observable.
]

== Solutions to Chapter 12

#solution_box[
  *Solution 12.1*: $bold(x)_1 = A bold(x)_0 + B u_0 = mat(1, 1; 0, 1) vec(1, 0) + vec(0, 1)(5) = vec(1, 0) + vec(0, 5) = vec(1, 5)$.

  *Solution 12.2*: $cal(C) = mat(B, A B) = mat(1, 1; 1, 2)$. $text("det") = 2 - 1 = 1$. Rank is 2. The system is controllable.

  *Solution 12.3*: $cal(O) = mat(C; C A) = mat(1, 0; 1, 1)$. $text("det") = 1$. Rank is 2. Observable.
]
