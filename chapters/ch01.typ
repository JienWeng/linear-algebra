#import "../lib.typ": *

= Vectors and Geometric Intuition

== Vectors in $RR^n$: Components, Addition, and Scaling

=== Motivation and Context

In the physical world, we rarely encounter quantities that can be described by a single number. While the temperature in a room or the price of a single share of stock is a *scalar*, most interesting phenomena involve both a magnitude and a direction—or multiple related values that belong together. 

Think about navigating a ship: it is not enough to know your speed is 20 knots; you must also know your heading. Or consider a simple grocery list: if you need 3 apples, 2 bananas, and 5 oranges, you are already using a vector in $RR^3$ to organize your data. Historically, the formalization of these "ordered lists" into a geometric language emerged in the 19th century. Mathematicians like William Rowan Hamilton and Hermann Grassmann realized that by treating a list of numbers as a single "object," they could describe the physics of the universe with incredible elegance.

Today, vectors are the silent engine behind modern technology. When a recommendation engine suggests a movie, it is comparing your "preference vector" to thousands of others. When an engineer simulates the stress on a bridge, they are calculating thousands of force vectors. By abstracting these diverse ideas into the mathematical structure of $RR^n$, we gain a toolset that allows us to solve problems in thousands of dimensions as easily as we solve them in two or three.

=== Definitions

#definition(title: "Vector in " + $RR^n$)[
  Let $n$ be a positive integer. A *vector* $bold(v)$ in $RR^n$ is an ordered $n$-tuple of real numbers, typically written as a column:
  $ bold(v) = vec(v_1, v_2, dots, v_n) $
  where each $v_i in RR$ is called a *component* or *entry* of the vector. 

  _Intuition_: Think of a vector in three ways:
  1. *Algebraic*: A list of numbers that "belong" together.
  2. *Geometric*: An arrow starting at the origin and pointing to a specific location $(v_1, dots, v_n)$.
  3. *Operational*: A set of instructions for "how to move" (e.g., "go 3 units East and 2 units North").

  _Notation_: We use boldface lowercase letters (e.g., $bold(u), bold(v), bold(w)$) to distinguish them from scalars. The set of all such vectors is $RR^n$.
]

#definition(title: "Vector Addition")[
  Given two vectors $bold(u) = vec(u_1, dots, u_n)$ and $bold(v) = vec(v_1, dots, v_n)$ in $RR^n$, their *sum* $bold(u) + bold(v)$ is obtained by adding corresponding components:
  $ bold(u) + bold(v) = vec(u_1 + v_1, dots, u_n + v_n) $

  _Intuition_: Geometrically, this is the "Tip-to-Tail" rule. If you perform the movement described by $bold(u)$, and then immediately perform the movement described by $bold(v)$, your total displacement is $bold(u) + bold(v)$.
]

#definition(title: "Scalar Multiplication")[
  Given a vector $bold(v) in RR^n$ and a scalar $c in RR$, the *scalar multiple* $c bold(v)$ is:
  $ c bold(v) = vec(c v_1, dots, c v_n) $

  _Intuition_: This scales the magnitude. If $c=2$, the vector becomes twice as long in the same direction. If $c=-1$, it flips to point in the exactly opposite direction.
]

=== Concrete Examples

*Example 1.1* (The Origin). The zero vector $bold(0) = vec(0, 0, 0)$ in $RR^3$ represents "no movement." It is the additive identity: $bold(v) + bold(0) = bold(v)$.

*Example 1.2* (Displacement). Suppose a drone moves 3 meters East and 4 meters North. We represent this as $bold(u) = vec(3, 4)$. If it then moves 1 meter West and 2 meters North, that is $bold(v) = vec(-1, 2)$. Its final position relative to the start is $bold(u) + bold(v) = vec(3-1, 4+2) = vec(2, 6)$.

*Example 1.3* (The Portfolio). A trader holds 10 units of Gold and 5 units of Silver: $bold(p) = vec(10, 5)$. If they triple their position, the new portfolio is $3bold(p) = vec(30, 15)$.

*Example 1.4* (Dimension Mismatch). You cannot add a 2D velocity $vec(10, 20)$ to a 3D RGB color $vec(255, 0, 0)$. Mathematics, like physics, requires consistent dimensions.

#check_point[
  Given $bold(u) = vec(2, -1, 5)$ and $bold(v) = vec(0, 4, -3)$, compute $2bold(u) + 3bold(v)$.
]


=== Properties of Vector Arithmetic

#theorem(title: "Algebraic Properties of " + $RR^n$)[
  For all $bold(u), bold(v), bold(w) in RR^n$ and scalars $c, d in RR$:
  1. $bold(u) + bold(v) = bold(v) + bold(u)$ (Commutativity)
  2. $(bold(u) + bold(v)) + bold(w) = bold(u) + (bold(v) + bold(w))$ (Associativity)
  3. $bold(u) + bold(0) = bold(u)$ (Additive Identity)
  4. $bold(u) + (-bold(u)) = bold(0)$ where $-bold(u) = (-1)bold(u)$
  5. $c(bold(u) + bold(v)) = c bold(u) + c bold(v)$ (Distributivity)
  6. $(c + d)bold(u) = c bold(u) + d bold(u)$
]

