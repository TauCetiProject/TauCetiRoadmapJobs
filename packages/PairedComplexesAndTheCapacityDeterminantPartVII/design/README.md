# Roadmap: paired complexes and the capacity determinant, part VII: cells, stocks, Galois worlds and scopes

**Summary.** The programme this roadmap serves ends in the statement that, for every abelian variety over a number field, the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient is the predicted one; LeadingTermsOfLFunctionsOfAbelianVarieties states it from named inputs, and it is reached through the later parts of this family that take their hypotheses from here: AnalyticRecurrencesAndWindowEstimates, CellCochainsAndColouredContractions, CollarsAndPairedDisksPartV, DisplacementAndTestsForFramesAndSharpPairsPartII, LatticeReadingsAndLocalLandingPartVI, PencilSectionsAndGlobalRoomCountsPartV, ProjectiveModelsForTheMissingOrderCriterionPartIII and RangeAndSharpnessOfCompactComparison. This roadmap proves none of those results. It builds the vocabulary in which their hypotheses are written.

Over the algebraic closure Q̄ of ℚ, with G = Gal(Q̄/ℚ), the roadmap builds the space Λ, the disjoint union of the places of Q̄ and of ℝ × G; its *cells*, cut out by totally imaginary Galois number fields, with their masses; the *elementary functions* 𝒫, the span of the cell indicators; the *admissible functions* 𝒮 on ℝ × G, smooth in time with exponential decay and locally constant in the Galois variable; and *weights*, linear functionals on 𝒫 and 𝒮 normalised by the cells. On these rest *stocks*: a small abelian monoidal category with a positive dimension function and a functor W from 𝒫 subject to sections, vanishing, entropy and sensor conditions, with filtrations indexed by points of base-point-free pencils of curves. Over a finite set S of primes it builds worlds, shapes and presentations of Galois groups of number fields, and finally test sites, plazas, rigs and scopes. These structures are hypotheses of the later parts; the roadmap asserts that weights, worlds and presentations exist, and nothing of the kind for stocks or scopes.

Its headline theorems:
- A function s on ℝ × G is admissible exactly when σ ↦ s(·, σ) is locally constant for the Krull topology and the family (s(·, σ))_σ is regular; the admissible functions form the real vector space 𝒮.
- If F ⊂ Q̄ is a totally imaginary Galois number field and v a place of F above p (a prime or ∞), then 1/#{places of F above p} = [F_v : ℚ_p]/[F : ℚ]. Weights exist: the integral against the normalised cell measure, the two integrals of s and e^t·s over ℝ × G, and energy 0.
- For a base-point-free pencil, the number of zeros of its first coordinate, counted through formal arcs, is the degree of its map to ℙ¹ over Q̄.
- For every finite set S of primes, the elements of G fixing every number field unramified outside S form the fixing group of ℚ_S, and every survey of a number field extends to a presentation by Gal(Q̄/j(K)), its quotient Gal(j(K)ℚ_S/j(K)) and the decomposition groups, j being the embedding of the survey.

GlobalFields gives the places of fields and their completions, and this roadmap adds to its Layer 0 the Galois action on places and the profinite space of places of an algebraic extension. AlgebraicCurves gives orders of vanishing at closed points, and this roadmap adds the description of them through formal arcs. ContinuousRankLatticesAndFiltrationsPartIII gives the metric on a lattice with a positive valuation; AlgebraicModuliForArithmeticGeometry gives ℙ¹ as the scheme of invertible quotients of O².

Below, Layer 1 builds cells, elementary and admissible functions and weights; Layer 2 positive dimension functions and the sections and vanishing conditions; Layer 3 base-point-free pencils, their degrees and slots; Layer 4 filtrations, sensors, the entropy law and stocks; Layer 5 Galois worlds, shapes and presentations; Layer 6 test sites, plazas, rigs and scopes.

## Conventions

- **Sources and status.** OAI26lib is the formal library of the OpenAI mathematics release (repository openai/math at commit a2bbc6f), machine-written and unrefereed, cited by file and declaration name in plain type, with SAC = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSDSpec/SAC and LAU = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSDSpec/Laurent. Those names are the library's, not Lean names of this roadmap. Each section carries a status. *Definitions*: the section only defines. *T1*: the route written is complete from the definitions, earlier sections, Mathlib, Tau Ceti and the cited sections of other roadmaps. *General statement*: a section stated at a generality wider than the library's declarations, which give instances of it. No statement here rests on a proof in OAI26lib; the comparisons and consequences drawn from the definitions are T1 with their routes.
- **Numbering.** Other roadmaps cite the sections of this one as §1–§23. Here the minor id is that number and every clause letter is kept, so §n(x) is L.n(x):

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | fields, places and cells; regular families and admissible functions; weights |
  | §§4–8 | 2.4–2.8 | valuation distance; iterated tensor products; positive dimension functions; sections; vanishing |
  | §§9–11 | 3.9–3.11 | curves and pencils; frames, sections and degree; free bases and slots |
  | §§12–15 | 4.12–4.15 | filtrations and flag expressions; sensors; entropy; stocks |
  | §§16–19 | 5.16–5.19 | worlds; modes and hues; shapes; surveys and presentations |
  | §§20–23 | 6.20–6.23 | test sites; dimensioned sites; plazas and rigs; scopes |

- **Ambient objects.** Q̄ is Mathlib's `AlgebraicClosure ℚ`, G = Gal(Q̄/ℚ) with the Krull topology (Mathlib `krullTopology`), η its Haar probability measure, λ Lebesgue measure on ℝ, 𝕋 = ℝ × G with λ × η, and Λ = (places of Q̄) ⊔ 𝕋. 𝒫, H and the pinned elements are defined in 1.1, 𝒮 in 1.2, weights in 1.3. In 2.6–4.15, C is a category with a chosen positive dimension function dim and W : 𝒫 → C a functor, with 𝒫 read as a poset category for the pointwise order; size, d and the rectangle R(A) are those of 2.6 and 4.13.
- **Junk values.** [K : ℚ] = `Module.finrank ℚ K` is 0 for an infinite extension; the map ℕ∞ → ℕ sends ∞ to 0; log 0 = 0 and log x = log |x| for x < 0 (Mathlib `Real.log`); division by 0 is 0; an empty infimum of subobjects is ⊤; sums in [0, ∞] read a negative real as 0 (Mathlib `ENNReal.ofReal`).
- **Places.** A place of a field K of characteristic 0 is an absolute value on K whose restriction to ℚ is the real absolute value or a p-adic one, Tau Ceti's `AbsoluteValue.Place K`; equivalent absolute values are equal as places there. A place lies above ∞ or above p accordingly. A group acting on K by field automorphisms acts on places on the left by (g·u)(x) = u(g⁻¹x) (Tau Ceti `AbsoluteValue.Place.instMulAction`). Witness: on ℚ(i), the two places above 5 are those at which 2 + i, respectively 2 − i, has absolute value 1/5; complex conjugation c sends the first, u₁, to c·u₁ : x ↦ u₁(c x), which takes the value u₁(2 − i) = 1 at 2 + i and u₁(2 + i) = 1/5 at 2 − i, so c exchanges them.
- **Universes.** The category of 2.6 and 4.15 has objects and morphisms in the universe one above the lowest (in Lean `C : Type 1` with `CategoryTheory.SmallCategory C`); the finite index sets of 4.13–4.15 lie in the lowest. The test category of 6.20 is small in the lowest universe, with sheaves of abelian groups of the lowest universe. A plaza has morphisms in the lowest universe and objects one above.
- **Citations of other roadmaps.** The two sections this roadmap adds to GlobalFields and to AlgebraicCurves are stated in full under Exact supplier contracts, below; the lines of needs name them by the supplier's layer and the section's title.
- **Words with other meanings.** A *valuation* in 2.4 is a function on a lattice, never a valuation of a field. A *label cut* (4.13) is a subobject of W(P); it is not a probe in the sense of EntropyTopologiesAndProbes. A *test* (2.8) is a time cylinder with a depth; a *test site* (6.20) is a category. A *label* (5.17) is a function on paints; a *test label* (4.13) is a cell or a point of a slot. *Entropy* is Shannon entropy in 4.14 and a supremum of costs in 6.20.
- **Conventions with witnesses.** Masses are reciprocals of numbers of places, not 1/[F : ℚ] (1.1, Checks: the two normalisations give one set two masses on ℚ(ζ₈)). μ and ν divide by [K : ℚ] (1.3, Checks). Margins compare with s(t, στ⁻¹) at t = a − b (2.8). A unit a sends a frame e to a·e, and a section of degree d scales by a^d: by 2^d under e ↦ 2e (3.10, Checks). reach(S) is a minimum, log 2 for S = ∅ (5.18, Checks).

## Layer 1: Galois fields, cells, elementary functions and admissible functions

This layer builds the ground on which everything is measured: totally imaginary Galois number fields in Q̄ and the places they cut out, cells with their masses, the space 𝒫 of elementary functions with its pinned part and its lattice structure, regular families and the space 𝒮 of admissible functions, and weights with their existence.

### 1.1 Totally imaginary Galois number fields, places, cells and elementary functions

(a) Q̄ = `AlgebraicClosure ℚ` and [K : ℚ] = `Module.finrank ℚ K`. A place of K is an element of Tau Ceti's `AbsoluteValue.Place K`: an absolute value on K whose restriction to ℚ (Mathlib `AbsoluteValue.comp`) is `Rat.AbsoluteValue.real` (archimedean) or the absolute value of `padicNorm p` for a prime p.

(b) A *totally imaginary Galois number field* is F ∈ `IntermediateField ℚ Q̄`, finite over ℚ, Galois (`IsGalois`) and totally complex (`NumberField.IsTotallyComplex`), equivalently admitting no ring homomorphism F → ℝ. For a Galois extension K/ℚ, of finite or infinite degree, and a ℚ-embedding j : K → Q̄, each σ ∈ G *restricts along j* to σ|_j ∈ Gal(K/ℚ), the unique τ with j∘τ = σ∘j (Tau Ceti `AlgHom.restrictNormalHom`, Mathlib `AlgEquiv.restrictNormal`); for F ⊂ Q̄ and j the inclusion write σ|_F.

(c) For F as in (b) and a place v of F above p (p a prime or ∞, with ℚ_∞ = ℝ), the *mass* of v is 1/#{places of F above p}, read as 0 if that number were infinite; for a number field it is finite.

(d) A *cell* is either a place cell (F, v), F as in (b) and v a place of F, with set the places of Q̄ whose restriction to F is v and measure the mass of v; or a time cylinder (F, g, a, b), with g ∈ Gal(F/ℚ) and reals a < b, with set {(t, σ) ∈ 𝕋 : a ≤ t < b, σ|_F = g} and measure (b − a)/[F : ℚ]. The *level* of a cell is its field F.

(e) 𝒫, the *elementary functions*, is the real span in ℝ^Λ of the indicator H of the archimedean places of Q̄ and of the cell indicators 1_c, ordered pointwise. An elementary function is *pinned* if it vanishes on 𝕋.

(f) 𝒫 is closed under pointwise maximum and minimum: it is a vector sublattice of ℝ^Λ.

**Statement.**

- (i) *Masses are normalised local degrees.* For F as in (b) and v a place of F above p, the mass of v is [F_v : ℚ_p]/[F : ℚ], F_v the completion; above ∞ it is 2/[F : ℚ].
- (ii) *Time cylinders.* The set of a time cylinder (F, g, a, b) has measure (b − a)/[F : ℚ] for λ × η.
- (iii) H is the indicator of the place cell of the archimedean place of ℚ(i); every pinned element is a combination of H and of place-cell indicators.
- (iv) Every finite subset of Q̄ lies in a totally imaginary Galois number field.
- (v) *The topology on the places of Q̄.* Give the places of Q̄ above each p the profinite topology of the GlobalFields addition below (the inverse limit of the finite sets of places of the finite subextensions), and the set of all places of Q̄ the topological sum over p, a prime or ∞. This is a locally compact Hausdorff topology; the place cells are compact open and form a basis of it; and each compact open set is a finite disjoint union of place cells of one level.
- (vi) *Pinned elements.* For the topology of (v), the pinned elements are exactly the extensions by zero to Λ of the compactly supported locally constant real functions on the places of Q̄.
- (vii) Clause (f) holds.

Route (T1).
- (i) Gal(F/ℚ) acts transitively on the places of F above p (Tau Ceti `AbsoluteValue.Place.exists_smul_eq_of_under_eq`), and the GlobalFields addition gives [F_v : ℚ_p] = [F : ℚ]/#{places of F above p} for every v above p, F/ℚ being finite Galois. Above ∞, F is totally complex, so every F_v is ℂ and F has [F : ℚ]/2 archimedean places (Mathlib `NumberField.InfinitePlace.card_add_two_mul_card_eq_rank`, `NumberField.IsTotallyComplex.nrRealPlaces_eq_zero`).
- (ii) Restriction G → Gal(F/ℚ) is surjective (Mathlib `AlgEquiv.restrictNormalHom_surjective`) with kernel Gal(Q̄/F) (`AlgEquiv.ker_restrictNormalHom`), an open subgroup (`IntermediateField.fixingSubgroup_isOpen`). So {σ : σ|_F = g} is one of the [F : ℚ] cosets of Gal(Q̄/F), translates of one another, each of measure 1/[F : ℚ] for the invariant probability η; the product formula `MeasureTheory.Measure.prod_prod` gives the measure of [a, b) × coset.
- (iii) ℚ(i) is a totally imaginary Galois number field with one archimedean place, and every archimedean place of Q̄ restricts to it. Each cell lies in one of the two parts of Λ, so the 𝕋-part of a combination vanishing on 𝕋 is zero.
- (iv) The Galois closure in Q̄ of the field generated by the subset and i.
- (v) By (iv), the totally imaginary Galois number fields are cofinal among the finite subextensions of Q̄, so by the GlobalFields addition the place cells of level F above p, F running over them, form a basis of compact open sets of the places above p. A compact set meets finitely many of the open fibres; in each it is a finite union of place cells, and passing to a common level (the Galois closure of the compositum with i) makes them disjoint, since the place cells of one level above p partition the fibre.
- (vi) Tau Ceti `LocallyConstant.compactlySupported_eq_span` gives the compactly supported locally constant functions as the span of indicators of compact open sets; by (v) these are spans of place-cell indicators, and by (iii) so are the pinned elements.
- (vii) Finitely many cells are refined to pairwise disjoint cells of one level: a place cell (F, v) is the disjoint union of the place cells (F′, v′) with v′ above v for F ⊂ F′, a time cylinder (F, g, a, b) is the disjoint union of the (F′, g′, a, b) with g′ restricting to g, and [a, b) splits at finitely many points. On a combination of pairwise disjoint indicators, maximum and minimum act on the coefficients.

