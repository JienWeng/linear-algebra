# Chapter 4: Vector Spaces and Subspaces

## 4.1 Definition of a Vector Space

A **vector space** $V$ over a field $F$ (usually the real numbers $\mathbb{R}$) is a set of objects called vectors, equipped with two operations: vector addition and scalar multiplication. These operations must satisfy ten axioms, including:
- Closure under addition: If $\mathbf{u}, \mathbf{v} \in V$, then $\mathbf{u} + \mathbf{v} \in V$.
- Closure under scalar multiplication: If $c \in F$ and $\mathbf{v} \in V$, then $c\mathbf{v} \in V$.
- Existence of a zero vector.
- Existence of additive inverses.

## 4.2 Subspaces

A **subspace** $H$ of a vector space $V$ is a subset of $V$ that is itself a vector space under the same operations. To verify that a subset $H$ is a subspace, we only need to check three conditions:
1. The zero vector of $V$ is in $H$.
2. $H$ is closed under vector addition.
3. $H$ is closed under scalar multiplication.

## 4.3 Linear Independence and Span

A set of vectors $\{\mathbf{v}_1, \mathbf{v}_2, \dots, \mathbf{v}_p\}$ is **linearly independent** if the vector equation:
$$ c_1\mathbf{v}_1 + c_2\mathbf{v}_2 + \dots + c_p\mathbf{v}_p = \mathbf{0} $$
has only the trivial solution $c_1 = c_2 = \dots = c_p = 0$.

The **span** of a set of vectors is the set of all possible linear combinations of those vectors.

## 4.4 Basis and Dimension

A **basis** for a vector space $V$ is a set of linearly independent vectors that spans $V$. The number of vectors in a basis is called the **dimension** of $V$.