#proof[
  _Strategy_: To prove that two vectors are equal, we must show that their corresponding components are equal. Since vector operations are defined component-wise, these properties follow directly from the foundational properties of real numbers.

  *Proof of Property 1 (Commutativity):*
  Let $bold(u) = vec(u_1, u_2, dots, u_n)$ and $bold(v) = vec(v_1, v_2, dots, v_n)$.
  By the definition of vector addition, the $i$-th component of the sum $(bold(u) + bold(v))$ is given by:
  $ (bold(u) + bold(v))_i = u_i + v_i $
  Because $u_i$ and $v_i$ are just real numbers, we know that ordinary addition is commutative. Therefore, we can safely swap their order:
  $ u_i + v_i = v_i + u_i $
  Now, notice that $v_i + u_i$ is exactly the definition of the $i$-th component of $(bold(v) + bold(u))$:
  $ v_i + u_i = (bold(v) + bold(u))_i $
  Since $(bold(u) + bold(v))_i = (bold(v) + bold(u))_i$ for every single component $i$ from 1 to $n$, the two vectors must be identical: $bold(u) + bold(v) = bold(v) + bold(u)$.

  *Proof of Property 5 (Distributivity):*
  Let the $i$-th component of $bold(u) + bold(v)$ be $u_i + v_i$.
  Multiplying the vector by a scalar $c$ means multiplying each component by $c$:
  $ (c(bold(u) + bold(v)))_i = c(u_i + v_i) $
  By the distributive property of real numbers, this expands to:
  $ c(u_i + v_i) = c u_i + c v_i $
  This is precisely the sum of the $i$-th component of $c bold(u)$ and the $i$-th component of $c bold(v)$:
  $ c u_i + c v_i = (c bold(u))_i + (c bold(v))_i = (c bold(u) + c bold(v))_i $
  Since this holds for all components, $c(bold(u) + bold(v)) = c bold(u) + c bold(v)$.
]

=== Classic Problem: Linear Combinations

*Problem*: Can we reach the point $bold(t) = vec(7, 1)$ by mixing $bold(u) = vec(1, 1)$ and $bold(v) = vec(2, -1)$?

_Strategy_: We are looking for weights $c_1, c_2$ such that $c_1 bold(u) + c_2 bold(v) = bold(t)$. Imagine $bold(u)$ and $bold(v)$ are two different engines pushing a ship. How much power should we give each engine to head toward $bold(t)$?

*Step 1 — Set up the System*:
$ c_1(1) + c_2(2) = 7 $
$ c_1(1) + c_2(-1) = 1 $

*Step 2 — Solve*:
Subtract the second from the first: $(2c_2) - (-c_2) = 7 - 1 => 3c_2 = 6 => c_2 = 2$.
Substitute $c_2 = 2$ into the first: $c_1 + 4 = 7 => c_1 = 3$.

*Conclusion*: $3bold(u) + 2bold(v) = bold(t)$. 

=== Application: Computer Science — Image Processing

*Context*: Digital images are just grids of pixels, and each pixel is a vector. In the RGB model, a pixel is $bold(p) = vec(R, G, B)$. Filters like "Brightness" or "Grayscale" are performed using vector arithmetic.

*Mathematical formulation*: To increase brightness, we add a "light vector" $bold(b) = vec(k, k, k)$ to every pixel. To blend two images $A$ and $B$, we use a linear combination: $I = (1-w)A + w B$.

*Solution*:
Suppose we have a dark red pixel $bold(p) = vec(100, 0, 0)$. We want to brighten it and add a hint of blue. We add $bold(v) = vec(50, 0, 20)$:
$ bold(p)_"new" = vec(100+50, 0+0, 0+20) = vec(150, 0, 20) $

*Interpretation*: The result is a lighter, slightly purplish red. Modern GPUs perform billions of these vector additions per second.

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2), line: (stroke: 0.5pt))
    
    // Grid and Axes
    grid((-1,-1), (5,4), stroke: gray.lighten(50%))
    line((-1, 0), (5, 0), stroke: gray, mark: (end: ">"))
    line((0, -1), (0, 4), stroke: gray, mark: (end: ">"))
    content((5.2, 0), $x$)
    content((0, 4.2), $y$)

    // Step 1: Draw u
    line((0,0), (3, 1), stroke: (thickness: 1.5pt, paint: blue), name: "u")
    content("u.end", $bold(u)$, anchor: "north-west", padding: 3pt)
    
    // Step 2: Draw v (starting from origin)
    line((0,0), (1, 2), stroke: (thickness: 1.5pt, paint: red), name: "v_orig")
    content("v_orig.end", $bold(v)$, anchor: "south-east", padding: 3pt)

    // Step 3: Tip-to-Tail (Translate v to u's tip)
    line((3,1), (4, 3), stroke: (thickness: 1pt, paint: red, dash: "dashed"), name: "v_tip")
    content("v_tip.mid", $bold(v)$, anchor: "south-east", padding: 2pt)

    // Step 4: The Resultant Sum
    line((0,0), (4, 3), stroke: (thickness: 2pt, paint: purple), name: "sum")
    content("sum.end", $bold(u) + bold(v)$, anchor: "south-west", padding: 4pt)
    
    // Step 5: Complete the Parallelogram
    line((1,2), (4, 3), stroke: (thickness: 1pt, paint: blue, dash: "dashed"))
  }),
  caption: [The Geometry of Addition. The purple vector $bold(u)+bold(v)$ represents the net displacement. The dashed lines illustrate how both the Tip-to-Tail and Parallelogram methods reach the same point.]
)

== The Dot Product: Projections, Angles, and Orthogonality

=== Motivation and Context

In the previous section, we learned how to add vectors and scale them, effectively "moving" around in $RR^n$. However, our geometric toolkit is still missing two of the most fundamental concepts in mathematics: *length* and *angle*. Without these, we cannot talk about how "large" a force is, how "close" two data points are, or whether two directions are "independent."

The dot product (or inner product) is the mathematical bridge that allows us to import our 2D and 3D geometric intuition into $n$-dimensional space. It was developed primarily in the late 19th century as part of the effort to simplify the complex algebra of quaternions. What emerged was a strikingly simple operation: a component-wise multiplication followed by a summation.

