# Complete Human-Readable Proof — The Cap Set Problem

**Theorem (Ellenberg–Gijswijt, 2016):** Every cap set $A \subseteq \mathbb{F}_3^n$ (a subset containing no three distinct elements in arithmetic progression) satisfies

```math
|A| \le 3 \cdot c^n, \qquad c = \inf_{0 < t < 1} \frac{1 + t + t^2}{t^{2/3}} \approx 2.75510461 < 3.
```

---

## 1. Characterization of 3-Term Arithmetic Progressions in $\mathbb{F}_3^n$

In $\mathbb{F}_3$, $2 \equiv -1 \pmod 3$, so $x + z = 2y \iff x + y + z = 0$. Furthermore, if $x + y + z = 0$ and any two of $x, y, z$ coincide (say $x = y$), then $2x + z = 0 \implies z = -2x = x$, forcing $x = y = z$. Hence $A \subseteq \mathbb{F}_3^n$ is a cap set if and only if for all $x, y, z \in A$:

```math
x + y + z = 0 \iff x = y = z.
```

---

## 2. Slice Rank and the Diagonal Tensor Lemma (Tao, 2016)

Let $\mathbb{F}$ be a field and $A$ a finite set. A 3-tensor $T : A^3 \to \mathbb{F}$ has **slice rank 1** if it is nonzero and factors as $f(x)g(y, z)$, $f(y)g(x, z)$, or $f(z)g(x, y)$. The **slice rank** $\operatorname{sr}(T)$ is the minimum number of slice-rank-1 tensors summing to $T$.

**Lemma (Diagonal Tensor Lemma):** For $\delta(x, y, z) = \mathbf{1}_{x = y = z}$ on $A^3$, $\operatorname{sr}(\delta) = |A|$.

*Proof.* The upper bound $\operatorname{sr}(\delta) \le |A|$ follows from $\delta(x, y, z) = \sum_{a \in A} \mathbf{1}_{x=a}\mathbf{1}_{y=z=a}$.

For the lower bound, write $\delta$ as a sum of $r = r_1 + r_2 + r_3$ slices:

```math
\delta(x, y, z) = \sum_{i=1}^{r_1} f_i(x) g_i(y, z) + \sum_{j=1}^{r_2} h_j(y) p_j(x, z) + \sum_{k=1}^{r_3} q_k(z) s_k(x, y).
```

Let $W \subseteq \mathbb{F}^A$ be the subspace of functions $v : A \to \mathbb{F}$ satisfying $\sum_{x \in A} v(x) f_i(x) = 0$ for all $1 \le i \le r_1$. Then $\dim W \ge |A| - r_1$. Putting a basis of $W$ in reduced row-echelon form yields a vector $v \in W$ whose support size satisfies $|\operatorname{supp}(v)| \ge \dim W \ge |A| - r_1$.

Contracting the first coordinate of $\delta$ against $v$ gives the $|A| \times |A|$ diagonal matrix $M(y, z) = \sum_{x \in A} v(x)\delta(x, y, z) = v(y)\mathbf{1}_{y=z}$, whose rank is $|\operatorname{supp}(v)| \ge |A| - r_1$. On the other hand, since $v \in W$, the first sum vanishes under contraction, leaving $M$ as a sum of $r_2 + r_3$ rank-1 matrices, so $\operatorname{rank}(M) \le r_2 + r_3$. Thus $|A| - r_1 \le r_2 + r_3$, i.e., $|A| \le r$. $\blacksquare$

---

## 3. Polynomial Representation and Degree Partition

Define $P \in \mathbb{F}_3[x_1, \dots, x_n, y_1, \dots, y_n, z_1, \dots, z_n]$ by

```math
P(x, y, z) = \prod_{i=1}^n \bigl(1 - (x_i + y_i + z_i)^2\bigr).
```

Because $1 - u^2 = \mathbf{1}_{u = 0}$ for all $u \in \mathbb{F}_3$, we have $P(x, y, z) = \mathbf{1}_{x + y + z = 0}$, which coincides with $\delta(x, y, z)$ on $A^3$. Expanding $P$ into monomials $x^\alpha y^\beta z^\gamma$ with $\alpha, \beta, \gamma \in \{0, 1, 2\}^n$, every monomial satisfies $|\alpha| + |\beta| + |\gamma| \le 2n$. By pigeonhole, at least one of $|\alpha|, |\beta|, |\gamma|$ is at most $2n/3$. Grouping by that low-degree monomial gives:

```math
|A| = \operatorname{sr}(\delta) = \operatorname{sr}(P|_{A^3}) \le 3 M_n, \qquad M_n = \bigl|\{\alpha \in \{0, 1, 2\}^n : |\alpha| \le 2n/3\}\bigr|.
```

---

## 4. Chernoff Optimization

For every $t \in (0, 1)$:

```math
M_n \le \sum_{\alpha \in \{0, 1, 2\}^n} t^{|\alpha| - 2n/3} = \left(\frac{1 + t + t^2}{t^{2/3}}\right)^n.
```

Setting $\frac{d}{dt}\bigl((1 + t + t^2)t^{-2/3}\bigr) = 0$ gives $4t^2 + t - 2 = 0$, whose positive root $t^* = \frac{\sqrt{33} - 1}{8} \approx 0.59307033$ yields $|A| \le 3 \cdot (2.75510461)^n$. $\blacksquare$
