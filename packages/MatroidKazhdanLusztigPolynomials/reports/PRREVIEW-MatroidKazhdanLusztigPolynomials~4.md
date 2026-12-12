# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at 32fc3a0)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason that is not an error in the mathematics: the braid matroid of 3.3 is given no provider, although the cycle matroid of a graph is a target of TuttePolynomialAndArrangements §4.1, and the characteristic polynomial of the braid matroid that the recurrence uses is stated nowhere. Every formula and value I recomputed (cancellation, recursion, linear and quadratic coefficients, inverse family and reciprocity, uniform recursion and generating function, braid recurrence and its series form) is correct, and both findings and all nine lesser remarks of the previous review are repaired. There are three small corrections and two format notes, none blocking; two facts are left for the human reviewers.

## R01 (P2) — The braid matroid of 3.3 has no stated provider, and the closing section says its interface is "specified above" when it is not

An implementer of 3.3 is told "let M_n be the graphic matroid of K_n" and, in the closing section (line 327), "braid statements need a graph-to-graphic-matroid comparison for K_n. These further interfaces are specified above." Nothing above specifies it: the inputs table has no row for graphic matroids, 3.3 has no needs line, and no section is cited. The provider exists. TuttePolynomialAndArrangements §4.1 on main defines the cycle matroid of a simple graph (`IsGraphicMatroid`, with existence and the rank formula `r(A) + c(A) = n`); Mathlib at the pin has no graphic matroid. The module docstring of `Suggested.lean` likewise says the braid family "requires the graphic matroid of K_n" without naming that owner.

The recurrence of 3.3 also uses a second input that nobody states: the factor `∏_(1≤j<λ₁)(t−j)^(λ^T_(j+1))` is the characteristic polynomial of the restriction, which needs `χ_(M_k)(t) = (t−1)(t−2)⋯(t−k+1)`. MobiusFunctionsOfLattices lists the corresponding partition-lattice identity as not treated there, and TuttePolynomialAndArrangements §§2.1–2.2 and 4.1 do not state it. The uniform case had the same gap and 3.1 now states its characteristic polynomial as a target; the braid case needs the same.

The smallest repair: in 3.3 define `M_n` as the cycle matroid of the complete graph on n vertices and cite TuttePolynomialAndArrangements §4.1 for it (adding the row to the inputs table); state as targets of 3.3 that the flats of `M_n` correspond to the partitions of the vertex set, with rank `n` minus the number of blocks, and that `χ_(M_n)(t) = ∏_(1≤j≤n−1)(t−j)`; and change the closing sentence to point at these. I checked the recurrence with this product for `n ≤ 5` (`P_4 = 1+t`, `P_5 = 1+5t`), so only the ownership is missing, not the mathematics.

## C01 — Parallelism and uniform matroids are not in Mathlib at the pin

The needs line of 0.1 lists "Mathlib `Matroid.IsFlat`, `Matroid.closure`, finite rank, restriction, contraction and parallelism". Mathlib's matroid files at the pin (`Mathlib/Combinatorics/Matroid/`) have no parallel relation, no simple matroids and no simplification; the word occurs only in two docstrings of `Map.lean`. Since 0.1 builds the simplification from parallel classes, say there that the parallel relation on nonloops (`e ∈ closure {f}`) is defined in 0.1, and drop it from the Mathlib list.

In the same way 3.1 takes `U_(d,m+d)` as given; Mathlib at the pin has `freeOn`, `loopyOn` and `uniqueBaseOn` but no uniform matroid, and no roadmap on main defines one. One sentence in 3.1 would do: the matroid on an `(m+d)`-element set whose independent sets are the subsets with at most d elements.

## C02 — The comparison of the Whitney sum with the sum over flats is given three different owners

The needs line of 0.1 says "TuttePolynomialAndArrangements §2.1 supplies the Whitney/flat formula", which is right: that section states, for a loopless matroid, `χ_M = Σ_F μ(0̂,F) q^(r(E)−r(F))`. But 1.2 (line 142) says "Prove the Whitney-to-flat characteristic comparison using §0.1", and the module docstring of `Suggested.lean` calls it one of the "owned mathematical targets in README §0.1". A reader cannot tell whether it is proved here or imported. Reword the last two to say that the formula is TuttePolynomialAndArrangements §2.1, applied on the lattice that 0.1 constructs.