Why does this matter?
- In Physics, the dot product calculates the *work* done by a force moving an object along a displacement vector.
- In Machine Learning, the "closeness" of two documents or images is often measured by the cosine of the angle between their high-dimensional feature vectors—a calculation powered entirely by the dot product.
- In Finance, the dot product allows us to calculate the weighted return of a portfolio by combining a vector of asset weights with a vector of individual returns.

In this section, we move from the "arithmetic" of vectors to the "geometry" of vectors. We will discover that the dot product is not just a calculation; it is a detector of *orthogonality*—the most powerful concept in linear algebra.

=== Definitions

#definition(title: "The Dot Product")[
  Let $bold(u)$ and $bold(v)$ be vectors in $RR^n$. Their *dot product* $bold(u) dot bold(v)$ is the scalar defined by:
  $ bold(u) dot bold(v) = u_1 v_1 + u_2 v_2 + dots + u_n v_n = sum_{i=1}^n u_i v_i $

  _Intuition_: The dot product measures the extent to which two vectors point in the same direction. If they point together, the product is large and positive; if they are perpendicular, it is zero; if they point apart, it is negative.

  _Notation_: We use a centered dot $dot$. Note that the result is always a scalar, never a vector.
]

#definition(title: "Norm (Length) and Distance")[
  The *norm* (or length) of a vector $bold(v) in RR^n$ is the non-negative scalar $||bold(v)||$ defined as:
  $ ||bold(v)|| = sqrt(bold(v) dot bold(v)) = sqrt(v_1^2 + v_2^2 + dots + v_n^2) $
  The *distance* between $bold(u)$ and $bold(v)$ is the length of their difference: $text("dist")(bold(u), bold(v)) = ||bold(u) - bold(v)||$.

  _Intuition_: This is the $n$-dimensional version of the Pythagorean theorem. A "unit vector" is any vector whose norm is exactly 1.
]

#definition(title: "Orthogonality")[
  Two vectors $bold(u)$ and $bold(v)$ in $RR^n$ are *orthogonal* (perpendicular) if and only if their dot product is zero:
  $ bold(u) dot bold(v) = 0 $

  _Notation_: We write $bold(u) perp bold(v)$.
]

=== The Geometric Connection: The Law of Cosines

Why does the algebraic dot product $sum u_i v_i$ relate to the cosine of the angle? The bridge is the Law of Cosines. Consider a triangle with sides $||bold(u)||$, $||bold(v)||$, and $||bold(u) - bold(v)||$. From trigonometry:
$ ||bold(u) - bold(v)||^2 = ||bold(u)||^2 + ||bold(v)||^2 - 2||bold(u)|| ||bold(v)|| text("cos") theta $

Expanding the left side using the algebraic properties of the dot product:
$ (bold(u) - bold(v)) dot (bold(u) - bold(v)) = bold(u) dot bold(u) - 2(bold(u) dot bold(v)) + bold(v) dot bold(v) $
$ = ||bold(u)||^2 - 2(bold(u) dot bold(v)) + ||bold(v)||^2 $

Comparing the two expressions, the terms $||bold(u)||^2$ and $||bold(v)||^2$ cancel out, leaving:
$ -2(bold(u) dot bold(v)) = -2||bold(u)|| ||bold(v)|| text("cos") theta $
$ bold(u) dot bold(v) = ||bold(u)|| ||bold(v)|| text("cos") theta $

This fundamental identity allows us to calculate angles using only arithmetic, avoiding the need for physical measurement.

=== Direction Cosines

In $RR^n$, we can describe the orientation of a vector $bold(v)$ by the angles $alpha_1, alpha_2, dots, alpha_n$ it makes with each coordinate axis. The *direction cosines* are defined as:
$ text("cos") alpha_i = (bold(v) dot bold(e)_i) / (||bold(v)|| ||bold(e)_i||) = v_i / ||bold(v)|| $
where $bold(e)_i$ is the $i$-th unit basis vector. A beautiful property of direction cosines is that their squares always sum to 1: $sum text("cos")^2 alpha_i = 1$.

=== Concrete Examples

*Example 1.5* (The Trivial Case). The zero vector $bold(0)$ is orthogonal to *every* vector in $RR^n$ because $bold(0) dot bold(v) = 0$ for all $bold(v)$.

*Example 1.6* (Standard Angle Calculation). Let $bold(u) = vec(1, 1)$ and $bold(v) = vec(0, 1)$. 
$ bold(u) dot bold(v) = (1)(0) + (1)(1) = 1 $
$ ||bold(u)|| = sqrt(1^2 + 1^2) = sqrt(2), quad ||bold(v)|| = sqrt(0^2 + 1^2) = 1 $
Since $text("cos") theta = (bold(u) dot bold(v)) / (||bold(u)|| ||bold(v)||) = 1 / sqrt(2)$, we find $theta = 45 degree$.

#check_point[
  Find the angle between $bold(u) = vec(1, sqrt(3))$ and $bold(v) = vec(1, 0)$.
]


=== Theorems and Proofs

#theorem(title: "Properties of the Dot Product")[
  For all vectors $bold(u), bold(v), bold(w) in RR^n$ and scalar $c$:
  1. $bold(u) dot bold(v) = bold(v) dot bold(u)$ (Commutativity)
  2. $(bold(u) + bold(v)) dot bold(w) = bold(u) dot bold(w) + bold(v) dot bold(w)$ (Distributivity)
  3. $(c bold(u)) dot bold(v) = c(bold(u) dot bold(v))$
  4. $bold(u) dot bold(u) >= 0$, and $bold(u) dot bold(u) = 0$ arrow.l.r.double $bold(u) = bold(0)$ (Positive Definiteness)
]

