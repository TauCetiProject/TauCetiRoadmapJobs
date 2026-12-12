# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 6bc23bc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `d2ae376`. The one small correction of the previous review is repaired: the Conventions now put the remaining constructions of Layers 0–1, with 1.2 and 1.3 named, over an algebraically closed field of arbitrary characteristic, which agrees with the two finite-tensor suppliers and with [EGNO], and was recomputed on three instances. No finding: accepted, with one small correction, not blocking. One licence question is left for a human, as before.

## C01 — The new sentence lists 0.4 among the sections over any algebraically closed field, while 0.4 builds on the ℂ-linear category of 0.3 and names no field itself

A reader of 0.4 cannot tell which field it is over. The new sentence of the Conventions (lines 39–41) reads "Unless a section explicitly specifies a different field, the remaining constructions in Layers 0–1, including §§0.2–0.4, 1.2 and 1.3, are over an algebraically closed field of arbitrary characteristic." Section 0.3 specifies its field ("Take C to be a ℂ-linear semisimple abelian braided monoidal category", line 101), so the exception covers it. Section 0.4 (line 153) names no field: it takes "C" and "A" and the category `C_A^loc`, which 0.3 constructs only for ℂ-linear semisimple C (its relative tensor products rest on "additive and hence exact in this semisimple ambient category"). Read literally, the Conventions put 0.4 over any algebraically closed field, where no section constructs `C_A^loc`; the sentence of 0.4 "In the fusion specialization require |G| invertible" (line 175), which is automatic over ℂ, points the same way. The description of the pull request says the other reading is meant: "0.4 retains that local-module setting".

One clause settles it, in either place: open 0.4 with "With C and A as in 0.3 (so over ℂ), let the finite group G act…", or write "including §0.2, 1.2 and 1.3" in the Conventions and add "§0.4 is in the setting of §0.3".

## Previous findings

- The previous report (of `d2ae376`) had no finding; its one small correction is accounted for here.
- C01 (field of 1.2, 1.3 and 0.2–0.4 unstated) — repaired: "the remaining constructions in Layers 0–1, including §§0.2–0.4, 1.2 and 1.3, are over an algebraically closed field of arbitrary characteristic." The list leaves the field of 0.4 open between two readings (C01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions with 1.2: simples of C^G for fusion C, \|G\| invertible, algebraically closed k of any characteristic | C=Vec over an algebraic closure of 𝔽₃, G=C₂; G=S₃ over an algebraic closure of 𝔽₅ | C₂: stabilizer G, trivial cocycle, two characters, FPdim=1·1·1 twice, sum of squares 2=\|G\|. S₃: dimensions 1,1,2, squares sum 6 | true | none |
| Conventions with 1.2: why algebraically closed | k=ℝ, C=Vec_ℂ as ℝ-linear, C₂ by conjugation | End(X)=ℂ≠k, the extension by k× is not the one of pairs (g,v); excluded by the new sentence | hypothesis needed, now stated | none |
| Conventions with 1.3: FPdim(C ⋊ G)=\|G\| FPdim(C), Z(C^G)≃Z(C ⋊ G), any characteristic | C=Vec, G=C₂, characteristic 2 | Vec ⋊ C₂=Vec_{C₂}, FPdim 2=2·1; both centres are modules over the double of k[C₂], dimension 4, not semisimple on either side | true | none |
| Conventions with 0.4 | 0.4 read over ℂ and over any algebraically closed k | over ℂ: `C_A^loc` is that of 0.3; over other k: no section constructs it | two readings | C01 |
| Conventions: "retain the algebraically closed field hypotheses of the named finite-tensor suppliers" | suppliers' Conventions on main | FiniteTensorAndExactModuleCategories: "algebraically closed field k, with arbitrary characteristic"; TensorMoritaAndCentres: "algebraically closed field of arbitrary characteristic" | agrees | none |

The rows for the untouched statements stand as in the previous review, of `d2ae376`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (0.2, 1.3) | FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2, 3.1 | yes, on main | yes | its Conventions: algebraically closed, arbitrary characteristic, as the new sentence says |
| Conventions (1.3) | TensorMoritaAndCentres §§1.1–1.2, 2.1–2.2, 3.2 | yes, on main | yes | its Conventions: algebraically closed, arbitrary characteristic |
| Conventions (1.2) | CohomologyOfGroups Layer 6 | yes, on main | yes | "Layer 6: group extensions"; factor sets with coefficients in an abelian group, no field hypothesis to conflict |

- Source locators checked against the text: 5, all in [EGNO] (its standing convention that fields are algebraically closed, EGNO line 573; Definition 4.15.1, line 4601; Definition 4.15.5, line 4620; Remark 4.15.8 and Proposition 4.15.9, lines 4641–4657; Example 7.12.25, line 8013). Remark 4.15.8 and Proposition 4.15.9 are stated for a tensor category over an algebraically closed field with no characteristic hypothesis, as the new sentence has 1.2. Of the seeded sample, 0.2–0.4, 1.2 and 1.3 are touched by the change through the Conventions only; their text is unchanged.
- Cross-roadmap citations resolved: 3 rows above, each on main; the change adds no citation.
- Library declarations opened: none (the change names none). `Suggested.lean` is unchanged and declares nothing: no one-tactic probe, no signature comparison.
- Record: no layer or heading removed or retitled against the merge base; nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description read against the head; the first paragraph describes this change correctly, the rest holds as before, and the open revision of VertexOperatorAlgebrasAndTensorCategories is named as a dependency.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; the change touches no ownership). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 1 source ([EGNO], its standing convention on fields and §4.15), none shared; largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements about a hosted build and an independent review: not checkable from the head.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
