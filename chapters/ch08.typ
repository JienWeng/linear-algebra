#import "../lib.typ": *

= Singular Value Decomposition (SVD)

== The Geometry of the SVD: Rotate, Stretch, Rotate

=== Motivation and Context

In Chapter 7, we learned that symmetric matrices can be diagonalized into a set of orthogonal directions and scaling factors. But what about matrices that are not symmetric? Or matrices that are not even square? Does a $500 times 200$ matrix representing a database of customers and products have a "characteristic structure"?

The *Singular Value Decomposition (SVD)* is the answer. It is often called the "pinnacle" of linear algebra because it generalizes the spectral theorem to *every* matrix, regardless of its shape or properties. 

Geometrically, the SVD tells us that any linear transformation, no matter how complex, can be broken down into three simple steps: a rotation in the domain, a scaling along the principal axes, and a final rotation in the codomain. This decomposition reveals the fundamental rank, the noise level, and the most important directions of any dataset.

=== Definitions

#definition(title: "Singular Values")[
  Let $A$ be an $m times n$ matrix. The *singular values* of $A$ are the square roots of the eigenvalues of $A^T A$, denoted by $sigma_1, sigma_2, dots, sigma_n$. By convention, they are arranged in descending order: $sigma_1 >= sigma_2 >= dots >= sigma_n >= 0$.
]

#definition(title: "The Singular Value Decomposition")[
  Every $m times n$ matrix $A$ of rank $r$ can be factored as:
  $ A = U Sigma V^T $
  where:
  1. $U$ is an $m times m$ orthogonal matrix (columns are *left singular vectors*).
  2. $V$ is an $n times n$ orthogonal matrix (columns are *right singular vectors*).
  3. $Sigma$ is an $m times n$ "diagonal" matrix containing the singular values $sigma_1, dots, sigma_r$ on the diagonal.
]

=== Concrete Examples

*Example 8.1* (Step-by-Step Walkthrough: Finding the SVD). 
*Problem*: Find the Singular Value Decomposition of $A = mat(1, 1; 0, 1)$.

*Step 1: Compute $A^T A$ and its eigenvalues (to find $V$ and $Sigma$)*.
$ A^T A = mat(1, 0; 1, 1) mat(1, 1; 0, 1) = mat(1, 1; 1, 2) $.
The characteristic polynomial is $(1-lambda)(2-lambda) - 1 = lambda^2 - 3 lambda + 1 = 0$.
The roots are $lambda_1 = (3 + sqrt(5))/2$ and $lambda_2 = (3 - sqrt(5))/2$.
The singular values are $sigma_1 = sqrt(lambda_1) approx 1.618$ and $sigma_2 = sqrt(lambda_2) approx 0.618$.
The matrix $Sigma = mat(1.618, 0; 0, 0.618)$.
Finding the unit eigenvectors for $A^T A$ gives us the columns of $V$.

*Step 2: Find the left singular vectors (to find $U$)*.
We use the relation $A bold(v)_i = sigma_i bold(u)_i$. Therefore, $bold(u)_i = (1/sigma_i) A bold(v)_i$.
Once we have $bold(u)_1$ and $bold(u)_2$, we assemble them into the orthogonal matrix $U$.

*Conclusion*: We have assembled $A = U Sigma V^T$, breaking a shear transformation into a rotation ($V^T$), a stretch ($Sigma$), and another rotation ($U$).

=== Theorems and Proofs

#theorem(title: "The SVD Theorem")[
  Every matrix $A$ has an SVD. The number of non-zero singular values equals the rank of $A$.
]

