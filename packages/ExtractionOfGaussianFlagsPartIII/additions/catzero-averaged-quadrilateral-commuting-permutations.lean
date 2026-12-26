/-- 1.4 The averaged quadrilateral inequality for commuting permutations. Let `D` be a symmetric
function on a finite nonempty set `S`, with values in a linearly ordered field `K`, satisfying the
quadrilateral inequality, and write `E(σ) = 𝔼_x D(x, σ x)` for a permutation `σ` of `S`. For
commuting permutations `g, h`, `E(gh) + E(gh⁻¹) ≤ 2 E(g) + 2 E(h)`. -/
theorem averaged_quadrilateral_of_commute {K S : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Fintype S] [Nonempty S] {D : S → S → K}
    (hsymm : ∀ x y, D x y = D y x)
    (hquad : ∀ w x y z, D w y + D x z ≤ D w x + D x y + D y z + D z w)
    {g h : Equiv.Perm S} (hgh : Commute g h) :
    Finset.univ.expect (fun x => D x ((g * h) x)) +
        Finset.univ.expect (fun x => D x ((g * h⁻¹) x)) ≤
      2 * Finset.univ.expect (fun x => D x (g x)) +
        2 * Finset.univ.expect (fun x => D x (h x)) := sorry

/-- 1.4(iii) Under the hypotheses of `averaged_quadrilateral_of_commute`, the mean `E` along a
product of pairwise commuting involutions `h₁, …, h_k` is at most the sum of the means along the
factors, for `k ≥ 1`, and also for `k = 0` when `D` vanishes on the diagonal. -/
theorem averaged_quadrilateral_prod_le_sum {K S : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Fintype S] [Nonempty S] {D : S → S → K}
    (hsymm : ∀ x y, D x y = D y x)
    (hquad : ∀ w x y z, D w y + D x z ≤ D w x + D x y + D y z + D z w)
    (l : List (Equiv.Perm S)) (hcomm : l.Pairwise Commute) (hinv : ∀ h ∈ l, h * h = 1)
    (hl : l ≠ [] ∨ ∀ x, D x x = 0) :
    Finset.univ.expect (fun x => D x (l.prod x)) ≤
      (l.map fun h => Finset.univ.expect (fun x => D x (h x))).sum := sorry
