### 1.4 The averaged quadrilateral inequality for commuting permutations

Let `K` be a linearly ordered field, `S` a finite nonempty set and `D : S × S → K` a symmetric
function, `D(x, y) = D(y, x)`, satisfying the quadrilateral inequality
`D(w, y) + D(x, z) ≤ D(w, x) + D(x, y) + D(y, z) + D(z, w)` for all `w, x, y, z ∈ S`. For a
permutation `σ` of `S` put `E(σ) = |S|⁻¹ Σ_(x ∈ S) D(x, σ x)`, the mean of `D` along `σ`.

- (i) `E(σ⁻¹) = E(σ)` for every permutation `σ`.
- (ii) Prove `averaged_quadrilateral_of_commute`: for commuting permutations `g, h` of `S`,
  `E(gh) + E(gh⁻¹) ≤ 2 E(g) + 2 E(h)`.
- (iii) If moreover `h² = 1`, then `gh⁻¹ = gh` and (ii) reads `E(gh) ≤ E(g) + E(h)`. Prove
  `averaged_quadrilateral_prod_le_sum`: for pairwise commuting involutions `h₁, …, h_k` of `S`,
  `E(h₁ ⋯ h_k) ≤ E(h₁) + ⋯ + E(h_k)` when `k ≥ 1`, and also when `k = 0` provided `D(x, x) = 0` for
  every `x`.
- (iv) Translations of a finite abelian group commute, so for `S` a finite abelian group and the
  translations by `a` and `b`, (ii) reads `E(a + b) + E(b − a) ≤ 2 E(a) + 2 E(b)`, where `E(a)` is
  the mean of `D(x, x + a)`; if `x + x = 0` for every `x`, (iii) reads `E(a + b) ≤ E(a) + E(b)`.
- (v) For a map `φ` of `S` into a CAT(0) pseudometric space, `D(x, y) = d(φ x, φ y)²` is symmetric
  and satisfies the quadrilateral inequality (1.3, direction ⇒: Reshetnyak's inequality with
  `2 d(w, x) d(y, z) ≤ d(w, x)² + d(y, z)²`), with `K = ℝ`; so (i)–(iv) hold for the energies
  `σ ↦ |S|⁻¹ Σ_x d(φ x, φ(σ x))²`.

(Proved here.)

Route. (i) Reindex the sum along `σ` (`Equiv.sum_comp`) and use the symmetry of `D`. (ii) Apply
the quadrilateral inequality to the four points `x, g x, gh x, h x` and sum over `x ∈ S`. The
diagonal from `x` to `gh x` sums to `|S| E(gh)`; the diagonal from `g x` to `h x`, reindexed along
`g`, sums to `|S| E(h g⁻¹)`, which is `|S| E(gh⁻¹)` by (i), as `(gh⁻¹)⁻¹ = h g⁻¹`. The sides from `x` to `g x` and from `h x` to `x` sum to `|S| E(g)` and `|S| E(h)`;
the side from `g x` to `gh x = hg x` sums, reindexed along `g`, to `|S| E(h)`, and the side from
`gh x` to `h x`, reindexed along `h`, to `|S| E(g)`, by symmetry. Divide by `|S|`. (iii) `h⁻¹ = h`;
induction on `k`, splitting off `h₁`, which commutes with `h₂ ⋯ h_k`; the case `k = 1` is an
equality, and for `k = 0`, `E(1)` is the mean of `D(x, x)`. (iv) `x ↦ x + a` and `x ↦ x + b`
commute, their composite with the inverse of the second is `x ↦ x + (a − b)`, and
`E(a − b) = E(b − a)` by (i). (v) 1.3.

**Checks.**

- *Commutation is needed.* On the three points `0, 1, 2` of `ℝ` with `D` the squared distance, the
  transpositions `g = (0 1)` and `h = (1 2)` are involutions with `E(g) = E(h) = 2/3`, while `gh`
  is a 3-cycle with `E(gh) = (1 + 1 + 4)/3 = 2 > 4/3 = E(g) + E(h)`.
- *Equality on the square.* On the corners of the unit square in `ℝ²`, with `D` the squared
  distance and `g, h` the two coordinate flips, `E(g) = E(h) = 1` and `E(gh) = 2`: (ii) and (iii)
  are equalities.
- *The empty product.* `D ≡ 1` is symmetric and satisfies the quadrilateral inequality (`2 ≤ 4`),
  but `E(1) = 1 > 0`, the empty sum: the case `k = 0` needs `D(x, x) = 0`.

*Needs:* 1.3 (the quadrilateral inequality, for (v)); Mathlib `Equiv.sum_comp`, `Finset.expect`.