*Needs:* Mathlib `AlgebraicClosure`, `Module.finrank`, `IntermediateField`, `IsGalois`, `NumberField.IsTotallyComplex`, `Rat.AbsoluteValue.real`, `padicNorm`, `AbsoluteValue.comp`, `AlgEquiv.restrictNormal`, `AlgEquiv.restrictNormalHom_surjective`, `AlgEquiv.ker_restrictNormalHom`, `IntermediateField.fixingSubgroup_isOpen`, `MeasureTheory.Measure.prod_prod`, `NumberField.InfinitePlace.card_add_two_mul_card_eq_rank`, `NumberField.IsTotallyComplex.nrRealPlaces_eq_zero`; Tau Ceti `AbsoluteValue.Place`, `AlgHom.restrictNormalHom`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`, `AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank`, `LocallyConstant.compactlySupported_eq_span`; GlobalFields §0.4; GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension).

Locators: OAI26lib SAC/Poles.lean (Qbar, Level, degree, Arch, Padic, Place, base, placeMass, restrict, Level.res, Time, Label, Band, Band.set, Cell, Cell.set, Cell.mass, infinity, poleSpace, Cell.pole, H, Pin).

*Status:* definitions; (i)–(vii) T1, comparisons drawn from the definitions.

**Checks.**

- *Masses on ℚ(i).* Above 5 (split) there are two places, each of mass 1/2 = [ℚ_5 : ℚ_5]/2; above 3 (inert) and above 2 (ramified) one place of mass 1 = [ℚ_p(i) : ℚ_p]/2; above ∞ one place of mass 1 = 2/2.
- *The normalisation tells two cells apart.* In ℚ(ζ₈), 5 has residue degree 2 (5 has order 2 modulo 8), so there are two places above 5, each above one of the two places of ℚ(i) above 5. So a place of ℚ(i) above 5 and the place of ℚ(ζ₈) above it give the same place cell, with mass 1/2 = 1/2. The normalisation 1/[F : ℚ] would give it 1/2 and 1/4, so no width could satisfy 1.3 under it.
- *A time cylinder.* For F = ℚ(i), g complex conjugation and [a, b) = [0, 1), the set is [0, 1) × {σ : σ(i) = −i}, of measure 1·(1/2) = 1/2.
- *Which fields are levels.* ℚ(√2) is Galois and not totally imaginary, and ℚ(∛2, i) is totally imaginary and not Galois (it has degree 6 and does not contain √−3, so not the other cube roots of 2); neither cuts out cells, while ℚ(ζ_n), n ≥ 3, does.
- *A minimum.* The minimum of the indicators of the time cylinders (ℚ, 1, 0, 2) and (ℚ(i), c, 1, 3) is the indicator of (ℚ(i), c, 1, 2), a cell, as (vii) says.

### 1.2 Regular families and admissible functions

(a) A family (p_σ)_(σ∈I) of functions ℝ → ℝ, I any set, is *regular* if f_σ(t) = e^(t/2)·p_σ(t) is smooth for every σ (Mathlib `ContDiff`) and some a > 1/2 gives, for each n ∈ ℕ, a constant C with |f_σ^(n)(t)| ≤ C·e^(−a|t|) for all σ and t (Mathlib `iteratedDeriv`).

(b) A function s : 𝕋 → ℝ is *admissible* if s(t, σ) = p_(σ|_j)(t) for all t and σ, for some number field K Galois over ℚ, some ℚ-embedding j : K → Q̄ and some regular family p indexed by Gal(K/ℚ). 𝒮 is the real span of the admissible functions. An s ∈ 𝒮 has *compact support* when some M has |t| ≤ M wherever s(t, σ) ≠ 0 (G being compact).

(c) For K a number field Galois over ℚ, j : K → Q̄ a ℚ-embedding and any family p indexed by Gal(K/ℚ), (j, p) *presents* s ∈ 𝒮 if s(t, σ) = p_(σ|_j)(t) for all t and σ. For regular p, the *lift* (t, σ) ↦ p_(σ|_j)(t) is admissible, so in 𝒮, and (j, p) presents it.

**Statement.**

- (i) The lift of a regular family is admissible, with witness (K, j, p).
- (ii) s : 𝕋 → ℝ is admissible exactly when σ ↦ s(·, σ) is locally constant on G and the family (s(·, σ))_(σ∈G) is regular.
- (iii) The admissible functions form a real subspace of the functions on 𝕋, so 𝒮 is the set of admissible functions.
- (iv) Every s ∈ 𝒮 is presented, along the inclusion, by a regular family over a totally imaginary Galois number field F; and if (j, p) presents s with p regular, then for every Galois number field K′ ⊂ Q̄ containing j(K), s is presented along the inclusion of K′ by the regular family g ↦ p_(g|_j).

Route (T1).
- (i) By definition.
- (ii) Necessity: σ ↦ σ|_j is constant on the cosets of the fixing group of j(K), which is normal, being the kernel of restriction (Mathlib `AlgEquiv.ker_restrictNormalHom`), and open (`IntermediateField.fixingSubgroup_isOpen`); so σ ↦ s(·, σ) is locally constant, and the reindexed family has the same members as p, hence the same bounds. Sufficiency: by Tau Ceti `TauCeti.isLocallyConstant_iff_exists_comp_quotientMk_eq`, σ ↦ s(·, σ) factors through G/U for an open normal subgroup U. U contains the fixing group of a finite subextension of Q̄ (Mathlib `krullTopology_mem_nhds_one_iff`), hence that of its Galois closure K; take j the inclusion. Every τ ∈ Gal(K/ℚ) is some σ|_K (`AlgEquiv.restrictNormalHom_surjective`), and p_τ = s(·, σ) for such a σ is a well-defined regular family presenting s.
- (iii) 0 is the lift of the zero family over ℚ, and scalar multiples are clear. Two admissible functions are presented over one field: pulling a family back along restriction to a larger Galois number field keeps the members, hence the bounds, and the Galois closure of the compositum of j(K) and j′(K′) contains both. Over one field, the sum of two regular families is regular with the smaller exponent and the sum of the constants. So the admissible functions are the directed union of the subspaces of functions presented regularly along the inclusions of the Galois number fields in Q̄, a subspace (Mathlib `Submodule.mem_iSup_of_directed`), which equals its span 𝒮 (`Submodule.span_eq`).
- (iv) The pullback of (iii) to K′, and to K′ = the Galois closure of j(K)(i), which is totally imaginary.

*Needs:* §1.1; Mathlib `ContDiff`, `iteratedDeriv`, `AlgEquiv.restrictNormal`, `AlgEquiv.ker_restrictNormalHom`, `AlgEquiv.restrictNormalHom_surjective`, `IntermediateField.fixingSubgroup_isOpen`, `krullTopology_mem_nhds_one_iff`, `Submodule.mem_iSup_of_directed`, `Submodule.span_eq`, `HasCompactSupport`; Tau Ceti `TauCeti.isLocallyConstant_iff_exists_comp_quotientMk_eq`.

Locators: OAI26lib SAC/Poles.lean (restrict, Regular, Admissible, seamSpace, Seam.Compact, Presents, lift).

*Status:* definitions; (i)–(iv) T1, consequences of the definitions.

**Checks.**

- *The exponent must exceed 1/2.* The family p(t) = e^(−t/2)/cosh t (one member, over ℚ) is regular: f = 1/cosh t and all its derivatives are O(e^(−|t|)), so a = 3/4 works. For p(t) = e^(−t/2)/cosh(t/2), f = 1/cosh(t/2) is about 2e^(−|t|/2), so no a > 1/2 works, and indeed e^t·p(t) = e^(t/2)/cosh(t/2) tends to 2 as t → +∞ and is not integrable; the condition a ≥ 1/2 would admit it and leave ν of 1.3 undefined.
- *Galois dependence.* s(t, σ) = χ(σ)·e^(−t/2)/cosh t, with χ(σ) = 1 if σ(i) = i and −1 otherwise, is admissible, presented over ℚ(i) by (p, −p); it is not presented over ℚ, as s(·, σ) takes two values.
- *Presentations are determined.* Restriction along j is surjective, so a presentation over a given j is p_g = s(·, σ) for any σ with σ|_j = g; two families presenting s along one j are equal.

### 1.3 Weights

(a) *Weights* w consist of four pieces of data:
- a real-linear width w : 𝒫 → ℝ with w(1_c) = the measure of c for every cell c (1.1(d), (e)) and w(H) = 1;
- real-linear maps μ, ν : 𝒮 → ℝ;
- a function energy : 𝒮 → ℝ with energy(s) ≥ 0 for all s, no linearity required;

subject to two conditions.
- (i) For every s ∈ 𝒮 there are a totally imaginary Galois number field F (1.1(b)) and a regular family p indexed by Gal(F/ℚ) such that p presents s (1.2(c)) along the inclusion F ⊂ Q̄.
- (ii) Take any Galois number field K, any ℚ-embedding j : K → Q̄, any family p : Gal(K/ℚ) → (ℝ → ℝ), regular or not, and any s ∈ 𝒮 presented by (j, p). Then each p_g and each t ↦ e^t·p_g(t) is Lebesgue-integrable on ℝ, μ(s) = (Σ_g ∫ p_g(t) dt)/[K : ℚ] and ν(s) = (Σ_g ∫ e^t·p_g(t) dt)/[K : ℚ].

(b) Condition (a)(i) holds for every s ∈ 𝒮, by 1.2(iv): it puts no restriction on the data.

(c) If (j, p) presents s ∈ 𝒮, then p_g(t) = s(t, σ) for every σ restricting to g, each p_g and each t ↦ e^t·p_g(t) is integrable, and (Σ_g ∫ p_g)/[K : ℚ] and (Σ_g ∫ e^t·p_g)/[K : ℚ] are the integrals of s and of (t, σ) ↦ e^t·s(t, σ) over 𝕋 for λ × η. So condition (a)(ii) says that μ and ν are these integrals, whatever the presentation.

(d) *Weights exist.* Fix for each p, a prime or ∞, a place u_p of Q̄ above p. Put w(f) = Σ_p ∫_G f(σ·u_p) dη(σ) + ∫_𝕋 f d(λ × η) for f ∈ 𝒫, μ(s) = ∫_𝕋 s d(λ × η), ν(s) = ∫_𝕋 e^t·s(t, σ) d(λ × η), and energy = 0. These are weights, and w does not depend on the choice of the u_p.

Route (T1).
- (b) 1.2(iv).
- (c) Restriction along j is a continuous surjective homomorphism G → Gal(K/ℚ), continuous because its kernel, the fixing group of j(K), is open. It pushes η to a Haar probability measure (Mathlib `MeasureTheory.Measure.isHaarMeasure_map`), uniform on the finite group by invariance, so each element has mass 1/[K : ℚ]. By 1.2(ii), s(·, σ) is a member of a regular family, so |p_g(t)| ≤ C·e^(−t/2 − a|t|) with a > 1/2, and p_g and e^t·p_g are integrable. Fubini (`MeasureTheory.integral_prod`), the change of variables along restriction (`MeasureTheory.integral_map`) and the sum over the finite group (`MeasureTheory.integral_fintype`) give the formulas.
- (d) An elementary function is a finite combination of cell indicators, supported on finitely many fibres above primes and on 𝕋, so the sum is finite. The action preserves the restriction to ℚ (Tau Ceti `AbsoluteValue.Place.under_smul`), and for a place cell (F, v) above p, (σ·u_p)|_F = σ|_F·(u_p|_F) by the definition of the action, F being stable under G; so σ ↦ 1_(F,v)(σ·u_p) is the indicator of a union of cosets of the open subgroup Gal(Q̄/F), and its integral is #{τ ∈ Gal(F/ℚ) : τ·(u_p|_F) = v}/[F : ℚ], the order of a stabiliser over [F : ℚ], that is 1/#{places of F above p} by transitivity (`AbsoluteValue.Place.exists_smul_eq_of_under_eq`). The integral over 𝕋 of a time cylinder is its measure by 1.1(ii), and H is the place cell of ℚ(i) at ∞, of mass 1. μ and ν are linear and satisfy (a)(ii) by (c); energy 0 is nonnegative; (a)(i) holds by (b). Replacing u_p by τ·u_p replaces the integrand by its right translate by τ, and η is right invariant, G being compact.

*Needs:* §§1.1 and 1.2; Mathlib `MeasureTheory.Integrable`, `MeasureTheory.Measure.isHaarMeasure_map`, `MeasureTheory.integral_map`, `MeasureTheory.integral_prod`, `MeasureTheory.integral_fintype`, `MeasureTheory.Measure.haarMeasure`, `AlgEquiv.restrictNormalHom_surjective`, `IntermediateField.fixingSubgroup_isOpen`; Tau Ceti `AbsoluteValue.Place.instMulAction`, `AbsoluteValue.Place.under_smul`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`; GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension).

Locators: OAI26lib SAC/Poles.lean (Weights, with its fields width, cell, width_H, μ, ν, energy, nonneg, presents, integrals).

*Status:* definitions; (b) and (c) T1, drawn from the definitions; (d) T1.

**Checks.**

- *The division by [K : ℚ].* For s(t, σ) = p(t) with p regular, (ℚ, p) and (ℚ(i), (p, p)) both present s, and (∫p)/1 = (∫p + ∫p)/2. The formula without the division would give ∫p and 2∫p, so no μ could satisfy it.
- *A computed value.* For p(t) = e^(−t/2)/cosh t over ℚ, μ(s) = ∫ e^(−t/2)/cosh t dt = π/cos(π/4) = π√2 ≈ 4.443, and ν(s) = ∫ e^(t/2)/cosh t dt = π√2 as well, by the formula ∫ e^(ct)/cosh t dt = π/cos(πc/2) for |c| < 1.
- *The width of (d) on cells.* It gives H and the place cell (ℚ(i), ∞) the value 1, each place cell of ℚ(i) above 5 the value 1/2, and the time cylinder (ℚ(i), c, 0, 1) the value 1/2, as (a) requires.

### Examples

ℚ(i) and ℚ(ζ₈) as levels, with the masses and time cylinders of 1.1; the family e^(−t/2)/cosh t and its twist by the character of ℚ(i) (1.2); the weights of 1.3(d).

### Dependencies

1.1 needs GlobalFields §0.4 and GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension). 1.2 needs 1.1. 1.3 needs 1.1, 1.2 and GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension).

## Layer 2: positive dimension functions, sections and vanishing

This layer sets up the categories in which sections live: the valuation distance of a function on a lattice, iterated tensor products and tensor products of subobjects, positive dimension functions with the metric they put on subobject lattices, and the two families of conditions on a functor W : 𝒫 → C, the sections conditions and the vanishing conditions.

### 2.4 The valuation distance on a lattice

(a) Let L be a lattice and v : L → ℝ any real function, with no further hypothesis. The *valuation distance* of v is d : L × L → ℝ, d(x, y) = v(x ⊔ y) − v(x ⊓ y). For every v, d is symmetric and d(x, x) = 0. Here v need not be a valuation (a function with v(x ⊔ y) + v(x ⊓ y) = v(x) + v(y)), and d can be negative even when v is one: on the lattice {0 < 1}, where every function is a valuation, v(0) = 1 and v(1) = 0 give d(0, 1) = −1. The instance used is 2.6(b), with L the subobject lattice of an object of C and v = size.

This is the rank distance rd that ContinuousRankLatticesAndFiltrationsPartIII attaches to any function on a lattice; that roadmap proves that it is a pseudometric for an increasing valuation and a metric exactly for a strictly increasing one (its §§2.2 and 3.1). This section belongs in that roadmap's Layer 2, beside its rank quantities; the statements here hold for every v.

Route (T1). Symmetry follows from commutativity of ⊔ and ⊓; d(x, x) = 0 from x ⊔ x = x = x ⊓ x. On {0 < 1} the pair x ⊔ y, x ⊓ y is the pair x, y in some order, so every function is a valuation; since 0 ⊔ 1 = 1 and 0 ⊓ 1 = 0, d(0, 1) = v(1) − v(0) = −1 for v(0) = 1 and v(1) = 0.

*Needs:* Mathlib `Lattice`.

Locators: OAI26lib SAC/StatementsSACSections.lean (gap, the instance L = subobjects of X with v = size). Symmetry, d(x, x) = 0 and the two-element example are proved by the route above.

*Status:* T1; general statement.

**Checks.**

- *Subspaces of k².* With v the dimension, two distinct lines are at distance 2 − 0 = 2, a line and 0 at distance 1, and the distance is a metric, as 2.6(c) predicts for a positive dimension function.

### 2.5 Iterated tensor products and tensor products of subobjects

