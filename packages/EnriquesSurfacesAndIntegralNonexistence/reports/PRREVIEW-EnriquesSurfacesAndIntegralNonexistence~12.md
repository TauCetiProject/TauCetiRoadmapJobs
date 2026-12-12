# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at ad44e75)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review. The folder has not changed since `cc53cfa` (0 lines); the six commits since then change only AdicCoefficientsAndComparisonsPartII, CstConjectureForDaggerVarieties, DeformationAndDerivedPatchingAlgebra, LocalGaloisDeformationRings and LocalGaloisDeformationRingsPartII, none of which this roadmap cites for a changed statement. This round read the title and the description as they stand now against this head: the count in the title (41 = 32 + 2 + 2 + 5), the file counts and every sentence about this roadmap agree with the head. There is no finding and no small correction; two format notes are carried over, neither blocking. One question of scope, on unchanged text, stays with the human reviewers.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial (`χ(L⊗ω_Y) − χ(L) = L·K_Y = 0`). Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests

This pull request, #4856 and #3027 each add a §7.10.3 at the end of the same layer; each that merges after another renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 — not repaired: line 1764 is unchanged. Written again as N01.
- N02 — stands as a note: the addition of §7.10.3 is still shared with #4856 and #3027. Written again as N02.

## Verified sound

### Adversarial table

The folder's diff since `cc53cfa` is empty, so it changes no statement; the rows are for statements of this roadmap that the description's sentences cite, and for the description's own counts.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.4, which the description says derives one-relation regularity and Witt flatness | A = W[[T₁,…,T₁₂]]/(f), f = 2u + g, g ∈ (2,T)·(T) + (T)² | u a unit: f ∉ m², so A regular of dimension 13 − 1 = 12; V = W would give v(2) = 1, but 2u = −g ∈ m_V² forces v(2) ≥ 2 | Regular, flat, no W-point; none |
| §8.2 with AlgebraicModuliForArithmeticGeometry §7.10.3 ("applies the unit with b₁ = 0 and h¹(O) = h²(O)") | classical, μ₂ and α₂ Enriques surfaces in characteristic two | (h¹,h²) = (0,0), (1,1), (1,1); dim Pic = 0 = h¹ − h² in all three | Hypothesis of §7.10.3 met; none |
| Title: 41 closures | the description's bullets | 32 citations (26 new units + 6 on `main`) + 2 stated in this roadmap + 2 settled in AdicCoefficientsAndComparisonsPartII + 5 closed in CstConjectureForDaggerVarieties = 41 | Agrees; none |
| Description: "35 new units in 12 supplier roadmaps" | sum of its table | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35, in 12 rows | Agrees; none |
| Description: "These 17 stay declared" | rows of its table | 3 + 1 + 1 + 1 + 1 + 2 + 5 + 1 + 1 + 1 = 17 | Agrees; none |
| Description: five declarations closed in CstConjectureForDaggerVarieties | `gap:` tokens of its README at `cc53cfa` and at this head | 21 distinct tokens before, 16 now; 16 = 3 (table) + 12 (listed) + 1 (`proper-pair-resolution-over-c`); three of the five were against PadicHodgeTheory | Agrees; none |
| Description: files changed | the pull request's diff against `main` | 24 README files; four `Suggested.lean` files (BreuilKisinModules, CstConjectureForDaggerVarieties, this roadmap, ModpRepresentationsOfGL2OverLocalFields); nothing outside `TauCetiRoadmap/` | Agrees; none |

The rows of the previous review, of `cc53cfa`, for statements this change does not touch stand as written there.

### Supplier citations of the changed sections

No section of this folder changed, so there is no row; the table of the earlier reviews stands.

### Counts

- Title and description against this head, read in the live text (35,309 characters, in full), the sentences about this roadmap one by one: it cites SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3 and 4.2; AlgebraicModuliForArithmeticGeometry §7.10.3 in §§2.3 and 8.2 (heading present in that folder at this head, line 9457); FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (heading present, line 8925); §8.2a is the one heading added and *Supplier extension contracts* the one removed; §§4.5, 4.7 and 5.2 cite NeronModelsAndSemistableAbelianVarietiesPartII §2.9; pins Mathlib `9a422c5` and Tau Ceti `f98bd9c` in the README and the module docstring; the two supplier paragraphs the description calls stale are as it says (D01).
- The description's sentences on what changed since `cc53cfa`, spot-checked: DeformationAndDerivedPatchingAlgebra §3.2 and its PurityOfBranchLocus entry name `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, and no `IsRegularLocalRing.globalDimension_le` is declared in either pinned library; the *Needs:* lines of LocalGaloisDeformationRings §§0.2 and 0.4 and its Layer 0 Dependencies name the sections the description lists; CstConjectureForDaggerVarieties has a new §0.10, cites PhiGammaModulesAndIwasawaCohomology §1.0c (heading on `main`), and its `Suggested.lean` gains one docstring line; LocalGaloisDeformationRingsPartII has §4.4 as the last unit of Layer 4, LLHLM18 Proposition 4.18 and the `diag((v+p)³, v+p)` example in §1.1; AdicCoefficientsAndComparisonsPartII has no extraction line number left and keeps exactly two gap tokens.
- Record: against the merge base, 9 layers kept, none retitled; `Suggested.lean`: two docstring lines changed, no declaration.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No `gap:` token and no "must provide" in the README.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared with the changed passages (there are none). No open pull request drops an id this README cites; the description's merge-order block names the other pull requests that change this folder (#4628, #5417).
- Source locators: none checked; no locator lies in a changed passage, and no target of the seeded sample does.

Source independence: changed passages only; 0 passages compared (the folder is unchanged since `cc53cfa`); largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in an earlier review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The seeded sample was not read: none of its fifteen targets lies in a changed passage.
- The description's sentences about the other 23 folders were spot-checked only where the commits since `cc53cfa` bear on them; each of those folders has a review of its own. Its counts of the READMEs that #4628 and #4629 edit (twelve and fifteen) were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target", with no source cited that proves them.
