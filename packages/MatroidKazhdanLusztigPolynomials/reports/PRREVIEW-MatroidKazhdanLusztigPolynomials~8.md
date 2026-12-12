# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at a9e0efa)

**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review is the clause that review's format note asked for, and it is correct. Section 0.1 now says that the rank of a direct sum is additive on arbitrary subsets of the two ground sets, which is what the subset sum in the proof of `χ_(M₁⊕M₂)=χ_M₁χ_M₂` in 2.1 uses. There are no findings, no small corrections and no format notes; three facts are left for the human reviewers, as before.

## Previous findings

- N01 — repaired: "For direct sums, construct the product flat-lattice isomorphism and additive rank comparison for arbitrary subsets of the two ground sets." The previous review had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 additive rank on a direct sum, `r(A ⊔ B) = r_M₁(A) + r_M₂(B)` for arbitrary subsets | U(1,2)⊕U(1,1) with A={a} (not a flat), B={c}; A={a,b}, B=∅; loop ⊕ U(1,1) with A={loop}, B={c}; A=B=∅ | `2 = 1+1`; `1 = 1+0`; `1 = 0+1`; `0 = 0+0` | true for non-flats and loops; the flats-only reading would not cover A={a} | none |
| `charPoly_sum` / 2.1 `χ_(M₁⊕M₂)=χ_M₁χ_M₂` (uses the changed sentence) | U(1,2)⊕U(1,1), all 8 subsets with the additive rank: sizes 0,1,2,3 have ranks 0; 1,1,1; 1,2,2; 2 | left `t²−3t+(t+1+1)−1 = t²−2t+1`; right `(t−2+1)(t−1) = (t−1)²` | true | none |

The rows for the untouched statements stand as in the previous review, of `4d1865a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 (depends on the changed sentence of 0.1) | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | Whitney's subset form of the characteristic polynomial, loops allowed; unchanged since the previous review |

- Source locators checked in the changed passage: none (the added clause carries no locator; it is a statement about `Matroid.sum`, proved in this roadmap).
- Library declarations: none newly opened; the changed clause names none. `Matroid.sum` in `Mathlib/Combinatorics/Matroid/Sum.lean` stands as read in the previous review.
- Cross-roadmap citations resolved: 1 row above; no id this README cites is dropped by an open pull request, and no other open pull request changes this roadmap.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged) elaborates with six `sorry` warnings and nothing else.
- Automatic checks: all passed; nothing outside the folder is changed.
- The pull request's text: the title says the pull request adds the roadmap; the description states this round's change (the clause in 0.1, `README.md` only, `Suggested.lean` and `metadata.toml` unchanged, six theorem bodies unproved), all of which the head confirms.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M`, `Q`, the lattice of flats with simplification and the product formula for `χ` of a direct sum are owned here alone; the characteristic polynomial and its flats formula are TuttePolynomialAndArrangements §2.1; the cycle matroid is TuttePolynomialAndArrangements §4.1.

Source independence: changed passages only; 1 passage compared with 1 source (EPW §2.2), none shared (the clause is eight words of the roadmap's own); largest share EPW, 14 of 18 locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent. Stanley's text and Gao–Xie could not be read.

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
