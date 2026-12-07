# Chapter 3: Systems of Linear Equations

## 3.1 Linear Equations

A linear equation in $n$ variables $x_1, x_2, \dots, x_n$ is an equation that can be written in the form:
$$ a_1x_1 + a_2x_2 + \dots + a_nx_n = b $$
where $a_1, \dots, a_n$ and $b$ are constants.

## 3.2 Systems of Linear Equations

A system of linear equations is a collection of one or more linear equations involving the same set of variables.

$$ \begin{aligned} a_{11}x_1 + a_{12}x_2 + \dots + a_{1n}x_n &= b_1 \ a_{21}x_1 + a_{22}x_2 + \dots + a_{2n}x_n &= b_2 \ \vdots \ a_{m1}x_1 + a_{m2}x_2 + \dots + a_{mn}x_n &= b_m \end{aligned} $$

## 3.3 Matrix Representation

We can represent this system compactly using matrix notation:
$$ A\mathbf{x} = \mathbf{b} $$
Where:
- $A$ is the $m 	imes n$ coefficient matrix.
- $\mathbf{x}$ is the column vector of variables.
- $\mathbf{b}$ is the column vector of constants.

## 3.4 Gaussian Elimination

Gaussian elimination is a systematic method for solving systems of linear equations. It involves performing elementary row operations on the augmented matrix $[A | \mathbf{b}]$ to transform it into row echelon form or reduced row echelon form, from which the solution can be easily read.

**Elementary Row Operations:**
1. Swap two rows.
2. Multiply a row by a non-zero scalar.
3. Add a multiple of one row to another row.