(a) Let C be a monoidal category, I an index type and X : I → C. For a list l of indices, ⊗_l X is Tau Ceti's `TauCeti.listTensor X l`: right-associated, in the list's order with repetitions, the unit 1 for the empty list and X_i ⊗ (⊗_(l′) X) for l = i :: l′; its interpretation of formal words is `CategoryTheory.FreeMonoidalCategory.projectObj_listTensor_of`. For f_i : X_i → Y_i, ⊗_l f is `TauCeti.listTensorMap f l`: the identity of 1 on the empty list and f_i ⊗ (⊗_(l′) f) on i :: l′. For finite I fix once a listing of I without repetition (Mathlib `Finset.toList` of the universe), and let ⊗_i X_i and ⊗_i f_i be the list constructions over it: 1 and its identity for empty I.

(b) Let I be finite, F : ∏_(i∈I) C_i → E a functor, u_i a subobject of Y_i in C_i, and assume that F of the family of inclusions u_i → Y_i has an image. The *direct image* of (u_i) under F is the image subobject of that morphism (Mathlib `CategoryTheory.Limits.imageSubobject`), a subobject of F((Y_i)_i). Instance: all C_i = C and F = ⊗_i of (a), a functor C^I → C because `TauCeti.listTensorMap` preserves identities and composition. The direct image is then the tensor product ⊠_i u_i ⊂ ⊗_i Y_i. In an abelian C, the case used, every morphism has an image.

**Statement.**

- (i) For empty I the morphism of (b) is an identity and its direct image is ⊤; in particular ⊠ over the empty index set is ⊤ in 1.
- (ii) For I = {i}, ⊗_i Y_i = Y_i ⊗ 1 and ⊠ u = the image of u ⊗ 1, which the right unitor identifies with u.
- (iii) In a category as in 2.6(a), ⊠_i u_i = ⊥ as soon as some u_i = ⊥.

Route (T1).
- (i) An identity is an epimorphism, so its image is ⊤ (Tau Ceti `CategoryTheory.imageSubobject_eq_top_iff_epi`); directly, a monomorphism through which an identity factors is a split epimorphism, hence an isomorphism.
- (ii) `TauCeti.listTensor_cons` and `TauCeti.listTensor_nil`, and the naturality of the right unitor, which is an isomorphism.
- (iii) In 2.6(a), X ⊗ − and − ⊗ X preserve finite limits, hence binary biproducts, so they are additive (Mathlib `CategoryTheory.Functor.additive_of_preserves_binary_products`); the tensor product of a family of morphisms one of which is 0 is then 0, and the image of 0 is ⊥.

*Needs:* Mathlib `Finset.toList`, `CategoryTheory.Limits.imageSubobject`, `CategoryTheory.Functor.additive_of_preserves_binary_products`; Tau Ceti `TauCeti.listTensor`, `TauCeti.listTensorMap`, `TauCeti.listTensor_nil`, `TauCeti.listTensor_cons`, `CategoryTheory.FreeMonoidalCategory.projectObj_listTensor_of`, `CategoryTheory.imageSubobject_eq_top_iff_epi`.

Locators: OAI26lib SAC/StatementsSACSections.lean (tensorList, tensorListMap, axes, tensorPi, tensorMap); SAC/StatementsSACSensors.lean (box).

*Status:* definitions; (a) cited; the tensor product of morphisms in (a) and the direct image in (b) general statements; (i)–(iii) T1.

**Checks.**

- *Empty and one-point index sets.* ⊠ of the empty family is ⊤ ⊂ 1 by (i); for one index it is u up to the right unitor by (ii), not a subobject of Y_i itself, since the list tensor keeps the final unit.

### 2.6 Positive dimension functions

(a) Let C be a small abelian monoidal category (Mathlib `CategoryTheory.Abelian`, `CategoryTheory.MonoidalCategory`) in which, for each X, both X ⊗ − and − ⊗ X preserve finite limits and finite colimits. A *positive dimension function* on C is a function dim from the objects of C to ℝ with these properties:
- it is invariant under isomorphism;
- it is additive on short exact sequences X₁ → X₂ → X₃ (Mathlib `CategoryTheory.ShortComplex.ShortExact`);
- dim of the unit is 1 and dim(X ⊗ Y) = dim X·dim Y;
- dim X ≥ 0, with equality exactly when X is a zero object.

A *category with a chosen positive dimension function* is such a C with a chosen dim, satisfying two further conditions for each X: every set of subobjects of X (Mathlib `CategoryTheory.Subobject`) has a least upper bound and a greatest lower bound; and some complete metric on the subobjects of X (Mathlib `MetricSpace`, `CompleteSpace`) has distance dim(A ⊔ B) − dim(A ⊓ B).

(b) For a subobject U of X, size(U) is dim of the underlying object of U. The distance d is that of 2.4(a) on the subobjects of X, with v = size, and it is the metric of (a). Arbitrary joins ⨆ and meets ⨅ of subobjects are the bounds of (a), chosen once for all.

(c) For every X, size is modular and strictly increasing on the subobjects of X, so d is a metric; the metric condition of (a) therefore says exactly that d is complete.

**Statement.**

- (i) *The comparison with K₀.* For C as in (a), the tensor product is additive in each variable, so the abelian exact structure of C is monoidal and its exact Grothendieck group is a ring; positive dimension functions on C are exactly the composites with the class map of the unital ring homomorphisms K₀(C) → ℝ (Tau Ceti `TauCeti.ExactK0.liftRingHom`) that are ≥ 0 on classes of objects and vanish on the class of an object only when that object is a zero object.
- (ii) Clause (c) holds; moreover size(⊥) = 0, size(⊤) = dim X and d(⊥, ⊤) = dim X.

Route (T1).
- (i) X ⊗ − and − ⊗ X preserve finite limits, hence binary biproducts, so they are additive (Mathlib `CategoryTheory.Functor.additive_of_preserves_binary_products`), which makes C monoidal preadditive (`CategoryTheory.MonoidalPreadditive`); being exact, they preserve short exact sequences, so the abelian exact structure (Tau Ceti `TauCeti.ExactStructure.abelian`) is monoidal (`TauCeti.ExactStructure.IsMonoidal`) and `TauCeti.ExactK0` is a ring. An isomorphism-invariant function additive on short exact sequences is an additive invariant; with dim(1) = 1 and multiplicativity, `TauCeti.ExactK0.liftRingHom` gives the ring homomorphism, and conversely a ring homomorphism composed with the class map is invariant, additive, unital and multiplicative.
- (ii) For subobjects A, B of X, the sequence A ⊓ B → A ⊕ B → A ⊔ B is short exact in the abelian category C, and A ⊕ B is a split extension, so additivity gives size(A ⊔ B) + size(A ⊓ B) = size A + size B. For A < B the quotient B/A is not zero, so size B − size A = dim(B/A) > 0. ContinuousRankLatticesAndFiltrationsPartIII §3.1 makes d a metric, a pseudometric by its §2.2(b). The zero object and the identity give the values at ⊥ and ⊤.

*Needs:* §2.4; Mathlib `CategoryTheory.Abelian`, `CategoryTheory.MonoidalCategory`, `CategoryTheory.ShortComplex`, `CategoryTheory.ShortComplex.ShortExact`, `CategoryTheory.Subobject`, `MetricSpace`, `CompleteSpace`, `CategoryTheory.Functor.additive_of_preserves_binary_products`, `CategoryTheory.MonoidalPreadditive`; Tau Ceti `TauCeti.ExactK0`, `TauCeti.ExactK0.liftRingHom`, `TauCeti.ExactStructure.abelian`, `TauCeti.ExactStructure.IsMonoidal`; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1.

Locators: OAI26lib SAC/StatementsSACSections.lean (Length, with its fields len, nonneg, faithful, invariant, additive, unit, multiplicative, tensorLeft, tensorRight, complete, joins, meets; size, gap, joinSet, meetSet).

*Status:* definitions; (c), (i) and (ii) T1.

**Checks.**

- *Vector spaces.* On a small skeleton of the finite-dimensional vector spaces over a field, the dimension is a positive dimension function; subobject lattices are finite-length lattices, so joins and meets of sets exist, and d takes integer values, so it is complete.
- *Superdimension is not positive.* On finite-dimensional ℤ/2-graded vector spaces with the Koszul sign, dim V₀ − dim V₁ is additive, unital and multiplicative but takes the value −1 on the odd line, so it is not a positive dimension function; dim V₀ + dim V₁ is one.
- *The zero category.* If C has only a zero object, the unit is a zero object, so dim(1) would be both 1 and 0: such a C carries no positive dimension function.

### 2.7 Drops, evaluations and the sections conditions

Fix weights w (1.3), a category C with a chosen positive dimension function (2.6), and a functor W : 𝒫 → C, with 𝒫 read as a poset category. For A ≤ B write ι_(A,B) : W(A) → W(B) for the image of A ≤ B.

(a) For B, d ∈ 𝒫 with d ≥ 0, the *subobject of W(B) lowered by d* is the image of ι_(B−d, B).

(b) A *drop* x is a cell c together with a depth r ≥ 0. Its elementary function, also written x, is r·1_c (1.1(e)), and it is ≥ 0. An *auxiliary* for x at B ∈ 𝒫 is e ∈ 𝒫 with e ≥ 0, x(l)·e(l) = 0 for every l ∈ Λ, and width(x) ≤ width(B + e). The *evaluation* at e is ι_(B, B+e) followed by the cokernel projection of ι_(B+e−x, B+e).

(c) W satisfies the *sections conditions* for w when all of the following hold:
- ι_(A,B) is monic for all A ≤ B;
- dim W(B) = max(width B, 0) for every B;
- for all A, B ∈ 𝒫 there is D ∈ 𝒫, D ≤ A, equal to min(A, B) pointwise on Λ, such that, for every T ≥ A, B, the intersection of the images of ι_(A,T) and ι_(B,T), as subobjects of W(T), equals the image of ι_(D,T);
- every drop has an auxiliary at every B;
- for every auxiliary e of x at B, the cokernel of ι_(B+e−x, B+e) has dimension width(x), and the kernel of the evaluation is the subobject of W(B) lowered by x;
- for every B, every index set I (arbitrary, possibly empty or infinite), every family of drops x_i whose cell sets in Λ are pairwise disjoint, and every family of auxiliaries e_i of x_i at B, the quotient of W(B) by the infimum (2.6(a)) of the kernels of the evaluations has dimension min(dim W(B), Σ_i width(x_i)), computed in [0, ∞] with negative reals read as 0.

The D of the third condition exists and is unique, by 1.1(f); the condition is that the stated intersection holds for it.

*Needs:* §§1.1, 1.3 and 2.6; Mathlib `CategoryTheory.Limits.imageSubobject`, `CategoryTheory.Limits.kernelSubobject`, `ENNReal.ofReal`.

Locators: OAI26lib SAC/StatementsSACSections.lean (inc, lower, Drop, Drop.pole, Auxiliary, evaluate, Sections).

*Status:* definitions.

**Checks.**

- *Negative width.* Under the sections conditions, W(B) is a zero object whenever width B ≤ 0: its dimension is max(width B, 0) = 0, and dimension 0 means zero (2.6(a)).
- *The empty family.* For I = ∅ the infimum of no kernels is ⊤, the quotient of W(B) by ⊤ is 0 of dimension 0, and min(dim W(B), 0) = 0: the last condition holds automatically there.
- *A drop of depth 0.* Its elementary function is 0, the cokernel of the identity of W(B + e) is 0, and the fifth condition reads width(0) = 0, as it must.

### 2.8 Tests, margins, joint kernels and vanishing

Fix C (2.6), weights w (1.3) and a functor W : 𝒫 → C. For A ≤ A′ write ι for W(A ≤ A′). Infima of subobjects are those of 2.6(a), and an empty infimum is ⊤.

(a) A *test* x is a time cylinder (1.1(d)) with a depth r_x > 0. Its drop (2.7(b)) is that time cylinder, as a cell, with depth r_x. For s ∈ 𝒮, tests x, y have *margin* for s when some ε > 0 satisfies r_x + e^(−t)·r_y + ε ≤ s(t, στ⁻¹) for every (a, σ) in the set of x and every (b, τ) in the set of y, where t = a − b.

(b) The *projection* π_A(x) of a test x at A ∈ 𝒫 is the cokernel map of ι : W(A − p_x) → W(A), with p_x the elementary function of the drop of x. For s ∈ 𝒮 and A, B ∈ 𝒫, the *joint kernel* K_s(A, B) ⊂ W(A) ⊗ W(B) is the infimum, over all pairs (x, y) of tests with margin for s, of the kernel of π_A(x) ⊗ π_B(y).

(c) W satisfies the *vanishing conditions* for w when the following three hold.
- (i) For every s ∈ 𝒮 with s ≥ 0 and A ≤ A′, B ≤ B′ in 𝒫, the pullback of K_s(A′, B′) along ι ⊗ ι equals K_s(A, B).
- (ii) For every s ∈ 𝒮 with s ≥ 0 and zero energy and all A, B ∈ 𝒫, size K_s(A, B) = max(w(A) − μ(s), 0)·max(w(B) − ν(s), 0).
- (iii) Let s ∈ 𝒮, A, B ∈ 𝒫, F a totally imaginary Galois number field (1.1(b)), and p a family indexed by Gal(F/ℚ) of maps ℝ → ℝ such that the inclusion of F with p presents s (1.2(c)). Then K_s(A, B) equals the infimum in (b) restricted to pairs whose two time cylinders are defined over F.

*Needs:* §§1.1, 1.2, 1.3, 2.6 and 2.7; Mathlib `CategoryTheory.Subobject.pullback`, `CategoryTheory.Limits.kernelSubobject`.

Locators: OAI26lib SAC/StatementsSACSections.lean (Test, Test.drop, margin, proj, jointKernel, Vanishing).

*Status:* definitions.

**Checks.**

- *No margin.* If s ≤ 0, no pair of tests has margin, since r_x + e^(−t)·r_y + ε > 0; then K_s(A, B) is the empty infimum ⊤, of size dim W(A)·dim W(B). At s = 0 (energy 0 for the weights of 1.3(d)), (c)(ii) asks max(w(A), 0)·max(w(B), 0), which is what the sections condition dim W(B) = max(width B, 0) gives, since μ(0) = ν(0) = 0: the two conditions agree.
- *The orientation of the margin.* The Galois argument of s is στ⁻¹, with σ from the first test and τ from the second, and t is the first time minus the second. Over a level with abelian Galois group, στ⁻¹ and τ⁻¹σ have the same restriction. Over the Galois closure ℚ(∛2, √−3, i) of ℚ(∛2, i), with group S₃ × ℤ/2, the restrictions g_x·g_y⁻¹ and g_y⁻¹·g_x differ for suitable g_x, g_y, and an s depending on the Galois variable through that level tells the two conventions apart.

### Examples

The dimension on finite-dimensional vector spaces and the total dimension on super vector spaces (2.6); the empty and one-point tensor products (2.5).

### Dependencies

2.4 needs Mathlib only. 2.5 needs Mathlib and Tau Ceti. 2.6 needs 2.4 and ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1. 2.7 needs 1.1, 1.3 and 2.6. 2.8 needs 1.1, 1.2, 1.3, 2.6 and 2.7.

## Layer 3: base-point-free pencils of curves

This layer builds the curves whose points index the filtrations of Layer 4: smooth proper geometrically integral curves over number fields with an embedding into Q̄, the projective line as invertible quotients of a free module of rank two, base-point-free pencils given on points, frames and the sections of tensor powers of the line bundle, the degree of a pencil counted through formal arcs with its comparison to the degree of the map, homogeneous free bases, vanishing orders and slots.

### 3.9 Curves and base-point-free pencils

