# Review of MatroidIntersectionCohomology (pull request #5479 at 32150e6)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the theorem the roadmap is named for, nonnegativity of the coefficients of `P_M` for every finite loopless matroid, can be stated at the pins in about fifteen lines, and `Suggested.lean` neither states it nor is right in saying it cannot be stated. The three findings of the previous review are repaired, and every mathematical statement of the README that I checked against BHM20, BHMPW (arXiv v2) and BV20 agrees with the sources; the restriction of the marked statements to non-coloops is a correct sharpening of the source. There are four small corrections and two format notes, none blocking. Three points are left for the human reviewers.

## R01 (P2) — Nonnegativity of the coefficients of `P_M` is statable at the pins, and `Suggested.lean` does not state it

The acceptance file states three facts about the augmented Chow ring (all from BHM20) and nothing from Layers 2–3, so a library could pass it without ever constructing `IH(M)` or touching `P_M`. Its docstring says the "same-EPW coefficient identities of README §§2–3 need those module and polynomial carriers", and the README repeats that the IH families "and the supplied EPW polynomial still require their own carriers". That is true of the two graded-dimension formulas of §3.2, which mention `IH(M)`, but not of their conclusion "every coefficient of P_M is a nonnegative integer" (§3.2, line 264; BHMPW Theorem 1.2(1)), which mentions only the polynomial. The family `P` is characterised by a predicate on Mathlib carriers: the acceptance file of MatroidKazhdanLusztigPolynomials (the open supplier, at its head) writes it as `IsKL`, with Whitney's `charPoly`, in twelve lines.

I wrote the following in a test file appended to this roadmap's definitions (so `[Fintype E]` is in scope, with `open Polynomial Matroid`); it elaborates at the pins with `sorry` the only warning:

```lean
noncomputable def charPoly (M : Matroid E) : ℤ[X] :=
  ∑ A ∈ M.ground_finite.toFinset.powerset,
    (-1 : ℤ[X]) ^ A.card * X ^ ((M.eRk M.E).toNat - (M.eRk (A : Set E)).toNat)
def IsKL (P : Matroid E → ℤ[X]) : Prop :=
  ∀ M : Matroid E, M.Loopless →
    (M.eRank = 0 → P M = 1) ∧
    (0 < M.eRank → 2 * (P M).natDegree < M.eRank.toNat) ∧
    (P M).reflect M.eRank.toNat =
      ∑ F ∈ (Set.toFinite {F | M.IsFlat F}).toFinset, charPoly (M ↾ F) * P (M ／ F)
theorem kl_coeff_nonneg {P : Matroid E → ℤ[X]} (h : IsKL P) (M : Matroid E)
    (hM : M.Loopless) (k : ℕ) : 0 ≤ (P M).coeff k := by
  sorry
```

The smallest repair: add this statement (the two definitions repeated in this roadmap's namespace as an interface to MatroidKazhdanLusztigPolynomials §1.2, as MatroidHodgeTheory's file repeats `charPoly` for TuttePolynomialAndArrangements §2.1), and narrow the docstring and the paragraph of "Acceptance and limits" to what really lacks a carrier: the two graded-dimension equalities of §3.2 and the package of §2.2, which need `IH(M)`. The unimodality of `Z_M = Σ_F t^(rk F) P_(M/F)` (§3.2, BHMPW Theorem 1.2(2)) is statable the same way, if the author wants it there too.

## C01 — `yClass_sq_zero` holds for every matroid and follows from two defining relations, so it tests nothing about looplessness or the construction

`y_i² = y_i · Σ_(i∉F) x_F`, and each `y_i x_F` with `i ∉ F` is a generator of the ideal; this is the one-line proof of BHM20 Lemma 2.9(1). I proved the Lean statement with the hypothesis `hM` deleted, in fifteen lines from `Ideal.subset_span`, on a copy of the file. As a target it asks an implementer for almost nothing, and its hypothesis is unused. If it is kept as a sanity check that the three relation families are the intended ones, say so in its docstring (as MatroidHodgeTheory does for `alpha_beta_independent`) and drop `hM`.

