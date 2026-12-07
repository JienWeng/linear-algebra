# Chapter 5: Eigenvalues and Eigenvectors

## 5.1 Introduction

When a matrix acts on a vector (by multiplication), it typically changes both the magnitude and the direction of the vector. However, for a given square matrix $A$, there often exist special vectors whose direction is unchanged by this transformation.

## 5.2 Definition

Let $A$ be an $n 	imes n$ matrix. A non-zero vector $\mathbf{x}$ is an **eigenvector** of $A$ if there exists a scalar $\lambda$ such that:
$$ A\mathbf{x} = \lambda\mathbf{x} $$

The scalar $\lambda$ is called an **eigenvalue** corresponding to the eigenvector $\mathbf{x}$.

## 5.3 Finding Eigenvalues

To find the eigenvalues of $A$, we rewrite the equation $A\mathbf{x} = \lambda\mathbf{x}$ as:
$$ (A - \lambda I)\mathbf{x} = \mathbf{0} $$
For this equation to have a non-trivial solution (since eigenvectors must be non-zero), the matrix $(A - \lambda I)$ must be non-invertible. This occurs if and only if its determinant is zero:
$$ \det(A - \lambda I) = 0 $$
This equation is called the **characteristic equation** of $A$. Solving it yields the eigenvalues $\lambda$.

## 5.4 Finding Eigenvectors

Once an eigenvalue $\lambda$ is found, the corresponding eigenvectors can be determined by solving the homogeneous system:
$$ (A - \lambda I)\mathbf{x} = \mathbf{0} $$
The set of all solutions to this system, together with the zero vector, forms a subspace called the **eigenspace** corresponding to $\lambda$.