## C03 — The three-condition characterisation of the inverse family is statable at the pins in the shape of `IsKL`

The module docstring says the inverse family "additionally requires that flat subtype's locally finite order/incidence algebra". That holds for the definition `Q = ± f⁻¹`, but 2.3 also asks for the rank-zero, half-degree and reciprocity characterisation and its uniqueness, and that needs no order on the flats. The following elaborated at the pins beside the file's `charPoly`, with `sorry` as the only warning, and on `U_(2,3)` both sides of its identity are `2t²`:

```lean
def IsInvKL [Finite α] (Q : Matroid α → ℤ[X]) : Prop :=
  ∀ M : Matroid α, M.Loopless →
    (M.eRank = 0 → Q M = 1) ∧ (0 < M.eRank → 2 * (Q M).natDegree < M.eRank.toNat) ∧
    (-1 : ℤ[X]) ^ M.eRank.toNat * (Q M).reflect M.eRank.toNat =
      ∑ F ∈ (Set.toFinite {F | M.IsFlat F}).toFinset,
        (-1 : ℤ[X]) ^ (M.eRk F).toNat * Q (M ↾ F) *
          (charPoly (M ／ F)).reflect (M.eRank.toNat - (M.eRk F).toNat)
```

The file would be a fuller acceptance test with this predicate and its existence and uniqueness on loopless matroids; otherwise the docstring would say that only the incidence-algebra definition is out of reach. (Direct-sum multiplicativity of 2.1 is statable the same way on `Matroid.disjointSum`.)

## N01 — The namespace of `Suggested.lean`

The file opens `namespace TauCeti.MatroidKazhdanLusztig`; the neighbouring roadmaps use `TauCetiRoadmap.<Name>` (for example `TauCetiRoadmap.TuttePolynomialAndArrangements`), which keeps roadmap statements out of the library's own namespace.

## N02 — The dependency order omits Layer 0

