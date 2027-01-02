/-- `README.md`, Layer 3, 3.10(a): the **base-point-free pencil trick**, exactness in the middle.
Let `B` be the base divisor of the pencil spanned by `s` and `t`, given by its two defining
properties: `s, t ∈ L(D − B)`, and no place `P` has both in `L(D − B − P)`. Then a pair
`(a, b) ∈ L(E)²` satisfies `s a + t b = 0` exactly when `(a, b) = (t c, −s c)` for some
`c ∈ L(E − D + B)`. (The second property excludes `s = t = 0`, a function field having places.) -/
theorem TauCetiRoadmap.CanonicalModelsAndGonality.pencilTrick_kernel_iff
    {k F : Type*} [Field k] [Field F] [Algebra k F]
    (hF : IsFunctionField k F) {D E B : Divisor k F} {s t : F}
    (hs : s ∈ riemannRochSpace (D - B)) (ht : t ∈ riemannRochSpace (D - B))
    (hB : ∀ P : Place k F, ¬ (s ∈ riemannRochSpace (D - B - WeilDivisor.ofPoint P) ∧
      t ∈ riemannRochSpace (D - B - WeilDivisor.ofPoint P)))
    {a b : F} (ha : a ∈ riemannRochSpace E) (hb : b ∈ riemannRochSpace E) :
    s * a + t * b = 0 ↔ ∃ c ∈ riemannRochSpace (E - D + B), a = t * c ∧ b = -(s * c) := by
  sorry

/-- `README.md`, Layer 3, 3.10(c): the **pencil trick in genus one**. On a function field of
genus one with exact constants, let `s, t ∈ L(D)` have no common base point (no place `P` has
both in `L(D − P)`), with `deg D ≥ 1`, and let either `deg E > deg D`, or `deg E = deg D` and
`E − D` not be principal. Then every element of `L(D + E)` is `s a + t b` with `a, b ∈ L(E)`. -/
theorem TauCetiRoadmap.CanonicalModelsAndGonality.pencilTrick_surjective_of_genus_eq_one
    {k F : Type*} [Field k] [Field F] [Algebra k F] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : genus k F = 1) {D E : Divisor k F} {s t : F}
    (hs : s ∈ riemannRochSpace D) (ht : t ∈ riemannRochSpace D)
    (hB : ∀ P : Place k F, ¬ (s ∈ riemannRochSpace (D - WeilDivisor.ofPoint P) ∧
      t ∈ riemannRochSpace (D - WeilDivisor.ofPoint P)))
    (hD : 1 ≤ Divisor.degree D)
    (hE : Divisor.degree D < Divisor.degree E ∨
      (Divisor.degree E = Divisor.degree D ∧ ∀ z : Fˣ, E - D ≠ Divisor.principal hF z))
    {f : F} (hf : f ∈ riemannRochSpace (D + E)) :
    ∃ a ∈ riemannRochSpace E, ∃ b ∈ riemannRochSpace E, f = s * a + t * b := by
  sorry
