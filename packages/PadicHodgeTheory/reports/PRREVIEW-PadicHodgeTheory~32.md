# Review of PadicHodgeTheory (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4276caa`. The one change is in the Dependencies of Layer 5: the citation for effective affine descent now reads "ModularCurves §0.5" where it read "ModularCurves §0E". It is `main`'s own rewording, brought in by the merge; §0.5 is the section of ModularCurves that states effective descent, so the citation is right. No finding, no small correction and no format note; the citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## Deferred findings

- D01 — stands

## Previous findings

- none to account for: the previous report, of `4276caa`, raised no finding, no small correction and no format note. Its one open point, the citation of §§8.3–8.4 in `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` (line 1715 at this head), is deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 5 Dependencies, "ModularCurves §0.5 supplies effective affine descent" (was §0E) | the heading at this head and on `main`; the README on `main` at the same line | ModularCurves line 604, both copies: "0.5 Effective descent and spreading out"; its table of former labels maps "Layer 0E" to "Layer 0.5"; `main`'s PadicHodgeTheory line 1071 already reads §0.5 | same section under its present id | none |
| What §0.5 supplies against what §5.5 uses | affine `p` and non-affine `p` | §0.5: schemes affine over `S'` descend along an affine flat `p` over any base (library declarations named), and along flat surjective quasi-compact `p` as a stated target (Stacks 0245) | covers descent of affine torsors | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since `4276caa`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 5 Dependencies | ModularCurves §0.5 | yes, on main and at this head (line 604) | yes: effective descent of schemes affine over the cover | the changed citation; formerly §0E, which ModularCurves maps to §0.5 |
| Layer 5 Dependencies | NoncommutativeAndEquivariantIwasawa §§F.6.3, F.6.4 | yes | yes, as in the earlier reviews: embedded differential lattice; potentially semistable periods | unchanged |
| Layer 5 Dependencies | PhiGammaModulesAndIwasawaCohomology §§5.6a, 1.0 | yes | yes, as in the earlier reviews: de Rham differential-equation realization; field realization | unchanged |
| Layer 5 Dependencies | PadicDifferentialEquationsAndRigidCohomology (Robba slope filtration) | yes, folder on main | as in the earlier reviews | unchanged; cited without a section |
| Layer 5 Dependencies | LocalGaloisDeformationRings §0.4 | yes | yes, as in the earlier reviews | unchanged |
| Layer 5 Dependencies | ClassFieldTheory; ArithmeticGaloisRepresentations | yes, folders on main | as in the earlier reviews | unchanged; cited without a section |
| Layer 5 Dependencies | PadicLocalLanglandsForGL2Qp §0.2 | yes | yes, as in the earlier reviews | unchanged |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13 | yes | yes: semistable representations have finite `E`-height | unchanged |
| Layer 5 Dependencies | ReductiveGroups Layer 1 | yes ("representations = comodules") | yes, as in the earlier reviews | unchanged |
| Layer 5 Dependencies | SchemeAndStackFoundations §§1.15, 2.3 | yes | yes: torsors and the carrier of torsor classes | unchanged |
| Layer 5 Dependencies | MotivesAndAlgebraicCycles §§6.1–6.3, 6.8 | yes | yes, as in the earlier reviews | unchanged |
| Layer 5 Dependencies | PELModuli §M0.9 | yes | yes, as in the earlier reviews | unchanged |
| Layer 5 Dependencies | ReductiveGroupsPartII §§RG2.1.5, RG2.4.3 | yes | yes: `π₁` and the Kottwitz homomorphism; cocharacters | unchanged |

- Changed passages read: 1 line of the README (the Dependencies of Layer 5), one citation in it; `Suggested.lean` unchanged. The README has no other citation of ModularCurves and no remaining "0E".
- Against `main` the folder still changes by 22 inserted and 3 extended lines; the changed citation is not among them (the README on `main` has it already). No layer, id or heading of `main` removed or retitled.
- Source locators: none added or changed by the diff. Seeded sample: none of the sampled targets lies in the changed passage.
- Cross-roadmap citations resolved at this head: 20 headings or folders in 14 roadmaps (table above).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- The pull request's text: every sentence on this folder agrees with this head (the new unit is §8.5, cited by ShimuraVarietiesPartII §§0.5, 1.1, 1.4 and 1.7); the changed citation is `main`'s and needs no mention. Every changed path of the pull request lies in a roadmap folder it lists as its own.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings; nothing shared beyond what the previous review records (the `p`-divisible-group crystalline comparison, owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited). No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the change replaces one section id of another roadmap and adds no prose, so there is no passage to compare with a source. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160, as in the previous review. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.

## Source issues

- none

## For the human reviewers

- none
