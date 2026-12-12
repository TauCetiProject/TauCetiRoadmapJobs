# Review of MatroidIntersectionCohomology (pull request #5479 at 6dcb434)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The change since the previous review is nine lines of the README, which repair that review's one format note: the two sentences of "Acceptance and limits" that narrated the state of the work are gone and the two locators named there have their space; no statement, hypothesis, source or Lean declaration changed, and the citations in the changed lines still resolve. There is one format note, not blocking; three points are left for the human reviewers.

## N01 — Two further supplier locators lack the space after the comma

The *Needs:* lines of §1.2 and §1.3 still read "§§1.3 (specialized ordinary pullback),3.1 (degree)" (README line 104) and "§§2.2 (ordinary HL/HR),3.1 (normalized degree)" (line 125); the same spacing as the two repaired places would make them read alike.

## Previous findings

- N01 — repaired: "two §3.2 graded-dimension equalities need IH module carriers before they can be stated in this file"; the sentence on unproved bodies is removed; "§§3.1, 1.3" and "§§0.1 (flat intervals), 1.2 (EPW recursion)". Two like places remain (N01 above).

The previous review had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.1, `Σ_(F≤G) chi_[F,G] = t^rkG` by left Möbius cancellation (the statement the changed *Needs:* line serves) | rank 1 simple, `G=E`; `U_(2,3)`, `G=E`; `G=∅` | `(t−1)+1 = t`; `(t²−3t+2)+3(t−1)+1 = t²`; `1 = t^0` | holds; in general `Σ_H t^(rkG−rkH) Σ_(F≤H) μ(F,H)` leaves only `H=∅`, which is Mathlib's sum over the left variable | none |
| §3.1, `Z_M = Σ_F t^rkF P_(M/F)` palindromic of degree `d`, from the recursion of the cited §1.2 | rank 1; `U_(2,3)` | `1+t`, `rev_1 = 1+t`; `1+3t+t²`, `rev_2 = 1+3t+t²` | agrees with `rev_d Z_M = Z_M` | none |
| "Acceptance and limits", last paragraph as changed: the §3.2 graded-dimension equalities are not stated in the Lean file | the five theorems of `Suggested.lean` | `yClass_sq_zero`, `piece_eq_bot_above_rank`, `augmented_poincare_duality`, `kl_coeff_nonneg`, `klZ_coeff_mono`: none mentions an IH module | the paragraph is true of the file | none |

The diff changes no statement; the rows for all other statements stand as in the previous review, of `9f10f10`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions table (changed row) | MatroidHodgeTheory §3.1 | on main | yes: integral degree `A^r(M)→Z` sending every maximal-flag monomial to 1 | |
| Conventions table (changed row) | MatroidHodgeTheory §1.3 | on main | yes: specialised Chow ring of the star of a ray, `A*(star(e_F)) ≅ A*(M|F,P|F)⊗A*(M/F)`, and the singleton-flat form | |
| 3.1 (changed *Needs:*) | MatroidKazhdanLusztigPolynomials §0.1 | open pull request #5478, at its head | yes: flats as a finite graded lattice; rank-preserving isomorphism of `[F,G]` with the flats of `(M↾G)／F` | new roadmap, named in the description |
| 3.1 (changed *Needs:*) | MatroidKazhdanLusztigPolynomials §1.2 | same head | yes: `rev_d P_M = Σ_F χ_(M|F) P_(M/F)`, rank-zero value, vanishing for `2i ≥ d`, uniqueness on loopless `M`, interval invariance | |

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, `IsKL` and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 3 passages compared with 0 sources (two spacing changes and one paragraph about the Lean file, none carrying a source locator or source wording), none shared; largest share BHMPW as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 (the changed passages add or alter none; the seeded sample does not fall in them).
- Library declarations opened: 1, `IncidenceAlgebra.sum_Icc_mu_left` in `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`: `∑ x ∈ Icc a b, mu 𝕜 x b = if a = b then 1 else 0`, the cancellation over the left variable that §3.1 uses.
- Cross-roadmap citations resolved: 4 (table above).
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder; `Suggested.lean` and `metadata.toml` are unchanged since `9f10f10`.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings (five theorems), as before.
- Automatic checks: the text scanners report only the four brace places set aside below; the targeted build passes.
- Title and description read against the head: nothing contradicted (the roadmap is added; only the README changed in this round; five unproved theorems; the open supplier is named).

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the previous rounds; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 320–323); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