#proof[
  _Strategy_: We prove Property 4. Let $bold(u) = vec(u_1, dots, u_n)$.
  By definition, $bold(u) dot bold(u) = u_1^2 + u_2^2 + dots + u_n^2$.
  Since the square of any real number is non-negative ($u_i^2 >= 0$), their sum must also be non-negative.
  The sum equals zero if and only if every individual term $u_i^2 = 0$, which implies $u_i = 0$ for all $i$, meaning $bold(u) = bold(0)$.
]

#theorem(title: "The Cauchy-Schwarz Inequality")[
  For all vectors $bold(u), bold(v) in RR^n$:
  $ |bold(u) dot bold(v)| <= ||bold(u)|| dot ||bold(v)|| $
]

#proof[
  _Strategy_: The proof relies on a clever algebraic trick. We construct a new vector parameterized by a scalar $t$, compute its squared norm (which must always be non-negative), and analyze the resulting quadratic equation.

  *Step 1: Construct a parameterized vector*.
  Let $t$ be any real scalar. Consider the vector $bold(w) = bold(u) - t bold(v)$.
  By the positivity property of the dot product, the squared norm of $bold(w)$ must be greater than or equal to zero:
  $ ||bold(w)||^2 = (bold(u) - t bold(v)) dot (bold(u) - t bold(v)) >= 0 $

  *Step 2: Expand the dot product*.
  Using the distributive and commutative properties of the dot product:
  $ (bold(u) - t bold(v)) dot (bold(u) - t bold(v)) = bold(u) dot bold(u) - t(bold(u) dot bold(v)) - t(bold(v) dot bold(u)) + t^2(bold(v) dot bold(v)) $
  $ = ||bold(u)||^2 - 2t(bold(u) dot bold(v)) + t^2 ||bold(v)||^2 >= 0 $

  *Step 3: Analyze the quadratic function*.
  Let's view this expression as a quadratic function of the scalar variable $t$:
  $ f(t) = (||bold(v)||^2)t^2 - (2(bold(u) dot bold(v)))t + (||bold(u)||^2) $
  This is a parabola of the form $f(t) = a t^2 + b t + c$. Because we know $f(t) >= 0$ for *all* possible values of $t$, the parabola can never cross below the horizontal axis. It can touch it at most once.

  *Step 4: Apply the discriminant condition*.
  From algebra, a quadratic $a t^2 + b t + c >= 0$ only if its discriminant $b^2 - 4 a c <= 0$.
  Here, $a = ||bold(v)||^2$, $b = -2(bold(u) dot bold(v))$, and $c = ||bold(u)||^2$.
  Substituting these into the discriminant formula:
  $ (-2(bold(u) dot bold(v)))^2 - 4(||bold(v)||^2)(||bold(u)||^2) <= 0 $
  $ 4(bold(u) dot bold(v))^2 - 4 ||bold(u)||^2 ||bold(v)||^2 <= 0 $

  *Step 5: Simplify and conclude*.
  Divide the entire inequality by 4 and rearrange:
  $ (bold(u) dot bold(v))^2 <= ||bold(u)||^2 ||bold(v)||^2 $
  Taking the principal square root of both sides (since norms are non-negative) gives us the Cauchy-Schwarz inequality:
  $ |bold(u) dot bold(v)| <= ||bold(u)|| dot ||bold(v)|| $
]

=== Classic Problem: Orthogonal Projection

*Problem*: Find the orthogonal projection of $bold(y) = vec(7, 6)$ onto the line spanned by $bold(u) = vec(4, 2)$.

_Intuition_: Imagine $bold(u)$ is a flat surface and $bold(y)$ is a point above it. We want to find the shadow cast by $bold(y)$ directly down (perpendicularly) onto $bold(u)$. This "shadow" vector is denoted $text("proj")_bold(u) bold(y)$.

*Step 1 — Use the Projection Formula*:
The projection is a scalar multiple of $bold(u)$, specifically $hat(bold(y)) = c bold(u)$ where $c = (bold(y) dot bold(u)) / (bold(u) dot bold(u))$.
$ bold(y) dot bold(u) = (7)(4) + (6)(2) = 28 + 12 = 40 $
$ bold(u) dot bold(u) = (4)(4) + (2)(2) = 16 + 4 = 20 $

*Step 2 — Compute the vector*:
$ c = 40 / 20 = 2 $
$ text("proj")_bold(u) bold(y) = 2 vec(4, 2) = vec(8, 4) $

*Step 3 — Verify Orthogonality*:
The "error" vector is $bold(z) = bold(y) - hat(bold(y)) = vec(7-8, 6-4) = vec(-1, 2)$.
Check $bold(z) dot bold(u) = (-1)(4) + (2)(2) = -4 + 4 = 0$. Success!

=== Application: Computer Science — Document Similarity

*Context*: How does a search engine know that a query about "linear algebra" is more similar to a textbook chapter than to a cooking recipe? One common method is the Vector Space Model.

*Mathematical formulation*: We represent each document as a vector $bold(d)$ where each component $d_i$ is the frequency of a specific word (e.g., "matrix", "eigenvalue", "sugar"). The "similarity" between two documents is the cosine of the angle between them:
$ text("sim")(bold(d)_1, bold(d)_2) = text("cos") theta = (bold(d)_1 dot bold(d)_2) / (||bold(d)_1|| ||bold(d)_2||) $

*Solution*:
Let "Matrix Theory" document $bold(d)_1 = vec(5, 0)$ (5 mentions of 'matrix', 0 of 'sugar') and "Cake Recipe" $bold(d)_2 = vec(0, 8)$.
$ bold(d)_1 dot bold(d)_2 = (5)(0) + (0)(8) = 0 $
$ text("cos") theta = 0 => theta = 90 degree $

