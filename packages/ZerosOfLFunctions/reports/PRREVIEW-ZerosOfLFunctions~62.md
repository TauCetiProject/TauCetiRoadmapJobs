# Review of ZerosOfLFunctions (pull request #4396 at 22ad5d2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `2c00ae5`. Checked: the division of Layer 9 into §§9.1–9.4 against the README on `main`, line by line (every statement, Check and example kept verbatim, no id lost); each new *Needs:* line against what its section's statements, route and Checks use; the description against the head; the dependency check; and the elaboration of `Suggested.lean`, which this change does not touch. There is no finding. There are four small corrections, none blocking. The two about the change: the *Needs:* line of §9.3 omits the family records and the divisor facts its definition and route use, and the new id 9.1 is also taken, for another subject, by the open revision #3027 of this folder. The other two concern text moved verbatim from `main`: in §9.4 the clause "the germ-level boundary condition alone does not" is false, and the pinned Tau Ceti proves the contrary; and §§9.1–9.4 name none of the pinned declarations that realise them. Nothing is left for a human to decide.

## C01 — The new *Needs:* line of §9.3 omits the records of the two families and the divisor of a record, which its definition and its route use.

With needs stated section by section, §9.3 now shows as buildable as soon as §4.1 is (line 2500, "*Needs:* §4.1; Mathlib `RiemannHypothesis`."). But its definition of *GRH* quantifies over the completed functions of `dedekindZetaData K` and `heckeData χ`. Section 2.5 of this README cites these for the same two families as "L-functions Layers 3 and 5". `heckeData` is LFunctions §5.4, and the Tau Ceti pin has `dedekindZetaData` (`TauCeti/NumberTheory/LFunctions/Data/DedekindZeta.lean`) but no Hecke record. The route to `RiemannHypothesis` also uses the values of the divisor of the `ζ` record: `−1` at `0` and `1`, and `0` at the trivial zeros. Those values are the statement of §4.2 and its Checks. §4.1 (the two counts) is not used by §9.3.

The supplier contracts already list `heckeData` under LFunctions Layer 5. So the dependency is owned and cited, just not by the section, and the layer's Dependencies on `main` omitted it too. The line would read "*Needs:* §4.2; L-functions Layers 3 and 5 for the two families; Mathlib `RiemannHypothesis`." (keeping §4.1 if you prefer). The summary sentence of the layer's Dependencies (line 2528) would gain the same two items.

## C02 — The id 9.1 is also added, for another subject, by the open revision #3027 of this folder; the second to merge renumbers its addition and its citations.

At its head, #3027 appends `### 9.1 Primitive Dirichlet characters: the completed and the uncompleted hypothesis` to this Layer 9. It cites that section as ZerosOfLFunctions §9.1 from two other roadmaps: ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (README lines 242, 245, 254, 1920 and 1958) and RiemannHypothesisStatementsAndConsequences (line 683). Here §9.1 is "Certificates of zeros in rectangles". The two heads conflict in this README, and resolving the text conflict alone would leave those six citations pointing at the certificates.

The description lists #3027 under "Also changed by" but does not mention the shared id. One sentence there would do: "ZerosOfLFunctions §9.1 is also the id that #3027 gives its new section on primitive Dirichlet characters; whichever merges second renumbers its section and the citations of it."

## C03 — Untouched text: in §9.4 (line 2513), the clause "the germ-level boundary condition alone does not" is false, and the pinned library proves the contrary.

