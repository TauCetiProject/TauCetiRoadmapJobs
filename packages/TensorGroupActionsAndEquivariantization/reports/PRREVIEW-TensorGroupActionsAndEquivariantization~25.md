# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 55d8f3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `6bc23bc`. The one small correction of the previous review is repaired: 0.4 now opens "With C and A as in §0.3 (so over ℂ)", so its field is that of the ℂ-linear semisimple category in which 0.3 constructs `C_A^loc`, and the exception clause of the Conventions covers it. No finding, no small correction and no format note: accepted. One licence question is left for a human, as before.

## Previous findings

- The previous report (of `6bc23bc`) had no finding; its one small correction is accounted for here.
- C01 (field of 0.4 open between two readings) — repaired: "With C and A as in §0.3 (so over ℂ), let the finite group G act on C by coherent braided strong monoidal functors" (0.4, line 155). The repair introduces no new problem.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.4 with the Conventions: which field | Conventions' exception "unless a section explicitly specifies a different field" against 0.4 and 0.3 | 0.3: "ℂ-linear semisimple"; 0.4: "as in §0.3 (so over ℂ)"; one reading left, the one in which `C_A^loc` is constructed | consistent | none |
| 0.4: `(C_A^loc)^G ≃ (C^G)_(A,a)^loc` over ℂ | C=Vec_ℂ, A=1, G=C₂ acting trivially, a=id | left: Vec^{C₂}=Rep(C₂), 2 simples of dimension 1; right: local modules over the unit of Rep(C₂), all of it, 2 simples | agree | none |
| 0.4, same equivalence | C=Vec_ℂ, A=1, G=S₃ | both sides Rep(S₃): dimensions 1,1,2, squares sum 6=\|G\| | agree | none |
| 0.4: "In the fusion specialization require \|G\| invertible" beside "so over ℂ" | characteristic 0 | \|G\| is always invertible in ℂ; the clause is automatically satisfied, not contradicted | true | none |
| 0.4: compatibility `u_g T_g(ρ_X) J_g(X,A)=ρ_X(u_g⊗a_g)` (cited by the changed sentence, unchanged) | X=A, ρ=multiplication, u=a | both sides are `a_g T_g(m) J_g`=`m(a_g⊗a_g)`: the statement that a_g is an algebra map | holds | none |

The rows for the untouched statements stand as in the previous review, of `6bc23bc`.

- Supplier citations of the changed section: 0.4's needs line cites only 0.1–0.3 and 1.1 of this roadmap; no citation of another roadmap is added or changed, so the citation table has no row.
- Source locators checked against the text: none new; the changed clause cites no source and refers only to 0.3. Of the seeded sample only 0.4 is touched, and its statement and locators are unchanged.
- Library declarations opened: none (the change names none). `Suggested.lean` is unchanged and declares nothing: no one-tactic probe, no signature comparison.
- Record: no layer or heading removed or retitled against the merge base; nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description read against the head; the second paragraph describes this change correctly (one field-setting clause in 0.4, the other conventions of Layers 0–1 kept), the folder's cumulative change is the README alone as it says, and the open revision of VertexOperatorAlgebrasAndTensorCategories is named as a dependency.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; the change touches no ownership). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 1 source ([KO], the local-module setting that 0.3 cites), none shared; largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements about a hosted build and an independent review: not checkable from the head (one sentence says the hosted run of the new head is awaited, a later one that it passed).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
