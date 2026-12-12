# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 55d8f3b)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `55d8f3b`: the folder is as the previous review accepted it, and this round reads the pull request's title and description against the head and against the change from main. No finding: accepted. Two small corrections, both about the description (it does not name the three suppliers the revision adds, and it leaves the rewritten field conventions and the new targets of 3.2 unstated); no format note. One licence question is left for a human, as before.

## C01 — The description does not say that the revision adds three suppliers

A reader of the description cannot tell that this roadmap now depends on three more roadmaps. Against main, the README gains the supplier section "From HopfologicalAlgebra, QuantumGroups and HopfBraidingAndDoubles" (line 699), a sentence in the Summary naming them (lines 18–20), and the needs line of 1.1a citing HopfologicalAlgebra §§2.1, 3.1, QuantumGroups §8.5 and HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 (lines 269–274). The description speaks of "Hopf actions" and says that the "source／ownership／license" boundaries are unchanged, and names no supplier other than the open revision of VertexOperatorAlgebrasAndTensorCategories.

A sentence such as this would be right: "New suppliers, all on main: HopfologicalAlgebra §§2.1, 3.1, QuantumGroups §8.5 and HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2, consumed by the new §1.1a; the citations of VertexOperatorAlgebrasAndTensorCategories now name §§1.1/1.6, 5.1–5.3, 10.0b and Layers 8–10."

## C02 — The description leaves two changes to existing sections unstated, and one of its sentences about the field conventions no longer matches the head

The description presents the revision as new material (Hopf actions, normal extensions, VOA interfaces) with "全部後續 hypotheses 保留", and says that the algebraically closed, arbitrary-characteristic conventions of the rest of Layers 0–1 are kept. Against main the head also changes two existing passages, which a reader comparing with the merged roadmap must know of:

- the Conventions (lines 37–47): on main every general action and abelian-category construction is over an algebraically closed field; at the head §0.1 and §1.1 are over an arbitrary field, full faithfulness of the `Rep_k(G)` embedding requires `End_C(1)=k`, and Layers 2–3 say "algebraically closed field of characteristic zero" where main said "characteristic zero". So the sentence that the other Layer 0–1 conventions are algebraically closed holds for §§0.2, 1.2 and 1.3 only;
- 3.2 (lines 431–470): new targets, namely the support subgroup H of the grading with `D′ ∩ Rep(G) = Rep(G/H)`, and nondegeneracy of `D_G` exactly when the image E of `Rep_k(G)` equals D′, with the new locators [DGNO] Corollary 4.31(i) and Proposition 4.56(iii)–(iv).

The smallest repair is two sentences: "The Conventions now put §0.1 and §1.1 over an arbitrary field (with `End_C(1)=k` required for full faithfulness of the Rep_k(G) embedding) and state algebraic closedness for Layers 2–3; §§0.2, 1.2 and 1.3 stay over an algebraically closed field of arbitrary characteristic. §3.2 gains the support-subgroup criterion and the equivalence of nondegeneracy of D_G with E = D′ ([DGNO] Cor. 4.31(i), Prop. 4.56)." The title reads as that of a new roadmap; "Revise TensorGroupActionsAndEquivariantization: Hopf actions, normal extensions and VOA interfaces" would say that it revises one on main, if the author wishes.

## Previous findings

- The previous report (of `55d8f3b`) had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1a antipode of the smash algebra (named by the description's "Hopf actions") | x=h#g, `S(h#g)=φ_(g⁻¹)(S_H h)#g⁻¹` | left product `h₁φ_gφ_(g⁻¹)(S h₂)#e = ε(h)1#e`; right `φ_(g⁻¹)(S(h₁)h₂)#e = ε(h)1#e`; both as README | holds | none |
| 1.1a Check: C₂ acting by inversion on k[C₃] | dimension and commutation | `dim = 2·3 = 6 = \|S₃\|`; `(1#g)(a#e)=a⁻¹#g ≠ a#g`: mixed factors do not commute | holds | none |
| 1.1b non-split control (description's "normal extensions") | N=C₂⊂E=C₄, s_q=a | φ trivial (abelian); `c_qq=s_q s_q s_e⁻¹=a²`; `u_q²=π(a²)=−1`, so `u_q=±i`; strict action would force `u_q²=1` | holds | none |
| 1.1b coherence composites | q,r,t general | `d_(qr,t)φ_t⁻¹(d_qr) = s_(qrt)⁻¹ s_qr s_t · s_t⁻¹ s_qr⁻¹ s_q s_r s_t = s_(qrt)⁻¹ s_q s_r s_t`; `d_(q,rt)d_rt` the same | agree | none |
| Layer 4 regular algebra (description's "VOA 接口") | A=k^G, `(R_h f)(x)=f(xh)`, `I*f=f∘inv` | `(Σ_h R_h f)(x)=Σ_y f(y)`, a constant; `(I*L_g f)(x)=f(g⁻¹x⁻¹)=(R_g I*f)(x)` | holds | none |
| 0.4 field (description, second paragraph) | Conventions' exception against 0.3 and 0.4 | 0.3 "ℂ-linear semisimple"; 0.4 line 155 "as in §0.3 (so over ℂ)"; description agrees | consistent | none |
| Conventions against main (C02) | merge-base README beside head lines 37–47 | main: "algebraically closed field k of arbitrary characteristic" for all general constructions; head: "arbitrary field k" for §0.1, §1.1 | description's sentence too broad | C02 |

The rows for the untouched statements stand as in the previous review, of `55d8f3b`.

- Folder change since the previous review: 0 lines; nothing changed outside the folder; the pull request changes one file, the README (362 insertions, 18 deletions against main), as the description says. `Suggested.lean` is unchanged and declares nothing: no one-tactic probe, no signature comparison.
- Cross-roadmap citations resolved for C01, on main: HopfologicalAlgebra §2.1 (line 218) and §3.1 (line 285); QuantumGroups §8.5 (line 1564); HopfBraidingAndDoubles §0.1 (53), §1.1 (77), §2.1 (127), §2.2 (142). No changed section cites another roadmap, so the citation table has no row.
- VertexOperatorAlgebrasAndTensorCategories §1.1 and §10.0b are defined only by the open revision of that roadmap; the description's dependency block names it, so no remark.
- Record: no layer or heading removed or retitled against the merge base (5 headings added); no Lean declaration removed.
- Source locators checked against the text: none new this round (no passage changed; the seeded sample falls in no changed passage).
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; nothing changed). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed; largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements that a hosted build of this head passed and that an independent re-review passed: not checkable from the head.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
