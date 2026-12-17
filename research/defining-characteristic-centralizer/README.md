# A quantitative centralizer bound in defining characteristic

Let $P$ be a nontrivial finite $p$-subgroup of
$\mathrm{PSL}(n,\mathbf F_q)$ with $\operatorname{char}\mathbf F_q=p$.
Then its centralizer has order at least $q^{\lceil n/|P|\rceil}$.
The argument gives explicit commuting transvections.

The scalar kernel of $\mathrm{SL}\to\mathrm{PSL}$ has order prime
to $p$. A Sylow $p$-subgroup of the inverse image of $P$ therefore
maps isomorphically to $P$. Use this lift to act on
$V=\mathbf F_q^n$. Let $D$ be the span of the differences
$hv-v$ for $h\in P$, $v\in V$. The action is nontrivial, so $D\ne0$.

The finite $p$-group orbit count on $D$ gives a nonzero fixed
vector $u$. Each linear functional $\lambda$ on $V/D$ lifts to
a $P$-invariant functional on $V$ vanishing at $u$. The map
$v\mapsto v+\lambda(v)u$ has determinant one and centralizes the
lift of $P$. It has determinant one because its action on the line
of $u$ and on the quotient by that line are both the identity.
Distinct functionals give distinct matrices and distinct projective
images, since every one of the matrices fixes the same nonzero $u$.

Let $d=\dim(V/D)$. Lifts of a basis of $V/D$ generate $V$ as a
$P$-module. Indeed, if their generated submodule is $W$, then
$(V/W)_P=0$. If $V/W\ne0$, the $p$-group orbit count applied to
its dual gives a nonzero invariant functional on $V/W$, which
factors through its coinvariant quotient. This is a contradiction.
The $P$-orbits of the $d$ lifts contain at most $d|P|$ vectors, so
$d|P|\ge n$. This gives at least $q^d$ projective centralizer elements.

Lean verifies the commutation and injectivity of the transvections
in Transvections.lean. The counting and determinant arguments above
are written proofs. For a chain of finite projective special linear
groups in this characteristic with unbounded degrees, a fixed
nontrivial finite $p$-subgroup must therefore have infinite centralizer
in the union. The general finite-subgroup question remains open here.

In the final step of Kuzucuoğlu’s Lemma 3, an extension of a fixed-space
automorphism by the identity on a vector-space complement need not
centralize $P$. Run python3 replay.py to see the obstruction over
$\mathbf F_2^3$. The action is $I+E_{12}$, and the proposed automorphism
swaps $e_1$ with $e_3$ and fixes $e_2$. The two orders of composition
send $e_2$ to $(0,1,1)$ and $(1,1,0)$. The same replay checks four
distinct commuting transvections on all eight vectors.

This proof and replay were developed in Codex using GPT-6 and are
shared under CC BY 4.0.

[Kuzucuoğlu, Lemma 3](https://elib.sfu-kras.ru/bitstream/2311/33620/4/Kuzucuoglu.pdf#page=2) · [Hartley, Theorem B and Proposition C](https://doi.org/10.1017/S1446788700032468) · [Kourovka 13.7 and prior reductions](https://github.com/lean4human/L4H-20261217-142419-2F23-FiniteSubgroupCentralizerLinearity/issues/2)
