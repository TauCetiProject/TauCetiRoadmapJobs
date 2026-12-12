# Review of MatroidIntersectionCohomology (pull request #5479 at 9f10f10)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: `Suggested.lean` now states nonnegativity of every coefficient of `P_M` and the monotonicity to the middle of `Z_M` for every finite loopless matroid, on the same predicate `IsKL` as the supplier's acceptance file, and both statements agree with BHMPW Theorem 1.2 and survive the small cases I computed. The four small corrections and two format notes of that review are also repaired, and the added route for the marked Hodge–Riemann relations in the middle degree is a correct argument. There is one format note, not blocking; three points are left for the human reviewers.

## N01 — The closing sentences of "Acceptance and limits" narrate the state of the work

"Every native theorem body remains unproved; source review and hosted elaboration do not discharge it" (README lines 317–318) and "still need IH module carriers" (line 314) describe a moment rather than the roadmap; "need IH module carriers" and dropping the last sentence would say the same mathematics. In two locators a space is missing after the comma: "§§3.1,1.3" (line 32) and "§§0.1 (flat intervals),1.2" (line 266).

## Previous findings

- R01 — repaired: `kl_coeff_nonneg {P} (h : IsKL P) (M) (hM : M.Loopless) (k : ℕ) : 0 ≤ (P M).coeff k`, with `charPoly`, `IsKL`, `klZ`, `klZ_coeff_mono`; docstring and README lines 304–316 narrowed to the IH-carrier statements.
- C01 — repaired: `yClass_sq_zero (M : Matroid E) (i : GroundElement M)`, docstring "Sanity check of the defining relation families, for every finite matroid"; README line 296 says the same.
- C02 — repaired: table and *Needs:* of §§1.1, 3.1 cite "MatroidKazhdanLusztigPolynomials §0.1 (ranked flat lattice, interval minors and simplification)"; MatroidOptimization and MobiusFunctionsOfLattices no longer named.
- C03 — repaired: "Corollary 9.9 supplies marked augmented HR only below the middle degree. Complete the augmented HR route, including degree d/2, by the following derived deformation argument" (lines 204–214).
- C04 — repaired: "taking x_{i}=0 if {i} is not a proper flat" (line 149).
- N01 — repaired: "14 October 2020", "Combinatorics 27(1)", "pp. 7–8", "Layer 1", "rank zero"; two comma spacings remain (N01 above).
- N02 — repaired: README lines 293–302 name all ten definitions; `M.Loopless` replaces the pointwise hypothesis; the finite-dimensional conjunct is described as immediate.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `IsKL` (rank zero, half degree, reflection recursion) | `M.E=∅`; rank 1 with n parallel elements; `U_(2,3)` | `∅`: `reflect 0 1 = 1 = charPoly(M↾∅)·P(M／∅)`. Rank 1: `cX = c + (X−1)` forces `c=1`. `U_(2,3)`: `1+3(X−1)+(X²−3X+2)=X²` | determines `P_M` on loopless `M`; identical to the supplier's `IsKL` | none |
| `IsKL` is not vacuous or contradictory | existence; uniqueness | exists by supplier §1.2 (`exists_isKL` there); `rev_d P − P = R` with `deg P < d/2` fixes all coefficients by induction on `|M.E|` | hypothesis satisfiable, family unique on loopless `M` | none |
| `kl_coeff_nonneg` | `∅`; rank 1; `U_(2,3)`; `U_(3,4)`; `k` above the degree | `P=1`, `1`, `1`, `1+2t`; `coeff k = 0 ≥ 0` beyond the degree | agrees with BHMPW Thm 1.2(1); one-tactic probe does not close | none |
| `klZ` | rank 1; `U_(2,3)` | `P_M + t·P_(M/E) = 1+t`; `1 + 3t + t²` | is `Σ_F t^(rk F) P_(M/F)` of §3.1 | none |
| `klZ_coeff_mono`, bound `2k < d` | `d=0`; `d=1,k=0`; `d=2,k=0,1`; `d` odd at `k=(d−1)/2` | no `k`; `1 ≤ 1`; `1 ≤ 3`, `k=1` excluded; `c_k ≤ c_(k+1)=c_k` by palindromy | agrees with BHMPW Thm 1.2(2) (`k < rk M/2`); HL gives `IH^k → IH^(k+1)` injective for `d−2k ≥ 1` | none |
| `yClass_sq_zero` without looplessness | loop `i` | `i` lies in every flat, so `y_i = 0`; in general `y_i² = y_i·Σ_(i∉F)x_F` in the ideal | true for every matroid | none |
| §2.2 deformation route to marked HR at `d/2` | `L_t = y' + t·y_i`, `t ≥ 0` | HL at `t=0` (Cor. 9.7) and `t>0` (unmarked): forms nondegenerate, signature constant; `IH^(d/2) = P_0 ⊕ L_0 IH^(d/2−1)` orthogonal, second summand's signature fixed by HR below the middle (Cor. 9.9) | definite on `P_0`; no input derived from the target | none |
| §2.1 zero convention | `E={i}`; `{i}` not a flat | `{i}=E` not proper, `x_{i}=0`, `IHord_i = IHord = A = ℚ`; parallel `i`: `IHord_i = IHord` | defined in every case | none |

