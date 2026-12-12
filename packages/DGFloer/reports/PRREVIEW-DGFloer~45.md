# Review of DGFloer (pull request #5291 at 2e24c0c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `1635c47`. The three changed passages (the Tau Ceti form of mod-2 vanishing in 1.4, the example `C^□_*(Ω(pt)) = C^□_*([0, ∞))` of Layer 0, the example `𝓛S¹` of Layer 2) were read against the pinned Tau Ceti, and each says what the declaration it names says; no layer, item or Lean declaration is removed. There is no finding; there are five small corrections (three of them on untouched text, for a separate pull request) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The mod-2 vanishing headline of `Suggested.lean` is proved at the pin, by a declaration the new sentence of 1.4 does not name

The new sentence of 1.4 (lines 563–565) gives Tau Ceti's form as `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology`, over a ring `k ≃+* ZMod 2`. The same file (`TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.lean`) also has `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_isZero_singularHomology_mod_two`, whose hypotheses are those of `bijective_sq_homotopyGroup_of_mod_two_acyclic`: any universe, the `ℤ`-module `ULift (ZMod 2)`. A scratch copy of the Lean statement closes from it in three lines (`ModuleCat.isZero_iff_subsingleton` for the hypothesis, `TauCeti.isUniquelyTwoDivisible_iff` for the conclusion), so the `sorry` asks an implementer for nothing.

Name that declaration in the sentence as well, and treat the Lean statement as the file already treats the source's Lemma 3.41: list it in the module docstring as pinned and not restated.

## C02 — The description's "Every Own item in Layers 0–2 is now on Tau Ceti main" is wider than what the head records

The head still words as owned, with no realising declaration named: the fundamental chains of manifolds with corners (0.1), the Hurewicz isomorphism in an arbitrary universe (1.1), the independence of the Pontryagin–Thom collapse from the tube (1.5), the local triviality of evaluation on `Diff(M)` (1.6). A reader of the description would expect those items to carry declarations. Text that matches the change: "Mod-2 vanishing (1.4) and two examples of Layers 0 and 2 are in Tau Ceti; this names the declarations." The rest of the description (the three bullets, "`Suggested.lean` is unchanged", the 1.1 correction having reached `main` separately) agrees with the head.

## C03 — Untouched text: the Checks of 0.1 give the identity cube the boundary `(1) − (0)`, the opposite of the convention 1.1 states

`README.md`, the first and third Checks of 0.1 (lines 262 and 266). The paragraph of 1.1 (line 300) says "the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`", which is the pinned formula: `TauCeti.rawCubicalChainComplex_d_rawCubicalChainOfCube` (`TauCeti/AlgebraicTopology/Singular/Cubical/ChainComplex.lean`) gives `d c = Σ_i (−1)^i (face i 0 c − face i 1 c)`, so the identity cube of `I` has boundary `(0) − (1)`. This was the finding of the previous review; the passage that raised it has since reached `main` by another pull request, and this change neither touches nor relies on the two Checks. For a separate pull request: write the boundary as `(0) − (1)`, or say that the fundamental chain of `I` with its standard orientation is minus the identity cube.

## C04 — Untouched text: seven supplier gaps inherited from `main`

`gap:genus-zero-stable-map-compactness` is cited in Layer 7 (`README.md` lines 2275 and 2320) and set out as a contract under "What AnalyticStableMaps must provide" (lines 4700–4729). For a separate pull request: state the compactness package as a new section at the end of AnalyticStableMaps' layer on compactness and cite it, or state it in this roadmap.

## C05 — Untouched text: the supplier contracts name a Tau Ceti declaration and a file that are not at the pin

`README.md` line 4581, in the supplier contracts from Tau Ceti: `TauCeti.singularChainFiltration` occurs at the pin only as the prefix of `singularChainFiltration_eq_bot`, and `TauCeti/AlgebraicTopology/Singular/FilteredSpace.lean` is a directory there (`TauCeti.filteredSpaceSpectralSequence` is in `FilteredSpace/Basic.lean`). For a separate pull request: name the declaration that carries the filtration and the file as it is.

## N01 — "over any ring `k ≃+* ZMod 2`" omits that `k` lies in the universe of `Y`

In the new sentence of 1.4 (line 564): the declaration has `{k : Type u} [CommRing k]` and `{Y : Type u}`. A clause "in the universe of `Y`" would say so.

## N02 — Untouched text: source locators that are line numbers of a private text extraction

About sixty places, for example "`barraud-cornea-serre` lines 541–557" in 0.1 (line 248). A reader holding the paper cannot resolve them; the lemma or proposition number beside each is enough. For a separate pull request.

## N03 — Untouched text: the heading of Layer 0 has no blank line before it

