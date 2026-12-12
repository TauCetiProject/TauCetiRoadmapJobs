# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5277 at 9df4214)

**Verdict:** accepted

**Summary.** An incremental re-review whose subject is the pull request's title and description: the folder is byte-identical to the head the previous review accepted (`7dd32de`), and what the title and description say of this roadmap agrees with this head. The two sections of NoncommutativeAndEquivariantIwasawa that §§4.2 and 4.4 cite (§§0.16, 0.17) still state what is used, although §0.17 gained a derivation since. There is no finding. Two small corrections and one format note remain, all carried from the previous review and all about text this pull request did not write; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: five statements the roadmap uses are still declared as supplier gaps

These are the README's §1.1 (line 455), §1.4 (lines 552–555), §1.6 (line 609), §§2.4–2.5 (lines 810–919), the Dependencies of Layers 1 and 2 (lines 636–638 and 1010), the Scope section (lines 2376–2386) and the contracts at lines 2631–2665. A reader looking for who proves them is sent to "must provide" contracts that no supplier states: the two finiteness statements for `Ext¹` used in §§1.4 and 1.6, and the three Barthel–Livné inputs of §§1.1 and 2.4–2.5. The declarations were on `main` before this pull request, which closes only this roadmap's two gaps against NoncommutativeAndEquivariantIwasawa.

A repair for a separate pull request: state the two `Ext¹` statements in PadicLocalLanglandsForGL2Qp as new sections (the one with fixed central character at the end of its Layer 5, the one into `I(σ)` at the end of its Layer 2), and the three Barthel–Livné statements in FiniteFlatGroupsAndIntegralPadicHodgeTheory at the end of Layer R07.5, after checking what R07.5.15 already covers. Then cite the new sections and drop the tokens and contract bullets. A statement special to this roadmap could be stated here instead.

## C02 — Untouched text: the last step of §4.2's route has no provider in its *Needs* line

An implementer of §4.2 (line 1297 onward) needs two inputs that the *Needs* line (`§4.1; NoncommutativeAndEquivariantIwasawa §§0.5, 0.16, F.1; Mathlib ringKrullDim`, line 1312) does not name. The route ends "the change-of-rings spectral sequence shifts grade by `r` exactly as the dimension drops by `r`". The two inputs are:

- for a module `N` killed by the ideal `I` of a central regular sequence of length `r` in a noetherian ring `A`, `Ext^{p+r}_A(N, A) ≅ Ext^p_{A/I}(N, A/I)`, so `j_A(N) = j_{A/I}(N) + r`;
- for a finitely generated module `N` over a polynomial ring `S` over a field, `j_S(N) = dim S − dim Supp N`.

BHHMS23 uses both inside the proof of Lemma 5.1.3 (pp. 47–48). NoncommutativeAndEquivariantIwasawa §F.1 has only the case of the uniformizer. The smallest repair states the two facts as part of §4.2 with that locator, or cites a section that states them.

## N01 — Untouched text: `Suggested.lean` line 239 uses a deprecated Mathlib name

`continuous_subtype_val` is deprecated at the pinned Mathlib in favour of `continuous_subtypeVal`, so elaboration shows one warning other than `sorry`. Renaming it in `exists_coind_approximation_of_lattice` removes it. This pull request makes the same rename in `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/Suggested.lean` (line 131).

## Previous findings

- none: the previous report (of `7dd32de`, accepted) had no finding. Its two small corrections and its format note concern text that is unchanged at this head; they are written again as C01, C02 and N01.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §4.4 Auslander regularity via NoncommutativeAndEquivariantIwasawa §0.17, whose proof changed since `7dd32de` | `𝔥 = ⟨e,f,h⟩`, `[e,f] = h`; `x ↦ −x` into `U^op`; `f = 1, 2` | in `U^op`: `(−e)∗(−f) − (−f)∗(−e) = fe − ef = −h`, the image of `[e,f]`; `dim ⊕𝔥_i = 3, 6` | §0.17 step 4 needs `U ≅ U^op`; `Σ_{−1} = 0` makes the topology discrete, closure condition holds; `gr = Sym`, `3`, `6` variables | Agree; none |
| §4.2 equality of grades via §0.16 (cited by the text the description describes) | `U = ℤ_p²`, `R = k[[T₁,T₂]]`, `M = R/(T₁)`, `M = k`, `M = 0`, `r = 0` | `j_R = 1, 2, ∞`; `2 − 1 = 1`, `2 − 2 = 0` | `gr M = k[t₂]`, `k`: grades `1`, `2` over `k[t₁,t₂]`; supports of dimension `1`, `0`; `∞` on `0` | Agree; none |
| Description: counts for the change as a whole | diff of the head against the merge base `d2ef351` | 31 new unit headings in 15 supplier READMEs; 23 READMEs and 3 Lean files changed; 8 folders with no new unit | description: "31 new units in 15 supplier roadmaps", "README files (23) and three Lean files", "8 consumer roadmaps" | Agree; none |
| Description: this roadmap's row of the table of new units | gap tokens at the merge base and at the head | 7 slugs at the base, 5 at the head; removed: the filtered-grade equality and the enveloping-algebra regularity, now §§0.16, 0.17 | table row "ModpRepresentationsOfGL2OverLocalFields (§§0.16, 0.17)" | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes: the grade inequality and the Auslander transfer under the closure condition | unchanged |
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.16 | yes, at this head | yes: `j_R(M) = j_{gr R}(gr M)` for finitely generated `M` with a good filtration, `gr R` Auslander regular | unchanged since `7dd32de` |
| §4.2 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes: noetherian `k[[U]]`, grade in `ℕ∞` | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes: the weighted graded algebra of a `p`-valued group | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.17 | yes, at this head | yes: any field, any finite-dimensional Lie algebra, two-sided | statement unchanged since `7dd32de`; its source line now cites Venjakob 2002 and a four-step proof is given |
| supplier contracts | NoncommutativeAndEquivariantIwasawa §§0.16, 0.17 | yes | yes: the two bullets agree with the sections' hypotheses and conclusions | the supplier's consumer list names §§4.2 and 4.4 |