The closing section gives "interfaces → 1.1 → 1.2 → Layer 2 → Layer 3", but 1.1 already sums over the lattice of 0.1; and 1.1, 2.1, 2.2 and 3.1–3.3 carry no needs line of their own.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 flat lattice, intervals, simplification | U(2,3); U(3,5) with a parallel element; rank inequality | simplified and unsimplified give the same `P = 1+5t`, `Q = 6+5t`; covers raise rank by 1 | true; no other roadmap owns it | C01 |
| 1.1 cancellation | general expansion; rank 0; U(1,1) | collapses to `t^d Σ_A μ(∅,A)`; rank 0: 1; U(1,1): `(t−1)+(1−t)=0` | true; EPW Lemma 2.1 p. 5 (EPW line 181) | none |
| 1.2 existence, uniqueness | ranks 0–6, nine matroids by machine | recursion `rev_d P − P = R` holds with `[t^i]P = −[t^i]R`, `2i<d`, in every case | true; EPW Thm 2.2 p. 6 (line 214) | C02 |
| `charPoly`, `IsKL`, two theorems | empty ground; U(1,1); F = ∅ term | `M／∅ = M` gives the `P_M` term; rank 0 sum is `1·1`; neither theorem closes by one tactic | elaborates, `sorry` only | N01 |
| 2.1 direct sums, Boolean | U(2,3) ⊕ U(3,4); B₃ | `P = 1+2t = 1·(1+2t)`; `Q` multiplicative; Boolean `P = Q = 1` | true; Prop 2.7 p. 7, Cor 2.10 p. 8 | none |
| 2.2 linear term | d = 1, 2; U(3,4), U(4,5), U(5,6), U(5,7), U(6,7), K₄, K₅ | 0, 0; 2, 5, 9, 28, 14, 1, 5 on both sides | true; Props 2.11–2.12 pp. 8–9 | none |
| 2.2 quadratic term | d = 3, 4 in general; U(5,6), U(5,7), U(6,7) | d=3,4: `w₀₂+W₀₂−W₁₂ = 0` flat by flat; 5, 21, 21 on both sides | true; Prop 2.16 p. 10 (line 391) | none |
| 2.3 inverse family, bound, constant | U(2,3), U(3,4), B₃, K₄, U(4,5) | `Q` = 2, `3+2t`, 1, `6+t`, `4+5t`; `Q(0) = (−1)^d μ` = 2, 3, 1, 6, 4 | true; BHMPW Remark 1.16 (BHMPW line 449) | C03 |
| 2.3 reciprocity | the same five and U(3,5) with a parallel element | both sides equal in all six; U(2,3): `2t²` | true; BHMPW p. 5 (c) (line 150) | C03 |
| 3.1 uniform χ and recursion | `m ≤ 3`, `d ≤ 7`: 64 triples; `m=d=i=1` | χ formula equals Whitney sum, 0 mismatches; outside range: formula −1, value 0 | true on `2i<d`; Prop 2.19 p. 11 | C01; source issue |
| 3.2 uniform generating function | `m = 0..3` through `u⁷` | coefficient of `u^d` equals `rev_d P_(m,d)` on both sides for all d ≤ 7 | true; Prop 2.21 pp. 12–13 | none |
| 3.3 braid recurrence | n = 1..5 | equal for all; `P_4 = 1+t`, `P_5 = 1+5t`; `S(5,2)−S(5,4) = 15−10 = 5` | true; §2.5, Cor 2.24 pp. 13–14 | R01 |
| 3.3 series identity | reindex `λ = ν̃ ∪ 1^a` | `m(λ) = C(n,\|ν̃\|) m(ν̃)`; `D^k u^N = C(N,k)u^(N−k)` with `N = \|ν̃\|+a`; ν = ∅ gives Ψ | true; Prop 2.27 pp. 14–15 (line 676) | none |
| 3.3 Whitney numbers | n = 4, 5 | `W_(0,n−2) = S(n,2)` = 7, 15; `W_(0,1) = S(n,n−1)` = 6, 10 | true; Lemma 2.23 p. 13 | none |
| Controls of the closing section | U(3,4), U(4,5), M₄ | `1+2t`, `1+5t`, `1+t` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Inputs table; 0.1; 1.2 | TuttePolynomialAndArrangements §§2.1–2.2 | yes, on main | yes | Whitney form and the flats formula for loopless matroids are §2.1 (C02) |
| Inputs table; 2.1; 2.3 | MobiusFunctionsOfLattices §1 | yes, on main (1.1, 1.2) | yes | isomorphic intervals and finite products |
| Inputs table; 0.1; 2.3 | MobiusFunctionsOfLattices §2.3 | yes, on main | yes | graded, upper semimodular, locally finite: the three properties 0.1 proves |
| 3.3 | graphic matroid of `K_n` (no roadmap named) | TuttePolynomialAndArrangements §4.1 | yes, not cited | R01 |
| Scope paragraph | KazhdanLusztigCombinatorics, MatroidHodgeTheory | yes, on main | yes (boundary only) | none |

Downstream use: existence and uniqueness of `P_M` (1.2; consumed as "MatroidKazhdanLusztigPolynomials §1.2" by the open roadmap MatroidIntersectionCohomology), 7 clauses: finite loopless matroid → Mathlib `Matroid`, `Matroid.Loopless`; flats → Mathlib `Matroid.IsFlat`, lattice → 0.1; rank → `Matroid.eRank`; χ → TuttePolynomialAndArrangements §2.1; `M|F`, `M/F` → Mathlib restrict, contract; `rev_d` → `Polynomial.reflect`; ℤ[t] → Mathlib. In `Suggested.lean` as `exists_isKL`, `isKL_unique`.

Downstream use: the inverse family `Q` with its reciprocity (2.3), 5 clauses: `f` → 1.2 with the interval comparison of 0.1; incidence algebra over ℤ[t] → Mathlib `IncidenceAlgebra` on the locally finite order of 0.1; μ → Mathlib; sign theorem → MobiusFunctionsOfLattices §2.3 with 0.1; reversal → `Polynomial.reflect`. The three-condition form elaborates (C03).