The clause is carried verbatim from `main`. It now makes up most of a section of its own, so a reader takes from it that a certificate without the canonical-representative condition need not have its zero count equal to the contour integral. It always does. `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount` (`TauCeti/Analysis/Contour/Argument/Rectangle/Divisor.lean`) assumes only meromorphy on `U`, the rectangle inside `U`, order `0` on its frontier and a nonnegative divisor on it, which are exactly the certificate's clauses. From these it concludes that the integral of `f'/f` around the rectangle is `2πi · zeroCount f U R`. The module docstring says that analyticity of the representative on the frontier is not required.

The mathematical reason: `toMeromorphicNFOn f U` differs from `f` only on a discrete set (Mathlib `toMeromorphicNFOn_eqOn_codiscrete`), hence at finitely many points of `∂R`. That changes neither the divisor nor the integral. The witness of 7.2's last Check, taken equal to `1` everywhere except for the value `0` at one boundary point, has integral `0` and count `0`. The 7.2 Check itself, which is about the hypotheses of the README's 7.2, stays true.

The clause would either be dropped, or replaced by "the germ-level boundary condition suffices as well (`TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount`)". Alternatively, if the point is only that the README's statement of 7.2 asks for the condition, "7.2 as stated applies under it".

## C04 — Untouched text: the pinned Tau Ceti realises §§9.1–9.4, and none of them names its declarations.

`STATUS.md` records Layer 9 as done. Now that the layer is four tracked sections, each completed item would carry an *In Tau Ceti:* line, so that the section items keep that record:

- §9.1: `TauCeti.HasZerosInRects`, `TauCeti.HasZerosInRects.exists_mem_interior`, `TauCeti.HasZerosInRects.of_rectangle_subset`, `TauCeti.HasZerosInRects.of_forall₂_subset` and `TauCeti.not_hasZerosInRects_of_meromorphicOrderAt_ne_zero`, all in `TauCeti/Analysis/Meromorphic/Counting/Certificate.lean`. Tau Ceti gives rectangles by opposite corners.
- §9.2: `TauCeti.LFunctions.AllOnCriticalLine`, `TauCeti.HasZerosInRects.allOnCriticalLine` and `TauCeti.LFunctions.allOnCriticalLine_of_zeroCount_eq_one`.
- §9.3: `TauCeti.LFunctions.allOnCriticalLine_completedRiemannZeta_iff` and `TauCeti.LFunctions.riemannZetaData_generalizedRiemannHypothesis_iff`. The record form `AnalyticLFunctionData.GeneralizedRiemannHypothesis` reads the order rather than the divisor.
- §9.4: `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount`.

This is a separate edit from this change.

## Previous findings

- The previous report on this folder reviewed the other open revision of it (#3027) and had no finding. Its one small correction, the id 9.1 taken by both pull requests, was addressed to that pull request's description. It is raised here from this side as C02.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 9.1 *HasZerosInRects* (new heading, *Needs:* §4.1, §0.2) | `f = (z−1/2−i)(z−1/2+i)`, `R = Icc 0 1 ×ℂ Icc (−2) 2`, two unit squares | README: `ms = [1,1]` certifies; dropping one breaks it / mine: `zeroCount R = 2 = 1+1`; with `ms = [1]`, `2 ≠ 1` | holds; §4.1 gives the counts, §0.2 the Check's `zetaEntireCompletion` |
| 9.2 symmetry criterion (seeded target) | `B = Icc 0 1 ×ℂ Icc 13 15` for `ξ`; off-line pair `0.3+14i, 0.7+14i`; count `0` | one zero `1/2+14.1347…i`, count 1 ⇒ `Re = 1/2`; pair gives count 2, criterion silent; infinite support gives `∑ᶠ = 0 ≠ 1` | holds; *Needs:* §§4.1, 9.1 covers both bullets |
| 9.3 *GRH* at `ζ` ⇔ `RiemannHypothesis` | `ρ = 0, 1, −2, 1/2+14.1347…i` | divisor of `Λ`: `−1, −1, 0, 1`; `Λ(−2) = Λ(3) = ζ(3)/(2π) ≈ 0.191 ≠ 0`; pin `riemannZetaData_generalizedRiemannHypothesis_iff` | holds; *Needs:* line incomplete (C01) |
| 9.4 bridge to the contour integral | `f = 1` except `f(1) = 0`, `R = Icc 0 1 ×ℂ Icc 0 1`, `Bs = []` | certificate holds (order 0 everywhere, count 0); `∫ logDeriv f = 0`, the defect at one parameter only | bridge holds; "alone does not" false (C03) |
| Layer 9 Dependencies (rewritten) | union of the four section needs | §4.1, §0.2, §7.2 (9.4), Mathlib `RiemannHypothesis` (9.3): equals the union | consistent; inherits C01's omission |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | ZerosOfLFunctions §4.1, §0.2 | yes | yes | counts; `zetaEntireCompletion` |
| 9.2 | ZerosOfLFunctions §§4.1, 9.1 | yes | yes | coverage of 9.1 gives the first bullet |
| 9.3 | ZerosOfLFunctions §4.1; Mathlib `RiemannHypothesis` | yes (`Mathlib/NumberTheory/LSeries/RiemannZeta.lean`) | partly | family records and §4.2 not cited (C01) |
| 9.4 | ZerosOfLFunctions §§7.2, 9.1 | yes | yes | 7.2's divisor form with 4.1's equality of counts |

No changed section cites another roadmap.

- Record: the README at the merge base against the head. Layer 9's text is split without a word changed, except the old *Needs:* line, which is replaced by four, and the Dependencies paragraph, which is rewritten. 10 layers keep their ids and titles; no heading and no Lean declaration is removed. On `main` no roadmap cites ZerosOfLFunctions §9.x by number; seven roadmaps cite "Layer 9", which still reaches every section.
- Source locators checked: 0. The changed passages carry none. Of the seeded sample only 9.2 falls in them, and it has no locator: it was checked by computation (table). The other sampled sections lie in text the change does not touch.
- Library declarations opened at the pin: Tau Ceti `argumentPrinciple_rectBoundary_divisor` and `_zeroCount` (`Analysis/Contour/Argument/Rectangle/Divisor.lean`, lines 42 and 56); `HasZerosInRects` (`Analysis/Meromorphic/Counting/Certificate.lean`:56); `AllOnCriticalLine` and `allOnCriticalLine_of_zeroCount_eq_one` (`NumberTheory/LFunctions/Zeros/CriticalLine.lean`, lines 60 and 89); `riemannZetaData_generalizedRiemannHypothesis_iff` (`NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`:125); `dedekindZetaData` (`NumberTheory/LFunctions/Data/DedekindZeta.lean`:38). Mathlib `RiemannHypothesis` (`NumberTheory/LSeries/RiemannZeta.lean`:186), `toMeromorphicNFOn_eqOn_codiscrete` and `meromorphicNFAt_iff_analyticAt_or` (`Analysis/Meromorphic/NormalForm.lean`).
- Cross-roadmap citations resolved: LFunctions §5.4 (`heckeData`) on `main`; six citations of ZerosOfLFunctions §9.1 at the head of #3027 (C02); Layer 9 citations on `main` in ExplicitZetaBounds, ExplicitNumberFields, WeilPositivityAndLiCriterion, QuasiRiemannHypothesis, ExplicitMultiplicativeFunctions and two RiemannHypothesisForDirichletLFunctions roadmaps.
- Changes outside the folder: only the four roadmap folders this pull request names as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged from `main`): 23 `sorry` warnings and nothing else, no `set_option`, no `lemma`. Its docstring still lists Layer 9 among the README targets, which stays true.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, ExplicitZetaBounds, AnalyticNumberTheoryPartI and LFunctions as far as Layer 9's objects go; nothing shared. The first two cite Layer 9 for *AllOnCriticalLine*, *HasZerosInRects* and *GRH*. RiemannHypothesisStatementsAndConsequences §9.3 states the order form for a record and names the difference; the change adds no object.

Source independence: changed passages only. 0 passages compared with 0 sources: the change adds four headings, four *Needs:* lines and a Dependencies sentence, none taken from a source. The largest share of the layers' source mentions is `davenport2000` (about 17), whose text is uncertified. Contents were not compared, since no layer is added, removed or reordered.

Research link: the README's headline targets are de la Vallée Poussin's zero-free region, the Riemann–von Mangoldt formula and effective prime ideal and Chebotarev counts in the line of Lagarias–Montgomery–Odlyzko (1979), Kadiri (2012), Trudgian (2015), Bennett et al. (2021) and Hasanalizade–Shen–Wong (2022). Layer 9 gives the language that verified-zero computations use (ExplicitZetaBounds). This rests on the README's references.

## Not verifiable

- The sampled sections other than 9.2 (0.1, 1.3a, 1.5, 2.1, 2.5, 3.2, 3.5, 4.5, 5.5, 5.6, 6.3, 6.4, 6.4a, 7.4) lie in text this change does not touch and were not checked against their sources again.

## Source issues

- none

## For the human reviewers

- none
