# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~5

Repair round after the review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~4 (one finding, F01; no small corrections, no format notes). I checked the finding against the two suppliers' design submissions at their current heads, against the accepted roadmaps of the family that cite the same sections, and with the brief's two checks plus a simulation. No file of the package is edited: `design/README.md`, `design/plan.json` and `sources.toml` are unchanged.

## F01 (P1) — not actionable in this package: the four sections are planned, with these statements, by the designs of SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV, which are open board design submissions; accepting them and placing them in the merge order before this roadmap is the board's decision, and no edit here can make it

No change. The finding's own repair keeps the citations, their ownership and the filed, proved form of 5.21, and asks that the suppliers' designs be made available and ordered first. That is a decision about two other packages. Restating their sections here would plan again what they plan, and making 5.21 conditional would depart from the filed text. The finding rules out both.

**The cited sections exist at the suppliers' heads and state what 5.21 uses.** Read on 2026-12-27 at the heads of the open `[Design]` submissions on the board:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.21 (step 1) | SimultaneousArithmeticRealization §3.15 | yes: design submission #45010, head 82ffd1f; #45034 (d96a925) and #45053 (0a2018a) have the same §3.15(e) | yes | §3.15(e): under WAPI, *Audience* is the proposition that every script whose theater has a house has a booking. Its proof under WAPI and PrismAPI is credited to SimultaneousArithmeticRealizationPartV §5.24(c), which 5.21 also cites |
| 5.21 (step 2) | SimultaneousArithmeticRealization §4.16 | yes, same three heads | yes | §4.16(b), Theorem: if the star scene over ℕ (ArithmeticTensorProductFormulaPartX §3.3) has modular prices, Hospitality holds; ArithmeticTensorProductFormulaPartX §4.2(a) supplies the modular prices, as in step 2 |
| 5.21 (step 3) | SimultaneousArithmeticRealization §4.17 | yes, same three heads | yes | §4.17(c), Theorem: under PrismAPI and WAPI, Hospitality gives some K0 ≥ 10^12 with Uniform(K0), and P(1/2) (RankAndOrderOfVanishing §4.1). This is one theorem with both outputs, as step 3 and the Deep terms paragraph use it |
| 5.21 (step 5) | GlobalAndLocalRegistersPartV §6.16 | yes: design submission #45892, head c267291 | yes | §6.16(d), Headline: a delivery (GlobalAndLocalRegisters §5.15(d)) is constructed, with no hypothesis. This is the delivery that InterpolationAtRetainedPlacesPartV §5.27(c)(vi) takes |
| 5.21 (steps 1, 5) | SimultaneousArithmeticRealizationPartV §5.24; InterpolationAtRetainedPlacesPartV §5.27 | yes: open roadmap pull requests #9168 and #9376 | yes | §5.24(c): Audience (SimultaneousArithmeticRealization §3.15(e)) under WAPI and PrismAPI. §5.27(c): Delivered from the six hypotheses (i)–(vi), which cite SimultaneousArithmeticRealization §§3.15(e), 4.16(a), 4.17(a) and GlobalAndLocalRegisters §5.15(d) |

**Neither supplier is accepted or in the merge order. Every other supplier is.** On board main (ec43bb1), the folders `packages/SimultaneousArithmeticRealization/` and `packages/GlobalAndLocalRegistersPartV/` hold the filed text, target and design reviews, but no `design/README.md`. Neither name is in the board's merge order (663 lines). The other ten board-only suppliers that the section check cannot read all have accepted designs on board main and places in that order: HyperfiniteLengthCategories and its Parts II, III, V and VI (lines 528–534); VerticalFluxReduction and its Part III (628, 653); RestrictionToSynchronizedIntervalsPartII, PartIV and PartVII (655, 658, 661). The two submissions are under review: SimultaneousArithmeticRealization has three competing submissions, and GlobalAndLocalRegistersPartV's last review re-raised a finding about its own suppliers.