(a) A *curve* is a scheme X over Spec K, K a number field, with structure morphism smooth of relative dimension 1 (Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`), proper (`AlgebraicGeometry.IsProper`) and geometrically integral (`AlgebraicGeometry.GeometricallyIntegral`), together with a ring homomorphism j : K → Q̄. For a commutative ring S and a ring map f : K → S, X(f) is the set of K-morphisms Spec S → X, Spec S lying over Spec K through f (Mathlib `CategoryTheory.yoneda`); for i : S → T with i∘f = g, x ∈ X(f) goes to x∘Spec i ∈ X(g). The Q̄-points of X are X(j).

(b) ℙ¹(S) is the set of submodules N ⊂ S² with S²/N invertible (Mathlib `Module.Invertible`). The *line* of N is S²/N, and its *coordinates* are the images of the two basis vectors. By Tau Ceti `Module.invertible_iff_rankAtStalk_eq_one`, ℙ¹(S) is the Grassmannian G(1, S²; S) of Mathlib `Module.Grassmannian`, with S² = S ⊗ ℤ². A point p ∈ ℙ¹(S) *maps to* q ∈ ℙ¹(T) along a ring map i : S → T when q is its base change (Mathlib `Module.Grassmannian.map`, with M = ℤ²).

(c) A *base-point-free pencil* is a curve together with maps π : X(f) → ℙ¹(S), for all commutative rings S and ring maps f : K → S, such that π(x) maps to π(x∘Spec i) along each i : S → T with i∘f = g, and π(x) ≠ π(y) as submodules for some Q̄-points x, y. Two pencils P, P′ are *isomorphic* when some isomorphism ι : Spec K ≅ Spec K′ and some isomorphism e : X ≅ X′ commute with the structure maps, Spec j followed by ι is Spec j′, and π(x) = π′(y) as submodules of S² for all commutative rings S, ring maps f : K → S and g : K′ → S, x ∈ X(f) and y ∈ X′(g) with e∘x = y.

**Statement.**

- (i) *Maps along i.* For p ∈ ℙ¹(S), q ∈ ℙ¹(T) and a ring map i : S → T, q is the base change of p along i exactly when some i-semilinear map from the line of p to the line of q sends each coordinate of p to the corresponding coordinate of q.
- (ii) *A pencil is a morphism.* The K-scheme ℙ¹_K represents S ↦ ℙ¹(S) on K-algebras (AlgebraicModuliForArithmeticGeometry §1.1, its projective quotients of O² over affine bases), so the maps π of a pencil, natural in (S, f), are a morphism π : X → ℙ¹_K over K (Tau Ceti `TauCeti.CommAlgCat.fullyFaithfulPointsSheafFunctor`), nonconstant on Q̄-points.

Route (T1).
- (i) If q is the base change of p, the canonical map from the line of p to its base change is such a map. Conversely, such a map e induces a T-linear map T ⊗_S (line of p) → line of q, t ⊗ l ↦ t·e(l), whose image contains the coordinates of q, which generate; so it is a surjection of invertible T-modules, hence an isomorphism (a surjection of finite projective modules of rank one at every prime is bijective), and it respects the coordinates, so q is the base change of p.
- (ii) Naturality of π in all K-algebra maps is a morphism between the functors of points on affine K-schemes, both fppf sheaves; full faithfulness of the points functor gives the morphism of schemes.

*Needs:* §1.1; Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.GeometricallyIntegral`, `CategoryTheory.yoneda`, `Module.Invertible`, `Module.Grassmannian`, `Module.Grassmannian.map`; Tau Ceti `Module.invertible_iff_rankAtStalk_eq_one`, `TauCeti.CommAlgCat.fullyFaithfulPointsSheafFunctor`; AlgebraicModuliForArithmeticGeometry §1.1.

Locators: OAI26lib SAC/Pencil.lean (Curve, Curve.Pt, Curve.map, Curve.Point, ProjectivePoint, ProjectivePoint.Line, ProjectivePoint.coord, ProjectivePoint.Maps, Pencil, Pencil.Isomorphic).

*Status:* definitions; (i) and (ii) T1, comparisons drawn from the definitions.

**Checks.**

- *Fields.* For a field S, ℙ¹(S) is the set of lines N ⊂ S², and at least one of the two coordinates is nonzero in S²/N; the point [0 : 1], that is N = S·(1, 0), has first coordinate 0 and second coordinate nonzero.
- *The identity pencil.* ℙ¹_ℚ with j the inclusion and π the identification of (ii) is a base-point-free pencil: the Q̄-points [1 : 0] and [0 : 1] have different kernels. A pencil whose π sends every point to one submodule fails the last clause of (c), which excludes constant maps.

### 3.10 Frame torsors, sections of tensor powers and the degree of a pencil

Let P be a base-point-free pencil (3.9(c)) with base K, embedding j, map π and L = π*O(1).

(a) A *frame* over f : K → S is a point x ∈ X(f) with an S-linear isomorphism e : line of π(x) ≅ S. The inverses e⁻¹ are the frames of L in the library's sense (Tau Ceti `AlgebraicGeometry.Scheme.Modules.frameTorsor`, where a unit g acts by φ ↦ φ∘g⁻¹), so g sends e to g·e; as a right action, e·a = a⁻¹e. The *coordinates* X, Y of a frame are the e-images of the two coordinates. A family val, assigning val_f(u) ∈ S to each ring map f : Q̄ → S and each frame u over f∘j, is *homogeneous of degree d ∈ ℕ over E ⊂ Q̄* if val_g(v) = a^d·i(val_f(u)) for all ring maps g : Q̄ → T and i : S → T with i∘f = g on E ∪ j(K), all frames u over f∘j and v over g∘j with the point of v the image of the point of u along i, and all units a ∈ T^× with the coordinates of v equal to a times the images under i of those of u.

(b) A *section of L^(⊗d) over Q̄* is a family val homogeneous of degree d over E = Q̄: the equivariant description of sections of an associated bundle of AutomorphicBundles §0.8, for the character a ↦ a^d of the frame torsor; a = 1 gives naturality in maps of Q̄-algebras.

(c) An *arc* is a frame over Q̄⟦t⟧ through the constants composed with j (Mathlib `PowerSeries`); its *centre* is the image of its point along the constant coefficient (`PowerSeries.constantCoeff`), a Q̄-point. The *zero count* of P, in ℕ ∪ {∞}, is the supremum over finite sets F of Q̄-points of Σ_(x∈F) of the infimum, over arcs centred at x, of the order of the coordinate X (Mathlib `PowerSeries.order`; the order of 0 and the empty infimum are ∞). The *degree* deg P is the zero count with ∞ sent to 0.

**Statement.**

- (i) *deg P = deg π.* Let Z be the base change of the curve of P to Q̄ along j, a smooth proper integral curve on which π is finite and surjective onto ℙ¹_Q̄. Then deg P equals the degree of π : Z → ℙ¹_Q̄, the degree of the extension of function fields.

Route (T1). Put s = π*x₀, the pullback of the first homogeneous coordinate, a section of L on Z; s ≠ 0, since otherwise the kernel of π(x) would be the span of the first basis vector at every Q̄-point, against nonconstancy. On an arc, X is the pullback of s read through e, and its order does not depend on e; every arc carries a frame, Q̄⟦t⟧ being local, so invertible modules over it are free. By the AlgebraicCurves addition below, the least order of X over arcs centred at x is ord_x(s), so the zero count is Σ_x ord_x(s), the Q̄-dimension of the zero scheme of s, which is finite. The effective divisor D of s has O(D) ≅ L, and Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.IsEffective.eulerDegree_toLineBundleClass` gives that dimension as the Euler degree of L. The degree of L as a vector bundle of rank one is its Euler degree (Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj` with `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk`), and the pullback formula `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_pullback_eq_finrank_functionField_mul_of_isCurveOver` gives deg L = deg π·deg O(1). Finally deg O(1) = 1 by the same Euler-degree statement, the zero scheme of x₀ on ℙ¹_Q̄ being one reduced Q̄-point.

*Needs:* §3.9; Mathlib `PowerSeries`, `PowerSeries.constantCoeff`, `PowerSeries.order`, `AlgebraicGeometry.Scheme.functionField`; Tau Ceti `AlgebraicGeometry.Scheme.Modules.frameTorsor`, `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.IsEffective.eulerDegree_toLineBundleClass`, `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj`, `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk`, `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_pullback_eq_finrank_functionField_mul_of_isCurveOver`; AutomorphicBundles §0.8; AlgebraicCurves Layer 12 (its section on orders of vanishing through formal arcs and zero schemes of sections).

Locators: OAI26lib SAC/Pencil.lean (Pencil.Frame, Frame.coord, Pencil.Homogeneous, Pencil.Section, Pencil.arcs, Pencil.center, Pencil.zeros, Pencil.deg).

*Status:* definitions; (i) T1, a deduction from 3.9, the cited declarations and the AlgebraicCurves addition, with no declaration of OAI26lib.

**Checks.**

- *The identity pencil has degree 1.* For ℙ¹_ℚ with π the identity, X vanishes only at [0 : 1], where an arc t ↦ [t : 1] gives order 1 and no arc gives order 0; so deg P = 1 = deg id.
- *A double cover.* For the projective closure of y² = x³ − x over ℚ with π = [x : 1], the first coordinate vanishes only at (0, 0); there y is a uniformiser (the partial derivative of y² − x³ + x in x is 1 ≠ 0), and x = y²/(x² − 1) with x² − 1 a unit, so the order is 2, and deg P = 2 = [Q̄(E) : Q̄(x)]. At infinity π = [1 : 0] and X does not vanish.
- *The direction of the action.* Replacing a frame e by 2e doubles both coordinates and multiplies the value of a section of degree d by 2^d; the opposite convention e ↦ 2⁻¹e would give 2^(−d), against (a) with a = 2.
- *Constant arcs do not lower the count.* At a zero x of s, the constant arc has X equal to the constant series 0, of order ∞, so the infimum is taken over the arcs through x in a nonconstant way.

### 3.11 Homogeneous free bases, vanishing orders and slots

(a) *Generators* of a base-point-free pencil P are a finite set Γ, degrees d_γ ∈ ℕ and sections s_γ of the d_γ-th power of the line bundle (3.10(b)). A *monomial of degree d* is (γ, x, y) ∈ Γ × ℕ × ℕ with d_γ + x + y = d. For a commutative ring S, a ring map f : Q̄ → S, a frame u over f∘j with coordinates X(u), Y(u) (3.10(a)) and a : monomials of degree d → S, the *value at u* is Σ a(γ, x, y)·s_γ(u)·X(u)^x·Y(u)^y.

(b) A *homogeneous free basis* is a family of generators such that, for each d and each section s of the d-th power, exactly one a : monomials of degree d → Q̄ gives s(u) = the value at u of f∘a for all S, f and u over f∘j. It is *defined over E ⊂ Q̄* when each s_γ is homogeneous of degree d_γ over E (3.10(a)). For a Q̄-point x and r ∈ ℕ, a *vanishes to order ≥ r at x* if, for every arc u with centre x (3.10(c)), the value at u of a, read as constant series in Q̄⟦t⟧, has order ≥ r in ℕ∞ (the zero series having order ∞).

(c) A *slot* is a base-point-free pencil P, a rational a > 0 and an index n ∈ ℕ; two slots are *the same* if their indices are equal, their rationals are equal and their pencils are isomorphic (3.9(c)).

*Needs:* §§3.9 and 3.10; Mathlib `PowerSeries`, `PowerSeries.order`.

Locators: OAI26lib SAC/Pencil.lean (Pencil.Generators, Pencil.Monomial, Generators.Mon, Pencil.evaluate, Pencil.Splitting, Splitting.Over, Pencil.Vanishes, Slot, Slot.Same).

*Status:* definitions.

**Checks.**

- *The identity pencil.* For ℙ¹_ℚ, Γ = {γ} with d_γ = 0 and s_γ = 1 is a homogeneous free basis, defined over ℚ: the sections of the d-th power of O(1) are the forms of degree d in the coordinates, and the monomials (γ, x, y), x + y = d, are the monomials X^x·Y^y. The empty family of generators is not one: in degree 0 there is no monomial, every value is 0, and the section 1 has no representation.
- *A vanishing order.* For the identity pencil, the coefficient vector of X in degree 1 vanishes to order ≥ 1 at [0 : 1] and not to order ≥ 2, by the arc t ↦ [t : 1].

### Examples

The identity pencil of ℙ¹_ℚ (3.9–3.11) and the double cover of ℙ¹ by the curve y² = x³ − x (3.10).

### Dependencies

3.9 needs 1.1 and AlgebraicModuliForArithmeticGeometry §1.1. 3.10 needs 3.9, AutomorphicBundles §0.8 and AlgebraicCurves Layer 12 (its section on orders of vanishing through formal arcs and zero schemes of sections). 3.11 needs 3.9 and 3.10.

## Layer 4: filtrations, sensors, the entropy law and stocks

This layer assembles the stock: systems of decreasing left-continuous real filtrations indexed by points of slots, flag expressions with their weak and strict levels, rectangles, label cuts, cylinders and sensors, the entropy inequality and the entropy law with the chain rule behind it, and stocks with their sensor closure.

### 4.12 Decreasing left-continuous real filtrations and flag expressions

(a) A *system J of decreasing left-continuous real filtrations* for W : 𝒫 → C (2.6) assigns a subobject J(A, s, x, t) of W(A) to each A ∈ 𝒫, slot s with rational a_s (3.11(c)), Q̄-point x of the curve of s (3.9(a)) and t ∈ ℝ. It is subject to five conditions: t ↦ J(A, s, x, t) is antitone; J(A, s, x, t) = inf over r < t of J(A, s, x, r); J(A, s, x, 0) = W(A); J(A, s, x, t) = 0 whenever t > a_s; and for A ≤ B the filtration at A is the one induced from B, that is, the pullback of J(B, s, x, t) along W(A) → W(B) (2.7(a)) equals J(A, s, x, t) (Mathlib `CategoryTheory.Subobject.pullback`).

(b) *Flag expressions* over a set M are built from atoms m ∈ M, constants c ∈ ℝ, shifts (e, c) with c ∈ ℝ, rescalings (e, c) with c > 0, meets e ∧ f and sums e + f. Fix an object X of C and v assigning to each m and each t ∈ ℝ a subobject v(m)(t) of X. The *weak level* at t is v(m)(t) for an atom; for a constant it is X if t ≤ c and 0 otherwise; a shift gives weak(e)(t − c), a rescaling weak(e)(t/c), and a meet weak(e)(t) ⊓ weak(f)(t); a sum gives the infimum, over r, s ∈ ℝ with r + s < t, of weak(e)(r) ⊔ weak(f)(s). The *strict level* at t is the supremum of weak(e)(s) over s > t. An expression *uses only atoms with property P* when each of its atoms has P; constants impose nothing.

**Statement.**

- (i) The weak level of e + f at t is the left regularisation (the value at t is the infimum over u < t) of the lattice-valued infimal convolution of weak(e) and weak(f), whose value at u is the infimum over r + s = u of weak(e)(r) ⊔ weak(f)(s).

Route (T1). Group the infimum over r + s < t by u = r + s: it is the infimum over u < t of the infimum over r + s = u; infima are those of 2.6(a), which exist for all sets.

*Needs:* §§1.1, 2.6, 2.7, 3.9 and 3.11; Mathlib `CategoryTheory.Subobject.pullback`.

Locators: OAI26lib SAC/StatementsSACSensors.lean (Jets, Expr, Expr.weak, Expr.strict, Expr.UsesOnly).

*Status:* definitions; (i) T1.

**Checks.**