#proof[
  _Strategy_: We will mathematically construct the pieces of the SVD ($U, Sigma, V$) for any arbitrary $m times n$ matrix $A$. The magic relies entirely on the properties of symmetric matrices.

  *Step 1: Construct the V matrix*.
  Consider the matrix $A^T A$. Since $(A^T A)^T = A^T (A^T)^T = A^T A$, this new matrix is perfectly symmetric. By the Spectral Theorem (Chapter 7), any symmetric matrix has real eigenvalues and can be orthogonally diagonalized.
  Therefore, $A^T A$ has $n$ orthonormal eigenvectors $bold(v)_1, bold(v)_2, dots, bold(v)_n$. These vectors form the columns of our orthogonal matrix $V$.
  The corresponding eigenvalues $lambda_1, dots, lambda_n$ are all non-negative (because $||A bold(v)_i||^2 = (A bold(v)_i)^T A bold(v)_i = bold(v)_i^T A^T A bold(v)_i = lambda_i ||bold(v)_i||^2 >= 0$).

  *Step 2: Construct the $Sigma$ matrix*.
  Since the eigenvalues are non-negative, we can safely take their square roots. We define the singular values as $sigma_i = sqrt(lambda_i)$.
  Assume there are exactly $r$ non-zero singular values. We place these $r$ values on the main diagonal of a new $m times n$ matrix, padding the rest with zeros. This is our matrix $Sigma$.

  *Step 3: Construct the U matrix*.
  We need an orthogonal basis for $RR^m$. For the first $r$ vectors (where $sigma_i > 0$), we define:
  $ bold(u)_i = 1/sigma_i A bold(v)_i $
  Are these vectors orthogonal? Let's check their dot product:
  $ bold(u)_i dot bold(u)_j = (1/sigma_i A bold(v)_i)^T (1/sigma_j A bold(v)_j) = 1/(sigma_i sigma_j) bold(v)_i^T (A^T A) bold(v)_j = 1/(sigma_i sigma_j) bold(v)_i^T (lambda_j bold(v)_j) $
  Since $bold(v)_i$ and $bold(v)_j$ are orthogonal eigenvectors of $V$, their dot product is 0 when $i != j$. Thus, the $bold(u)_i$ vectors are orthogonal.
  If we compute their norm when $i=j$, we get $lambda_i / (sigma_i sigma_i) = lambda_i / lambda_i = 1$. They are orthonormal!
  If $r < m$, we simply use the Gram-Schmidt process to find $m-r$ more orthonormal vectors to complete the basis for $RR^m$. These form the columns of $U$.

  *Conclusion*.
  We have constructed $U, Sigma,$ and $V$. By definition, $A bold(v)_i = sigma_i bold(u)_i$. Because $V$ is an orthogonal matrix, $V^T = V^{-1}$. Thus, $A V = U Sigma$, which gives us the final factorization $A = U Sigma V^T$.
]

#check_point[
  If $A$ is a $3 times 2$ matrix, what are the dimensions of $U, Sigma$, and $V$?
]

#check_point[
  Why are the singular values of an orthogonal matrix $Q$ all equal to 1? (Hint: compute $Q^T Q$).
]

=== Application: Data Science — Image Compression

*Context*: High-resolution images contain millions of pixels, but much of that data is redundant. We can use SVD to "compress" the image by keeping only the most important singular values.

*Mathematical formulation*: We write $A$ as a sum of rank-1 matrices:
$ A = sigma_1 bold(u)_1 bold(v)_1^T + sigma_2 bold(u)_2 bold(v)_2^T + dots + sigma_r bold(u)_r bold(v)_r^T $
To compress, we keep only the first $k$ terms (where $k << r$).

*Interpretation*: The first few singular values capture the main features (edges, large shapes), while the later ones capture fine details and noise. By discarding the small $sigma_i$, we save storage space while keeping the image recognizable.

=== Illustrations

#figure(
  canvas({
    import draw: *
    set-style(mark: (end: ">", size: 0.2))
    
    // Domain Circle
    grid((-1,-1), (1,1), stroke: gray.lighten(80%))
    circle((0,0), radius: 1, stroke: blue)
    line((0,0), (1,0), stroke: blue, name: "v1")
    line((0,0), (0,1), stroke: red, name: "v2")
    content((0, -1.5), [Unit Circle in $RR^n$])

    // Arrow Sigma
    translate((3, 0))
    line((0, 0), (1, 0), mark: (end: ">"))
    content((0.5, 0.3), $Sigma$)

    // Codomain Ellipse
    translate((3, 0))
    grid((-2,-2), (2,2), stroke: gray.lighten(80%))
    // Ellipse: A = [2, 0; 0, 0.5] rotated
    rotate(30deg)
    line((0,0), (2,0), stroke: blue, name: "u1")
    line((0,0), (0,0.5), stroke: red, name: "u2")
    // Draw ellipse via scale and circle
    scale(x: 2, y: 0.5)
    circle((0,0), radius: 1, stroke: purple)
    
    set-transform(none)
    content((6, -1.5), [Action of $A$: Ellipse in $RR^m$])
  }),
  caption: [The Geometry of SVD: A matrix $A$ maps the unit sphere to an ellipsoid. The semi-axes of the ellipsoid are the singular values $sigma_i$ in the directions $bold(u)_i$.]
)

== Principal Component Analysis (PCA)

=== Motivation and Context

In modern data science, we are often overwhelmed by "The Curse of Dimensionality"—datasets with hundreds of features for every observation. How do we find the "signal" in all that "noise"?