*Interpretation*: A similarity of 0 means the documents share no relevant vocabulary. If we had a second math document $bold(d)_3 = vec(10, 1)$, the dot product with $bold(d)_1$ would be large, yielding a $text("cos") theta$ close to 1 (near $0 degree$).

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2), line: (stroke: 0.5pt))
    
    // Axes
    line((-1, 0), (6, 0), stroke: gray, mark: (end: ">"))
    line((0, -1), (0, 5), stroke: gray, mark: (end: ">"))
    
    // Line spanned by u
    line((0,0), (5, 2.5), stroke: (paint: gray, dash: "dotted"), name: "line_u")
    content((5.5, 2.75), $L = text("span")\{bold(u)\}$)

    // Vector y
    line((0,0), (2, 4), stroke: (thickness: 1.5pt, paint: red), name: "y")
    content("y.end", $bold(y)$, anchor: "south")

    // Projection calculation: y = (2,4), u = (4,2)
    // proj_u(y) = ((2,4).(4,2) / 20) * (4,2) = (16/20) * (4,2) = 0.8 * (4,2) = (3.2, 1.6)
    let p = (3.2, 1.6)
    
    // Orthogonal line (the error vector z)
    line((2, 4), p, stroke: (thickness: 1pt, paint: gray, dash: "dashed"), name: "z")
    content("z.mid", $bold(z) = bold(y) - hat(bold(y))$, anchor: "west", padding: 5pt)

    // The projection vector hat(y)
    line((0,0), p, stroke: (thickness: 2pt, paint: purple), name: "proj")
    content("proj.end", $hat(bold(y)) = text("proj")_bold(u) bold(y)$, anchor: "north", padding: 5pt)
    
    // Right angle mark
    // Direction of u is (2, 1) approx. Direction of z is (-1.2, 2.4).
    // Let's just draw a small square at p.
    line((3.0, 1.8), (2.8, 1.7), stroke: gray)
    line((2.8, 1.7), (3.0, 1.5), stroke: gray)
  }),
  caption: [The Geometry of Orthogonal Projection. The vector $bold(y)$ is decomposed into a component $hat(bold(y))$ parallel to $bold(u)$ and an "error" vector $bold(z)$ perpendicular to $bold(u)$.]
)

== The Cross Product: Geometry of $RR^3$, Areas, and Volumes

=== Motivation and Context

In our study of the dot product, we discovered a way to multiply two vectors to produce a *scalar*—a single number representing their geometric relationship. While powerful, the dot product is "blind" to one of the most critical features of three-dimensional space: the concept of a *third direction* that is perpendicular to a given plane.

The cross product (or vector product) was developed to formalize this physics. Unlike the dot product, which works in any dimension $RR^n$, the cross product is unique to $RR^3$ (and, in a very specific sense, $RR^7$). It provides us with a vector that is simultaneously orthogonal to two others, making it the perfect tool for calculating:
- Areas of parallelograms and triangles in 3D space.
- Volumes of three-dimensional "tilted" boxes (parallelepipeds).
- Orientations in computer graphics, such as determining which way a surface "faces" (the surface normal).

=== Definitions

#definition(title: "The Cross Product (Algebraic)")[
  Given two vectors $bold(u) = vec(u_1, u_2, u_3)$ and $bold(v) = vec(v_1, v_2, v_3)$ in $RR^3$, their *cross product* $bold(u) times bold(v)$ is the vector:
  $ bold(u) times bold(v) = vec(u_2 v_3 - u_3 v_2, u_3 v_1 - u_1 v_3, u_1 v_2 - u_2 v_1) $

  _Intuition_: This formula might look intimidating, but notice the pattern of "swapping" and "subtracting" components. It ensures that the result is always perpendicular to both $bold(u)$ and $bold(v)$.

  _Notation_: We use the symbol $times$. Note that the result is always a vector.
]

#definition(title: "The Cross Product (Geometric)")[
  The cross product $bold(u) times bold(v)$ is a vector with the following properties:
  1. Magnitude: $||bold(u) times bold(v)|| = ||bold(u)|| ||bold(v)|| text("sin") theta$, where $theta$ is the angle between them.
  2. Direction: It is orthogonal to both $bold(u)$ and $bold(v)$, with the orientation determined by the Right-Hand Rule.
]

=== Concrete Examples

*Example 1.7* (The Standard Basis). In $RR^3$, let $bold(i) = vec(1, 0, 0)$, $bold(j) = vec(0, 1, 0)$, and $bold(k) = vec(0, 0, 1)$. 
$ bold(i) times bold(j) = vec((0)(0)-(0)(1), (0)(0)-(1)(0), (1)(1)-(0)(0)) = vec(0, 0, 1) = bold(k) $
Following the cycle: $bold(i) times bold(j) = bold(k)$, $bold(j) times bold(k) = bold(i)$, and $bold(k) times bold(i) = bold(j)$.

*Example 1.8* (Standard Calculation). Let $bold(u) = vec(1, 2, -1)$ and $bold(v) = vec(2, 0, 1)$.
$ bold(u) times bold(v) = vec((2)(1)-(-1)(0), (-1)(2)-(1)(1), (1)(0)-(2)(2)) = vec(2, -3, -4) $

#check_point[
  Compute $vec(1, 1, 1) times vec(1, -1, 0)$.
]


=== Theorems and Proofs

#theorem(title: "Algebraic Properties of the Cross Product")[
  For all $bold(u), bold(v), bold(w) in RR^3$ and scalar $c$:
  1. $bold(u) times bold(v) = -(bold(v) times bold(u))$ (Anticommutativity)
  2. $bold(u) times (bold(v) + bold(w)) = bold(u) times bold(v) + bold(u) times bold(w)$ (Distributivity)
  3. $bold(u) times bold(u) = bold(0)$
  4. $bold(u) dot (bold(u) times bold(v)) = 0$ (Orthogonality Proof)
]

