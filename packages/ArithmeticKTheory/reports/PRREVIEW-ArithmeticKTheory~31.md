# Review of ArithmeticKTheory (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `61d121e`: accepted, with no finding. The one changed sentence, the *Needs:* line of §7.5, now cites BordismFormalGroups by "Layer 3" and "Layer 4" and GeneralizedCohomology by "G3.9" instead of "F3", "F4" and "G3 item 9"; all three resolve to sections that state what §7.5 uses, and the sentence is the text of `main`, from which it arrived by a merge. Two format notes, one carried over; nothing is left for a human to decide.

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

Carried over, not repaired. The statement of 9.1 is about `H_k(C_•)`, but its *Needs:* line lists only determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality. Naming the carrier (Mathlib `ChainComplex` with `HomologicalComplex.homology` in `ModuleCat ℤ`, or the kernel of one ℤ-linear map modulo the range of another) would tell an implementer which form the statement takes.

## N02 — §7.5 and Layer 7's Dependencies still write "G3 item 9" beside the new "G3.9"

The *Needs:* line of §7.5 now cites GeneralizedCohomology G3.9, the id its heading carries ("3.9 Integral localization and derived prime completion (G3.9)"), while the assembly paragraph of the odd-primary fourth stem in §7.5 and the Dependencies of Layer 7 still say "G3 item 9" for the same section. Both forms point at one section, so nothing is wrong; one form throughout would be easier to search. These lines are as on `main`.

## Previous findings

The previous review had no finding (no R-numbered remark). Its one other remark:

- N01 — not repaired: written again above.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §7.5, stem four of the sphere at odd p (cited by the changed sentence: cobar complex of Layer 4 on the `BP_*BP` of Layer 3) | p=3, q=4, bidegrees with t−s=4 | (0,4): `0<4<2(p²−1)=16`, zero line / (1,5): 4∤5 / (2,6): `6<qs=8` | all `E₂` zero; `π₄(S_(3))=0` |
| same | p=5, q=8 | (0,4): 8∤4 / s≥1: `s(q−1)=7s>4` | all zero |
| same, negative control | p=3, stem 3 | (1,4): `d(v₁)=3[t₁]`, `[t₁]` of order 3 / `π₃S⊗ℤ_(3)=ℤ/24⊗ℤ_(3)=ℤ/3` | agrees; the stem is t−s, not t |
| GeneralizedCohomology G3.9, `π_n E_(p)=π_n E⊗ℤ_(p)` (cited by the changed sentence) | E=S, p=3, n=0, 3, 4 | `ℤ_(3)`, `ℤ/3`, `0` / `ℤ⊗ℤ_(3)`, `ℤ/24⊗ℤ_(3)`, `0⊗ℤ_(3)` | holds; no connectivity hypothesis needed or stated |
| BordismFormalGroups 4.4, convergence of the BP-based tower | X=S, bounded below | fibre of `S_(p)→BP` has `π_i=0` for i≤0, s-fold smash power (s−1)-connected / limit `S_(p)`, `π₀=ℤ_(p)` | the hypothesis of §7.5's use (bounded-below S) is covered |

The rows of the previous reviews for untouched statements stand as in the previous review, of `61d121e`.