- Folder: `git diff 7dd32de 9df4214` on the folder is empty; against the merge base it is 37 lines of the README (18 insertions, 19 deletions), no heading, layer, item or Lean declaration removed or renumbered.
- Pull request text: title and description read against this head. Checked: the counts above; the table row for this roadmap; "§0.17 is derived from Venjakob's Theorem 3.21(i)" and "the reverse inequality of §0.16 (Venjakob, Theorem 3.21)" against the supplier's sections; the rename in the supplier's Lean file; the sentence that the other gap-closing pull request conflicts with this one only in DeformationAndDerivedPatchingAlgebra (its head changes this README by insertions only, a new §5.7 and list lines, away from the lines changed here). The description has no summary block. No sentence about this roadmap is contradicted and no change to it is left unstated.
- Source locators checked against the text: 5, in BHHMS23 for §4.4 (a seeded target that the change against `main` touches): Lemma 5.3.2 and Proposition 5.3.3 (p. 52; BHHMS23 lines 2683, 2688), (42) (p. 53; line 2755), (43) and Theorem 5.3.4 with part (i) of its proof (p. 54; lines 2782, 2792, 2802). The other fourteen seeded targets lie in unchanged passages and were not rechecked.
- Cross-roadmap citations resolved: 5 sections of NoncommutativeAndEquivariantIwasawa at this head (§§0.5, 0.8, 0.16, 0.17, F.1).
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and the deprecation at line 239 (N01); no error.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, LocallyAnalyticRepresentationsOfLocalGroups, PadicLocalLanglandsForGL2Qp (open revision; the first three as read for the review of `7dd32de`, the folder being unchanged, the fourth compared again at its head); the equality of filtered and graded grades and the Auslander regularity of enveloping algebras have one owner, NoncommutativeAndEquivariantIwasawa §§0.16–0.17; nothing else is shared. The open revision of PadicLocalLanglandsForGL2Qp adds a §5.7 to this README and merges with this head in this folder.

Source independence: changed passages only. The folder has no changed passage since `7dd32de`; the 5 passages of the change against `main` (the §4.2 route, the §4.4 route, the Layer 4 Dependencies, the §0.16 and §0.17 contract bullets) stand as compared in the previous review with 1 source, BHHMS23, none shared; largest share BHHMS23; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 is the Gelfand–Kirillov dimension theory of Breuil–Herzig–Hu–Morra–Schraen (BHHMS23), whose bound `dim ≤ f` (Layer 7) feeds their results on the mod `p` cohomology of Shimura curves for `GL₂(F)`, `F` unramified; Layers 0–2 carry the finiteness theory of Colmez–Dospinescu–Nizioł (CDN23) and Shotton (SHOTTON20). Rests on the README summary and BHHMS23 §5.

## Not verifiable

- Venjakob 2002, Remark 3.4, Definition 3.19 and Theorem 3.21, the source of the supplier's §§0.16–0.17: not among this roadmap's sources and not read here; the consumer's use was checked against BHHMS23.
- Li–Van Oystaeyen, §III.4.1, which BHHMS23 cites for the support formula of C02: not among this roadmap's sources and not read.

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reported a failure, but the module compiles: its one hit is a deprecation warning (`continuous_subtype_val`, renamed `continuous_subtypeVal` at the pinned Mathlib) at line 239 of `Suggested.lean`, in a file this pull request does not change. No declaration fails to elaborate; the deprecated name is the format note N01.

## Source issues

- none

## For the human reviewers

- none