#proof[
  _Strategy_: We will prove Property 4 (Orthogonality), which states that the cross product of two vectors is perpendicular to both original vectors. We do this by showing that the dot product $bold(u) dot (bold(u) times bold(v))$ is exactly zero.

  *Step 1: Write out the component definitions*.
  Let $bold(u) = vec(u_1, u_2, u_3)$ and $bold(v) = vec(v_1, v_2, v_3)$.
  By definition, the cross product is the vector:
  $ bold(w) = bold(u) times bold(v) = vec(u_2 v_3 - u_3 v_2, u_3 v_1 - u_1 v_3, u_1 v_2 - u_2 v_1) $

  *Step 2: Set up the dot product*.
  We compute $bold(u) dot bold(w)$ by multiplying corresponding components and adding them together:
  $ bold(u) dot bold(w) = u_1(w_1) + u_2(w_2) + u_3(w_3) $
  $ = u_1(u_2 v_3 - u_3 v_2) + u_2(u_3 v_1 - u_1 v_3) + u_3(u_1 v_2 - u_2 v_1) $

  *Step 3: Expand the expression*.
  Distribute the outside variables into the parentheses:
  $ = u_1 u_2 v_3 - u_1 u_3 v_2 + u_2 u_3 v_1 - u_2 u_1 v_3 + u_3 u_1 v_2 - u_3 u_2 v_1 $

  *Step 4: Group and cancel terms*.
  Notice that every term has a "partner" with the exact same variables but the opposite sign (due to the commutativity of real number multiplication, e.g., $u_1 u_2 v_3 = u_2 u_1 v_3$):
  - The term $(u_1 u_2 v_3)$ cancels with $(-u_2 u_1 v_3)$.
  - The term $(-u_1 u_3 v_2)$ cancels with $(u_3 u_1 v_2)$.
  - The term $(u_2 u_3 v_1)$ cancels with $(-u_3 u_2 v_1)$.

  The total sum perfectly collapses to $0$. Thus, $bold(u)$ is mathematically proven to be orthogonal to its cross product with any other vector. A symmetric proof shows $bold(v) dot (bold(u) times bold(v)) = 0$.
]

#theorem(title: "Area and Volume")[
  1. The area of the parallelogram formed by $bold(u)$ and $bold(v)$ is $||bold(u) times bold(v)||$.
  2. The volume of the parallelepiped formed by $bold(u), bold(v), bold(w)$ is the absolute value of the Scalar Triple Product: $|bold(u) dot (bold(v) times bold(w))|$.
]

=== The Scalar Triple Product and n-Dimensional Volume

While the cross product is strictly limited to $RR^3$, the concept of volume can be extended to $n$ dimensions using the *determinant* (which we will cover in Chapter 4). In $RR^3$, the scalar triple product $bold(u) dot (bold(v) times bold(w))$ can be expressed as a $3 times 3$ determinant:
$ bold(u) dot (bold(v) times bold(w)) = text("det") mat(u_1, u_2, u_3; v_1, v_2, v_3; w_1, w_2, w_3) $

The geometric interpretation is profound: the absolute value of the scalar triple product is the volume of the 3D parallelepiped spanned by the three vectors. If the product is 0, then the three vectors are *coplanar* (they all lie in the same flat sheet), and the volume is zero. This provides a numerical test for linear dependence in $RR^3$.

#check_point[
  Find the volume of the parallelepiped defined by $bold(u) = vec(1, 0, 0)$, $bold(v) = vec(0, 1, 0)$, and $bold(w) = vec(1, 1, 1)$. (Hint: use the triple product).
]

=== The Levi-Civita Symbol and Higher Order Physics

=== Classic Problem: Finding a Normal Vector

*Problem*: Find a vector orthogonal to the plane containing the points $P = (1, 0, 0)$, $Q = (0, 1, 0)$, and $R = (0, 0, 1)$.

_Strategy_: A plane is uniquely defined by a point on the plane and a normal vector (a vector sticking straight out of it). We can find two vectors lying *in* the plane by subtracting the coordinates of the points.

*Step 1 — Find two vectors in the plane*:
$ bold(u) = Q - P = vec(-1, 1, 0) $
$ bold(v) = R - P = vec(-1, 0, 1) $

*Step 2 — Use the Cross Product*:
$ bold(n) = bold(u) times bold(v) = vec((1)(1)-(0)(0), (0)(-1)-(-1)(1), (-1)(0)-(1)(-1)) = vec(1, 1, 1) $

*Conclusion*: The vector $bold(n) = vec(1, 1, 1)$ is orthogonal to the plane. 

=== Application: Physics — The Lorentz Force

*Context*: In electromagnetism, a charged particle moving through a magnetic field experiences a force. This force is always perpendicular to both the velocity of the particle and the direction of the magnetic field.

*Mathematical formulation*: The force $bold(F)$ on a particle with charge $q$ moving with velocity $bold(v)$ in a magnetic field $bold(B)$ is:
$ bold(F) = q (bold(v) times bold(B)) $

