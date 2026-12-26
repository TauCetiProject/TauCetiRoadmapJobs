### 1.4 The lattice form of Fano's theorem

Let `M` be an abelian group and `𝓛` a set of subgroups of `M` that is closed under intersection
and sum and under halving: `2x ∈ S` implies `x ∈ S` for every `S ∈ 𝓛` and `x ∈ M`. Then for all
`X, A, B, D ∈ 𝓛` the two inclusions below hold (`fano_le_of_halving`):

    X ∩ (A + B + D) ⊆ (X + A) ∩ (B + D) + (X + B) ∩ (D + A) + (X + D) ∩ (A + B)
    (X ∩ A + B ∩ D) ∩ (X ∩ B + D ∩ A) ∩ (X ∩ D + A ∩ B) ⊆ X + A ∩ B ∩ D

The second inclusion is the first read in the order dual. The submodules of a module over a ring
in which `2` is a unit form such a family; so do the subspaces of a left vector space `V` over a
division ring `K` in which `2 ≠ 0`, and the subgroups of a finite abelian group of odd order.

**Checks.**
- Halving cannot be dropped. In `𝔽₂³`, and in `ℤ³`, where doubling is injective, let `A, B, D`
  be the coordinate lines and `X` the line of `(1, 1, 1)`. Then `X ∩ (A + B + D) = X`, while the
  three meets on the right are spanned by `(0, 1, 1)`, `(1, 0, 1)` and `(1, 1, 0)`; their sum is
  the subgroup of vectors with even coordinate sum, which contains `2·(1, 1, 1)` and not
  `(1, 1, 1)`.
- The dual fails over `𝔽₂` for the coordinate planes `A = {x₁ = 0}`, `B = {x₂ = 0}`,
  `D = {x₃ = 0}` and the plane `X = {x₁ + x₂ + x₃ = 0}`: the three sums on the left are the planes
  `x₂ = x₃`, `x₁ = x₃` and `x₁ = x₂`, which meet in the line of `(1, 1, 1)`, not contained in
  `X + A ∩ B ∩ D = X`. Over `ℚ` the same sums are the planes `x₂ + x₃ = 0`, `x₁ + x₃ = 0` and
  `x₁ + x₂ = 0`, which meet in `0`.
- Agreement with 1.3. Let `V` have rank 3 over a division ring with `2 ≠ 0`, and let
  `X, A, B, D` be the lines of four points of `ℙ K V`, no three collinear. The three meets on the
  right of the first inclusion are the lines of the diagonal points of the quadrangle; by 1.3
  they are not collinear, so their sum is `V` and contains `X`.

*Needs:* Mathlib `AddSubgroup`, `AddSubgroup.mem_sup`.

*Route.* If `x ∈ X` and `x = a + b + d` with `a ∈ A`, `b ∈ B`, `d ∈ D`, the elements
`x − a = b + d`, `x − b = d + a` and `x − d = a + b` lie in the three meets on the right of the
first inclusion and sum to `2x`. If `x = a + v = b + w = d + z` with `a ∈ X ∩ A`, `v ∈ B ∩ D`,
`b ∈ X ∩ B`, `w ∈ D ∩ A`, `d ∈ X ∩ D` and `z ∈ A ∩ B`, the element `y = 2x − a − b − d` equals
`w + z − a ∈ A`, `v + z − b ∈ B` and `v + w − d ∈ D`, so `2x = (a + b + d) + y` lies in
`X + A ∩ B ∩ D`. In both cases the right side belongs to `𝓛`, and halving gives `x`.
