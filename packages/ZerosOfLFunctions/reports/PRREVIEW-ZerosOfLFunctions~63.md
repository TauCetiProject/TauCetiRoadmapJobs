# Review of ZerosOfLFunctions (pull request #4396 at 22ad5d2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `2c00ae5`. Checked: the division of Layer 9 into §§9.1–9.4 against the README on `main` (every statement, Check and example carried word for word, no id lost); each new *Needs:* line against what its section's statements, routes and Checks use; the description against the head; the dependency check; and the elaboration of `Suggested.lean`, which the change does not touch. There is no finding. There are four small corrections, none blocking: the *Needs:* line of §9.3 omits the family records and the divisor facts it uses; the new id 9.1 is also taken, for another subject, by the open revision #3027 of this folder; and, in text carried unchanged from `main`, a clause of §9.4 is false as mathematics and §§9.1–9.4 name none of the pinned declarations that realise them. Nothing is left for a human to decide.

## C01 — The new *Needs:* line of §9.3 omits the records of the two families and the divisor of a record, both of which its definition and its route use.

With needs now stated per section, §9.3 reads as buildable as soon as §4.1 is (line 2500, "*Needs:* §4.1; Mathlib `RiemannHypothesis`."). Its definition of *GRH* quantifies over the completed functions of `dedekindZetaData K` and `heckeData χ`, which §2.5 of this README cites as "L-functions Layers 3 and 5" (`heckeData` is LFunctions §5.4 on `main`). Its route to `RiemannHypothesis` uses the divisor of the `ζ` record: `−1` at `0` and `1`, `0` at the trivial zeros, positive exactly at the nontrivial zeros. Those are the statement and Checks of §4.2. The two counts of §4.1 are not used: the definition is pointwise in the divisor.

The dependency is owned and listed in the supplier contracts; only the section's line lacks it (the layer's Dependencies on `main` lacked it too). The line would read "*Needs:* §4.2; L-functions Layers 3 and 5 for the two families; Mathlib `RiemannHypothesis`.", keeping §4.1 if you prefer, and the layer's Dependencies sentence (line 2528) would gain the same two items.

## C02 — The id 9.1 is also added, for another subject, by the open revision #3027 of this folder; the second to merge renumbers its addition and its citations.

At its head #3027 appends `### 9.1 Primitive Dirichlet characters: the completed and the uncompleted hypothesis` to this Layer 9 and cites it as ZerosOfLFunctions §9.1 from ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (README lines 242, 245, 254, 1920, 1958) and RiemannHypothesisStatementsAndConsequences (line 683). Here §9.1 is "Certificates of zeros in rectangles". The two heads conflict in this README (a trial merge confirms it), and a resolution of the text alone would leave those six citations pointing at the certificates.

The description names the same situation for `ReductiveGroups` but not for this folder. One sentence in the `ZerosOfLFunctions` bullet would do: "#3027 adds a §9.1 to this README with another subject (primitive Dirichlet characters); whichever of the two merges second renumbers its section and the citations of it."

## C03 — Untouched text: in §9.4 (README line 2513), the clause "the germ-level boundary condition alone does not" is false; the pinned library proves the contrary.

The sentence is carried word for word from `main`, where it was a bullet under the certificate; it now makes up a section of its own, so a reader takes from it that a certificate without the canonical-representative condition need not have its zero count equal to the contour integral. It always does. `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount` (`TauCeti/Analysis/Contour/Argument/Rectangle/Divisor.lean`) assumes meromorphy on `U`, the rectangle inside `U`, order `0` on its frontier and a nonnegative divisor on it, which are clauses of the certificate, and concludes that the integral of `f'/f` around the rectangle is `2πi · zeroCount f U R`; its module docstring says analyticity of the representative on the frontier is not required. The reason: a function of order `0` at each boundary point differs from its analytic representative at only finitely many points of `∂R`, which changes neither the divisor nor the integral. On the witness of 7.2's last Check (`1` everywhere except the value `0` at one boundary point) the integral is `0` and the count is `0`.