*Solution*:
Suppose an electron ($q = -1.6 times 10^{-19}$ C) is moving along the x-axis ($bold(v) = vec(10^6, 0, 0)$ m/s) through a magnetic field pointing along the y-axis ($bold(B) = vec(0, 0.5, 0)$ T).
$ bold(v) times bold(B) = vec(0, 0, 10^6 dot 0.5) = vec(0, 0, 5 dot 10^5) $
$ bold(F) = (-1.6 times 10^{-19}) vec(0, 0, 5 dot 10^5) = vec(0, 0, -8 dot 10^{-14}) text(" N") $

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2), line: (stroke: 0.5pt))
    
    // 3D Perspective (simple projection)
    let origin = (0,0)
    let axis_x = (-1.5, -1.0)
    let axis_y = (3.5, 0)
    let axis_z = (0, 3.5)
    
    line(origin, axis_x, stroke: gray, mark: (end: ">"))
    line(origin, axis_y, stroke: gray, mark: (end: ">"))
    line(origin, axis_z, stroke: gray, mark: (end: ">"))
    content(axis_x, $x$, anchor: "north-east")
    content(axis_y, $y$, anchor: "west")
    content(axis_z, $z$, anchor: "south")

    // Vector u in xy plane (approx)
    let u_coords = (1.5, 0.5)
    line(origin, u_coords, stroke: (thickness: 1.5pt, paint: blue), name: "u")
    content("u.end", $bold(u)$, anchor: "north", padding: 3pt)
    
    // Vector v in xy plane
    let v_coords = (axis_x.at(0)*0.6, axis_x.at(1)*0.6)
    line(origin, v_coords, stroke: (thickness: 1.5pt, paint: red), name: "v")
    content("v.end", $bold(v)$, anchor: "east", padding: 3pt)

    // Shaded parallelogram
    fill(blue.lighten(90%))
    line(origin, u_coords, (u_coords.at(0)+v_coords.at(0), u_coords.at(1)+v_coords.at(1)), v_coords, close: true, stroke: (paint: gray, dash: "dotted", thickness: 0.5pt))


    // Cross product u x v (points along z)
    let cp_coords = (0, 2.5)
    line(origin, cp_coords, stroke: (thickness: 2pt, paint: purple), name: "cross")
    content("cross.end", $bold(u) times bold(v)$, anchor: "south", padding: 4pt)
    
    // Right angle marks (simulated)
    line((0, 0.3), (0.2, 0.3), (0.2, 0), stroke: gray)
    line((-0.1, 0.2), (-0.3, 0.1), (-0.2, -0.1), stroke: gray)
  }),
  caption: [The Geometry of the Cross Product. The vector $bold(u) times bold(v)$ is orthogonal to both $bold(u)$ and $bold(v)$. Its magnitude represents the area of the shaded parallelogram formed by the two vectors.]
)

== Exercises

*Exercise 1.1* (Warm-up). Compute $3bold(u) - 2bold(v)$ for $bold(u) = vec(-1, 4)$ and $bold(v) = vec(2, 3)$.

*Exercise 1.2* (Linear Combinations). Find $x$ and $y$ such that $x vec(1, 2) + y vec(3, 1) = vec(0, 5)$.

*Exercise 1.3* (Orthogonality). Find $k$ such that $vec(k, 3, 1)$ and $vec(2, -1, k)$ are orthogonal.

*Exercise 1.4* (Angle Calculation). Find the angle between $bold(u) = vec(2, 2)$ and $bold(v) = vec(0, 3)$.

*Exercise 1.5* (Normalization). Normalize the vector $bold(w) = vec(3, -4)$.

*Exercise 1.6* (Projections). Find the projection of $bold(y) = vec(1, 2, 3)$ onto $bold(u) = vec(1, 1, 1)$.

*Exercise 1.7* (Cross Product). Compute $bold(u) times bold(v)$ for $bold(u) = vec(2, -3, 1)$ and $bold(v) = vec(1, 0, -2)$.

*Exercise 1.8* (Volume). Find the volume of the parallelepiped defined by $bold(u) = vec(1, 0, 0)$, $bold(v) = vec(0, 2, 0)$, and $bold(w) = vec(1, 1, 3)$.

*Exercise 1.9* (Challenge). Prove the Jacobi Identity: $bold(u) times (bold(v) times bold(w)) + bold(v) times (bold(w) times bold(u)) + bold(w) times (bold(u) times bold(v)) = bold(0)$.

*Exercise 1.10* (Applied). A force $bold(F) = vec(10, 5, 0)$ moves an object from $P=(0,0,0)$ to $Q=(2,3,0)$. Calculate the work done $W = bold(F) dot (Q-P)$.

*Exercise 1.11* (Finance - Portfolio Value). You hold 100 shares of Stock A and 50 shares of Stock B. Represent this as a vector $bold(p)$. The current market prices are given by the vector $bold(c) = vec(150, 300)$. Calculate the total value of your portfolio using the dot product.

*Exercise 1.12* (Computer Science - Checksums). In data transmission, a simple parity check is calculated using a dot product. Let $bold(v) = vec(1, 0, 1, 1)$ be a vector of bits. Calculate the dot product of $bold(v)$ with the all-ones vector $bold(1) = vec(1, 1, 1, 1)$. If the result modulo 2 is 1, an error might be present. What is the result?

*Exercise 1.13* (Warm-up - Basic Components). If $bold(u) = vec(1, 2)$ and $bold(v) = vec(3, 4)$, find the components of $10 bold(u) - bold(v)$.