*Principal Component Analysis (PCA)* is the most widely used technique for dimensionality reduction. It uses the SVD to find the directions (principal components) along which the data varies the most. By projecting the data onto these few directions, we can visualize complex structures in 2D or 3D and speed up machine learning algorithms.

=== Definitions

#definition(title: "Covariance Matrix")[
  For a centered data matrix $X$ (where rows are observations and columns are features), the covariance matrix is $S = (1/(n-1)) X^T X$.
]

#definition(title: "Principal Components")[
  The principal components of the data are the eigenvectors of $X^T X$, which are the right singular vectors $bold(v)_i$ from the SVD of $X$.
]

=== Concrete Examples

*Example 8.1* (Customer Segmentation). A streaming service has data on 1000 users and 50 movie genres. 
The SVD of this $1000 times 50$ matrix $X$ reveals:
- $bold(v)_1$ might represent "Action vs. Drama" preference.
- $bold(v)_2$ might represent "Animation vs. Documentary."
By keeping only the first two components, the service can plot all 1000 users on a 2D map to see which "clusters" of fans exist.

#check_point[
  If the first two singular values of a data matrix are $sigma_1 = 50$ and $sigma_2 = 48$, and the third is $sigma_3 = 2$, what percentage of the total variance is captured by the first two components? (Variance is proportional to $sigma_i^2$).
]

=== Application: Finance — Risk Factors

#check_point[
  If the first singular value $sigma_1$ is 100 and the second $sigma_2$ is 1, which direction is more important for representing the data?
]

== Exercises

*Exercise 8.1* (Calculation). Find the singular values of $A = mat(3, 0; 0, -2)$.

*Exercise 8.2* (Rank). A matrix $A$ has singular values $5, 3, 0, 0, 0$. What is the rank of $A$?

*Exercise 8.3* (Invertibility). Prove that a square matrix $A$ is invertible if and only if all its singular values are non-zero.

*Exercise 8.4* (SVD of Transpose). If $A = U Sigma V^T$, find the SVD of $A^T$.

*Exercise 8.5* (Geometry). An $m times n$ matrix $A$ maps the unit sphere in $RR^n$ to an ellipsoid in $RR^m$. What are the lengths of the principal axes of this ellipsoid?

*Exercise 8.6* (Reduced SVD). If $A$ is $100 times 100$ but has rank 2, how many columns of $U$ and $V$ do we actually need to represent $A$?

*Exercise 8.7* (Recommender Systems). Suppose a user-movie ratings matrix $A$ has millions of entries but its rank is exactly 3. What does this geometrically imply about the "complexity" of human movie preferences in this specific dataset?

*Exercise 8.8* (Computer Science - Compression). An image is represented as a $1000 times 1000$ matrix (1,000,000 numbers). If we compress this image using SVD by keeping only the first $k=50$ singular values, how many numbers must we store in total for the compressed representation?

*Exercise 8.9* (Data Science - PCA Variance). In PCA, the total variance of the data is proportional to the sum of the squares of the singular values ($sum sigma_i^2$). If a centered dataset has singular values $sigma_1 = 10$, $sigma_2 = 5$, and $sigma_3 = 1$, what percentage of the total variance is captured by the first principal component alone?

*Exercise 8.10* (Challenge). Show that the largest singular value $sigma_1$ is equal to the maximum value of $||A bold(x)|| / ||bold(x)||$ over all non-zero $bold(x)$. This is called the *operator norm* of $A$.

*Exercise 8.11* (n-Dimensions - SVD Expansion). Let $A$ be an $m times n$ matrix with SVD $A = U Sigma V^T$. Prove that $A$ can be written as the sum of $r$ rank-one matrices: $A = sum_{i=1}^r sigma_i bold(u)_i bold(v)_i^T$, where $r$ is the rank of $A$.

*Exercise 8.12* (Proving - Pseudoinverse). The *Moore-Penrose Pseudoinverse* of $A$ is defined as $A^dagger = V Sigma^dagger U^T$, where $Sigma^dagger$ is formed by taking the reciprocal of each non-zero singular value and transposing. Prove that $A A^dagger A = A$.

== Solutions to Check Points

