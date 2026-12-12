# Review of QuantumGroupModularData (pull request #5349 at 7ee42ed)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 12 lines changed since bdc93db; the previous review had no finding, and its one small correction and its format note are both repaired: §4.1 now reuses Mathlib's `CategoryTheory.reverseBraiding` (the `revBraided` of BraidedFusionAndModularData §0.2) and asks only for the inverse-twist ribbon structure and the three normalization identities, and the capitals are gone. There is no new small correction and no format note. Two points remain for the human reviewers; the printed journal pages could not be read.

## Previous findings

The previous review, of bdc93db, had no finding (no R item). Its small correction and format note at this head:

- C01 — repaired: "equip it with Mathlib’s `CategoryTheory.reverseBraiding` (the `revBraided` of BraidedFusionAndModularData §0.2). Prove that the inverse twist is a ribbon structure for it with the same pivotal structure, spherical trace and dimensions"; §0.2 is in the `*Needs:*` line.
- N01 — repaired: "of that reversed category" and "the same (sMat,κT) lift".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 the cited reversed braiding is the intended one | Mathlib definition; supplier §0.2; pointed `ℤ/3`, `β_(a,b) = ω^(ab)` | Mathlib: `braiding X Y := (β_ Y X).symm`; §0.2: `β^rev_(X,Y) = (β_(Y,X))⁻¹`, same tensor category; `ℤ/3`: reversed braiding `ω^(−ab)`, double braiding `ω^(−2ab)` | the two agree | none |
| 4.1 the inverse twist is a ribbon structure for the reversed braiding | general; pointed `ℤ/3`, `θ_a = ω^(a²)` | inverse of `θ_(X⊗Y) = c_(Y,X)c_(X,Y)(θ_X⊗θ_Y)` is `(θ_X⁻¹⊗θ_Y⁻¹)c_(X,Y)⁻¹c_(Y,X)⁻¹ = c'_(Y,X)c'_(X,Y)(θ_X⁻¹⊗θ_Y⁻¹)`; `ℤ/3`: `ω^(−(a+b)²) = ω^(−2ab)·ω^(−a²−b²)` | true | none |
| 4.1 "with the same pivotal structure, spherical trace and dimensions" | ribbon Hopf algebra `(R, v)` against `(R₂₁⁻¹, v⁻¹)` | `u' = S(u)⁻¹`, `v² = uS(u)`, so the pivot is `u'v = S(u)⁻¹v = uv⁻²·v = uv⁻¹`, the original pivot; traces and dimensions are therefore equal | true | none |
| 4.1 `s̃ = S`, `t̃ = T`, `p⁺ = τ−` for the reversed category (cited by the changed text) | pointed `ℤ/3` | with the dual on `i`: `ω^(−2(−i)j) = ω^(2ij) = S_ij`; `t̃ = diag(θ⁻¹) = T`; `p⁺ = Σ d²θ⁻¹ = 1 + 2ω² = τ−` | true | none |

The rows for the statements this change does not touch stand as in the previous review, of bdc93db. The diff changes no Lean statement and no line of `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | BraidedFusionAndModularData §0.2 | yes, on main | yes | defines `revBraided` as `(β_(Y,X))⁻¹` on the same tensor category; only that convention is used |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes | unchanged since the previous review |
| 4.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3, 9.1–9.5 | yes | yes | unchanged since the previous review |
| 4.1 | ModularRepresentationCertificates §§1.3, 4.2 | yes | yes | unchanged since the previous review |
| 4.1 | ModularDataClassificationCertificates §2.1 | yes | yes | unchanged since the previous review |

- Source locators checked against the text: none new; the diff changes no locator (Dong–Lin–Ng Theorem II and §1.3 were verified in the previous review).
- Library declarations opened: 1, `CategoryTheory.reverseBraiding` in `Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean` at the pin.
- Cross-roadmap citations resolved: 1 new (BraidedFusionAndModularData §0.2, on main); no open pull request drops an id this README cites.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the file is unchanged since bdc93db.
- Automatic checks: all passed; the bare Mathlib import is noted and not raised.
- Pull request text: title and description read against this head; the description states the reuse of the reversed braiding, the added supplier section and the wording change; nothing contradicted, nothing left unstated.

Overlap check: read BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, GenericQuantumGroupTensorCategories; one shared object, the full-centre de-equivariantization statement: owner TensorGroupActionsAndEquivariantization, this roadmap states only the quantum specialization. The reversed braiding of §4.1 is Mathlib's and is now cited, not rebuilt.

Source independence: changed passages only; 2 passages compared with 1 source (DLN §1.3), none shared; largest share Sawin06, 13 of 19 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier review).

Research link: Layers 1–2 are the modularity theorems of Sawin (2006) for quantum groups at all roots of unity; Layer 3 is Bruguières' modularization (2000) through Drinfeld–Gelaki–Nikshych–Ostrik, Proposition 4.56; §4.1 applies the congruence property and Galois symmetry of Dong–Lin–Ng (2015). Rests on the README and the three texts read.

## Not verifiable

- The published version of Dong–Lin–Ng (Algebra & Number Theory 9): the printed pages 2124 and 2128 are unchecked; the theorem and section numbers were verified in arXiv v7.
- The published version of Sawin (J. Knot Theory Ramifications 15): paywalled; only arXiv v2 was read.
- Bruguières, Math. Ann. 316: paywalled; used only as the original reference.
- Etingof–Gelaki–Nikshych–Ostrik and Chari–Pressley: not opened; cited only through the suppliers.

## Source issues

- none

## For the human reviewers

- The type-B rows and signs of §2.2 differ from the one primary source (Sawin06, Table 1 and Theorem 6) and rest on computations by the author and by two reviews; no refereed source read here states them.
- The README opens with a paragraph naming the person who chose the scope, a GitHub handle and an AI drafting tool (lines 18–21).
