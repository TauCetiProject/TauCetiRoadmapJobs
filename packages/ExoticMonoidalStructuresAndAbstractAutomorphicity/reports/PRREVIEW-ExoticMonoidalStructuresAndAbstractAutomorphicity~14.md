# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at be62bee)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6370523`, so this round reads the pull request's title and description, as they now stand, against this head. Their account of this roadmap (§0.5 and §4.1 stated here, two contract paragraphs renamed, four contracts kept), the file counts and the total in the title agree with the head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking, and nothing is left for a human to decide.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The review of `6370523` had no finding. Its other remarks:

- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1464); repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5 (transpose fixes the Bernstein centre of GL₂(F)), which the description cites | V = I(χ₁,χ₂) normalized, χ₁(π)=2, χ₂(π)=1; θ(g)=g⁻ᵀ=(det g)⁻¹wgw⁻¹ | z = χ₁(π)+χ₂(π): 3 on V; transpose: contragredient of V∘θ ≅ I(χ₂⁻¹,χ₁⁻¹) is I(χ₂,χ₁), 1+2=3; inversion: 1/2+1=3/2 ≠ 3 | true; description's sentence matches lines 139–152 | none |
| §4.1 (E = c-Ind from SL₂(O) of 1; Zsph ≅ ⊕c End(Ec)), which the description cites | unramified block: c-Ind_K^G 1 | End = spherical Hecke algebra = ℂ[X₁^±,X₂^±]^{S₂} = block centre (Satake, SR.4.1); one χ-summand per block containing χ̃∘det | true; description's sentence matches lines 499–503 | none |
| Title: "113 declared supplier gaps" | the description's own counts | 95 citations (84 new units + 11 sections on main) + 18 consumer statements (2 + 1 + 9 + 1 + 2 + 1 + 2 by roadmap) = 113 | consistent | none |

The rows for untouched statements stand as in the previous review, of `6370523`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | SmoothRepresentationsOfLocalGroups §SR.1.3, bernstein-centre-corners | yes, at this head | yes: the centre as compatible central elements of the Hecke corners | as in the previous review |
| §0.5 | SmoothRepresentationsOfLocalGroups §SR.3.2, bernstein-centre-blocks | yes, at this head | yes: block centres and their scalars on irreducibles | as in the previous review |
| §4.1 | SmoothRepresentationsOfLocalGroups §§SR.0.3, SR.2.1, SR.3.2, SR.4.1 | yes, all four headings at this head | yes: exact invariants, compact induction, blocks and centres, Satake isomorphism | as in the previous review |

- Folder against `6370523`: 0 changed lines; the seeded sample falls in no changed passage, and the previous sample rows stand.
- Source locators checked against the text: none new (no passage changed).
- Cross-roadmap citations resolved: 6 section headings of SmoothRepresentationsOfLocalGroups at this head (rows above).
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output.
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed or added.
- Pull request's text against the head: "README files (51) and seven Lean files" equals the 51 `README.md` and 7 `Suggested.lean` files changed against the merge base, all under `TauCetiRoadmap/`; the paragraph on this roadmap (§0.5 by §§SR.1.3, SR.3.2 and JL70 Theorem 2.18(i), which the References carry; §4.1 by §§SR.0.3, SR.2.1, SR.3.2, SR.4.1; two contract paragraphs naming those sections; four contracts kept, three on SmoothRepresentationsOfLocalGroups and one on EnhancedDerivedSheaves) agrees with lines 139–152, 499–503, 1450–1458 and 1508. Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, as in the previous review. One other open pull request changes this roadmap (a metadata change marking core roadmaps); the two heads merge cleanly. The roadmap cites no id an open pull request drops. The ids AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (the folder did not change); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it enters through FunctionFieldArithmetic §0.4.
- The description's totals for the whole pull request (85 new units, 26 suppliers, 27 consumers, 7 contracts that stay) and the part of the description after the cut of the quoted text were not recounted beyond the file counts and the sum in the title.

## Source issues

- none

## For the human reviewers

- none
