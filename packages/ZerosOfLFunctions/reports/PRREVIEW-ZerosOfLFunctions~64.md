# Review of ZerosOfLFunctions (pull request #4396 at 9cbf87e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 7 lines changed since `22ad5d2`, with the title and description read against this head. The *Needs:* line of §9.3 and Layer 9's Dependencies now name §4.2 and the records of the two families, which is what the definition of *GRH* and its route to `RiemannHypothesis` use, and the description now states the clash of ids with #3027; there is no finding. There are three small corrections, none blocking: the description does not say that #4628 and #4629 carry the earlier text of the two changed passages of this folder, and two points in text carried unchanged from `main` stand as before (a false clause in §9.4; no declaration names in §§9.1–9.4). Nothing is left for a human to decide.

## C01 — The description does not say that #4628 and #4629 still carry this folder's earlier *Needs:* line of §9.3 and Layer 9 Dependencies, so whichever merges after this pull request conflicts there.

The two pull requests are built on this branch as it was at `22ad5d2`. At their heads the folder differs from this head in exactly the two passages this repair changed: §9.3 reads "*Needs:* §4.1; Mathlib `RiemannHypothesis`." and the Dependencies sentence of Layer 9 lacks §4.2 and L-functions Layers 3 and 5. Head against head they merge cleanly, because this head descends from theirs in this folder; but `main` takes this pull request as one squashed commit, and a trial merge of each of them with this head over their merge base with `main` conflicts in `TauCetiRoadmap/ZerosOfLFunctions/README.md` at both passages (the *Needs:* line of §9.3 and the Dependencies paragraph). A resolution that takes their side restores the incomplete needs.

The description says this for `VonNeumannAlgebras` and not for this folder. One sentence in the `ZerosOfLFunctions` bullet would do: "#4628 and #4629 are built on this branch and make no change of their own in this folder; they differ from this head in the *Needs:* line of §9.3 and in Layer 9's Dependencies, and whichever of them and this pull request merges second keeps this head's text of both."

## C02 — Untouched text: in §9.4 (README line 2513), the clause "the germ-level boundary condition alone does not" is false; the pinned library proves the contrary.

Carried word for word from `main`. A reader takes from it that a certificate without the canonical-representative condition need not have its zero count equal to the contour integral; it always does. `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount` (`TauCeti/Analysis/Contour/Argument/Rectangle/Divisor.lean`) assumes meromorphy on `U`, the rectangle inside `U`, order `0` on its frontier and a nonnegative divisor on it, all clauses of the certificate, and concludes that the integral of `f'/f` around the rectangle is `2πi · zeroCount f U R`; its module docstring says analyticity of the representative on the frontier is not required. On the witness of 7.2's last Check (`1` everywhere except the value `0` at one boundary point) the integral is `0` and the count is `0`.

The clause would be dropped, or replaced by "the germ-level boundary condition suffices as well" with the declaration's name; or, if only the hypotheses of 7.2 as stated are meant, "7.2 as stated applies under it". A separate pull request.

## C03 — Untouched text: the pinned Tau Ceti realises §§9.1–9.4, and none of them names its declarations.

Layer 9 is four tracked sections now, and each would carry an *In Tau Ceti:* line:

- §9.1: `TauCeti.HasZerosInRects`, `TauCeti.HasZerosInRects.exists_mem_interior`, `TauCeti.HasZerosInRects.of_rectangle_subset`, `TauCeti.HasZerosInRects.of_forall₂_subset`, `TauCeti.not_hasZerosInRects_of_meromorphicOrderAt_ne_zero` (`TauCeti/Analysis/Meromorphic/Counting/Certificate.lean`).
- §9.2: `TauCeti.LFunctions.AllOnCriticalLine`, `TauCeti.HasZerosInRects.allOnCriticalLine`, `TauCeti.LFunctions.allOnCriticalLine_of_zeroCount_eq_one`.
- §9.3: `TauCeti.LFunctions.allOnCriticalLine_completedRiemannZeta_iff`, `TauCeti.LFunctions.riemannZetaData_generalizedRiemannHypothesis_iff`.
- §9.4: `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount`.

A separate pull request.

## Previous findings

The previous review, of `22ad5d2`, had no finding; its four small corrections stand as follows.