**The family already imports these sections from these owners.** Roadmaps that are in the merge order and are open roadmap pull requests cite the same sections of SimultaneousArithmeticRealization:
- InterpolationAtRetainedPlacesPartII (#9347), 2.13: Hospitality (§4.16(a)) and Uniform;
- InterpolationAtRetainedPlacesPartIII (#9349), 3.12(c): Audience (§3.15(e)) and Hospitality;
- InterpolationAtRetainedPlacesPartV (#9376), 5.27(c)(ii)–(iv): §§3.15(e), 4.16(a) and 4.17(a);
- SimultaneousArithmeticRealizationPartV (#9168), 5.24(c): §3.15(e).

GlobalAndLocalRegisters (#9167), in its Layer 5 (the delivery class) and in its Scope and ownership, assigns the construction of a delivery with no hypothesis to GlobalAndLocalRegistersPartV. So this roadmap does not choose these owners. It imports them, as every other consumer in the family does. Restating Audience, Hospitality, the uniform fees or the delivery here would make a second owner.

**Once the designs are available, the citations resolve with no edit.**
- *Section check on a scratch clone.* I made a shared clone of content HEAD ece30e3 and wrote into it the 22 open-roadmap heads the section check reads, the ten accepted board designs, and the submissions #45010 and #45892. On this README, unchanged, `gate --sections` gave "sections: 0 finding(s) against 858f3d4cfa26".
- *Negative control.* I changed `SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17` to `… 4.97` and `GlobalAndLocalRegistersPartV §6.16` to `§6.97` on the Needs line of 5.21. The check then gave exactly two lines, `GlobalAndLocalRegistersPartV §6.97: not in the README` and `SimultaneousArithmeticRealization §4.97: not in the README`. This shows the four citations are read against those texts.
- *Dependency check on a scratch merge order.* I appended SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV to the merge order. Against the same clone, the dependency check placed the candidate after them: "checked as if placed after GlobalAndLocalRegistersPartV", "depcheck: 174 roadmaps, 1048 edges, 0 problem(s)". That is 11 edges more than the brief's run, and no UPWARD or CYCLE line.

The clone was deleted afterwards.

This is the decision round 2 of this design reached for the same two suppliers (FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~2, F01: "not actionable in this package: sequencing"). The present F01 asks for the same thing, without the `Re-raised:` line.

## Checks

- *Dependency check* (the brief's command):

  ```text
  candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
  depcheck: 174 roadmaps, 1037 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV are not in the merge order, so the check does not place them (see F01 for the run with them placed).
- *Section check* (the brief's command): "sections: 82 finding(s) against ece30e3883f1". All 82 lines are UNRESOLVED with "no roadmap has that name". There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These are the review's 82 lines, with the same suppliers and counts: HyperfiniteLengthCategories 4, HyperfiniteLengthCategoriesPartII 16, HyperfiniteLengthCategoriesPartIII 21, HyperfiniteLengthCategoriesPartV 2, HyperfiniteLengthCategoriesPartVI 1, VerticalFluxReduction 4, VerticalFluxReductionPartIII 1, RestrictionToSynchronizedIntervalsPartII 9, RestrictionToSynchronizedIntervalsPartIV 16, RestrictionToSynchronizedIntervalsPartVII 4, SimultaneousArithmeticRealization 3, GlobalAndLocalRegistersPartV 1. Every line names a supplier whose text is a board design: 78 are accepted designs and 4 are the two submissions of F01. With those texts present, the check gives 0 findings (F01). The check read these open pull request heads: GlobalAndLocalRegisters #9167, RestrictionSpacesOfStations #9131, ExtractionOfGaussianFlags #9330, InterpolationAtRetainedPlacesPartIII #9349, InterpolationAtRetainedPlacesPartII #9347, RestrictionSpacesOfStationsPartII #9230, RestrictionToSynchronizedIntervals #9486, RestrictionToSynchronizedIntervalsPartIII #9483, RestrictionSpacesOfStationsPartIII #9112, VerticalFluxReductionPartII #9487, InterpolationAtRetainedPlaces #9373, ObstructionToMixingPartII #9331, ArithmeticTensorProductFormulaPartX #8408, ExtractionOfGaussianFlagsPartVI #9390, InterpolationAtRetainedPlacesPartV #9376, ObstructionToMixingPartIII #9311, PressureLawsAndTaggedPackets #7656, PressureLawsAndTaggedPacketsPartIII #8415, RankAndOrderOfVanishing #7620, SamplingFromExpandingNetsPartII #9109, SimultaneousArithmeticRealizationPartV #9168, SimultaneousNearMinimizers #9204. The full output is the table at the end of this report.
- *Elaboration.* This design has no `Suggested.lean` and plans a file that states no theorem (Conventions, Formal statements). Nothing was elaborated and no `#check` comparison applies.
- *Adversarial pass.* No statement, Check or citation was added or changed, so nothing new needed a pass. For the one statement the finding concerns, I recomputed the composition 5.21(b) against the supplier texts. Step 3 is one theorem of §4.17(c) with the two outputs Uniform(K0) for some K0 ≥ 10^12, and P(1/2). Step 5 needs (i) the goal, (ii) Audience, (iii) Hospitality, (iv) Uniform(K0), (v) readiness and (vi) a delivery, by InterpolationAtRetainedPlacesPartV §5.27(c). The six are supplied by steps 4, 1, 2 and 3, SimultaneousNearMinimizers §4.21, and GlobalAndLocalRegistersPartV §6.16(d). The K0 of step 3 satisfies 10^12 ≤ K0, which 5.20's Check at k = 10^12 uses. The 5.21 Check at y = 1 and y = 2 still holds: 1 ≤ C, and 2 − log 2 ≈ 1.3069 ≤ 4.0542·C, so C = 1 passes.

## For the maintainer

- This roadmap's acceptance waits on the same two designs as InterpolationAtRetainedPlacesPartII, III and V and SimultaneousArithmeticRealizationPartV. Those four already cite SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17. When SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV are accepted at the ids their submissions carry (#45010/#45034/#45053 agree there; #45892), this README needs no edit, and the intake places it after them.
- If SimultaneousArithmeticRealization is accepted from a submission whose ids differ at §§3.15(e), 4.16(b) or 4.17(c), or GlobalAndLocalRegistersPartV changes §6.16(d), the four citations on the Needs line of 5.21, in Layer 5's Dependencies and in the two supplier contracts must follow.
- The review's F01 is in substance the F01 of round 2, which was marked not actionable for these two suppliers. Under the brief, a person decides it.
- No name that other roadmaps cite changed. No source was fetched and `sources.toml` is unchanged.

## Filed text

none touched

## Section check output

| line |
| --- |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: RestrictionToSynchronizedIntervalsPartVII §4.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartVII §4.22: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:536: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartVI §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: HyperfiniteLengthCategoriesPartV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartVII §4.24: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:688: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:688: RestrictionToSynchronizedIntervalsPartVII §5.25: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: GlobalAndLocalRegistersPartV §6.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: VerticalFluxReduction §3.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: VerticalFluxReductionPartIII §4.18: no roadmap has that name |
| sections: 82 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |
