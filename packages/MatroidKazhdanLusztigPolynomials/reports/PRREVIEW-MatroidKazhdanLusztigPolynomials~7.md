# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at 4d1865a)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, with no new problem. Section 2.1 now states and proves the product formula `χ_(M₁⊕M₂)=χ_M₁χ_M₂` itself, from the Whitney form of TuttePolynomialAndArrangements §2.1 and the rank additivity of §0.1, and `charPoly_sum` states it on `Matroid.sum`; it is true on every instance I computed, loops and empty ground sets included. The small correction and the format note of the previous review are repaired too; there is one new format note, not blocking. Three facts are left for the human reviewers, as before.

## N01 — The rank additivity that 2.1 uses is for arbitrary subsets, and 0.1 announces it beside the flat lattices

The proof of the product formula in 2.1 (lines 158–162) sums over all subsets of the ground set, so it needs `r(A ⊔ B) = r_M₁(A) + r_M₂(B)` for arbitrary `A`, `B`. In 0.1 (lines 78–79) the "additive rank comparison" stands next to the product of flat lattices and can be read as a statement about flats only. A clause "for arbitrary subsets of the two ground sets" in 0.1 would remove the doubt.

## Previous findings

- R01 — repaired: "First prove `χ_(M₁⊕M₂)=χ_M₁χ_M₂` here from the Whitney finite-subset formula of TuttePolynomialAndArrangements §2.1 and §0.1's additive rank comparison"; the needs line and the inputs row cite §2.1; `charPoly_sum` is stated.
- C01 — repaired: the first import is `Mathlib.Basic.Finite.Sum`; the file elaborates with six `sorry` warnings and nothing else.
- N01 — repaired: the docstring ends "Every theorem below is an unproved acceptance specification."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `charPoly_sum` / 2.1 `χ_(M₁⊕M₂)=χ_M₁χ_M₂` | U(1,1)⊕U(1,1); U(1,2)⊕U(1,1); loop ⊕ U(1,1); empty α | `t²−2t+1=(t−1)²`; `t²−3t+t+2−1=(t−1)(t−1)`; `0=0·(t−1)`; `χ_N=1·χ_N`; exponents split since `r(A)≤r(E)` in each factor | true without a loopless hypothesis; `simp [charPoly]` does not close it | none |
| `isKL_sum` / 2.1 `P_(M₁⊕M₂)=P_M₁P_M₂` (cites the changed identity) | U(1,1)⊕U(1,1); empty factor | `1 = 1·1`; `Psum = Pβ N`; EPW Proposition 2.7, p. 7, proof p. 8 uses the product of characteristic polynomials (EPW line 291) | true | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `72f9021`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1; inputs table | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | defines `characteristicPolynomial M` in Whitney's form `∑_{A ⊆ E} (−1)^|A| q^(r(E) − r(A))`, for every finite matroid, loops allowed (its Check: a single loop gives 0) |

- Source locators checked in the changed passage: EPW Proposition 2.7 (p. 7, proof p. 8) and Corollary 2.10 (p. 8); both agree with 2.1, and the proof uses the product formula as a known fact, as 2.1 now says by proving it.
- Library declarations opened at the pin: `Matroid.sum` with `sum_ground_eq`, `sum_indep_iff`, `sum_isBasis_iff` in `Mathlib/Combinatorics/Matroid/Sum.lean`; `Mathlib/Basic/Finite/Sum.lean` exists. No characteristic polynomial of a matroid and no rank-of-sum lemma in Mathlib's matroid files or in Tau Ceti at the pins, so `charPoly_sum` duplicates nothing.
- Cross-roadmap citations resolved: 1 row above, on main; no remaining citation of TuttePolynomialAndArrangements §2.2 in the README. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings only. `#check @charPoly_sum` gives `∀ {α β} [Finite α] [Finite β] (M : Matroid α) (N : Matroid β), charPoly (M.sum N) = charPoly M * charPoly N`, the statement of 2.1 with no binder lost.
- Automatic checks: all passed; nothing outside the folder is changed.
- The title and description agree with this head (six theorem bodies with `sorry`, `charPoly_sum` added, the import and docstring repairs); no correction.
- Ownership: no roadmap on main or open states the product formula for the characteristic polynomial of a direct sum of matroids; 2.1 is its owner.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M`, `Q`, the lattice of flats with simplification and the product formula for `χ` of a direct sum are owned here alone; the characteristic polynomial and its flats formula are TuttePolynomialAndArrangements §2.1; the cycle matroid is TuttePolynomialAndArrangements §4.1.

Source independence: changed passages only; 2 passages compared with 1 source (EPW), none shared; largest share EPW, 14 of 18 locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent. Stanley's text and Gao–Xie could not be read.

Research link: `P_M` is the polynomial of Elias–Proudfoot–Wakefield (2016); Braden–Huh–Matherne–Proudfoot–Wang (2020) prove its nonnegativity and that of the inverse polynomial of Gao–Xie (2020). Rests on EPW §2 and BHMPW §1.1, both read; the open roadmap MatroidIntersectionCohomology consumes §1.2.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, Chapter 3: no legal copy readable here; cited by chapter only.
- Gao–Xie (GX20): not fetched; the README uses it for no statement.
- The hosted build linked in the description was not opened; the file was elaborated locally instead.

## Source issues

- **Error** in EPW at Proposition 2.19, printed p. 11 (and the `c¹` line of Corollary 2.20, p. 12): the source says the coefficient formula holds for any m, d and i; it should be restricted to `2i < d` (at `m = d = i = 1` the formula gives −1, the coefficient is 0); affects a stated result.

## For the human reviewers

- **Scope / arrangement.** Seven of the README's nine units correspond, in order, to EPW §§2.1–2.5 (1.1–1.2 ↔ 2.1, 2.1 ↔ 2.2, 2.2 ↔ 2.3, 3.1–3.2 ↔ 2.4, 3.3 ↔ 2.5); 0.1 and 2.3 do not. An earlier review judged the order forced.
- **Not tested.** Stanley's EC1 could not be read; it carries one chapter-level citation in the References of `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md`.
- **Authorship note.** `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md` lines 14–17 carry an authorship paragraph naming the contributor's handle and two AI tools; whether a README keeps such a paragraph is a house decision.