## C02 — Three supplier pointers do not lead to a statement

The conventions table and the *Needs:* line of §1.1 give "flat lattice, ranks, deletion, minors and simplification" to "Mathlib Matroid API and MatroidOptimization". MatroidOptimization (weighted bases, the greedy theorem, intersection and union, submodular functions) states none of these and itself takes minors and closure from Mathlib. The ranked flat lattice, the identification of `[F,G]` with the flats of `(M|G)/F`, and simplification are targets of MatroidKazhdanLusztigPolynomials §0.1, which the table cites only as "conventions" (and §3.1's *Needs:* as "its flat-interval conventions"). MobiusFunctionsOfLattices is cited for "finite-incidence interfaces" with no section; the one fact §3.1 uses is Mathlib's `IncidenceAlgebra.sum_Icc_mu_left`, already named. Cite MatroidKazhdanLusztigPolynomials §0.1 for the flat lattice and interval minors, and drop the two roadmap names that supply nothing (or name the section used).

## C03 — The route given for the marked augmented Hodge–Riemann statement stops short of the middle degree

§2.2 (line 203) says to prove the marked statements for a non-coloop without parallel elements "as in BHMPW §§9–10". For the augmented module, §9 of the source proves the marked hard Lefschetz statement in all degrees (Corollary 9.7) but the marked Hodge–Riemann relations only below the middle degree (Corollary 9.9); §10 concerns the ordinary module. The full statement the bullet at line 200 asserts is true: for `y' = Σ_(j≠i) c_j y_j` the family `y' + t·y_i`, `t ≥ 0`, satisfies hard Lefschetz throughout (Corollary 9.7 at `t = 0`, the unmarked statement for `t > 0`), so the signature is constant and the unmarked Hodge–Riemann relations at `t > 0` give them at `t = 0`. Add that step to the route, so an implementer following §9 is not left at `k = d/2`.

## C04 — "x_{i}=0 if {i} is not a flat" should read "not a proper flat"

In §2.1 (lines 149–151) the convention for `H_i` and `IHord_i` is stated for `{i}` not a flat. When `E = {i}` the set `{i} = E` is a flat, but the Chow ring has no generator for it, so the convention as written leaves `x_{i}` undefined there; "if {i} is not a proper flat" covers it (then `A = ℚ`, `H_i = ℚ`, `IHord_i = A`). The source has the same wording (BHMPW Convention 3.2).

## N01 — Missing spaces in locators and running text

"14 October2020", "28 December2020", "Combinatorics27(1)", "pp7–8", "Layer1", "Rankone", "ranktwo", "rankzero".

## N02 — Lean form

The definitions `ProperFlat`, `GroundElement`, `AugPolynomial`, `xPoly`, `yPoly`, `elementRelation`, `augmentedIdeal`, `AugChow`, `yClass`, `piece` are not named in the README; the hypothesis `∀ i ∈ M.E, ¬ M.IsLoop i` could be Mathlib's `M.Loopless`; the first conjunct of `augmented_poincare_duality` (each `piece M q` is finite-dimensional) is immediate, since `piece M q` is spanned by finitely many monomials.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 presentation of `C(M)`, Lean `augmentedIdeal` | `E=∅`; `E={i}` | `E=∅`: no variables, `C=ℚ`, `piece 0=ℚ`, `piece q=0`. `E={i}`: `ℚ[y,x_∅]/(y−x_∅, y·x_∅)=ℚ[y]/(y²)`, dims (1,1) | agrees with BHM20 §1.2 | none |
| 1.1 `y_i²=0`, Lean `yClass_sq_zero` | loop `i`; no hypothesis | loop: `i` in every flat, `y_i=0`. General: `y_i²=y_i·Σ_(i∉F)x_F ∈` ideal; proved without `hM` | true for every matroid | C01 |
| 1.1 `C^k=0` for `k>d`, Lean `piece_eq_bot_above_rank` | `E=∅`, `d=0`; `E={i}`, `d=1` | `q≥1`: span of ∅ = 0; `q=2`: `y², yx, x²` all 0 | agrees with BHM20 Def. 2.12 ff. | none |
| 1.1 degree, Lean `augmented_poincare_duality` | `E=∅`; `E={i}`; `q=d` | `deg=id` on `ℚ`; `deg(y)=1`, `1·y`, `y·1` nonzero; `piece(d−d)=piece 0` | agrees with BHM20 Thm 1.3(4) | none |
| 1.1 `H(M)` product, injection | `U_(2,3)` | `H` dims (1,3,1), `C` dims (1,4,1); `y_F y_G=y_E` for distinct atoms, `y_F²=0` | agrees with BHM20 Def. 2.14, Prop. 2.15 | none |
| 1.2 ordinary pullback on generators | `rk F=1`; corank 1 | `G<F`: `1⊗x_G`; `G>F`: `x_(G∖F)⊗1`; `G=F`: `−1⊗α_(M|F)−β_(M/F)⊗1`; `rk F=1`: `α_(M|F)=0` | agrees with BHMPW Def. 2.8 (contraction first) | none |
| 1.2 contraction pair for all flats | `F=∅`; `F=E` | `F=∅`: identity both ways; `F=E`: `C(M/E)=ℚ`, `ψ(1)=y_E`, `φψ=φ(y_E)·=0` iff `d>0` | README right; BHM20 Prop. 2.24 unrestricted | none |
| 1.3 deletion decomposition | `E={i}`; coloop | `S_i=∅`, `C=ℚ⊕x_∅ℚ`, dims (1,1); `C_(i)` in degrees `≤d−1` pairs with `x_(E∖i)C_(i)` | agrees with BHM20 Thm 1.2 | none |
| 2.1 `Jord`, `IHord` | rank 1, 2 | rank 1: `2k≥−1`, `β^(2k+1)IH^(−1−k)=0`, `Jord=0`; rank 2: `Jord⁰=ℚ`, `Jord¹=β²·0=0` | agrees with BHMPW Def. 3.1 | none |
| 2.1 `H_i`, `IHord_i` | `E={i}`; `{i}` not a flat | `E={i}`: `{i}=E` flat, no generator `x_E`; parallel `i`: `IHord_i=IHord` | convention misses `E={i}` | C04 |
| 2.2 package for `IH` | `E=∅`; rank 1 | `E=∅`: `soc⁰=ℚ≠0`, no-socle fails; rank 1: `soc⁰={a: ya=0}=0` | agrees with Thm 3.17, Rem. 3.18 | none |
| 2.2 `IH∘`, ordinary companions | degrees, class | `IH∘`: degree `d`, `y−εx_∅`, some `ε>0`, socle `2k≤d`; ordinary: degree `d−1`, `β`, socle `2k≤d−2`, primitive exponent `d−2k` | agrees with BHMPW Defs 3.13–3.16 | none |
| 2.2 HR ⇒ HL with PD | general | `L^(D−2k)a=0` ⇒ `a` primitive, form value 0 ⇒ `a=0`; PD gives equal dimensions | true | none |
| 2.2 negative control, augmented | Boolean rank 1, rank 2 | rank 1: class 0, `0:IH⁰→IH¹` not iso; rank 2: `y'=c·y_2`, `y'²=0`, `IH²=ℚy_1y_2` | marked HL fails for coloops, as README says | none |
| 2.2 negative control, ordinary | Boolean rank 2 | `x_1=x_2=α=β`, `A=ℚ[β]/(β²)`, `Jord(M/{j})=0`, `IHord_i=A`, `β−x_i=0` | marked HL and HR fail, as README says | none |
| 2.2 marked augmented HL, HR for non-coloop | parallel `i∥j`; no parallel | parallel: `y_i=y_j`, `y'` is a positive combination of all `y`; otherwise Cor. 9.7 (HL), Cor. 9.9 (HR below middle) | true; middle degree by deformation | C03 |
| 2.2 `IHord_i` decomposition for every `i` | `{i}` flat | summands over `F≠{i}` mutually orthogonal (Prop. 3.7), each nondegenerate by the unmarked decomposition | true | none |
| 3.1 filtration isomorphism | `U_(3,4)` | `Hilb(IH)=1+6t+6t²+t³`; right side `(1+2t)+4t+6t²+t³` | equal; BHMPW Prop. 1.7 | none |
| 3.1 `Σ_(F≤G)χ_[F,G]=t^(rk G)` | `U_(2,3)`, `G=E` | `(t²−3t+2)+3(t−1)+1=t²`; general: `Σ_(F≤H)μ(F,H)=δ` is `sum_Icc_mu_left` | true | none |
| 3.1 `rev_d Z=Z` | general | `rev(t^(rk F)P_(M/F))=Σ_(G≥F)χ_[F,G]P_(M/G)`; summing over `F` gives `Σ_G t^(rk G)P_(M/G)` | true; uniqueness BV20 Thm 2.2 | none |
| 3.2 `P_M`, `Z_M` as graded dimensions | `E=∅`; rank 1; `U_(3,4)` | 1, 1; `P=1`, `Z=1+t`; `dim(IH¹/(mIH)¹)=6−4=2`, `P=1+2t` | agrees with BHMPW Thm 1.8 | none |
| 3.2 nonnegativity of `P_M` in Lean | test statement | `IsKL`, `charPoly`, `kl_coeff_nonneg` elaborate at the pins | statable, absent | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions table, 1.1 | MatroidOptimization (no section) | on main | no: no flat-lattice, minor or simplification statement | C02 |
| Conventions table | TuttePolynomialAndArrangements §2.1 | on main | yes: Whitney form, flat-lattice form for loopless `M` | |
| Conventions table, 3.1 | MatroidKazhdanLusztigPolynomials "conventions" | open pull request #5478, head 72f9021 | the interval-minor isomorphism is its §0.1 | C02 |
| Conventions table | MobiusFunctionsOfLattices (no section) | on main | nothing used beyond Mathlib `IncidenceAlgebra.sum_Icc_mu_left` | C02 |
| 1.1, 1.2, 1.3, 2.1 | MatroidZetaFunctions §2.2 | on main | yes: proper-flat presentation, perfect pairing of top degree `r−1`, loopless `M` | |
| 1.1, 1.2, 1.3, 2.1 | MatroidHodgeTheory §3.1 | on main | yes: degree equal to 1 on maximal-flag monomials, an isomorphism | integral there, rational here |
| 1.2 | MatroidHodgeTheory §1.3 | on main | yes: star ring `≅ A(M|F)⊗A(M/F)`, surjective pullback `p_e`; generator formula is stated here | tensor order reversed here, stated |
| 1.3 | MatroidHodgeTheory §2.2 | on main | yes: HL and HR for strictly submodular classes | |
| Conventions table | MatroidHodgeTheory §3.2 | on main | exists (log-concavity); no layer uses it | |
| 3.1, 3.2 | MatroidKazhdanLusztigPolynomials §1.2 | open pull request #5478, head 72f9021 | yes: rank zero, `2i≥d` vanishing, recursion, uniqueness, invariance | named in the description |

Earlier findings (review at 69335ae):

| earlier remark | passage at this head | status |
| --- | --- | --- |
| R01 no `Suggested.lean` | file present, `namespace TauCetiRoadmap.MatroidIntersectionCohomology`, three theorems, elaborates | repaired; positivity still absent (R01 above) |
| R02 ordinary pushforward unowned | §1.2: "For nonempty proper F add the ordinary pair … psiOrd_F … of degree one", with its four laws; §2.1 *Needs:* names it | repaired |
| R03 companions unstated | §2.1: "define Hcircle as the subalgebra of C generated by all y_i and x_empty"; §2.2: four bullets with degree, class, socle range | repaired |
| C01 supplier sections | sections named for MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements | partly (C02) |
| C02 range of flats | §1.2: "For every flat F, E included" | repaired |
| N01 narration | closing paragraph rewritten | repaired |
| N02 locator labels, displays | labels corrected, displays in code spans | repaired; spacing remains (N01) |

Downstream use: nonnegativity of the coefficients of `P_M` for every finite loopless `M` (README §3.2; BHMPW Theorem 1.2(1); taken from the title and opening paragraph), 5 clauses: finite loopless matroid → Mathlib `Matroid`, `Matroid.Loopless`; `P_M` → MatroidKazhdanLusztigPolynomials §1.2 (predicate `IsKL` in its acceptance file); `IH(M)` → §2.1; `m`, `IH/mIH`, degree bound → §§1.1, 2.2; coefficient equality → §§3.1–3.2. In Lean: statable (test statement above), absent → R01.

Downstream use: PD, HL, HR and no-socle for `IH(M)` (README §2.2; BHMPW Theorems 1.5, 3.17), 5 clauses: `C(M)`, degree → §1.1 (`AugChow`, `augmented_poincare_duality`); ordinary and augmented pushforwards → §1.2; `Jord`, `IH(M)` → §2.1; class `ℓ` → §2.2; companions and induction → §2.2. In Lean: not statable without the recursive submodule `IH(M) ⊆ C(M)` across minors on different ground sets; the docstring says so.

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (ordinary Chow ring and pairing: MatroidZetaFunctions; ordinary HL/HR and degree: MatroidHodgeTheory; `P_M`, the inverse family and the flat lattice: MatroidKazhdanLusztigPolynomials, which leaves full positivity to "additional IH/Rouquier input"; `C(M)`, `H(M)`, `IH(M)`, `Z_M`: this roadmap only).

Source independence: 16 passages compared with 3 sources (BHM20, BHMPW v2, BV20), none shared beyond formulas and hypothesis lists; largest share BHMPW, 34 of 49 locators; contents compared with BHMPW: independent (Layer 1 draws on BHM20 §§1–4 and BHMPW §2, Layer 2 on BHMPW §3 with §§5–12, Layer 3 on BHMPW §1.2 and §12.3 with BV20; the order ring, maps, modules, filtration is forced by the *Needs:* lines of §§2.1, 2.2 and 3.1).

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 44 (BHM20 13, BHMPW v2 29, BV20 2), all at the cited numbers; BHMPW pp. 7–8 are the printed pages.
- Library declarations opened at the pin: `Matroid.IsFlat` (Mathlib/Combinatorics/Matroid/Closure.lean), `Matroid.removeLoops` (Mathlib/Combinatorics/Matroid/Loop.lean), `IncidenceAlgebra.sum_Icc_mu_left`, `sum_Icc_mu_right` (Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean); no matroid Chow ring, simplification or Kazhdan–Lusztig polynomial in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: 10 (table above).
- Duplication search over main and the open roadmap pull requests for the augmented Chow ring, the graded Möbius algebra, the Z-polynomial and top-heavy: this roadmap only.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings (three). Each of the three theorems tried with `simp`, `rfl`, `infer_instance` and `aesop`: none closes.
- Elaborated types of all 13 declarations compared with the README: the first five definitions do not carry `[Fintype E]` and do not need it; no hypothesis is lost.
- Title and description read against the head: nothing contradicted (new roadmap, three files, three unproved theorems, the open supplier named).

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3, where Lemma 2.1 and Theorem 2.2 stand; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- **Error** in BHM20 at Proposition 2.24, printed p. 23: the source says the pullback after the pushforward along the contraction map is zero for every such flat; it should be zero for nonempty `F` and the identity for `F = ∅`; affects nothing.
- **Error** in BHMPW at the paragraph after Theorem 3.17, printed p. 30 (arXiv v2): the source says the four marked Lefschetz and Hodge–Riemann statements are proved for every element `i`; it should restrict to `i` not a coloop (Boolean rank 2: `y' = c·y_2` has square zero); affects nothing.
- **Misprint** in BHMPW at Convention 3.2, printed p. 23 (arXiv v2): the source says `x_{i}` is zero when `{i}` is not a flat; it should say not a proper flat, to cover `E = {i}`; affects nothing.

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 293–296); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §1.2, which supplies `P_M`, is open pull request #5478 by the same author and is not in the merge order; this roadmap cannot merge before it.
