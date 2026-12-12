# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at 72f9021)

**Verdict:** needs changes

**Summary.** Needs changes, for one point of ownership and no error in the mathematics: the new needs line of 2.1 takes the product formula `χ_(M₁⊕M₂)=χ_M₁χ_M₂` from TuttePolynomialAndArrangements §2.2, which is the broken-circuit theorem and states no product formula; nobody states it. The previous finding and all five lesser remarks are repaired, and the new statements (`IsInvKL` with its existence and uniqueness, `isKL_sum`, the braid characteristic polynomial and the restriction product) are correct on every instance I computed. There is one small correction (a deprecated import) and one format note, neither blocking; three facts are left for the human reviewers, as before.

## R01 (P2) — The needs line of 2.1 cites TuttePolynomialAndArrangements §2.2 for the characteristic polynomial of a direct sum, and that section does not state it

An implementer of 2.1 is sent to a supplier section for a formula that is not there, and the proof of multiplicativity uses that formula at every pair of flats. The needs line added to 2.1 (line 165) reads "§0.1’s product flat lattice, §1.2’s uniqueness and TuttePolynomialAndArrangements §2.2’s characteristic product". On main, TuttePolynomialAndArrangements §2.2 is "Broken circuits": it defines `IsBrokenCircuit` and proves the expansion of `χ_M` over sets with no broken circuit. Neither it nor §2.1 (Whitney form, the flats formula for loopless matroids, the loop, deletion–contraction and coloop rules) mentions a direct sum, and the words "direct sum" occur nowhere in that README; MobiusFunctionsOfLattices, MatroidZetaFunctions and MatroidHodgeTheory do not state the formula either. The source uses it as a known fact inside the proof of Proposition 2.7 (EPW, p. 7), so it is not covered by the locator. Section 3.3 depends on it as well, through its restriction product.

The formula itself is true and short: on `M.sum N` the rank of `A ⊔ B` is `r_M(A)+r_N(B)`, so the Whitney sum of §2.1 factorises (on `U_(1,1)⊕U_(1,1)`: `t²−2t+1=(t−1)²`). The smallest repair is to state it in 2.1 as a target of this roadmap, "prove `χ_(M₁⊕M₂)=χ_M₁χ_M₂` from the Whitney form of TuttePolynomialAndArrangements §2.1 and the additive rank comparison of §0.1", and to change the needs line to cite §2.1 for the Whitney form. (Adding it to TuttePolynomialAndArrangements at the end of its Layer 2 and citing that new section would also do.) The row of the inputs table that gives "minor identities" to "§§2.1–2.2" would then read §2.1 as well.

## C01 — The import added for the finiteness of a sum type is a deprecated module, so the file no longer builds with `sorry` as its only warning

`Suggested.lean` line 1 imports `Mathlib.Data.Finite.Sum`; at the pin that module is a deprecation shim, and the build prints "'Mathlib.Data.Finite.Sum' has been deprecated". The instance `Finite (α ⊕ β)` that `isKL_sum` needs is in `Mathlib.Basic.Finite.Sum`. With the first line replaced by `import Mathlib.Basic.Finite.Sum` the file elaborates with the five `sorry` warnings and nothing else (I ran it on a copy).

## N01 — A sentence of the module docstring describes the editing, not the mathematics

"source editing is not Lean validation" (the last clause of the module docstring) is about how the file was produced; a reader a year from now has no use for it. The clause before it already says that the theorems are unproved targets.

## Previous findings