*Exercise 1.14* (Harder - Orthogonal Decomposition). Prove that any vector $bold(y)$ can be decomposed into $bold(y) = ( (bold(y) dot bold(u)) / (bold(u) dot bold(u)) ) bold(u) + ( bold(y) - ( (bold(y) dot bold(u)) / (bold(u) dot bold(u)) ) bold(u) )$. Show that the second term is orthogonal to $bold(u)$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 1.1*:
  $2bold(u) + 3bold(v) = 2vec(2, -1, 5) + 3vec(0, 4, -3) = vec(4, -2, 10) + vec(0, 12, -9) = vec(4, 10, 1)$.

  *Solution to CP 1.2*:
  $bold(u) dot bold(v) = (1)(1) + (sqrt(3))(0) = 1$.
  $||bold(u)|| = sqrt(1^2 + (sqrt(3))^2) = 2$, $||bold(v)|| = sqrt(1^2 + 0^2) = 1$.
  $text("cos") theta = (bold(u) dot bold(v)) / (||bold(u)|| ||bold(v)||) = 1 / 2 => theta = 60 degree$.

  *Solution to CP 1.3*:
  $vec(1, 1, 1) times vec(1, -1, 0) = vec((1)(0) - (1)(-1), (1)(1) - (1)(0), (1)(-1) - (1)(1)) = vec(1, 1, -2)$.

  *Solution to CP 1.4 (Scalar Triple Product)*:
  $bold(v) times bold(w) = vec((1)(1)-(0)(1), (0)(1)-(0)(1), (0)(1)-(1)(1)) = vec(1, 0, -1)$.
  $bold(u) dot (bold(v) times bold(w)) = vec(1, 0, 0) dot vec(1, 0, -1) = 1(1) + 0(0) + 0(-1) = 1$.
  The volume is $|1| = 1$ cubic unit.
]

== Solutions to Chapter 1

#solution_box[
  *Solution 1.1*:
  $3bold(u) - 2bold(v) = 3 vec(-1, 4) - 2 vec(2, 3) = vec(-3, 12) - vec(4, 6) = vec(-7, 6)$.

  *Solution 1.2*:
  $x + 3y = 0  =>  x = -3y$.
  $2x + y = 5  =>  2(-3y) + y = 5  =>  -5y = 5  =>  y = -1, x = 3$.

  *Solution 1.3*:
  $bold(u) dot bold(v) = 2k - 3 + k = 0  =>  3k = 3  =>  k = 1$.

  *Solution 1.4*:
  $bold(u) dot bold(v) = 6$. $||bold(u)|| = sqrt(8) = 2sqrt(2)$. $||bold(v)|| = 3$.
  $text("cos") theta = 6 / (6sqrt(2)) = 1/sqrt(2)  =>  theta = 45 degree$.

  *Solution 1.5*:
  $||bold(w)|| = sqrt(3^2 + (-4)^2) = sqrt(25) = 5$.
  $bold(u) = 1/5 vec(3, -4) = vec(0.6, -0.8)$.

  *Solution 1.6*:
  $bold(y) dot bold(u) = 1+2+3 = 6$. $bold(u) dot bold(u) = 1+1+1 = 3$.
  $text("proj")_bold(u) bold(y) = (6/3) bold(u) = 2 vec(1, 1, 1) = vec(2, 2, 2)$.

  *Solution 1.7*:
  $bold(u) times bold(v) = vec((-3)(-2)-(1)(0), (1)(1)-(2)(-2), (2)(0)-(-3)(1)) = vec(6, 5, 3)$.

  *Solution 1.8*:
  Volume $= |bold(u) dot (bold(v) times bold(w))|$.
  $bold(v) times bold(w) = vec((2)(3)-(0)(1), (0)(1)-(0)(3), (0)(1)-(2)(1)) = vec(6, 0, -2)$.
  Volume $= |vec(1, 0, 0) dot vec(6, 0, -2)| = 6$.

  *Solution 1.9*:
  Using the "BAC-CAB" identity: $bold(a) times (bold(b) times bold(c)) = bold(b)(bold(a) dot bold(c)) - bold(c)(bold(a) dot bold(b))$.
  Summing the three cyclic permutations:
  1. $bold(v)(bold(u) dot bold(w)) - bold(w)(bold(u) dot bold(v))$
  2. $bold(w)(bold(v) dot bold(u)) - bold(u)(bold(v) dot bold(w))$
  3. $bold(u)(bold(w) dot bold(v)) - bold(v)(bold(w) dot bold(u))$
  All terms cancel out, resulting in $bold(0)$.

  *Solution 1.10*:
  Displacement vector $bold(d) = Q - P = vec(2, 3, 0)$.
  $W = bold(F) dot bold(d) = vec(10, 5, 0) dot vec(2, 3, 0) = 20 + 15 + 0 = 35$ Joules.

  *Solution 1.11*:
  The portfolio vector is $bold(p) = vec(100, 50)$ and price vector is $bold(c) = vec(150, 300)$.
  Total value $= bold(p) dot bold(c) = 100(150) + 50(300) = 15000 + 15000 = 30000$.

  *Solution 1.12*:
  $bold(v) dot bold(1) = 1(1) + 0(1) + 1(1) + 1(1) = 3$.
  Modulo 2, $3 equiv 1$. This implies there is an odd number of 1s in the vector, which could be used as a simple parity check.

  *Solution 1.13*:
  $10 vec(1, 2) - vec(3, 4) = vec(10, 20) - vec(3, 4) = vec(7, 16)$.

  *Solution 1.14*:
  Let $hat(bold(y)) = ( (bold(y) dot bold(u)) / (bold(u) dot bold(u)) ) bold(u)$ and $bold(z) = bold(y) - hat(bold(y))$.
  Compute $bold(z) dot bold(u) = (bold(y) - hat(bold(y))) dot bold(u) = bold(y) dot bold(u) - hat(bold(y)) dot bold(u)$.
  $bold(z) dot bold(u) = bold(y) dot bold(u) - [ ( (bold(y) dot bold(u)) / (bold(u) dot bold(u)) ) bold(u) ] dot bold(u)$
  $bold(z) dot bold(u) = bold(y) dot bold(u) - ( (bold(y) dot bold(u)) / (bold(u) dot bold(u)) ) (bold(u) dot bold(u)) = bold(y) dot bold(u) - bold(y) dot bold(u) = 0$.
]