Downstream use: the braid recurrence (3.3), 5 clauses: `M_n` → no provider named (R01; TuttePolynomialAndArrangements §4.1); flats = partitions → asserted in 3.3, MobiusFunctionsOfLattices §4.1 for μ; `χ_(M_k)` → no provider (R01); direct sums → 2.1; simplification → 0.1.

- Previous findings: R01 repaired (the file exists and elaborates); R02 repaired (0.1 added, uniform χ a target of 3.1, MatroidOptimization dropped, §2.3 cited by number); C01–C04 and N01–N03 repaired.
- Source locators checked against the text: 14 in EPW (Lemma 2.1, Theorem 2.2, Propositions 2.7, 2.11, 2.12, 2.16, 2.19, 2.21, 2.27, Corollaries 2.10, 2.20, 2.24, Lemma 2.23, §2.5) and 2 in BHMPW (p. 5, Remark 1.16 pp. 12–13); all pages agree.
- Library declarations opened at the pin: `Matroid.IsFlat`, `Matroid.subtypeClosure` (Closure.lean), `Matroid.Loopless` (Loop.lean), `Matroid.sum`, `Matroid.disjointSum` (Sum.lean), `freeOn`, `uniqueBaseOn` (Constructions.lean), `ClosureOperator.Closeds` (Order/Closure.lean), `Polynomial.reflect` (Reverse.lean); no uniform matroid, parallel relation, simplification or graphic matroid in Mathlib; Tau Ceti has the Tutte polynomial and no characteristic polynomial or lattice of flats.
- Cross-roadmap citations resolved: 5 roadmaps on main, all present. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else; the four elaborated types were compared with 1.2 (no binder lost: every declaration carries `[Finite α]`); one-tactic probe closes neither theorem.
- Automatic checks: all passed; nothing outside the folder is changed.
- The description agrees with the head; no correction.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M`, `Q` and the lattice of flats with simplification are owned here alone (MatroidIntersectionCohomology cites §1.2 and owns the Z-polynomial); the characteristic polynomial and its flats formula are TuttePolynomialAndArrangements §2.1 (C02); the cycle matroid is TuttePolynomialAndArrangements §4.1 (R01).

Source independence: 10 passages compared with 2 sources, none shared; largest share EPW, 14 of 18 locators; contents compared with EPW §2: independent (Layer 0, the interval and invariance targets and 2.3 are not in §2; definition → products → coefficients → families is forced by 2.1 feeding 3.1 and 3.3 and 2.2 feeding 3.3). Stanley's text and Gao–Xie could not be read.

Research link: `P_M` is the polynomial of Elias–Proudfoot–Wakefield (2016); Braden–Huh–Matherne–Proudfoot–Wang (2020) prove its nonnegativity and that of the inverse polynomial of Gao–Xie (2020). Rests on EPW §2 and BHMPW §1.1, both read; the open roadmap MatroidIntersectionCohomology consumes §1.2.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, Chapter 3: no legal copy readable here; cited by chapter only, for generic facts that MobiusFunctionsOfLattices states with its own locators.
- Gao–Xie (GX20): not fetched; the README uses it for no statement, and BHMPW p. 5 was read for the characterisation and the credit.
- The hosted build linked in the description was not opened; the file was elaborated locally instead.

## Source issues

- **Error** in EPW at Proposition 2.19, printed p. 11 (and the `c¹` line of Corollary 2.20, p. 12): the source says the coefficient formula holds for any m, d and i; it should be restricted to `2i < d` (at `m = d = i = 1` the formula gives −1, the coefficient is 0); affects a stated result.

## For the human reviewers

- **Scope / arrangement.** Seven of the README's nine units correspond, in order, to EPW §§2.1–2.5 (1.1–1.2 ↔ 2.1, 2.1 ↔ 2.2, 2.2 ↔ 2.3, 3.1–3.2 ↔ 2.4, 3.3 ↔ 2.5); 0.1 and 2.3 do not. I judged the order forced.
- **Not tested.** Stanley's EC1 could not be read; it carries one chapter-level citation in the References of `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md`.
- **Authorship note.** `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md` lines 14–17 carry an authorship paragraph naming the contributor's handle and two AI tools; whether a README keeps such a paragraph is a house decision.