#solution_box[
  *Solution to CP 8.1*:
  For an $m times n$ matrix $A$, $U$ is $m times m$, $Sigma$ is $m times n$, and $V$ is $n times n$.
  For a $3 times 2$ matrix:
  - $U$: $3 times 3$
  - $Sigma$: $3 times 2$
  - $V$: $2 times 2$

  *Solution to CP 8.2*:
  The singular values are the square roots of the eigenvalues of $Q^T Q$.
  By the definition of an orthogonal matrix, $Q^T Q = I$.
  The eigenvalues of $I$ are all exactly 1.
  Therefore, all singular values of any orthogonal matrix are exactly 1.

  *Solution to CP 8.3*:
  The first singular value $sigma_1$ corresponds to the direction of maximum scaling (the first principal component). Since $sigma_1 = 100$ is much larger than $sigma_2 = 1$, the first direction captures almost all of the "signal" in the data.

  *Solution to CP 8.4 (PCA Variance)*:
  Variance is proportional to $sigma_i^2$.
  - $sigma_1^2 = 50^2 = 2500$
  - $sigma_2^2 = 48^2 = 2304$
  - $sigma_3^2 = 2^2 = 4$
  Total variance $= 2500 + 2304 + 4 = 4808$.
  Captured variance (first two) $= (2500 + 2304) / 4808 = 4804 / 4808 approx 99.92%$.
  Thus, 2 components capture almost 100% of the information.
]

== Solutions to Chapter 8

#solution_box[
  *Solution 8.1*: $A^T A = mat(9, 0; 0, 4)$. Eigenvalues are 9 and 4. Singular values are $sqrt(9)=3$ and $sqrt(4)=2$.
  
  *Solution 8.2*: Rank = number of non-zero singular values $= 2$.
  
  *Solution 8.3*: $text("det")(A^T A) = (text("det") A)^2 = sigma_1^2 sigma_2^2 dots sigma_n^2$. $text("det") A != 0$ iff all $sigma_i != 0$.
  
  *Solution 8.4*: $A^T = (U Sigma V^T)^T = V Sigma^T U^T$. This is the SVD of $A^T$.

  *Solution 8.5*: The lengths of the principal axes are exactly the singular values $sigma_1, dots, sigma_n$.
  
  *Solution 8.6*: Only 2 columns each (the "Reduced SVD"). $A = sigma_1 bold(u)_1 bold(v)_1^T + sigma_2 bold(u)_2 bold(v)_2^T$.

  *Solution 8.7*: A rank of 3 implies that every user's complex preferences can be expressed as a simple linear combination of just 3 "fundamental" latent types of movie watchers (e.g., Action-lover, Comedy-lover, Drama-lover). The complexity of the dataset is incredibly low despite its size.
  
  *Solution 8.8*: The compressed matrix is $U_k Sigma_k V_k^T$. We need to store $U_k$ ($1000 times 50 = 50,000$ numbers), the diagonal of $Sigma_k$ ($50$ numbers), and $V_k$ ($1000 times 50 = 50,000$ numbers). Total: $100,050$ numbers. This is roughly 10% of the original $1,000,000$ numbers, a massive compression ratio!

  *Solution 8.9*: The total variance is proportional to $10^2 + 5^2 + 1^2 = 100 + 25 + 1 = 126$. The first principal component captures $sigma_1^2 = 100$. The percentage is $100 / 126 approx 79.37%$.

  *Solution 8.10*: $||A bold(x)||^2 = (U Sigma V^T bold(x)) dot (U Sigma V^T bold(x)) = (V^T bold(x))^T Sigma^2 (V^T bold(x))$. Let $bold(y) = V^T bold(x)$. Since $V$ is orthogonal, $||bold(y)|| = ||bold(x)||$. The maximum of $y^T Sigma^2 y / y^T y$ is the largest diagonal entry $sigma_1^2$.

  *Solution 8.11*:
  $A = U Sigma V^T$. Let $bold(u)_i$ be columns of $U$ and $bold(v)_i^T$ be rows of $V^T$.
  $Sigma$ is a diagonal matrix with $sigma_i$.
  $U Sigma = mat(sigma_1 bold(u)_1, sigma_2 bold(u)_2, dots, sigma_r bold(u)_r, 0, dots, 0)$.
  Multiplying by $V^T$ using the column-row rule:
  $A = (U Sigma) V^T = sum_{i=1}^r (sigma_i bold(u)_i) bold(v)_i^T = sum_{i=1}^r sigma_i bold(u)_i bold(v)_i^T$.

  *Solution 8.12*:
  $A A^dagger A = (U Sigma V^T)(V Sigma^dagger U^T)(U Sigma V^T)$.
  Using $V^T V = I$ and $U^T U = I$:
  $= U Sigma (V^T V) Sigma^dagger (U^T U) Sigma V^T = U (Sigma Sigma^dagger Sigma) V^T$.
  Since $Sigma$ is diagonal, $Sigma Sigma^dagger$ is an $m times m$ diagonal matrix with 1s at non-zero $sigma_i$ positions. Multiplying by $Sigma$ again returns $Sigma$.
  Thus, $U Sigma V^T = A$.
]