- *A step system exists when transitions are monic.* J(A, s, x, t) = W(A) for t ≤ 0 and 0 for t > 0 is antitone and left-continuous, equals W(A) at 0 and vanishes above a_s > 0; the pullback of W(B) is W(A), and the pullback of 0 along a monomorphism is 0. So it is a system of filtrations whenever every W(A ≤ B) is monic, as the sections conditions require; the pullback of 0 along a map that is not monic is its kernel, not 0.
- *Sums of constants.* weak(c + c′)(t) is X for t ≤ c + c′ and 0 for t > c + c′: the join weak(c)(r) ⊔ weak(c′)(s) is 0 only when r > c and s > c′, which some r + s < t allows exactly when t > c + c′. So it is the weak level of the constant c + c′.
- *Weak and strict levels differ at the jump.* For the constant c, the strict level at t is X for t < c and 0 for t ≥ c, while the weak level at c is X.

### 4.13 Rectangles, label cuts, cylinders and sensors

Fix a functor W : 𝒫 → C into a category with a chosen positive dimension function (2.6(a)), a finite index set I and A : I → 𝒫.

(a) The *rectangle* R(A) is the tensor product of the finite family W(A_i) (2.5(a)). For A ≤ B pointwise, the *transition* R(A) → R(B) is the tensor product (2.5(a)) of the maps W(A_i ≤ B_i).

(b) Fix a system J of filtrations for W (4.12(a)). A *test label* is either a cell c, or a slot s (3.11(c)) together with a point x of the curve of its pencil (3.9(a)). The *label cut* at P ∈ 𝒫 and t ∈ ℝ is a subobject of W(P), defined by label. For c it is the subobject of W(P) lowered (2.7(a)) by t⁺·1_c, where t⁺ = max(t, 0): the image of W(P − t⁺·1_c) → W(P). For (s, x) it is the filtration level J(P, s, x, t). Let m = (i, ℓ) with ℓ a test label, and t ∈ ℝ. The *cylinder* at (m, t) is the tensor product of subobjects (2.5(b)) of the family indexed by j which is all of W(A_j) for j ≠ i and, for j = i, the label cut of ℓ at A_i and t.

(c) A subobject u of R(A) is a *sensor* if, for each ε > 0, there are a flag expression e (4.12(b)) and a t ∈ ℝ as follows: the atoms of e lie in I × test labels, each atom m read as the filtration t ↦ cylinder at (m, t), and d(u, weak level of e at t) < ε or d(u, strict level of e at t) < ε, with d as in 2.6(b).

**Statement.**

- (i) ⊤ and ⊥ are sensors of every rectangle R(A).
- (ii) The sensors of R(A) are the closure, for the metric d, of the set of weak and strict levels of flag expressions with atoms in I × test labels.

Route (T1).
- (i) The constant c has weak level ⊤ at t ≤ c and ⊥ at t > c, at distance 0 from ⊤ and ⊥.
- (ii) A restatement of (c): u is a sensor exactly when every ball around u meets that set.

*Needs:* §§1.1, 1.2, 2.5, 2.6, 2.7, 3.9, 3.11 and 4.12.

Locators: OAI26lib SAC/StatementsSACSections.lean (rectangle, transition); SAC/StatementsSACSensors.lean (TestLabel, probe, box, cylinder, Sensor).

*Status:* definitions; (i) and (ii) T1.

**Checks.**

- *Label cuts of cells at nonpositive levels.* For t ≤ 0, t⁺ = 0 and the label cut of a cell is the image of the identity of W(P), that is ⊤; only t > 0 lowers.
- *The empty rectangle.* For I = ∅, R(A) is the unit and expressions have no atoms, so they are built from constants and their levels are ⊤ and ⊥; as d is a metric, the sensors of R(A) are exactly ⊤ and ⊥.

### 4.14 Entropy inequalities and the entropy law

(a) For finite Ω and p : Ω → ℝ (log as in the Conventions): entropy(p) = Σ_a −p(a)·log p(a); for a probability vector p this is Tau Ceti's `TauCeti.labelEntropy` of the identity label for the law of p. For a predicate P, p(P) = Σ_(x : P(x)) p(x), the probability of the event P for a probability vector p (Mathlib `PMF.toMeasure_apply_fintype`). Let O be linearly ordered and y : Ω → ∏_(o∈O) Y_o. For x ∈ Ω and any real p put s_o(x) = log p(y_j = y_j(x) for j < o) − log p(y_j = y_j(x) for j ≤ o), and H_o = Σ_x p(x)·s_o(x), to which outcomes with p(x) = 0 contribute 0.

(b) A real function w on the finite subsets of a set S satisfies the *entropy inequality* if the following holds for all finite I, finite linearly ordered O, finite A_i, B_o ⊆ S, finite sets X_i, sets Y_o, functions p_i : X_i → ℝ and y : ∏X_i → ∏Y_o. Assume p_i > 0, Σ_x p_i(x) = 1, y injective, and, for all o, all s ∈ B_o and all x, z: if x_i = z_i for every i with s ∈ A_i and y(x)_j = y(z)_j for every j < o, then y(x)_o = y(z)_o. Then Σ_i w(A_i)·entropy(p_i) ≤ Σ_o w(B_o)·H_o, for p(x) = ∏_i p_i(x_i) on ∏X_i.

(c) *Entropy law.* W, with a system J of filtrations (4.12(a)), satisfies the *entropy law* if, for all finite nonempty I, all A : I → 𝒫, all finite S and all families (u_k)_(k∈S) of sensors of R(A) (4.13(c)), the function s ↦ size(⋀_(k∈s) u_k) (⊤ at ∅) on the finite subsets of S satisfies (b).

**Statement.**

- (i) For a probability vector p with p(x) > 0, s_o(x) is the conditional self-information of y_o given y_(<o) at x, and H_o is the conditional entropy H(y_o | y_(<o)) (Tau Ceti `TauCeti.conditionalLabelEntropy`, finite here, and its real-valued form `TauCeti.condLabelEntropy`).
- (ii) *Chain rule.* For a probability vector p and finite O, Σ_o H_o = H(y), the entropy of the law of y (Gray-EIT, Corollary 2.5.1, p. 41).

Route (T1).
- (i) For finite labels, the conditional distribution of y_o given y_(<o) at a value of positive mass is the quotient of the two event probabilities (Mathlib `ProbabilityTheory.condDistrib_apply_of_ne_zero`), so the integrand of `TauCeti.conditionalLabelEntropy` at x is s_o(x), and the outcomes of mass 0 do not count.
- (ii) For p(x) > 0 the sum of the s_o(x) over the finite linear order O telescopes to log p(true) − log p(y = y(x)) = −log p(y = y(x)); summing against p gives H(y). The two-label forms are Tau Ceti `TauCeti.labelEntropy_pair_eq_add` and `TauCeti.conditionalLabelEntropy_pair_eq_add`, and induction on O is an alternative route.

*Needs:* §§2.6, 4.12 and 4.13; Mathlib `Real.log`, `Real.negMulLog`, `PMF.toMeasure_apply_fintype`, `ProbabilityTheory.condDistrib_apply_of_ne_zero`; Tau Ceti `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.conditionalLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.conditionalLabelEntropy_pair_eq_add`.

Locators: OAI26lib SAC/StatementsSACSensors.lean (Protocol.entropy, Protocol.event, Protocol.surprise, Protocol.charge, EntropyIneq, EntropyLaw).

*Status:* definitions; (i) and (ii) T1, drawn from the definitions.

**Checks.**

- *Two fair bits.* For y = (x₁, x₂) with independent fair bits and O = {1 < 2}, H₁ = H₂ = log 2 and the sum is log 4 = H(y); for the copy y = (x₁, x₁), H₁ = log 2 and H₂ = 0, summing to log 2 = H(y).
- *The inequality forces w(A) ≤ w(∅).* Take I = {1} with A₁ = A, O = {o} with B_o = ∅, X₁ = {0, 1} with the uniform p₁ and y the identity. The hypothesis on y is empty, and (b) reads w(A)·log 2 ≤ w(∅)·log 2. So an increasing function such as the cardinality fails the entropy inequality, while s ↦ size(⋀_(k∈s) u_k) is decreasing, as the entropy law needs.
- *Zero masses.* In (a) an outcome with p(x) = 0 contributes 0 to H_o although s_o(x) may involve log 0 = 0; (b) asks p_i > 0, so no such outcome occurs there.

### 4.15 Stocks and sensor closure

(a) A *stock* for weights w (1.3) consists of four pieces of data:
- a small category C, abelian, ℚ-linear and symmetric monoidal (Mathlib `CategoryTheory.SmallCategory`, `CategoryTheory.Abelian`, `CategoryTheory.Linear`, `CategoryTheory.SymmetricCategory`), with a chosen positive dimension function (2.6(a)); its objects and morphisms lie in the universe one level above the lowest, the lowest being the universe of the finite index sets I of (b); no compatibility of the tensor product with addition or scalar multiplication of morphisms is assumed;
- a functor W : 𝒫 → C, with 𝒫 ordered pointwise as a category;
- the sections conditions for w satisfied by W (2.7(c));
- a system of decreasing left-continuous real filtrations for W (4.12(a)).

(b) A stock has *sensor closure* when, for each finite I and each d : I → 𝒫, the following hold among the subobjects of R(d):
- ⊤ and ⊥ are sensors (4.13(c));
- u ⊓ v is a sensor whenever u and v are;
- the infimum (2.6(b)) of any set of sensors is a sensor;
- for d ≤ e, the image of u → R(d) → R(e) (4.13(a)) is a sensor of R(e) for every sensor u of R(d) (Mathlib `CategoryTheory.Limits.imageSubobject`).

**Statement.**

- (i) The first clause of (b) holds in every stock, by 4.13(i).
- (ii) Although no compatibility is assumed in (a), the tensor product of a stock is additive in each variable, and ℚ-linear in each variable, by 2.6(a): X ⊗ − and − ⊗ X preserve finite limits, hence are additive, and an additive functor between ℚ-linear categories is ℚ-linear, the Hom groups being uniquely divisible.

Route (T1). (i) is 4.13(i). (ii): Mathlib `CategoryTheory.Functor.additive_of_preserves_binary_products`; for q = m/n, n·F(q·f) = m·F(f) and division by n is unique.

*Needs:* §§1.3, 2.6, 2.7, 4.12 and 4.13; Mathlib `CategoryTheory.SmallCategory`, `CategoryTheory.Abelian`, `CategoryTheory.Linear`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.Limits.imageSubobject`, `CategoryTheory.Functor.additive_of_preserves_binary_products`.

Locators: OAI26lib SAC/StatementsSACStock.lean (Stock, SensorClosure).

*Status:* definitions; (i) and (ii) T1. A stock is a hypothesis of the later parts of the family; this roadmap does not construct one.

### Examples

The step system of filtrations (4.12); the constants as flag expressions (4.12, 4.13); two fair bits and their copy (4.14).

### Dependencies

4.12 needs 1.1, 2.6, 2.7, 3.9 and 3.11. 4.13 needs 1.1, 1.2, 2.5, 2.6, 2.7, 3.9, 3.11 and 4.12. 4.14 needs 2.6, 4.12 and 4.13. 4.15 needs 1.3, 2.6, 2.7, 4.12 and 4.13.

## Layer 5: Galois worlds, shapes and presentations of Galois groups

This layer works over a finite set S of primes: the kernel N_S of the passage to the Galois group of the maximal extension of ℚ unramified outside S, decomposition groups of places of Q̄ and the clopen sets of prolongations, worlds with their elementary functions, modes, paints, labels and hues, shapes with their masks, shortness and admissibility, surveys of number fields, presentations of their Galois groups and tags.

### 5.16 Restriction kernels, clopen sets of prolongations and worlds

S is a finite set of primes.

(a) G = Gal(Q̄/ℚ) (Mathlib `Field.absoluteGaloisGroup` of ℚ, realised on Q̄) with the Krull topology. A number field K is *unramified outside S* if no prime outside S divides its discriminant (Mathlib `NumberField.discr`), equivalently its ramified primes lie in S (Tau Ceti `NumberField.mem_ramifiedPrimes_iff_dvd_discr`). N_S ⊆ G is the set of g fixing j(K) pointwise for every number field K unramified outside S and every ℚ-embedding j : K → Q̄. For any field K of characteristic 0, the places of K *over S ∪ {∞}* are those of 1.1(a) whose restriction to ℚ is archimedean or p-adic with p ∈ S.

(b) For a place u of Q̄, g·u = u∘g⁻¹ is a left action of G preserving the restriction to ℚ; the *decomposition group* D_u of u is its stabiliser. A *zone* for u is a locally constant predicate Z on G with Z(g) = Z(h) whenever g·u = h·u; ⊤ and complements of zones are zones.

(c) A *world* over S is: a finite set V with a bijection v ↦ p_v onto the places of ℚ over S ∪ {∞}; places u_v of Q̄ above p_v; and, for each v and each zone Z for u_v, an elementary function π(v, Z) ≥ 0 vanishing on 𝕋, equal at g·u_v to 1 if Z(g) and to 0 otherwise, and 0 at places not above p_v.

**Statement.**

- (i) N_S is the fixing subgroup of ℚ_S, the maximal extension of ℚ in Q̄ unramified outside S (Tau Ceti `TauCeti.RestrictedRamification.maxUnramifiedOutside` for ℚ, with S read as a set of height-one primes of ℤ); it is a closed normal subgroup of G, and it is the closed subgroup generated by the inertia groups at the primes outside S (`TauCeti.RestrictedRamification.fixingSubgroup_maxUnramifiedOutside_eq_inertiaOutsideSubgroup`).
- (ii) The action of (b) is transitive on the places above each p; D_u is closed; g ↦ g·u induces a homeomorphism from G/D_u onto the places of Q̄ above the restriction of u, for the topology of 1.1(v). So the clopen sets of G/D_u correspond, by inverse image, to the clopen sets of G invariant under right multiplication by D_u, and zones for u are their indicator predicates (Mathlib `LocallyConstant.equivClopens`).
- (iii) *Worlds exist.* For every finite S and every choice of the u_v, π(v, Z) = the indicator of {g·u_v : Z(g)} is a pinned elementary function, so every such choice is a world.

Route (T1).
- (i) ℚ_S is the compositum of the finite subextensions of Q̄ unramified outside S, which are the j(K) of (a) (a number field is unramified at p exactly when p does not divide its discriminant); the fixing group of a supremum of intermediate fields is the intersection of their fixing groups (Tau Ceti `IntermediateField.fixingSubgroup_iSup`). Fixing groups are closed (Mathlib `IntermediateField.fixingSubgroup_isClosed`) and ℚ_S is Galois over ℚ, being stable under G.
- (ii) Transitivity is Tau Ceti `AbsoluteValue.Place.exists_smul_eq_of_under_eq`. For a finite Galois subextension F, the map g ↦ (g·u)|_F = g|_F·(u|_F) (`AbsoluteValue.Place.under_smul`) is constant on cosets of the open subgroup Gal(Q̄/F), so g ↦ g·u is continuous for the inverse-limit topology; it is surjective by transitivity, G is compact and the target Hausdorff, so the induced bijection from G/D_u is a homeomorphism and D_u, a fibre, is closed. Clopen sets of G/D_u pull back to right-D_u-invariant clopen sets of G (Mathlib `Topology.IsQuotientMap.isClopen_preimage`, `QuotientGroup.isQuotientMap_mk`).
- (iii) By (ii) the set {g·u_v : Z(g)} is clopen, hence compact open, in the compact fibre above p_v; by 1.1(vi) its indicator, extended by 0, is a pinned elementary function, with the values required.

*Needs:* §1.1; Mathlib `Field.absoluteGaloisGroup`, `NumberField.discr`, `IntermediateField.fixingSubgroup`, `IntermediateField.fixingSubgroup_isClosed`, `AbsoluteValue.comp`, `MulAction.stabilizer`, `LocallyConstant.equivClopens`, `Topology.IsQuotientMap.isClopen_preimage`, `QuotientGroup.isQuotientMap_mk`; Tau Ceti `NumberField.mem_ramifiedPrimes_iff_dvd_discr`, `TauCeti.RestrictedRamification.maxUnramifiedOutside`, `TauCeti.RestrictedRamification.fixingSubgroup_maxUnramifiedOutside_eq_inertiaOutsideSubgroup`, `IntermediateField.fixingSubgroup_iSup`, `AbsoluteValue.Place.instMulAction`, `AbsoluteValue.Place.under_smul`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`; GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension).

