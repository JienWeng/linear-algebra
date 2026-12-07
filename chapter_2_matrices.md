# Chapter 2: Matrices and Matrix Operations

## 2.1 What is a Matrix?

A **matrix** is a rectangular array of numbers, symbols, or expressions, arranged in rows and columns. An $m 	imes n$ matrix $A$ has $m$ rows and $n$ columns:
$$ A = \begin{bmatrix} a_{11} & a_{12} & \dots & a_{1n} \ a_{21} & a_{22} & \dots & a_{2n} \ \vdots & \vdots & \ddots & \vdots \ a_{m1} & a_{m2} & \dots & a_{mn} \end{bmatrix} $$

## 2.2 Matrix Addition and Scalar Multiplication

Similar to vectors, matrices of the same size can be added together by adding their corresponding entries. They can also be multiplied by a scalar by multiplying every entry by that scalar.

## 2.3 Matrix Multiplication

Matrix multiplication is a more complex operation. If $A$ is an $m 	imes n$ matrix and $B$ is an $n 	imes p$ matrix, their product $C = AB$ is an $m 	imes p$ matrix.

The entry $c_{ij}$ of the product matrix $C$ is calculated by taking the dot product of the $i$-th row of $A$ and the $j$-th column of $B$:
$$ c_{ij} = \sum_{k=1}^n a_{ik}b_{kj} $$

**Note:** Matrix multiplication is *not* commutative in general, meaning $AB 
eq BA$.

## 2.4 The Transpose

The transpose of a matrix $A$, denoted as $A^T$, is formed by swapping the rows and columns of $A$. If $A$ is an $m 	imes n$ matrix, $A^T$ is an $n 	imes m$ matrix.