The rows for the statements the change does not touch stand as in the previous review, of `32150e6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions table, 1.1 | MatroidKazhdanLusztigPolynomials §0.1 | open pull request #5478, at its head | yes: flat subtype as a finite graded lattice, `[F,G] ≅` flats of `(M↾G)／F`, simplification with rank-preserving lattice isomorphism | new roadmap, named in the description |
| Conventions table, 3.1, Acceptance | MatroidKazhdanLusztigPolynomials §1.2 | same head | yes: rank zero, `[t^i]P=0` for `2i≥d`, recursion, uniqueness on loopless `M`, invariance; its `IsKL` and `charPoly` are word for word those repeated here | |
| Conventions table, Acceptance | TuttePolynomialAndArrangements §2.1 | on main | yes: Whitney form of the characteristic polynomial, flat form for loopless `M` | |
| 1.1 | MatroidZetaFunctions §2.2 | on main | yes: proper-flat presentation, duality of top degree `r−1`, loopless `M` | |
| 1.1 | MatroidHodgeTheory §3.1 | on main | yes: degree normalised on maximal-flag monomials | |
| 2.1 | MatroidZetaFunctions §2.2 | on main | yes: proper-flat Chow ring of a loopless matroid with its perfect pairing in top degree `r−1`, the pairing in which the orthogonal complement defining `IHord` is taken | 2.1 applies it to `M` and to its loopless minors, of positive rank |
| 2.1 | MatroidHodgeTheory §3.1 | on main | yes: `β=Σ_(i∉F)x_F` with its independence of `i`, and the degree `A^r(M)→Z` sending maximal-flag monomials to 1, an isomorphism | the `β` of `Jord^k=β^(2k−d+2)IHord^(d−k−2)` and of `Hord` is this one |

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, `IsKL` and the flat lattice: MatroidKazhdanLusztigPolynomials, which leaves full positivity to further intersection-cohomology input and defines no Z-polynomial; `C(M)`, `IH(M)`, `Z_M`, positivity: this roadmap; the two repeated definitions live in this roadmap's own namespace).

Source independence: changed passages only; 4 passages compared with 1 source (BHMPW v2: Theorem 1.2, Corollaries 9.7 and 9.9, Convention 3.2), none shared; the deformation paragraph is the roadmap's own argument; largest share BHMPW as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 4 in the changed passages (BHMPW Theorem 1.2 at BHMPW line 114, §9 heading at line 2392, Corollary 9.7 at line 2539, Corollary 9.9 at line 2574, the last stated only below the middle degree, as the README now says).
- Cross-roadmap citations resolved: 7 (table above); the supplier's `IsKL` and `charPoly` compared line by line with this file's.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings (five theorems). `kl_coeff_nonneg` and `klZ_coeff_mono` tried with `rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `positivity`, `Polynomial.coeff_nonneg`-style `exact` and `omega`: none closes.
- Elaborated types of all 18 declarations compared with the README: the five definitions without `[Fintype E]` do not need it; `charPoly`, `IsKL`, `klZ` and both new theorems carry it; no hypothesis is lost.
- Automatic checks: the text scanners report only the four brace places set aside below; the targeted build passes.
- Title and description read against the head: nothing contradicted (title says the roadmap is added; five unproved theorems; the open supplier named; `metadata.toml` unchanged since the previous head).

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- **Error** in BHM20 at Proposition 2.24, printed p. 23: the source says the pullback after the pushforward along the contraction map is zero for every such flat; it should be zero for nonempty `F` and the identity for `F = ∅`; affects nothing.
- **Error** in BHMPW at the paragraph after Theorem 3.17, printed p. 30 (arXiv v2): the source says the four marked Lefschetz and Hodge–Riemann statements are proved for every element `i`; it should restrict to `i` not a coloop (Boolean rank 2: `y' = c·y_2` has square zero); affects nothing.
- **Misprint** in BHMPW at Convention 3.2, printed p. 23 (arXiv v2): the source says `x_{i}` is zero when `{i}` is not a flat; it should say not a proper flat, to cover `E = {i}`; affects nothing.

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 322–325); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