The clause would be dropped, or replaced by "the germ-level boundary condition suffices as well" with the declaration's name; or, if only the hypotheses of 7.2 as stated are meant, "7.2 as stated applies under it". The Check of 7.2 is about those hypotheses and stays true. A separate pull request.

## C04 — Untouched text: the pinned Tau Ceti realises §§9.1–9.4, and none of them names its declarations.

`STATUS.md` records Layer 9 as done. Now that the layer is four tracked sections, each would carry an *In Tau Ceti:* line:

- §9.1: `TauCeti.HasZerosInRects`, `TauCeti.HasZerosInRects.exists_mem_interior`, `TauCeti.HasZerosInRects.of_rectangle_subset`, `TauCeti.HasZerosInRects.of_forall₂_subset`, `TauCeti.not_hasZerosInRects_of_meromorphicOrderAt_ne_zero` (`TauCeti/Analysis/Meromorphic/Counting/Certificate.lean`; rectangles are given there by opposite corners).
- §9.2: `TauCeti.LFunctions.AllOnCriticalLine`, `TauCeti.HasZerosInRects.allOnCriticalLine`, `TauCeti.LFunctions.allOnCriticalLine_of_zeroCount_eq_one`.
- §9.3: `TauCeti.LFunctions.allOnCriticalLine_completedRiemannZeta_iff`, `TauCeti.LFunctions.riemannZetaData_generalizedRiemannHypothesis_iff` (the record form `AnalyticLFunctionData.GeneralizedRiemannHypothesis` reads the order, not the divisor).
- §9.4: `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount`.

A separate pull request.

## Previous findings

- The previous review read this same head and had no finding. Its four small corrections are not repaired (the head is unchanged); each was verified again and is raised above under the same number.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 9.1 *HasZerosInRects* (new heading; *Needs:* §4.1, §0.2) | `f = (z−1/2−i)(z−1/2+i)`, `R = Icc 0 1 ×ℂ Icc (−2) 2`; `ms = [1,1]` and `[1]` | README: certificate, and dropping one breaks it / mine: `zeroCount R = 2 = 1+1`; `2 ≠ 1` | holds; §4.1 gives the finite sums, §0.2 the Check's `zetaEntireCompletion` (`= 1` at `0`, `1`) |
| 9.2 symmetry criterion (sampled) | `ρ = 0.3+14i` with mirror `0.7+14i`; `ρ` on the line; infinite support | off-line zero forces count `≥ 2 ≠ 1`; `ρ = 1 − conj ρ` iff `2 Re ρ = 1`; infinite support gives finsum `0 ≠ 1` | holds; *Needs:* §§4.1, 9.1 covers both bullets |
| 9.3 *GRH* at `ζ` ⇔ `RiemannHypothesis` | `ρ = 0, 1, −2, 1/2+14.1347…i` | divisor of `Λ`: `−1, −1, 0, 1`; `Λ(−2) = Λ(3) = ζ(3)/(2π) ≈ 0.191 ≠ 0`; Mathlib excludes `−2(n+1)` and `1` | holds; *Needs:* incomplete (C01) |
| 9.4 bridge (sampled) | `f = 1` except `f(1) = 0`, `R = Icc 0 1 ×ℂ Icc 0 1`, `Bs = []`, `ms = []` | certificate holds: orders `0`, count `0 = [].sum`; integral of `f'/f` is `0` | bridge holds; "alone does not" false (C03) |
| Layer 9 Dependencies (rewritten) | union of the four *Needs:* lines | §4.1, §0.2, §7.2 (9.4 only), Mathlib `RiemannHypothesis` (9.3): equal to the union | consistent; inherits C01's omission |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | ZerosOfLFunctions §4.1, §0.2 (own sections) | yes | yes | counts; `zetaEntireCompletion` |
| 9.2 | ZerosOfLFunctions §§4.1, 9.1 (own) | yes | yes | coverage of 9.1 gives the first bullet |
| 9.3 | ZerosOfLFunctions §4.1 (own); Mathlib `RiemannHypothesis` | yes | partly | records and §4.2 not cited (C01) |
| 9.4 | ZerosOfLFunctions §§7.2, 9.1 (own) | yes | yes | 7.2's divisor form with 4.1's equality of counts |

