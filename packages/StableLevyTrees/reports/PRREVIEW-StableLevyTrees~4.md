# Review of StableLevyTrees (pull request #5305 at c912fe3)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review, that `Suggested.lean` did not build because StableHeightProcess's module was absent from the branch, is repaired by the merge of main: StableHeightProcess is now on main, the file elaborates at the pins with `sorry` on its 25 targets as the only warning, and the folder's three files are unchanged. No small correction and no format note; the two points for the human reviewers stand.

## Previous findings

- R01 — repaired: line 6 of `TauCetiRoadmap/StableLevyTrees/Suggested.lean`, `import TauCetiRoadmap.StableHeightProcess.Suggested`, now resolves (the supplier's folder is in the branch, identical to main's); the file elaborates, 25 `sorry` warnings, nothing else.

## Verified sound

Adversarial table (no statement changed; rows for the build that the previous finding touched and for statements that cite the supplier now on main; values computed on each side).

| statement | instances tried | README / Lean side | computed / supplier side | result | change |
|---|---|---|---|---|---|
| `Suggested.lean` at the pins (previous R01) | this head, with the five roadmap imports resolved in the branch | 30 theorems, 25 admitted | elaboration: no error, 25 `sorry` warnings, no other warning; no `set_option`, no `lemma` | builds | none |
| §1.4 `exists_isPoissonRandomMeasure_graftPointMeasure_killedHeight` against StableHeightProcess §3.4 | `μ = δ_1`, `A = 1`; `A = 0`; Lebesgue on `[0, 1]` | elaborated: `μ (Icc 0 A)ᶜ = 0`, `0 < μ (Ioo c d)` for `0 ≤ c < d ≤ A`; `P = graftPointMeasure (killedHeight H μ x)` a.e. | supplier on main: `killedHeight : (Cadlag ℝ → C(ℝ≥0, ℝ)) → Measure ℝ → Cadlag ℝ → ℝ≥0 → ℝ`. `δ_1`: `μ(Ioo 0 ½) = 0`, excluded; `A = 0` vacuous; Lebesgue `d − c > 0` | types fit; hypotheses as in the README item | none |
| §1.4 `lintegral_expNeg_markedGrafts` against StableHeightProcess §4.5 | `Φ = 0`; `a > 0` | left: `N(∫ Λ^a(ds) e^0) = N(Λ^a_ζ)` | right: `exp(−∫_0^a α·0^{α−1} dt) = 1` since `α − 1 > 0`; README's `N(Λ^a_ζ) = 1` (§1.2 Check) gives 1 on the left | agree; same `IsLevelLocalTime` hypothesis (under `N(· ; ζ > δ)`, every `δ > 0`) as the supplier's §4.5 statement | none |
| §1.7 `ae_dimH_stableTree` | `α = 3/2`; `α → 2` | `dimH = lowerBoxDim = upperBoxDim = α/(α − 1)` under the normalized excursion law, `α ∈ Ioo 1 2` | `α = 3/2`: 3; `α → 2`: 2, the Brownian tree's value; `α = 2` itself excluded by `Ioo`, as the README says | consistent | none |

The rows for the other statements stand as in the previous reviews, of `8930568` and before.

Supplier citations re-resolved (the supplier moved from an open pull request to main; no section changed).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | StableHeightProcess §3.4 | yes (main) | yes | "The local time at a level of the height started from a measure"; defines `killedHeight H μ x` |
| §1.3, §1.4 | StableHeightProcess §4.5 | yes (main) | yes | `IsExcursionHeight.lintegral_levelLocalTime_height_pair`, mixture over `M_a`; elaborated type read |
| §1.4 | SpatialPointProcessFoundations §5.1 | yes (main) | yes | `IsPoissonRandomMeasure`, used in the elaborated conclusion |

- Source locators checked against the text: none new; the folder did not change, and the locators checked in the earlier reviews stand.
- Supplier declarations opened (StableHeightProcess's `Suggested.lean` on main, the same file as in the branch): `killedHeight`, `IsExcursionHeight.lintegral_levelLocalTime_height_pair`, and the 16 names of `IsExcursionHeight`, `IsHeightProcess`, `IsLevelLocalTime`, `IsAncestralPairLaw`, `ancestralExponent`, `excursionHeightAt` that the README cites: all declared. BienaymeGaltonWatsonTrees' `PlaneForest.heights_getD_eq`: declared on main.
- Cross-roadmap citations: the 21 distinct StableHeightProcess sections the README cites (§§1.1–1.9, 2.1–2.4, 3.1–3.6, 4.4, 4.5 as used) all exist under those numbers on main; the citation scan lists no cross-roadmap citation found nowhere.
- Elaboration: `lake env lean` on the file at this head: no error, 25 `sorry` warnings, no other warning. `#check` of the three statements in the table and of the two supplier declarations on a probe copy gave the types quoted.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none against main (the branch's suppliers' folders are identical to main's). The folder's diff since `8930568` is empty.
- Pull request's text read against this head: no sentence contradicted. It says the three files are unchanged, that StableHeightProcess and StableSupremumLadder are on main, and counts 30 theorems with 25 admitted, which is what the file has.

Overlap check: read StableHeightProcess, ContinuumRandomTrees, StableSupremumLadder, SpectrallyPositiveLevyProcesses, SkorokhodSpace (all on main; the open revision that touches four of them drops no id cited here); nothing shared: the killed height and the mixture law of the two height paths are StableHeightProcess's, the graft measures, their Poisson law and the dimension are this roadmap's.

Source independence: changed passages only; none changed, so 0 passages compared; largest share DLG, as in the previous reviews; no layer added, removed or reordered, so the contents comparison stands. D03 could not be read.

Research link: the headlines are Duquesne–Le Gall (2002, 2005, 2006) on the stable tree and its dimension, and Duquesne (2003) by the route of Kortchemski (2013) on conditioned trees; the README's consumers name Addario-Berry–Donderwinkel–Kortchemski (arXiv:2311.06163). Rests on the README and on DLG, DLG05, DLG06, K as read.

## Not verifiable

- D03 (Duquesne, Ann. Probab. 2003), the printed page numbers of K, and Feller, vol. II, §XVII.5, Theorem 3: as in the previous reviews; nothing changed at their locators.

Automatic checks set aside as false positives: BienaymeGaltonWatsonTrees' `PlaneForest.heights_getD_eq` was read as a name this roadmap claims to declare, because `Suggested.lean` declares another name under `PlaneForest.`; the README cites it as the supplier's, with its section, and the supplier declares it. The imports of the `Suggested` modules of five roadmaps were reported as imports of roadmap modules; all five are on main, the headline statements are written on their carriers, and those roadmaps' own files import each other the same way.

## Source issues

- none

## For the human reviewers

- Licence: four short names of `Suggested.lean` (`forestHeight`, `forestHit`, `forestContour`, `recordCount`) also occur in the author's library random-trees-lean (tag `v1.0.1`, Apache-2.0), per the README's prior-work section; that repository was not read.
- Not tested: D03, cited for the bridge (§4.1), the walk in §4.2 and a remark on its normalisation at `α = 2` (Conventions), could not be read; wording and locators were not compared with it.
