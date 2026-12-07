# Chapter 1: Introduction to Vectors

## 1.1 What is a Vector?

In physics, a vector is often described as a quantity that has both magnitude and direction, such as velocity or force. In computer science, a vector can be thought of as an ordered list of numbers. In linear algebra, we generalize these concepts.

A **vector** in $\mathbb{R}^n$ is an ordered $n$-tuple of real numbers:
$$ \mathbf{v} = \begin{bmatrix} v_1 \ v_2 \ \vdots \ v_n \end{bmatrix} $$

## 1.2 Vector Addition and Scalar Multiplication

Two fundamental operations define how vectors interact:

**Vector Addition:**
If $\mathbf{u}$ and $\mathbf{v}$ are vectors in $\mathbb{R}^n$, their sum is obtained by adding corresponding components:
$$ \mathbf{u} + \mathbf{v} = \begin{bmatrix} u_1 + v_1 \ u_2 + v_2 \ \vdots \ u_n + v_n \end{bmatrix} $$

**Scalar Multiplication:**
If $c$ is a scalar (a real number) and $\mathbf{v}$ is a vector, the scalar multiple $c\mathbf{v}$ is obtained by multiplying each component of $\mathbf{v}$ by $c$:
$$ c\mathbf{v} = \begin{bmatrix} cv_1 \ cv_2 \ \vdots \ cv_n \end{bmatrix} $$

## 1.3 The Dot Product

The dot product (or inner product) of two vectors $\mathbf{u}$ and $\mathbf{v}$ in $\mathbb{R}^n$ is a scalar defined as:
$$ \mathbf{u} \cdot \mathbf{v} = u_1v_1 + u_2v_2 + \dots + u_nv_n $$

The dot product is intimately connected to the geometry of vectors, relating to lengths and angles. Specifically, the length (or norm) of a vector $\mathbf{v}$ is given by:
$$ \|\mathbf{v}\| = \sqrt{\mathbf{v} \cdot \mathbf{v}} $$