No changed section cites another roadmap.

- Record: the README at the merge base against the head. Layer 9's text is divided without a word changed, apart from the old *Needs:* line (replaced by four) and the Dependencies paragraph (rewritten); the bridge bullet moves to §9.4. 10 layers keep id and title; no heading and no Lean declaration removed. On `main` no roadmap cites ZerosOfLFunctions §9.x by number; the citations of "Layer 9" (ExplicitMultiplicativeFunctions, ExplicitNumberFields, WeilPositivityAndLiCriterion, QuasiRiemannHypothesis, two roadmaps under RiemannHypothesisForDirichletLFunctions) still reach every section.
- Source locators checked: 0. The changed passages carry none; of the sample, 9.2 and 9.4 fall in them and were checked by computation.
- Library declarations opened at the pin: Tau Ceti `argumentPrinciple_rectBoundary_divisor`, `argumentPrinciple_rectBoundary_zeroCount` (`Analysis/Contour/Argument/Rectangle/Divisor.lean`); `HasZerosInRects`, `not_hasZerosInRects_of_meromorphicOrderAt_ne_zero`, `exists_mem_interior`, `of_rectangle_subset`, `of_forall₂_subset` (`Analysis/Meromorphic/Counting/Certificate.lean`); `AllOnCriticalLine`, `allOnCriticalLine_of_zeroCount_eq_one` (`NumberTheory/LFunctions/Zeros/CriticalLine.lean`); `riemannZetaData_generalizedRiemannHypothesis_iff` (`NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`); `dedekindZetaData` (`NumberTheory/LFunctions/Data/DedekindZeta.lean`). Mathlib `RiemannHypothesis` (`NumberTheory/LSeries/RiemannZeta.lean`).
- Cross-roadmap citations resolved: LFunctions §5.4 (`heckeData`) on `main`; six citations of ZerosOfLFunctions §9.1 at the head of #3027 (C02); the Layer 9 citations on `main` listed above. The heads of #4628 and #4629 carry this change's §§9.1–9.4 unchanged.
- Changes outside the folder: only the four roadmap folders this pull request names as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (identical to `main`): 23 `sorry` warnings and nothing else; no `set_option`, no `lemma`. Its docstring lists the certificate statements among README targets, which stays true.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, LFunctions, AnalyticNumberTheoryPartI and ExplicitZetaBounds as far as Layer 9's objects go; nothing shared. They cite Layer 9 for *AllOnCriticalLine*, *HasZerosInRects* and *GRH*; the change adds no object.

Source independence: changed passages only. 0 passages compared with 0 sources: the change adds four headings, four *Needs:* lines and one Dependencies sentence, none taken from a source. Largest share of the layers' source mentions: `davenport2000`, whose text is uncertified. Contents not compared: no layer is added, removed or reordered.

Research link: the headline targets are the de la Vallée Poussin zero-free region, the Riemann–von Mangoldt formula and effective prime ideal and Chebotarev counts in the line of Lagarias–Montgomery–Odlyzko (1979), Kadiri (2012), Trudgian (2015), Bennett et al. (2021), Hasanalizade–Shen–Wong (2022); Layer 9 is the language of verified-zero computations. Rests on the README's references.

## Not verifiable

- The sampled sections other than 9.2 and 9.4 (0.1, 0.2, 2.3, 3.4, 5.4, 5.6, 5.6a, 6.2, 6.4, 7.3, 8.4, 8.7, 8.8) lie in text the change neither touches nor affects; their locators were not checked again in this review of the change.

## Source issues

- none

## For the human reviewers

- none