`## Layer 0` (line 235) follows the last bullet of the conventions directly. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4: Tau Ceti's form of mod-2 vanishing (changed) | elaborated type at the pin; the Lean headline proved in scratch from the `ℤ`-module sibling | `{k : Type u} [CommRing k] (e : k ≃+* ZMod 2)`, `[SimplyConnectedSpace Y]`, `H_{i+1}(Y; k)` subsingleton for all `i`; conclusion `IsUniquelyTwoDivisible (Additive (π_ (n+2) Y y))` | true | C01, N01 |
| 1.4, negative control (cited Checks) | `Y = ℝP^∞` excluded by simple connectivity; `Y = S²` | `H₂(S²; 𝔽₂) = 𝔽₂ ≠ 0`, and `π₂ = ℤ` not 2-divisible: hypothesis and conclusion fail together | consistent | none |
| Layer 0 example: `C^□_*(Ω(pt)) ≅ C^□_*([0, ∞))` (changed) | `bijective_cubicalChainDGAlgHom_lengthHom`, read in source | `[Subsingleton X]`; `cubicalChainDGAlgHom R (lengthHom x)` bijective, inverse induced by constant loops; target chains of `Multiplicative ℝ≥0` | true | none |
| Layer 2 example: `C(S¹, S¹) ≃ₕ ℤ × S¹` (changed) | `Circle.freeLoopHomotopyEquiv`; `f = id`, `f` constant `z` | `toFun f = (f.circleDegree, f 1)`: `id ↦ (1, 1)`, constant `↦ (0, z)`; inverse `(n, z) ↦ (w ↦ z·wⁿ)`, so degree `0` is the constants | true | none |
| 0.1 Checks 1 and 3 (untouched) | identity cube of `I` in the pinned chains | README: `(1) − (0)`; pin: `face 0 0 − face 0 1 = (0) − (1)` | false as written | C03 |
| The record: README at the merge base against the head | layer by layer | 12 layers on both sides; 0 headings, items or Lean declarations removed; three passages extended, none shortened | kept | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | AlgebraicTopology §4.10 | yes, on `main` | yes: CW approximation and weak equivalences | cited by the one-step lemma the changed paragraph needs; unchanged by the diff |
| 1.4 | AlgebraicTopology Stage 5.5 | yes, on `main` | yes: Serre applications, the fibration sequence and the mod-2 spectral sequence | as above |
| 1.4 | AlgebraicTopology Stage 8.3 | yes, on `main` | yes: absolute Hurewicz | as above |
| 1.4 | AlgebraicTopology Stage 8.8c | yes, on `main` | yes: functorial abelian Eilenberg–MacLane models | as above |

- Source locators checked: 0. Of the fifteen seeded targets only 1.4 meets the change, and the three added sentences carry no source locator; the README flags none as unverified.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 7: the two mod-2 theorems and `IsUniquelyTwoDivisible` (`Homotopy/ModTwoVanishing.lean`, `Algebra/Module/LocalizedModule/TwoDivisible.lean`), `bijective_cubicalChainDGAlgHom_lengthHom` (`DGLocalSystem/Point.lean`), `loopChainAlgebra` (`DGLocalSystem/LoopAlgebra.lean`), `Circle.freeLoopHomotopyEquiv` with `_apply` (`Topology/Circle/FreeLoop.lean`), `rawCubicalChainComplex_d_rawCubicalChainOfCube`. The three names the diff adds exist there.
- Cross-roadmap citations: the diff adds none; the four the changed paragraph of 1.4 rests on resolve on `main` (table above). No other roadmap, open or on `main`, names the three declarations.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. The file is unchanged; the one-tactic probe was run on the mod-2 headline only (C01). `#check` of the cited mod-2 declaration elaborated; the other two modules have no object file on this host and were read in source.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all pass; nothing changes outside the folder.
- Overlaps: the three other open pull requests that touch this roadmap merge cleanly with this head; no cited id is dropped and none is defined only by an open revision.
- Previous review's remarks: its finding (0.1 Checks) is not repaired and now lies in untouched text (C03); its C01 is not repaired (C01); its C02 is settled, the other pull request having merged; its C03 is not repaired (C02); its C04, N01, N02, N03 stand (C04, N01, N02, N03); its C05 no longer applies.
- Downstream use: not repeated (a review of a change); the changed sentences add names to statements whose consumers (Layer 10 item 5 for 1.4) are unchanged.

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The change adds no object; DGFloerPartII cites this roadmap's mod-2 vanishing and does not restate it.

Source independence: changed passages only: 3 passages compared with 0 sources (none carries a source locator) and with the docstrings of the three cited Tau Ceti declarations; none shared beyond the formula `f ↦ (deg f, f 1)`, which can be written one way; largest share `bdho-cotangent`, as on `main`; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023), Barraud–Cornea (2004) and Abouzaid's Viterbo theorem (2013); the changed 1.4 feeds their Theorem 5.15. Rests on the README's references.

## Not verifiable

- "Every Own item in Layers 0–2 is now on Tau Ceti main": Tau Ceti's main branch beyond the pin was not read; the remark C02 is about what the head records.

## Source issues

- none

## For the human reviewers

- none