Locators: OAI26lib LAU/Survey.lean (Unram, Trivial, Here, shift, Zone, World).

*Status:* definitions; (i)–(iii) T1.

**Checks.**

- *S = ∅.* Every number field other than ℚ has |disc| > 2 (Mathlib `NumberField.abs_discr_gt_two`), hence a ramified prime, so ℚ_∅ = ℚ and N_∅ = G.
- *S = {2}.* ℚ(i) has discriminant −4, so for S = {2} it lies in ℚ_S; complex conjugation moves i and is not in N_S.
- *Decomposition groups.* The two places of ℚ(i) above 5 are exchanged by complex conjugation (Conventions), so for a place u of Q̄ above 5 the image of D_u in Gal(ℚ(i)/ℚ) is trivial. For an archimedean u, D_u has order 2, generated by the complex conjugation of an embedding Q̄ → ℂ defining u.

### 5.17 Modes, paints, labels and hues

Fix a finite set S of primes and a world W over S (5.16(c)), with index set V and reference places u_v.

(a) A *mode* is the global mode, or the local mode at some v ∈ V. A *paint* is any map x : ℝ → G; paints carry the product topology of the Krull topology on G. Elements a, b ∈ G *agree* in the global mode when a⁻¹b ∈ N_S (5.16(a)), and in the local mode at v when a = b. An element d ∈ G is *admissible* in the global mode always, and in the local mode at v when d ∈ D_(u_v) (5.16(b)).

(b) For a mode m, a finite F ⊂ ℝ and paints x, y: x is *related* to y on F when some admissible d makes x(i)d agree with y(i) for each i ∈ F. For any set X, a *label* of m on F is a locally constant map f from paints to X (Mathlib `IsLocallyConstant`) with f(x) = f(y) whenever x is related to y on F. A *hue* of m is a locally constant f : G → X with f(a) = f(b) whenever a and b agree.

**Statement.**

- (i) Being related on F is an equivalence relation: the admissible elements of m form a subgroup of G (all of G in the global mode, D_(u_v) in the local mode at v), and in the global mode N_S is moreover a normal subgroup of G.
- (ii) Locally constant maps into X are the continuous ones for the discrete topology on X, so by Mathlib `Topology.IsQuotientMap.continuous_iff` a map on the target of a quotient map q is locally constant exactly when its composite with q is; hence the labels on F are the locally constant maps on the quotient of the space of paints by the relation, composed with the quotient map.
- (iii) For F = ∅ any two paints are related (d = 1), so a label on ∅ is constant.

Route (T1). (i) Reflexivity by d = 1; symmetry by d⁻¹, using normality of N_S in the global mode (x(i)d agrees with y(i) means d⁻¹x(i)⁻¹y(i) ∈ N_S, and conjugating by d gives y(i)d⁻¹ agreeing with x(i)); transitivity by the product of the two admissible elements. (ii) and (iii) as stated.

*Needs:* §5.16; Mathlib `IsLocallyConstant`, `Topology.IsQuotientMap.continuous_iff`.

Locators: OAI26lib LAU/Survey.lean (Mode, Paint, Mode.Agree, Mode.Dec, Mode.Rel, Mode.Label, Mode.Hue).

*Status:* definitions; (i)–(iii) T1.

**Checks.**

- *S = ∅ in the global mode.* N_∅ = G (5.16, Checks), so any two elements agree, every hue is constant, any two paints are related on every F, and every label of the global mode is constant.
- *The side of d.* In the local mode at v, x is related to y on {i} exactly when x(i)⁻¹y(i) ∈ D_(u_v); the variant d·x(i) would ask y(i)x(i)⁻¹ ∈ D_(u_v), a different condition when D_(u_v) is not normal, as for an archimedean u_v, whose decomposition group of order 2 is not normal in G.

### 5.18 Shapes, masks and admissibility

(a) Fix a finite set I ⊂ ℝ. A *shape* on I consists of three pieces of data:
- a finite *face* contained in I;
- a *root* r in the face;
- for every real i, an element s_i of 𝒮 (1.2(b)) that is pointwise ≥ 0 and has compact support (1.2(b)).

The *leaves* are the elements of the face other than r. The *window* of index i is win_i(g, t) = s_i(t, g), for g ∈ G and t ∈ ℝ.

(b) Let t, d : ℝ → ℝ and let x be a paint. The *mask* holds when d(i) > 0 for every i in the face and every leaf i satisfies d(i) + e^(t(r)−t(i))·d(r) < win_i(x(i)x(r)⁻¹, t(i) − t(r)). Shapes are preordered by a ≤ b when face(a) ⊆ face(b) and, for all (t, d, x), the mask of b implies the mask of a. A paint x is *good* when, for each leaf i, the function t ↦ win_i(x(i)x(r)⁻¹, t) is not identically 0. For real ℓ, a shape is *ℓ-short* when each leaf i has reals l, h with h − l < ℓ such that, for all g and t, win_i(g, t) > 0 forces l ≤ t ≤ h.

(c) reach(S) is the infimum of log p over the primes p ∉ S. In the global mode a shape is *admissible* when, for every real i, the map g ↦ win_i(g, ·) from G to functions ℝ → ℝ is a hue of the global mode (5.17(b)), and the shape is reach(S)-short. In a local mode every shape is admissible.

**Statement.**

- (i) Both conditions of good paints and of shortness quantify over leaves only, so a shape with no leaves has every paint good and is ℓ-short for every real ℓ.
- (ii) Since S is finite there are primes outside S, and since log is increasing the infimum is attained at the least of them: reach(S) is the logarithm of the least prime outside S.
- (iii) Every window g ↦ win_i(g, ·) is locally constant on G, by 1.2(ii); so the hue condition of (c) asks only that the window be invariant under N_S.

Route (T1). (i) and (ii) as stated; (iii) s_i ∈ 𝒮 is admissible by 1.2(iii), and 1.2(ii) gives local constancy.

*Needs:* §§1.2, 5.16 and 5.17; Mathlib `Real.log`, `Nat.Primes`.

Locators: OAI26lib LAU/Survey.lean (Shape, Shape.Leaf, Shape.wind, Shape.mask, the preorder on shapes, Shape.Good, Shape.Short, reach, Mode.Ok).

*Status:* definitions; (i)–(iii) T1.

**Checks.**

- *Values of reach.* reach(∅) = log 2 ≈ 0.6931 and reach({2, 3}) = log 5 ≈ 1.6094; a supremum in place of the infimum would be +∞.
- *A shape without leaves.* With face {r}, the mask says only d(r) > 0, every paint is good, and the shape is admissible in the global mode exactly when its windows are hues.

### 5.19 Surveys, presentations of Galois groups and tags

(a) A *survey* of a number field K is a ℚ-algebra embedding j : K → Q̄ together with, for each place w of K over S ∪ {∞} (5.16(a)), a place r_w of Q̄ with r_w∘j = w.

(b) For a world W over S (5.16(c)), a *presentation* over K consists of: a survey (j, r); a finite set V with a bijection w ↦ v_w onto the places of K over S ∪ {∞} (r_w := r at v_w); δ : V → indices of W with v_w above the ℚ-place of δ(w); compact Hausdorff groups H, Q and D_w; continuous homomorphisms ι : H → G, injective, with image the g fixing j(K) pointwise; π : H → Q, surjective, with π(h) = 1 exactly when ι(h) ∈ N_S; and λ_w : D_w → H, injective, with image the h with ι(h)·r_w = r_w (5.16(b)).

(c) Let F ⊂ ℝ be finite and x a paint (5.17(a)). g : ℝ → Q is a *global tag* of x on F if some u ∈ G gives, for each i ∈ F, an h ∈ H with ι(h) = x(i)u and π(h) = g(i). g : ℝ → H is a *local tag* of x on F at w ∈ V if some u ∈ G sends r_w to the reference place of W at δ(w) and ι(g(i)) = x(i)u for i ∈ F.

**Statement.**

- (i) *Standard model.* For a survey (j, r) of K, put H = Gal(Q̄/j(K)) (Mathlib `IntermediateField.fixingSubgroup`) with ι the inclusion; Q = H/(H ∩ N_S) with π the projection; V the places of K over S ∪ {∞}, δ(w) the index of the restriction of w to ℚ; and D_w the stabiliser of r_w in H with λ_w the inclusion, for a nonarchimedean r_w the decomposition group of its valuation ring (Mathlib `ValuationSubring.decompositionSubgroup`). These form a presentation. So every survey extends to a presentation, and every number field has a survey.
- (ii) Restriction to j(K)ℚ_S has kernel H ∩ N_S (Mathlib `AlgEquiv.ker_restrictNormalHom`) and is surjective (`AlgEquiv.restrictNormalHom_surjective`), so Q ≅ Gal(j(K)ℚ_S/j(K)) as topological groups. Q is the image of H in G/N_S; since j(K)ℚ_S lies in the maximal extension of j(K) unramified at the finite places not above S, Q is a quotient of the Galois group of that extension over j(K), in general a proper one.
- (iii) For F = ∅ every g : ℝ → Q is a global tag (u = 1). A g : ℝ → H is a local tag on ∅ at w exactly when some u ∈ G sends r_w to the reference place at δ(w), and such a u always exists, both places lying above the same place of ℚ.

Route (T1).
- (i) H is closed in the profinite G (`IntermediateField.fixingSubgroup_isClosed`), so compact Hausdorff; H ∩ N_S is closed and normal in H, so Q is compact Hausdorff and π continuous and surjective, with kernel H ∩ N_S; the stabiliser of r_w is closed (5.16(ii)); δ is defined because w restricts to a place of ℚ over S ∪ {∞}. A survey exists: j exists as Q̄ is algebraically closed, and each w∘j⁻¹ on j(K) extends to Q̄ (Tau Ceti `AbsoluteValue.Place.exists_under_eq`).
- (ii) ℚ_S is Galois over ℚ, so j(K)ℚ_S is Galois over j(K); the isomorphism is a continuous bijection from a compact space to a Hausdorff one.
- (iii) Transitivity of G on the places above a place of ℚ (Tau Ceti `AbsoluteValue.Place.exists_smul_eq_of_under_eq`).