- C01 (previous) — repaired: "*Needs:* §4.2; L-functions Layers 3 and 5 for the two families; Mathlib `RiemannHypothesis`.", and Layer 9's Dependencies name §4.2 (§9.3 only) and L-functions Layers 3 and 5.
- C02 (previous) — repaired: the description's `ZerosOfLFunctions` bullet now says "#3027 adds a §9.1 to this README with another subject … whichever of the two merges second renumbers its section and the citations of it."
- C03 (previous) — not repaired (untouched text): "the germ-level boundary condition alone does not." Raised again as C02.
- C04 (previous) — not repaired (untouched text): §§9.1–9.4 carry no *In Tau Ceti:* line. Raised again as C03.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 9.3 *GRH* at `ζ` ⇔ `RiemannHypothesis`, against §4.2 (new need) | `ρ = 0, 1, −2`; `polarOrder = single 0 1 + single 1 1`, `U = univ` | §4.2: divisor `= −polarOrder` on polar support: `−1, −1`; at `−2`: `0` / residue of `Λ` at `1` is `1`; `Λ(−2) = Λ(3) = ζ(3)/(2π) ≈ 0.1913 ≠ 0` | holds; §4.2 states every divisor value the route uses, §4.1's counts are not used |
| 9.3 *GRH* over the two families (new need: L-functions Layers 3, 5) | `dedekindZetaData ℚ`; `heckeData` of a nontrivial primitive character | degree `1`, poles at `0, 1`, divisor `−1` there, so not counted; polar support empty, divisor of `Λ` nonnegative | holds; records are LFunctions §3.5 and §5.4 |
| Layer 9 Dependencies (rewritten) | union of the four *Needs:* lines | README: §4.1, §4.2 (9.3), §0.2, §7.2 (9.4), L-functions 3 and 5, Mathlib `RiemannHypothesis` (9.3) / union: the same seven items | consistent |
| 9.4 bridge (C02) | `f = 1` except `f(1) = 0`, `R = Icc 0 1 ×ℂ Icc 0 1`, `Bs = []`, `ms = []` | certificate holds: orders `0`, count `0 = [].sum`; integral of `f'/f` is `0` | bridge holds; "alone does not" false |

The rows for the untouched statements stand as in the previous review, of `22ad5d2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.3 | LFunctions Layer 3 | yes (on `main`, §3.5) | yes | `dedekindZetaData K` with continuation and functional equation |
| 9.3 | LFunctions Layer 5 | yes (on `main`, §5.4) | yes | `heckeData K ψ` of a primitive ray class character |
| 9.3 | ZerosOfLFunctions §4.2 (own) | yes | yes | divisor of a record; Checks give `−1` at `0, 1` and `0` at `−2` for `ζ` |

- Changed passages: 2 (the *Needs:* line of §9.3, the Dependencies paragraph of Layer 9); no heading, statement, Check or Lean declaration changed since `22ad5d2`. Against the merge base: 10 layers keep id and title, 4 headings added, nothing removed.
- Description against the head: the general paragraph's counts recomputed from the bullets (18 layers, 21 + 27 + 29 + 20 + 4 = 101 sections); the `ZerosOfLFunctions` bullet sentence by sentence. At the head of #3027 (`382c87f`) §9.1 is "Primitive Dirichlet characters: the completed and the uncompleted hypothesis", cited by ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (lines 242, 245, 254, 1920, 1958) and RiemannHypothesisStatementsAndConsequences (line 683): two roadmaps, as stated; a trial merge conflicts in this README at the end of Layer 9 and in its Dependencies, as stated. #4628 (`f5fdcf5`) and #4629 (`1a9bcd5`): C01. #5417 merges cleanly.
- Source locators checked: 0; the changed passages carry none.
- Library declarations opened at the pin: `argumentPrinciple_rectBoundary_zeroCount` (`TauCeti/Analysis/Contour/Argument/Rectangle/Divisor.lean`); `HasZerosInRects` (`TauCeti/Analysis/Meromorphic/Counting/Certificate.lean`); `AllOnCriticalLine`, `allOnCriticalLine_of_zeroCount_eq_one`, `allOnCriticalLine_completedRiemannZeta_iff` (`TauCeti/NumberTheory/LFunctions/Zeros/CriticalLine.lean`); `riemannZetaData_generalizedRiemannHypothesis_iff` (`TauCeti/NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`).
- Cross-roadmap citations resolved: 2 (LFunctions Layers 3 and 5 on `main`, the same citation §2.5 and the supplier contracts of this README already make).
- Changes outside the folder: only the four roadmap folders the pull request names as its own.
- Automatic checks: the worker's all passed. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (identical to `main`): 23 `sorry` warnings and nothing else; no `set_option`, no `lemma`.

Overlap check: read RiemannHypothesisStatementsAndConsequences, LFunctions, AnalyticNumberTheoryPartI and ExplicitZetaBounds as far as Layer 9's objects go; nothing shared. The change adds no object; LFunctions owns the two records and this roadmap cites them.

Source independence: changed passages only. 0 passages compared with 0 sources: the change rewrites one *Needs:* line and one Dependencies sentence, neither taken from a source. Largest share of the layers' source mentions: `davenport2000`, whose text is uncertified. Contents not compared: no layer is added, removed or reordered.

Research link: the headline targets are the de la Vallée Poussin zero-free region, the Riemann–von Mangoldt formula and effective prime ideal and Chebotarev counts in the line of Lagarias–Montgomery–Odlyzko (1979), Kadiri (2012), Trudgian (2015), Bennett et al. (2021), Hasanalizade–Shen–Wong (2022); Layer 9 is the language of verified-zero computations. Rests on the README's references.

## Not verifiable

- The seeded sample (1.2, 1.4, 3.2, 3.3, 3.4, 4.1, 4.4, 4.6, 5.3, 5.6, 6.4a, 7.3, 7.5, 8.8, 9.1) lies in text the change neither touches nor affects; its locators were not checked again in this incremental re-review.

Automatic checks set aside as false positives: a run of the checks without the list of the pull request's own folders reports the four other roadmap folders it divides (EllipticCurves, QuadraticFormInvariants, ReductiveGroups, VonNeumannAlgebras) as changes outside this folder; they are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- none