Supplier citations of the changed passage (the *Needs:* line of §7.5):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.5 | BordismFormalGroups Layer 3 | yes, "Layer 3: F3. p-typical and Brown–Peterson theories", §3.1 (F3.1), on `main` and at this head (identical files) | yes | BP, the Hazewinkel generators, flatness of `BP_*BP` and the Hopf algebroid `(BP_*,BP_*BP)≅(V,VT)` with `BP_*BP≅BP_*[t₁,t₂,…]` |
| 7.5 | BordismFormalGroups Layer 4 | yes, "Layer 4: F4. Comodules and Adams–Novikov comparisons", §§4.3–4.4 | yes | normalized cobar complex and Ext (4.3), `E₂=Ext_(BP_*BP)(BP_*,BP_*X)` (4.3), convergence to `X_(p)` for bounded-below X (4.4) |
| 7.5 | GeneralizedCohomology G3.9 | yes, "3.9 Integral localization and derived prime completion (G3.9)" | yes | `spectrumPrimeLocalization` with `π_n E_(p)=π_n E⊗ℤ_(p)` for every n |
| 7.5 | GeneralizedCohomology G2.4, G2.5, G2.7 | yes, "2.4 Stable category and operations (G2.4)", "2.5 Sphere/space comparisons (G2.5)", "2.7 Represented theories and ordinary adapters (G2.7)", on `main` (this pull request does not change the folder) | yes | distinguished cofibre triangles and their long exact sequences (G2.4); `Σ∞` and derived `Ω∞` with their adjunction (G2.5); the ordinary stable Hurewicz map `E→HZ∧ᴸE` and the comparison of HA theories with singular theories (G2.7) |
| 7.5 | GeneralAlgebraicKTheory §§2.1–2.6 and 5.11–5.12 | yes, "2.1 Exact categories and Quillen's category `Q(A)`" to "2.6 Elementary properties: opposites, finite products and filtered colimits", "5.11 Relative S-delooping and spectra", "5.12 Non-functorial Waldhausen factorizations", on `main` (folder unchanged by this pull request) | yes | `Q(E)`, `π₁BQ(E)=ExactK₀(E)`, `K_n(E)=π_{n+1}BQ(E)`, products and direct-sum H-space structure (2.1–2.6); the relative S-construction fibre sequence and delooping (5.11), cones from the factorization property (5.12) |
| 7.5 | StableHomotopyKTheory §§1.24–1.28 and 7.21–7.24 | yes, "1.24 Homology of a small category with coefficients in a functor" to "1.28 Classifying spaces of translation categories", "7.21 Filtered spectra, towers and their associated graded" to "7.24 Convergence for exhaustive filtrations bounded below"; at this head (the pull request adds text to the folder elsewhere, none in these sections) | yes | category homology, its comparison with derived colimits and with local-coefficient homology of BC, translation categories (1.24–1.28); the spectral sequence `E¹_(s,t)=π_(s+t)gr_s` of a filtered spectrum and its strong convergence for exhaustive filtrations bounded below (7.21–7.24) |
| 7.5 | AlgebraicTopology Stage 8 (relative Hurewicz) | yes, §8.4 "Relative Hurewicz" of "Layer 8: relative homotopy, Hurewicz, Whitehead, and ordinary representability", on `main` (folder unchanged by this pull request) | yes | for n≥2 and a based pair with A simply connected and (X,A) (n−1)-connected, `H_i(X,A;ℤ)=0` for i<n and `π_n(X,A)→H_n(X,A;ℤ)` is an isomorphism; AlgebraicTopology's heading says "Layer 8", §7.5 says "Stage 8" (untouched text, same unit) |
| 7.5 | IntegralIwasawaTheory §§6.0, 10.4–10.5 and 12.3 | yes, "6.0 Totally real special values and integral smoothed distributions", "10.4 Arithmetic-character Euler characteristics and the determinant sign", "10.5 Galois descent of twists and local Euler factors", "12.3 Specialization at arithmetic weights"; at this head (the pull request adds §§10.5a and 12.3a after them and changes no line of them) | yes | `totallyRealHeckeValue_rational` at every totally real base and `1−r`, r≥1 (6.0); `arithmeticCharacter_eulerQuotient` (10.4); the comparison of `𝔛_S(−n)_Γ` with `H²(O_{F,S},ℤ_p(n))`, odd p and p=2 (10.5); `oddPrime_specialValueEuler` and `dyadic_specialValueEuler` (12.3) |
| 7.5 | IntegralIwasawaTheory §§7.4 and 7.7–7.8 | yes, "7.4 The condition and its propagation", "7.7 The conditional cyclic arithmetic module", "7.8 Rational cyclotomic equivalences"; at this head, unchanged by the pull request | yes | `VandiverCondition p` as `p∤h(ℚ(μ_p)^+)` with its propagation up the real cyclotomic tower (7.4); `vandiver_pRamified_cyclic` and its character components (7.7); `rationalCyclotomic_mainConjectureEquivalences` over ℚ at odd p (7.8) |

- Source locators checked against the text: none new; the changed sentence carries no source locator, and none of the fifteen seeded targets lies in it (the nearest, 7.4 and 8.1, are untouched).
- Library declarations opened at the pins: none new; the changed sentence names none.
- Cross-roadmap citations resolved: 9 (the rows above): the 3 of the changed sentence and the 6 others of §7.5. BordismFormalGroups, GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology are on `main`, and their READMEs at this head are `main`'s; StableHomotopyKTheory and IntegralIwasawaTheory were read at this head, where the cited sections are `main`'s line for line.
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Against `main` the folder's change is still Layer 9 alone (64 insertions, 3 deletions); Layers 1–8 of the merge base are kept, plus Layer 9.
- Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean` (unchanged): `declaration uses sorry` at lines 67, 73, 98, 115, nothing else.
- The pull request's text: for this folder the description says that ArithmeticKTheory gains Layer 9, Gabber's bound (Soulé 1999, Proposition 3); that is still the folder's whole change against `main`, and the lines changed since `61d121e` are `main`'s own. Two open tree-wide pull requests (the one that cites sections by the ids of their headings, and the one that divides the large layers) conflict with this file at the changed sentence, but they conflict with `main` in the same place: the conflict is not this pull request's.
- Overlap check: read ArithmeticKTheoryPartII, KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger (the list of closest roadmaps by results is empty); nothing shared with the change. No cited id is dropped by an open pull request.
- Source independence: changed passages only; 1 passage compared (the changed *Needs:* sentence of §7.5, which cites no source) with 0 sources, none shared; largest share the K-book, 81 of about 300 lines carrying a page locator, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.
- Research link: §9.1 is the lemma Soulé (1999) combines with Voronoi's complex of perfect forms to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, toward the Vandiver conjecture on which Layer 7's conditional tables depend; rests on `soule-perfect-forms` §§2.2–2.3 and the README overview.

## Not verifiable

- The published version of Soulé's paper in the Journal für die reine und angewandte Mathematik was not read; the README cites the arXiv version 1 by its own numbering.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the basis of degree k; affects nothing.

## For the human reviewers

- none