*Needs:* §§5.16 and 5.17; Mathlib `AlgebraicClosure`, `IntermediateField.fixingSubgroup`, `IntermediateField.fixingSubgroup_isClosed`, `AlgEquiv.ker_restrictNormalHom`, `AlgEquiv.restrictNormalHom_surjective`, `ValuationSubring.decompositionSubgroup`; Tau Ceti `AbsoluteValue.Place.exists_under_eq`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`.

Locators: OAI26lib LAU/Survey.lean (Survey, Team, Nation, Nation.Global, Nation.Local).

*Status:* definitions; (i)–(iii) T1, comparisons drawn from the definitions.

**Checks.**

- *K = ℚ.* j is the inclusion, H = G, Q = G/N_S and D_w = D_(r_w); for S = ∅, Q is trivial by 5.16, Checks.
- *Local tags on ∅ always exist.* By (iii) the condition "some u sends r_w to the reference place" always holds, so on F = ∅ every g : ℝ → H is a local tag at every w.

### Examples

S = ∅ and S = {2} (5.16–5.18); the standard presentation over ℚ and over ℚ(i) (5.19).

### Dependencies

5.16 needs 1.1 and GlobalFields Layer 0 (its section on Galois conjugation of places and the space of places of an algebraic extension). 5.17 needs 5.16. 5.18 needs 1.2, 5.16 and 5.17. 5.19 needs 5.16 and 5.17.

## Layer 6: test sites, plazas and scopes

This layer builds the categories in which the later parts read entropy: test sites with null morphisms, losses, the entropy topology and a functor to profinite spaces, their sheaves, costs, entropy and signals; categories with a monic coreflective subcategory and a real dimension, and the test sites their ultrapowers build; plazas, charts and rigs; alphabets, scopes and the certification of a rig by a scope.

### 6.20 Test sites, their sheaves and signals

Composition is written fg: f then g.

(a) A *test site* consists of: a small category T with nonempty Hom-sets, a terminal object ∗, chosen products X × Y with pairing ⟨f, g⟩; an ideal N of *null* morphisms: fg is null if f or g is, ⟨f, g⟩ is null if f and g are, and id_∗ is null; for each f : X → Y a *relative kernel*, a monomorphism ι_f : Z(f) → X with ι_f f null through which every g with gf null factors (Mathlib `CategoryTheory.Limits.kernel` is the case of the zero morphisms), with id_(Z(id_X)) null; a *loss* ℓ with values in [0, ∞] with ℓ(iso) = 0, ℓ(fg) ≤ ℓ(f) + ℓ(g) and ℓ⟨f, g⟩ = ℓ(f) + ℓ(ι_f g); *tails*: for every sequence (X_n) some sequence (A_n) has A_n ≅ A_(n+1) × X_n for all n; *cones*: for f_n : X_(n+1) → X_n and g_n : X_n → Y with f_n g_n = g_(n+1) and ℓ(g_n) ≤ B for all n, there are A and p_n : A → X_n with p_(n+1) f_n = p_n and ℓ(p_0 g_0) ≤ B; a Grothendieck topology J (Mathlib `CategoryTheory.GrothendieckTopology`) in which a sieve S on U covers exactly when the null arrows into U are in S and, for every f : V → U, inf{ℓ(g) : g : W → V, gf ∈ S} = 0; and a functor X from T to nonempty compact Hausdorff totally disconnected spaces and continuous maps.

(b) U is *N-trivial* when id_U is null. For a property P of arrows into U, cost(P) = inf{ℓ(f) : f into U, P(f)}. *Sheaves* are sheaves of abelian groups on J (Mathlib `CategoryTheory.Sheaf`, `AddCommGrpCat`); a sheaf F is *reduced* when |F(U)| ≤ 1 for N-trivial U; entropy(F) = sup over U and x ∈ F(U) of cost(f ↦ f*x = 0).

(c) L(U, A) is the set of locally constant maps X(U) → A (Mathlib `LocallyConstant`), with a*x = x∘X(a) (`LocallyConstant.comap`). A family p of *readable bits* reads x ∈ L(U, A) when x(u) = x(v) whenever no readable bit separates u and v. A *signal* p is a choice of readable bits in each L(U, Bool) such that: every bit p reads is readable; a*x is readable for readable x; every bit on an N-trivial U is readable; and x is readable whenever, for all a : V → U and ε > 0, some b : W → V has ℓ(b) < ε and (ba)*x readable. p ≤ q when every p-readable bit is q-readable. info_A(p, q) = sup over U and x read by p of cost(a ↦ q reads a*x). r *intersects* p and q when, for all A, U and x, r reads x exactly when p and q both do.

**Statement.**

- (i) *Signals as closed subpresheaves.* U ↦ L(U, Bool) is a presheaf on T, and a signal is the same as a subpresheaf P of it that equals its J-closure (Mathlib `CategoryTheory.Subfunctor.sheafify`), contains all bits on N-trivial objects, and contains every bit x ∈ L(U, Bool) with x(u) = x(v) whenever no bit in P(U) separates u and v.

Route (T1). The covering clause of J on null arrows holds automatically: a null arrow a : V → U factors through ι_(id_U) : Z(id_U) → U, whose source is N-trivial, so every bit on it lies in P, and a*x lies in P(V) by stability under pullback. The other covering clause, vanishing of the infima, is the clause with ℓ(b) < ε. Every subpresheaf lies in its J-closure (`CategoryTheory.Subfunctor.le_sheafify`), so equality with the closure is the last clause of a signal.

*Needs:* Mathlib `CategoryTheory.GrothendieckTopology`, `CategoryTheory.Sheaf`, `AddCommGrpCat`, `CategoryTheory.Subfunctor`, `CategoryTheory.Subfunctor.sheafify`, `CategoryTheory.Subfunctor.le_sheafify`, `LocallyConstant`, `LocallyConstant.comap`, `CategoryTheory.Limits.kernel`.

Locators: OAI26lib LAU/Site.lean (TestSite, TestSite.Quiet, TestSite.cost, TestSite.Sh, TestSite.Reduced, TestSite.entropy, TestSite.L, TestSite.pull, Signal, the order on signals, Signal.read, Signal.info, Signal.Intersect).

*Status:* definitions; (i) T1.

**Checks.**

- *The one-object test site.* T with one object ∗ and only its identity, every arrow null, Z(id) = ∗, loss 0, A_n = ∗ and X(∗) a point is a test site, J being the topology in which only the maximal sieve covers. Every sheaf is reduced only if it is 0, entropy(0) = 0, and there is exactly one signal, every bit being readable on the N-trivial ∗; info is then 0.
- *The pairing rule is a chain rule.* ⟨g, f⟩ is ⟨f, g⟩ followed by the swap isomorphism, of loss 0, and conversely, so subadditivity gives ℓ⟨f, g⟩ = ℓ⟨g, f⟩, and the pairing rule forces ℓ(f) + ℓ(ι_f g) = ℓ(g) + ℓ(ι_g f) in [0, ∞], the analogue of H(X) + H(Y | X) = H(Y) + H(X | Y).

### 6.21 Dimensioned test sites

(a) A *category with a monic coreflective subcategory* is a small category C with the following data:
- nonempty Hom-sets, a terminal object, a chosen product X × Y of each pair and, for every f : X → Y, a chosen pullback Z(f) of f along the counit ι_Y of the next item;
- a full subcategory Q of N-trivial objects, containing the terminal object and closed under binary products, that is coreflective (Mathlib `CategoryTheory.Coreflective`) with monic counit ι_X : qX → X; X lies in Q exactly when ι_X is an isomorphism;
- δ : C → ℝ, δ ≥ 0, invariant under isomorphism, zero on Q, with δ(X × Y) = δX + δY and δX ≤ δY + δZ(f) for every f : X → Y.

The null morphisms of C are the arrows factoring through Q.

(b) Such a C and an ultrafilter u on ℕ *build* a test site S (6.20) when S is presented as the ultrapower of C along u: the objects are sequences of objects of C, and the morphisms are sequences a_n : X_n → Y_n modulo equality for u-almost all n, composed componentwise. The presentation is a bijection X ↦ (X_n) from the objects of S to sequences, and a surjection a ↦ [a] onto S(X, Y) with [a] = [b] exactly when a_n = b_n for u-almost all n, preserving identities and composition. Moreover [a] is null exactly when a_n factors through ι_(Y_n) for u-almost all n, and loss([a]) is the limit along u in [0, ∞] of max(0, δY_n − δX_n + δZ(a_n)) (Mathlib `Filter.Tendsto`). S is *dimensioned* if some such C and some ultrafilter finer than the cofinite filter (Mathlib `Ultrafilter`, `Filter.atTop`) build it.

**Statement.**

- (i) In a category as in (a), an arrow into Y is null exactly when it factors through ι_Y, and ι_Y is monic; hence, for f : X → Y, the projection Z(f) → X of the chosen pullback is a relative kernel of f in the sense of 6.20(a), and Z(id_X) is N-trivial.

Route (T1). By the coreflection, an arrow from an object of Q to Y factors uniquely through ι_Y, so an arrow factoring through Q factors through ι_Y, and conversely ι_Y has source in Q. A pullback of the monomorphism ι_Y is a monomorphism, the composite Z(f) → X → Y factors through ι_Y by the pullback square, and an arrow g with gf null has gf through ι_Y, so g factors through Z(f) by the universal property. The pullback of id_X along ι_X is isomorphic to qX, which lies in Q.

*Needs:* §6.20; Mathlib `CategoryTheory.Coreflective`, `CategoryTheory.Limits.IsTerminal`, `CategoryTheory.Limits.BinaryFan`, `CategoryTheory.Limits.PullbackCone`, `CategoryTheory.Limits.IsLimit`, `Ultrafilter`, `Filter.Tendsto`, `Filter.atTop`, `ENNReal.ofReal`.

Locators: OAI26lib LAU/Dimensioned.lean (QuietSource, QuietSource.Builds, TestSite.Dimensioned).

*Status:* definitions; (i) T1.

**Checks.**

- *Identities lose nothing.* For the identity sequence, δX_n − δX_n + δZ(id) = δ(qX_n) = 0, as δ vanishes on Q and is invariant under isomorphism; so loss([id]) = 0, as 6.20(a) asks of isomorphisms.
- *Principal ultrafilters are excluded.* The ultrafilter of the sets containing a fixed n is not finer than the cofinite filter; along it the ultrapower would be C itself, with loss max(0, δY − δX + δZ(a)).

### 6.22 Plazas, charts and rigs

(a) Ab is the category of abelian groups, Mathlib's `ModuleCat ℤ` in the lowest universe. Finite abelian groups are those of Tau Ceti `TauCeti.FiniteAddCommGrp`. Pro C is the opposite of Ind of the opposite of C (Tau Ceti `TauCeti.Pro`, Mathlib `CategoryTheory.Ind`). Write IP(C) = Ind(Pro C) and PIP(C) = Pro(IP(C)). A *plaza* is a category Δ whose Hom-sets lie in the lowest universe and whose objects form a type one universe above it ("small" meaning in the lowest universe throughout), carrying: an abelian structure; all small limits and colimits; AB5 (Mathlib `CategoryTheory.AB5`); well-poweredness (`CategoryTheory.WellPowered`); abelian structures on IP(Δ) and PIP(Δ), given as data; a functor Δ → IP(Δ) equal to the constant pro-object embedding followed by `CategoryTheory.Ind.yoneda`; and a functor IP(Δ) → PIP(Δ) equal to the constant pro-object embedding.

(b) Fix weights w (1.3) and a finite I ⊂ ℝ. A *chart* is a map d : I → 𝒫 such that the width of w at d_i is > 0 for each i; charts are ordered pointwise. A *rig* on (Δ, w, I), Δ a plaza, is a functor (Mathlib `CategoryTheory.Functor`) from the poset of charts to the full subcategory of the functor category from Ab to Δ, whose morphisms are natural transformations (`CategoryTheory.NatTrans`), consisting of the faithful additive functors that preserve finite limits and all small colimits.

*Needs:* §§1.1 and 1.3; Mathlib `ModuleCat`, `CategoryTheory.Ind`, `CategoryTheory.Ind.yoneda`, `CategoryTheory.WellPowered`, `CategoryTheory.AB5`, `CategoryTheory.Abelian`, `CategoryTheory.Limits.HasLimits`, `CategoryTheory.Functor`, `CategoryTheory.NatTrans`, `CategoryTheory.Functor.Faithful`, `CategoryTheory.Functor.Additive`, `CategoryTheory.Limits.PreservesFiniteLimits`; Tau Ceti `TauCeti.FiniteAddCommGrp`, `TauCeti.Pro`.

Locators: OAI26lib LAU/Plaza.lean (Ab, FiniteAb, Pro, Indoors, Outdoors, Plaza, Plaza.IP, Plaza.PIP); LAU/Rig.lean (Chart, Rig).

*Status:* definitions. The collection's abbreviation for Pro is the formula of `TauCeti.Pro`, which this section uses.

**Checks.**

- *Charts at the empty index set.* For I = ∅ there is exactly one chart, the empty map, and a rig on ∅ is one faithful additive left exact cocontinuous functor Ab → Δ.
- *Scaled H.* b·H has width b (1.3), so the constant map with value b·H is a chart exactly when b > 0.

### 6.23 Alphabets, scopes and certification

Fix a plaza Δ (6.22(a)), and read E as the entropy of 6.20(b).

(a) An *alphabet* for Δ is: a test site S (6.20); a functor F : Δ → Sh(S), full, faithful, preserving limits and colimits, whose essential image is the reduced sheaves; such that E(F(Y)) = 0 exactly when Y ≅ 0, and Y ↦ E(F(Y)) is invariant under isomorphism and additive on short exact sequences (Mathlib `CategoryTheory.ShortComplex`); a signal q; a functor amb : Ab → Δ; additive maps cls : L(U, M) → F(amb M)(U), natural in M and U, whose kernel is the q-read labels and which are locally surjective; for each signal p and each M, a subobject grp(p, M) of amb M (Mathlib `CategoryTheory.Subobject`); such that, if q ≤ p, p reads x exactly when cls x lifts to F grp(p, M) and E(F grp(p, M)) = info_M(p, q); and grp(r, M) = grp(p, M) ⊓ grp(p′, M) whenever r intersects p and p′ with p, p′ ≥ q.

(b) A *scope* for a stock A (4.15(a)) over Δ and b ∈ ℝ is an alphabet whose test site is dimensioned (6.21(b)), together with, for each finite I ⊂ ℝ and d : I → 𝒫, a monotone map f_d from the subobjects of R(d) to signals with f_d ≥ q and f_d(⊥) = q, such that: for sensors u and v, f_d(u ⊓ v) intersects f_d(u) and f_d(v); for a sensor u and finite nonempty Z, info_Z(f_d(u), q) = max(size u·log |Z|/b^|I|, 0) (Mathlib `ENNReal.ofReal`); and f_e(transition image of u) = f_d(u) for e ≥ d and sensors u. Moreover, for I ⊆ J and e : J → 𝒫 equal to b·H off I, f_(e|I)(⊤) = f_e(⊤), and likewise on the cylinders of 4.13(b) at labels (s, x) of slot points, at each i ∈ I and level t.

(c) A scope *certifies* a rig R on I (6.22(b)), over Δ and the weights of A, if: there are natural transformations j_d : R_d → amb, one for each chart d on I, with j_e∘R(d ≤ e) = j_d for all charts d ≤ e, such that for every M the component of j_d at M is monic with image grp(f_d(⊤), M); every component of every R(d ≤ e) is monic; and for every chart d and every finite M, E(F R_d M) = max((∏_(i∈I) width(d_i)/b)·log |M|, 0).

*Needs:* §§1.1, 1.3, 4.13, 4.15, 6.20, 6.21 and 6.22; Mathlib `CategoryTheory.Subobject`, `CategoryTheory.ShortComplex`, `ENNReal.ofReal`.

Locators: OAI26lib LAU/Scope.lean (Alphabet, Scope, Scope.Certifies).

*Status:* definitions. Alphabets and scopes are hypotheses of the later parts of the family; this roadmap does not construct one.

**Checks.**

- *The trivial group.* For M = 0, log |M| = 0, so certification asks E(F R_d 0) = 0; R_d is additive, so R_d(0) is a zero object and E vanishes on it by (a): the condition at M = 0 is automatic.
- *The empty index set.* For I = ∅ the product in (c) is 1 and b^0 = 1, so certification asks E(F R_d M) = log |M| and calibration asks info_Z = max(size u·log |Z|, 0).

### Examples

The one-object test site (6.20); the identity sequences in an ultrapower (6.21); the empty index set for charts, rigs and scopes (6.22, 6.23).

### Dependencies

6.20 needs Mathlib only. 6.21 needs 6.20. 6.22 needs 1.1 and 1.3. 6.23 needs 1.1, 1.3, 4.13, 4.15, 6.20, 6.21 and 6.22.

## Downstream consumers

- **LeadingTermsOfLFunctionsOfAbelianVarieties** states the end goal: the order of vanishing at s = 1 and the leading coefficient of the L-function of an abelian variety over a number field, from named inputs written in the vocabulary of this roadmap.
- **AnalyticRecurrencesAndWindowEstimates**, **CellCochainsAndColouredContractions**, **CollarsAndPairedDisksPartV**, **DisplacementAndTestsForFramesAndSharpPairsPartII**, **LatticeReadingsAndLocalLandingPartVI**, **PencilSectionsAndGlobalRoomCountsPartV**, **ProjectiveModelsForTheMissingOrderCriterionPartIII** and **RangeAndSharpnessOfCompactComparison** use the stock with its sections, vanishing, entropy and sensor-closure conditions (2.6–4.15), the worlds, shapes and presentations (5.16–5.19) and the test sites, plazas, rigs and scopes (6.20–6.23) as the vocabulary of their hypotheses.

## Scope and ownership

This roadmap owns every section above: the cells and elementary functions on Λ, admissible functions and weights (Layer 1); the valuation distance, tensor products of subobjects under a functor, positive dimension functions and the sections and vanishing conditions (Layer 2); base-point-free pencils with parametrised target, frames, degrees, free bases and slots (Layer 3); systems of filtrations, flag expressions, sensors, the entropy law, stocks and sensor closure (Layer 4); worlds, modes, hues, shapes, surveys, presentations and tags (Layer 5); and test sites, dimensioned sites, plazas, rigs, alphabets and scopes (Layer 6).

- *Stated by other roadmaps and cited here:* GlobalFields §0.4 (the product decomposition at a locally compact place and the degree sum); AlgebraicCurves §§9.2 and 12A (completed local rings at rational places and orders of vanishing at regular closed points), through the section this roadmap adds; AutomorphicBundles §0.8 (sections of associated bundles as equivariant functions), for 3.10(b); AlgebraicModuliForArithmeticGeometry §1.1 (ℙ¹ as the projective bundle of O²), for 3.9; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1 (the rank distance of a positive valuation is a metric), for 2.6(c).
- *Already in the libraries, and cited:* the list tensor products of objects and morphisms of 2.5(a) (Tau Ceti `TauCeti.listTensor`, `TauCeti.listTensorMap`); the Galois action on the places of a field of characteristic 0, its compatibility with restriction, transitivity for Galois extensions of any degree and the existence of extensions (Tau Ceti `AbsoluteValue.Place.instMulAction`, `AbsoluteValue.Place.under_smul`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`, `AbsoluteValue.Place.exists_under_eq`), the characteristic-0 case of the GlobalFields addition; the equality of the degree of a line bundle as a vector bundle with its Euler degree (Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj`, `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk`), the second statement the filing asked to add to AlgebraicCurves; the order of vanishing as a length, equal to the k-dimension of O_(X,x)/(f) at a k-rational point (Mathlib `Ring.ord`, `Ring.ord_eq_addVal`, `IsLocalRing.length_restrictScalars`, `Module.length_eq_finrank`), the first clause of the AlgebraicCurves addition; the two-label chain rules of entropy (Tau Ceti `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.conditionalLabelEntropy_pair_eq_add`); and the K₀ ring of an exact monoidal category (Tau Ceti `TauCeti.ExactK0.liftRingHom`).
- *Added to other roadmaps by this one:* a section at the end of GlobalFields Layer 0 on Galois conjugation of places and the space of places of an algebraic extension, and a section at the end of AlgebraicCurves Layer 12 on orders of vanishing through formal arcs and zero schemes of sections; both are stated at the end of this README.
- *Where 2.4 belongs.* The identities of 2.4 for an arbitrary function belong in ContinuousRankLatticesAndFiltrationsPartIII Layer 2, beside its rank quantities; they are stated here as a section of this roadmap.
- Test sites (6.20, 6.21) are stated here by their axioms, with the functor to profinite spaces that the signals of 6.20(c) read.

## Exact supplier contracts

### From Mathlib

Fields and Galois theory: `AlgebraicClosure`, `Module.finrank`, `IntermediateField`, `IntermediateField.fixingSubgroup`, `IntermediateField.fixingSubgroup_isOpen`, `IntermediateField.fixingSubgroup_isClosed`, `IsGalois`, `krullTopology_mem_nhds_one_iff`, `AlgEquiv.restrictNormal`, `AlgEquiv.restrictNormalHom_surjective`, `AlgEquiv.ker_restrictNormalHom`, `Field.absoluteGaloisGroup`, `NumberField.IsTotallyComplex`, `NumberField.IsTotallyComplex.nrRealPlaces_eq_zero`, `NumberField.InfinitePlace.card_add_two_mul_card_eq_rank`, `NumberField.discr`, `NumberField.abs_discr_gt_two`, `ValuationSubring.decompositionSubgroup`, `Rat.AbsoluteValue.real`, `padicNorm`, `AbsoluteValue.comp`. Topology: `IsLocallyConstant`, `LocallyConstant`, `LocallyConstant.comap`, `LocallyConstant.equivClopens`, `Topology.IsQuotientMap.continuous_iff`, `Topology.IsQuotientMap.isClopen_preimage`, `QuotientGroup.isQuotientMap_mk`, `MetricSpace`, `CompleteSpace`, `Ultrafilter`, `Filter.Tendsto`, `Filter.atTop`. Linear algebra: `Submodule.mem_iSup_of_directed`, `Submodule.span_eq`, `Finset.toList`, `Module.Invertible`, `Module.Grassmannian`, `Module.Grassmannian.map`. Analysis and measure: `ContDiff`, `iteratedDeriv`, `HasCompactSupport`, `MeasureTheory.Integrable`, `MeasureTheory.Measure.haarMeasure`, `MeasureTheory.Measure.isHaarMeasure_map`, `MeasureTheory.Measure.prod_prod`, `MeasureTheory.integral_map`, `MeasureTheory.integral_prod`, `MeasureTheory.integral_fintype`, `ENNReal.ofReal`, `Real.log`, `Real.negMulLog`, `PMF.toMeasure_apply_fintype`, `ProbabilityTheory.condDistrib_apply_of_ne_zero`. Categories: `CategoryTheory.Abelian`, `CategoryTheory.MonoidalCategory`, `CategoryTheory.MonoidalPreadditive`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.Linear`, `CategoryTheory.SmallCategory`, `CategoryTheory.ShortComplex`, `CategoryTheory.ShortComplex.ShortExact`, `CategoryTheory.Subobject`, `CategoryTheory.Subobject.pullback`, `CategoryTheory.Limits.imageSubobject`, `CategoryTheory.Limits.kernelSubobject`, `CategoryTheory.Limits.kernel`, `CategoryTheory.Functor.additive_of_preserves_binary_products`, `CategoryTheory.Coreflective`, `CategoryTheory.Limits.IsTerminal`, `CategoryTheory.Limits.BinaryFan`, `CategoryTheory.Limits.PullbackCone`, `CategoryTheory.Limits.IsLimit`, `CategoryTheory.GrothendieckTopology`, `CategoryTheory.Sheaf`, `AddCommGrpCat`, `CategoryTheory.Subfunctor`, `CategoryTheory.Subfunctor.sheafify`, `CategoryTheory.Subfunctor.le_sheafify`, `CategoryTheory.yoneda`, `CategoryTheory.Ind`, `CategoryTheory.Ind.yoneda`, `CategoryTheory.WellPowered`, `CategoryTheory.AB5`, `CategoryTheory.Limits.HasLimits`, `CategoryTheory.Limits.PreservesFiniteLimits`, `CategoryTheory.Functor`, `CategoryTheory.NatTrans`, `CategoryTheory.Functor.Faithful`, `CategoryTheory.Functor.Additive`, `ModuleCat`. Geometry: `AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.GeometricallyIntegral`, `AlgebraicGeometry.Scheme.functionField`, `PowerSeries`, `PowerSeries.constantCoeff`, `PowerSeries.order`, `Ring.ord`, `Ring.ord_eq_addVal`, `IsLocalRing.length_restrictScalars`, `Module.length_eq_finrank`. Each is used as stated at the pin.

### From Tau Ceti

Places: `AbsoluteValue.Place` (the ℚ-normalised absolute values of a field of characteristic 0), `AbsoluteValue.Place.instMulAction` (the action (g·w)(x) = w(g⁻¹x)), `AbsoluteValue.Place.under_smul` (the action does not change the restriction to a pointwise fixed subfield), `AbsoluteValue.Place.exists_smul_eq_of_under_eq` (conjugacy of the places above a place for a Galois extension of any degree), `AbsoluteValue.Place.exists_under_eq` (every place extends to a field algebraic over ℚ), `AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank` (local degrees in a tower), `ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois`, `AbsoluteValue.extension`, `AbsoluteValue.maximalSpectrumEquivLiesOver`, `AbsoluteValue.finite_setOf_liesOver`, `AlgHom.restrictNormalHom`, `IntermediateField.fixingSubgroup_iSup`, `NumberField.mem_ramifiedPrimes_iff_dvd_discr`, `TauCeti.RestrictedRamification.maxUnramifiedOutside`, `TauCeti.RestrictedRamification.fixingSubgroup_maxUnramifiedOutside_eq_inertiaOutsideSubgroup`. Topology: `TauCeti.isLocallyConstant_iff_exists_comp_quotientMk_eq` (on a compact group, locally constant means factoring through a finite quotient by an open normal subgroup), `LocallyConstant.compactlySupported_eq_span` (in a Hausdorff space the compactly supported locally constant functions are spanned by indicators of compact open sets). Categories: `TauCeti.listTensor`, `TauCeti.listTensorMap`, `TauCeti.listTensor_nil`, `TauCeti.listTensor_cons`, `CategoryTheory.FreeMonoidalCategory.projectObj_listTensor_of`, `CategoryTheory.imageSubobject_eq_top_iff_epi`, `TauCeti.ExactK0`, `TauCeti.ExactK0.liftRingHom`, `TauCeti.ExactStructure.abelian`, `TauCeti.ExactStructure.IsMonoidal`, `TauCeti.Pro` (the pro-category as (Ind Cᵒᵖ)ᵒᵖ), `TauCeti.FiniteAddCommGrp`, `TauCeti.CommAlgCat.fullyFaithfulPointsSheafFunctor`. Geometry: `Module.invertible_iff_rankAtStalk_eq_one`, `AlgebraicGeometry.Scheme.Modules.frameTorsor` (frames φ with g·φ = φ∘g⁻¹), `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_pullback_eq_finrank_functionField_mul_of_isCurveOver`, `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.IsEffective.eulerDegree_toLineBundleClass`, `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj`, `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk`, `TauCeti.IsDiscreteValuationRing.mem_maximalIdeal_pow_iff_le_addVal`. Entropy: `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.conditionalLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.conditionalLabelEntropy_pair_eq_add`.

### From TauCetiRoadmap.GlobalFields

§0.4: for a finite extension L/K and a locally compact place v of K, the places above v are finite and nonempty, L ⊗_K K_v → ∏_(w|v) L_w is surjective with nilpotent kernel and an isomorphism for separable L/K, and Σ_(w|v) [L_w : K_v] = [L : K] when L ⊗_K K_v is reduced. Used in 1.1 and in the addition below.

*The section this roadmap adds at the end of Layer 0*, after the sections of that layer:

**Galois conjugation of places and the space of places of an algebraic extension.** Let K be a field, Ω an extension of K and v a place of K (§0.1). Prove:
- (a) For an automorphism σ of Ω over K and a place w of Ω, the absolute values x ↦ |σ⁻¹x|_w form a place σw of Ω, with the same restriction to K as w. So Aut(Ω/K) acts on the left on the places of Ω above v.
- (b) If Ω/K is Galois, of finite or infinite degree, Gal(Ω/K) acts transitively on the places of Ω above v.
- (c) For Ω = L finite over K, w | v and σ an automorphism of L over K, σ extends to an isomorphism of complete fields L_w → L_(σw) over K_v, isometric for the representatives |·|_w and |·|_(σw) = |σ⁻¹·|_w; so [L_w : K_v] = [L_(σw) : K_v].
- (d) For L/K finite Galois, [L_w : K_v] = [L : K]/#{places of L above v} for every w | v.
- (e) For Ω/K algebraic, the places of Ω above v, with the restriction maps, are the inverse limit of the finite sets of places above v of the fields L, L running over any cofinal family of finite subextensions; the inverse-limit topology is profinite, does not depend on the cofinal family, and the sets of places with a given restriction to such an L are a basis of compact open sets.

*Route.* (a) σ is an isometry from (Ω, |σ⁻¹·|_w) to (Ω, |·|_w), equivalence is preserved, and σ fixes K. (b) For a nonarchimedean v, places of an algebraic extension above v correspond to valuation rings above the valuation ring of v, and Tau Ceti `ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois` conjugates them; for an archimedean v, K has characteristic 0, the places above v are given by embeddings into ℂ over one embedding of K, and two such embeddings of the normal extension Ω differ by an automorphism. In characteristic 0 with the ℚ-normalised representatives this is Tau Ceti `AbsoluteValue.Place.exists_smul_eq_of_under_eq`, and for a finite Galois extension of function fields and places trivial on the constants it is AlgebraicCurves §6.5. (c) σ is uniformly continuous from (L, w) to (L, σw) and extends to the completions, fixing the closure of K. (d) L ⊗_K K_v is reduced, L/K being separable, so Σ_(w|v) [L_w : K_v] = [L : K]: by §0.4 at a locally compact v, in particular at every archimedean v (§0.3), and at a nonarchimedean v by Tau Ceti `AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank` with trivial bottom step, through the bijection between the maximal ideals of K_v ⊗_K L and the extensions of v (`AbsoluteValue.maximalSpectrumEquivLiesOver`). By (b) and (c) all terms are equal (Milne-ANT, Proposition 8.10 and its proof, p. 139, for number fields). (e) Ω is the directed union of the L, and an absolute value on Ω is determined by its restrictions; a compatible family of places, each represented by the representative extending a fixed representative of v, glues to an absolute value on Ω. The sets of places above v of the L are finite (§0.4; Tau Ceti `AbsoluteValue.finite_setOf_liesOver` at a nonarchimedean v) and nonempty (an extension of v exists: a maximal ideal P of K_v ⊗_K L gives Tau Ceti `AbsoluteValue.extension` above v), so the inverse limit is a nonempty profinite space, and cofinal families give the same limit.

**Checks.**
- L = ℚ(i) over ℚ: above 5 two places, exchanged by complex conjugation, each with [ℚ_5 : ℚ_5] = 1 = 2/2; above 3 one place with local degree 2 = 2/1.
- L = ℚ(∛2) over ℚ is not Galois: above ∞ there are two places, the real one with local degree 1 and the complex one with local degree 2, so (d) fails without the Galois hypothesis.
- For Ω = Q̄ and v = ∞, the places above ∞ are the embeddings Q̄ → ℂ up to complex conjugation; the basic set of places restricting to the archimedean place of ℚ(i) is all of them.

### From TauCetiRoadmap.AlgebraicCurves

§9.2: at a rational place of a function field over k the completed valuation ring is k⟦T⟧ with T a uniformiser. §12A: curves as schemes, and ord_x at a regular closed point through the discrete valuation ring stalk, with the point–place dictionary. Used through the section below.

*The section this roadmap adds at the end of Layer 12*, after 12G:

**Orders of vanishing through formal arcs and zero schemes of sections.** Let k be a field, X a scheme over k and x a closed point of X with residue field k at which the local ring O_(X,x) is a discrete valuation ring, and let f ∈ O_(X,x). Prove:
- (a) ord_x(f) = dim_k O_(X,x)/(f) (for f ≠ 0), where ord_x is the normalised valuation of O_(X,x).
- (b) ord_x(f) is the least order in k⟦t⟧ of γ*f over the k-morphisms γ : Spec k⟦t⟧ → X sending the closed point to x (the order of 0 being ∞); it is attained by every γ inducing an isomorphism of the completed local ring of X at x with k⟦t⟧, and such γ exist.
- (c) If k is algebraically closed, X is of finite type over k with all local rings at closed points discrete valuation rings, L is a line bundle on X and s a section of L whose zero scheme Z(s) is finite over k, then dim_k Γ(Z(s), O) = Σ_x ord_x(s), the sum over the closed points of Z(s).

In particular these hold at every closed point of a smooth curve over an algebraically closed field k.

*Route.* (a) Mathlib `Ring.ord` is the length of O_(X,x)/(f) and `Ring.ord_eq_addVal` identifies it with the valuation on a discrete valuation ring; `IsLocalRing.length_restrictScalars` and `Module.length_eq_finrank` turn the length into the k-dimension, the residue field being k. (b) The completed local ring is k⟦u⟧ for a uniformiser u: k maps isomorphically onto the residue field, so every element has a unique u-adic expansion with coefficients in k (§9.2 states this at the rational places of a function field, and §12A matches them with closed points); and f = (unit)·u^n with n = ord_x(f). A γ is a local k-homomorphism O_(X,x) → k⟦t⟧, which extends to k⟦u⟧ → k⟦t⟧ with u going to a series of order m ≥ 1 or to 0; the order of γ*f is then n·m or ∞, at least n, with equality exactly when m = 1, that is when the extension is an isomorphism (Tau Ceti `TauCeti.IsDiscreteValuationRing.mem_maximalIdeal_pow_iff_le_addVal`). (c) Z(s) is finite over k, hence affine and Artinian, so Γ(Z(s), O) is the product of the local rings O_(X,x)/(s_x) at its points, which are closed with residue field k, and (a) gives their dimensions.

**Checks.**
- On 𝔸¹ at x = 0, f = x²: the arc t ↦ t gives order 2, the arc t ↦ t² gives 4, and the constant arc gives ∞; the least is 2 = dim_k k[x]_(x)/(x²).
- On ℙ¹ over k, the section x₀ of O(1) has zero scheme one reduced point, of k-dimension 1 = ord_[0:1](x₀).

### From TauCetiRoadmap.AutomorphicBundles

§0.8: sections of the bundle associated with a torsor and a representation are the functions on the torsor with f(tp) = ρ(p)⁻¹f(t), compatibly with frame changes. Used in 3.10(b) for the character a ↦ a^d of the frame torsor of L.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.1: the projective bundle P_S(E) of invertible quotients, with its classifying maps and base change; over Spec R the points of P(O²) over the identity are the rank-one quotients of R². Used in 3.9 for ℙ¹_K.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

§2.2(b): the rank distance of an increasing valuation on a lattice is a pseudometric. §3.1: for a valuation, the rank distance is a metric exactly when the valuation is strictly increasing. Used in 2.6(c).

## References

- [OAI26lib] OpenAI, *Formal library accompanying the OpenAI Math Release preprints* (repository openai/math, folder lean/OAI/NumberTheory), commit a2bbc6f, 2026; files BirchSwinnertonDyer/BSDSpec/SAC/Poles.lean, StatementsSACSections.lean, StatementsSACSensors.lean, StatementsSACStock.lean, Pencil.lean and BirchSwinnertonDyer/BSDSpec/Laurent/Survey.lean, Site.lean, Dimensioned.lean, Plaza.lean, Rig.lean, Scope.lean. Machine-written, unrefereed; cited by file and declaration name.
- [Milne-ANT] J. S. Milne, *Algebraic Number Theory*, course notes, version 3.08, 2020: Proposition 8.2 (p. 136) and Proposition 8.10 with its proof (p. 139).
- [Gray-EIT] R. M. Gray, *Entropy and Information Theory*, first edition, corrected, 2023 (author's edition): Corollary 2.5.1 (p. 41).