- R01 — repaired: "Define M_n as its cycle matroid supplied by TuttePolynomialAndArrangements §4.1 … Prove the characteristic-polynomial target `χ_(M_n)(t)=∏_(1≤j≤n−1)(t−j)`"; inputs row and closing sentence now point there.
- C01 — repaired: "Define parallelism on nonloop ground elements here by `e∥f ↔ e∈M.closure {f}`"; 3.1 defines `U_(d,m+d)` by "independent sets exactly the subsets of cardinality at most d".
- C02 — repaired: 1.2 says "Apply TuttePolynomialAndArrangements §2.1’s Whitney-to-flat theorem on the actual flat lattice … constructed in §0.1"; the docstring says the same.
- C03 — repaired: `IsInvKL`, `exists_isInvKL`, `isInvKL_unique` and `isKL_sum` are stated; the docstring limits the order requirement to the incidence-inverse construction.
- N01 — repaired: `namespace TauCetiRoadmap.MatroidKazhdanLusztigPolynomials`.
- N02 — repaired: "interfaces → Layer 0 (§0.1) → 1.1 → 1.2 → Layer 2 → Layer 3"; 1.1, 2.1, 2.2 and 3.1–3.3 each have a needs line (the one of 2.1 is R01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `IsInvKL` (reciprocity clause) against 2.3 | U(1,1); U(2,3); U(3,4) | U(1,1): `−t` both sides; U(2,3): `2t²` both; U(3,4): `−3t³−2t²` both, from `1−4t+6t²−3t³ −4(1−3t+2t²) +6(1−t) −(3+2t)` | true; BHMPW p. 5 (a)–(c) (BHMPW line 146) | none |
| `exists_isInvKL`, `isInvKL_unique` | rank 0 (empty ground); `F = E` term; one-tactic probe | rank 0: `1 = 1·1·1`; `F = E` term is `(−1)^d Q_M`, so `rev_d Q − Q` is fixed by proper flats and `2·deg < d` separates them; `simp` closes neither | true; not padding | none |
| `isKL_sum` against 2.1 | U(1,1)⊕U(1,1); empty factor; a looped factor | `P = 1 = 1·1`; empty factor: `Psum = Pβ N`; looped factor: sum has a loop, `Psum` free, so both loopless hypotheses are needed | true; EPW Prop 2.7 p. 7 (EPW line 281); `simp` does not close it | none |
| 2.1 product of characteristic polynomials | U(1,1)⊕U(1,1) | Whitney sum `t²−2t+1`; product `(t−1)²` | true; no owner | R01 |
| 3.3 `χ_(M_n)=∏_(1≤j≤n−1)(t−j)` | n = 1, 2, 3, 4 | n=1: empty ground, 1 = empty product; n=2: `t−1`; n=3: `t²−3t+2` = χ of U(2,3); n=4: chromatic `q(q−1)(q−2)(q−3)` divided by q | true; EPW §2.5 p. 13 (line 596) | none |
| 3.3 restriction product and rank | λ = (2,2), (3,1), (2,1,1) | (2,2): `(t−1)²`, `λ^T_2 = 2`; (3,1): `(t−1)(t−2)`, `λ^T = (2,1,1)`; (2,1,1): `t−1`; rank `n−blocks` = 2, 2, 1 | true; EPW line 605 | none |
| 0.1 parallel relation | U(1,2); a loop | U(1,2): `closure{f}` is the ground, relation symmetric; a loop lies in every closure, so the restriction to nonloops is needed for symmetry | true | none |
| 3.1 definition of `U_(d,m+d)` | d=1, m=1; d=2, m=1 | U(1,2): independent sets of size ≤ 1, rank-0 flat ∅; U(2,3): rank-1 flats the 3 points | true; no uniform matroid in Mathlib's matroid files at the pin | none |
| `charPoly` at rank 0 | `Matroid.emptyOn Empty` | `simp [charPoly]` proves the value 1 | true | none |

The rows of the previous review for the untouched statements (1.1, 1.2, 2.2, the incidence construction of 2.3, 3.1's recursion, 3.2, the braid recurrence and series of 3.3) stand as in the previous review, of `32fc3a0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Inputs table; 3.3 | TuttePolynomialAndArrangements §4.1 | yes, on main | yes | `IsGraphicMatroid`, existence for every simple graph, `r(A)+c(A)=n`, so `K_n` has rank `n−1` |
| 0.1 | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | 0.1 names it only as the later source of the Whitney/flat formula; §2.1 states that formula for loopless `M`, and 0.1's own comparisons do not use it |
| 1.1; 1.2; 3.1; 3.3 | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | Whitney form and the flats formula for loopless matroids |
| 2.1 | TuttePolynomialAndArrangements §2.2 | yes, on main | no | §2.2 is the broken-circuit theorem; no product formula (R01) |
| 0.1; 2.3 | MobiusFunctionsOfLattices §2.3 | yes, on main | yes | unchanged since the previous review |

- Source locators checked against the text in the changed passages: EPW Proposition 2.7 (p. 7), §2.5 with Lemma 2.23 and Corollary 2.24 (pp. 13–14); BHMPW p. 5 (a)–(c) and Remark 1.16 (p. 12). All agree.
- Library declarations opened at the pin: `Matroid.sum`, `Matroid.disjointSum` (with its `Disjoint M.E N.E` argument) in `Mathlib/Combinatorics/Matroid/Sum.lean`; the instance `Finite (α ⊕ β)` in `Mathlib/Basic/Finite/Sum.lean`; `Mathlib/Data/Finite/Sum.lean` is a deprecated shim.
- Cross-roadmap citations resolved: 5 rows above, on main. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and one deprecation warning for its first import (C01); the eight elaborated types were compared with 1.2, 2.1 and 2.3, and every declaration carries its `[Finite …]` binders explicitly. The one-tactic probe closes none of the three new theorems.
- Automatic checks: one failed, the build warning of C01; nothing outside the folder is changed.
- The title and description agree with this head (five theorems, three files, the new namespace, the two supplier sections); no correction.
- Ownership: no roadmap on main or open states the braid-matroid flat/partition comparison, a uniform matroid carrier, or the product formula of R01.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M`, `Q` and the lattice of flats with simplification are owned here alone; the characteristic polynomial and its flats formula are TuttePolynomialAndArrangements §2.1; the cycle matroid is TuttePolynomialAndArrangements §4.1; the product formula for `χ` has no owner (R01).

Source independence: changed passages only; 4 passages compared with 2 sources (EPW, BHMPW), none shared; largest share EPW, 14 of 18 locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent. Stanley's text and Gao–Xie could not be read.

Research link: `P_M` is the polynomial of Elias–Proudfoot–Wakefield (2016); Braden–Huh–Matherne–Proudfoot–Wang (2020) prove its nonnegativity and that of the inverse polynomial of Gao–Xie (2020). Rests on EPW §2 and BHMPW §1.1, both read; the open roadmap MatroidIntersectionCohomology consumes §1.2.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, Chapter 3: no legal copy readable here; cited by chapter only.
- Gao–Xie (GX20): not fetched; the README uses it for no statement, and BHMPW p. 5 was read for the characterisation and the credit.
- The hosted build linked in the description was not opened; the file was elaborated locally instead.

## Source issues

- **Error** in EPW at Proposition 2.19, printed p. 11 (and the `c¹` line of Corollary 2.20, p. 12): the source says the coefficient formula holds for any m, d and i; it should be restricted to `2i < d` (at `m = d = i = 1` the formula gives −1, the coefficient is 0); affects a stated result.

## For the human reviewers

- **Scope / arrangement.** Seven of the README's nine units correspond, in order, to EPW §§2.1–2.5 (1.1–1.2 ↔ 2.1, 2.1 ↔ 2.2, 2.2 ↔ 2.3, 3.1–3.2 ↔ 2.4, 3.3 ↔ 2.5); 0.1 and 2.3 do not. The previous review judged the order forced.
- **Not tested.** Stanley's EC1 could not be read; it carries one chapter-level citation in the References of `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md`.
- **Authorship note.** `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md` lines 14–17 carry an authorship paragraph naming the contributor's handle and two AI tools; whether a README keeps such a paragraph is a house decision.
