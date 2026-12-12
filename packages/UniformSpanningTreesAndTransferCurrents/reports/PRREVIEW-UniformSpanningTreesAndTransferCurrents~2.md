# Review of UniformSpanningTreesAndTransferCurrents (pull request #3276 at f0ebac6)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the transfer current `transferCurrent` is, by `rfl`, the unit current `TauCeti.ElectricalNetwork.current` that the pinned Tau Ceti already defines for ElectricalNetworksAndRandomWalks 2.3, and the roadmap neither cites it nor builds on it. The mathematics is sound: every stated result, Check and printed value was recomputed in exact rational arithmetic on 24 networks (empty, one-vertex, looped, disconnected included) and 14 880 instances of the determinantal identity, with no failure, and every source locator was read at its place. There are three small corrections and three format notes, none blocking; one question of ownership is left to the human reviewers.

## R01 (P2) — The transfer current is Tau Ceti's unit current under a second name, defined again and not cited

An implementer following the README would add to the library a second definition of an object it already has, and re-prove its first lemmas. In `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean`, `transferCurrent N e f` is `N.cond f.1 f.2 * (N.voltage e.1 e.2 f.1 - N.voltage e.1 e.2 f.2)`. The pinned Tau Ceti has, in `TauCeti/Combinatorics/ElectricalNetwork/Flow.lean`, `TauCeti.ElectricalNetwork.current a z x y := N.cond x y * (N.voltage a z x - N.voltage a z y)`, the unit current of ElectricalNetworksAndRandomWalks 2.3 (which owns "unit current flows"). On a copy of the file with that module imported, `example : transferCurrent N e f = N.current e.1 e.2 f.1 f.2 := rfl` elaborates. The same file has `current_self` (coincident terminals), `current_eq_zero_of_not_connected` and `isUnitFlow_current` (antisymmetry and vanishing where the conductance vanishes, on a preconnected network), which are the "basic API, proved with the definitions" of 1.1 and step 1 of the route of 1.2. The README names none of these: its list "Already in the libraries" and its contract "From Tau Ceti" stop at voltages and effective resistance, and the Scope section claims the transfer-current matrix as owned here.

The smallest change: keep the name and the ordered-pair form, but define `transferCurrent N e f := N.current e.1 e.2 f.1 f.2` (importing `TauCeti.Combinatorics.ElectricalNetwork.Flow`), say in 1.1 and in the Conventions that `Y(e, f)` is the unit current of ElectricalNetworksAndRandomWalks 2.3 read as a matrix on ordered pairs, and list `TauCeti.ElectricalNetwork.current`, `current_self`, `current_eq_zero_of_not_connected` and `isUnitFlow_current` under "From Tau Ceti" with where they are used. What this roadmap owns is then the algebra of the matrix (reciprocity, the projection identity), not the object.

## C01 — Step 3 of the route of 1.2 derives Green's identity "by expanding", and Tau Ceti has it

In 1.2, step 3 (line 152–154), the identity `Σ_{x, y} c(x, y)(g x − g y)(h x − h y) = 2 Σ_x g x (L h) x` is `TauCeti.ElectricalNetwork.dotProduct_laplacian_mulVec` in `TauCeti/Combinatorics/ElectricalNetwork/Energy.lean` (`f ⬝ᵥ (L *ᵥ g)` equals half the double sum, no hypotheses). Cite it in the step and in the `*Needs:*` line of 1.2 instead of proving it again.

## C02 — "By step 5 the chain stays in that set" points to a step that does not show it

In 4.2, step 7 (line 542–543), the chain `Q` must map a rooted spanning tree `(r, T)` to a rooted spanning tree whenever `c(r, y) > 0`. Step 5 shows that first-entrance trees of covering paths are spanning trees, which is a different fact. What is needed is the remark of 4.1 that `treeStep` deletes exactly one edge of a spanning tree and adds `s(r, r')` (checked here: `treeStep T r r'` is a spanning tree for every spanning tree `T` and every `r ≠ r'` with `c(r, r') > 0`, on all 24 networks). Point to 4.1.

## C03 — The description calls DeterminantalPointProcesses an open roadmap; it is on main

The description says "Bastiaan Braams's open DeterminantalPointProcesses lists determinantal processes on discrete spaces and uniform spanning trees through the transfer-current theorem among the subjects beyond its scope". The roadmap is on main (`TauCetiRoadmap/DeterminantalPointProcesses/README.md`, its section "Beyond this roadmap"). The sentence is right with "open" removed.

## N01 — "Dividing by `c(r)` on the left" in 4.1 still does not describe the step

Line 456: nothing is divided; the passage to stationarity is the substitution `c(r, r') = c(r) p(r, r')`, as step 8 of 4.2 writes it.

## N02 — 4.1 does not say that it has no instance on a disconnected network

1.2, 2.1, 2.2 and 3.3 each say what "on every network" means on a disconnected one; in 4.1 the statement quantifies over spanning trees `T'`, so it is empty there. One clause would say so.

## N03 — Two contract lines describe the library more narrowly than the pin

Under "From Tau Ceti", `markovChainLaw_map_prefix_apply_singleton` is listed "for `[SFinite ν]`"; at the pin the public theorem holds for every initial measure (only the private auxiliary assumes `SFinite`). Under "From TauCetiRoadmap.MarkovChainsAndRenewal", the uniqueness theorem of 3.2 is in the pinned Tau Ceti as `ProbabilityTheory.Kernel.existsUnique_invariant_probability` (`TauCeti/Probability/MarkovChain/Invariant.lean`); naming it would help.

## Verified sound

Previous review (at f0492fc, accepted, no finding). C01 there (the Foster Check of 1.1 pointing to 1.2 for a rank): repaired; the Check now stands in 3.2 and reads "summing over the edges `e` gives `Σ_e c(e) R(e) = Σ_e P(e ∈ T) = E|T| = n − 1`". N02 there (the loop Check of 4.1 printed no value): repaired, "the total is `27 = 9 · 3 = c(0) w(T')`" (recomputed: 15 + 3 + 9). N01 and N03 there: not repaired, repeated above as N01 and N02.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `ust`, `transferCurrent`, `Y(e,e) = c(e)R(e)`, reciprocity, sign changes | 24 networks, all ordered pairs; unit and weighted triangle, doubled edge | Unit: `2/3, −1/3, −2/3`. Weighted: `−6/11`, `−3/11`; masses `3/11, 2/11, 6/11`; doubled `2/5, 2/5, 1/5`. `Z > 0` iff connected. | holds | none |
| 1.1 `transferCurrent` against the library | `rfl` against `N.current e.1 e.2 f.1 f.2` on a scratch copy | elaborates; also zero on disconnected networks from `current_eq_zero_of_not_connected` | same object | R01 |
| 1.2 projection identity | 24 networks, all `e`, `f` incl. loops, non-edges, disconnected | Triangle `e = 01`, `f = 12`: `−2/9 − 2/9 + 1/9 = −1/3` both. `K₄`: `1/4 + 1/4 = 1/2`. Disconnected `0 = 0`. | holds | C01 |
| 2.1 voltage through forests | all `a ≠ z`, `x` on 24 networks | Path: `(2, 1, 0)`. Weighted triangle `a = 0, z = 2`: `3/11, 1/11` both. Disconnected: `0 = (·)/0`. `a = z` control: `0` vs `1`. | holds; `a ≠ z` needed | none |
| 2.2 Kirchhoff's current theorem (`pathCrossing` as in Lean) | all quadruples on 24 networks | 4-cycle `(0,2;0,1)`: `1/2 = 2/4`; reversed `−1/2`. Triangle `(0,1;0,2)`: `1/3`. Bridge: `1`. `a = z`, loops, non-edges `0 = 0`. | holds | none |
| 3.1 determinantal identity | 14 880 instances: `p ≤ 3`, `|E| ≤ 4`, all `S`, three `x`, rank-deficient rows, `p = 0`, `p > |E|`, `E = ∅` | `3 × 4` Check: `2 = 4·(9/16 − 1/16)`. `A = (1 1)`: `0 = 2·0`. Singular: `0 = 0`. `p = 0`, `x = (2, 5)`: `10 = 10`. | holds | none |
| 3.2 transfer-current theorem (a), (b) | connected networks, `k ≤ 3` (`≤ 2` on five vertices), all orientations, loops, non-edges, four `t` | `K₄`: `1/2`, adjacent `3/16`, disjoint `1/4`, triangle `0`, path and star `1/16`. Weighted triangle `det Y_e = 0`. Repeated pair `2/3` vs `0`. | holds; injectivity, connectivity needed | none |
| 3.2 Foster Check | weighted triangle | `5/11 + 8/11 + 9/11 = 2 = n − 1` | true | none |
| 3.3 negative correlation | all disjoint `S₁, S₂` of size ≤ 2 (loops, non-edges incl.) on 24 networks | `K₄`: `3/16 ≤ 1/4`, `1/4 = 1/4`, `0 ≤ 3/32`. Bridge `2/3 = 2/3·1`. Empty `V`: `0 ≤ 0`. `S₁ = S₂`: `2/3 > 4/9`. | holds; disjointness needed | none |
| 4.1 rooted-tree chain (`treeStep` as in Lean) | every `(r', T')` on 24 networks | Unit triangle `2 = 2·1`. Looped weighted triangle `15 + 3 + 9 = 27 = 9·3`. Control without `c(r)`: `14/5 ≠ 3`. | holds | N01, N02 |
| 4.2 Aldous–Broder (`firstEntranceTree` as in Lean) | exact law from every start on 18 connected networks | Weighted triangle from `0, 1, 2`: `3/11, 2/11, 6/11`. One vertex: point mass at `∅` both sides. Support inside spanning trees. | holds | C02 |
| 4.2 route, steps 5–6 and 9 | by hand: `FET(rev w) = LET(w)`, `LET(w y) = treeStep (LET w) r y`, reversed tour | last-exit edges point to the end vertex, so the edge deleted is the first on the path; coinciding edge gives `T` on both sides | holds | none |
| Supplier `voltage_eq_effResistance`, `effResistance_comm` as used in 1.1, 2.1, 3.2 | all `a, z, x` on 24 networks | both sides equal everywhere; disconnected `0 = 0` | consistent with its use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ElectricalNetworksAndRandomWalks §1.1 | on main | yes | networks, walk |
| 1.1 | ElectricalNetworksAndRandomWalks §2.1 | on main | yes | Laplacian, voltage, effective resistance |
| 1.1 | ElectricalNetworksAndRandomWalks §2.5 | on main | yes | `effResistance_comm`, no connectivity |
| 1.1 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | `spanningTrees`, `rootedForests`, `forestWeight` |
| 1.1 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | `voltage_eq_effResistance`, every network, all `a, z, x` |
| 2.1 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | |
| 2.1 | LaplacianSpectraAndSpanningTrees §3.1 | on main | yes | `effResistance_eq_sum_rootedForests_div`, `a ≠ z`, no connectivity |
| 2.1 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | |
| 2.2 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | |
| 3.2 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | minor lemma of its 2.2 is a prose route step there, written out here |
| 3.2 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | |
| 3.2 | ElectricalNetworksAndRandomWalks §2.5 | on main | yes | |
| 4.2 | ElectricalNetworksAndRandomWalks §1.1 | on main | yes | walk, stationary law |
| 4.2 | ElectricalNetworksAndRandomWalks §3.2 | on main | yes | commute time identity in `ℝ≥0∞`, connected |
| 4.2 | MarkovChainsAndRenewal §3.2 | on main | yes | `existsUnique_invariant_probability`, finite, irreducible |

- Source locators checked against the text: 13 in LP (LP lines 2345–2386, 6035–6040, 6436–6456, 6469–6474, 6511–6515, 6824–6832, 6879–6881, 7027–7032, 31162–31166, 31185; printed pages read from the running heads), 4 in Ly (Ly lines 491, 518–522, 842–843, 877–882), 1 in BP (BP lines 84–89, printed page 3). All agree with the README.
- Library declarations opened at the pins: Mathlib `Matrix.det_one_add_mul_comm`, `det_succ_column`, `det_reindex_self`, `PosSemidef.submatrix`, `SimpleGraph.IsTree.existsUnique_path`, `IsTree.card_edgeFinset`, `isTree_iff_connected_and_card`, `Measure.ext_of_singleton`, `Finset.instMeasurableSpace`, `Finset.instMeasurableSingletonClass`; Tau Ceti `ElectricalNetwork` (`cond`, `graph`, `edgeCond`, `weight`), `voltage`, `voltage_self`, `voltage_apply_right`, `voltage_eq_zero_of_not_connected`, `laplacian_mulVec_voltage`, `effResistance_comm`, `voltage_add_voltage`, `current` and its lemmas, `dotProduct_laplacian_mulVec`, `spanningTrees`, `rootedForests`, `numSpanningTrees_pos_iff`, `plucker`, both Cauchy–Binet forms, `PosSemidef.det_fromBlocks_le`, `markovChainLaw`, `markovChainLaw_eq_comp`, `markovChainLaw_dirac_ae_apply_zero`, `markovChainLaw_map_prefix_apply_singleton`, `Kernel.existsUnique_invariant_probability`.
- Cross-roadmap citations resolved: the 15 of the table, and ElectricalNetworksAndRandomWalks 3.3, LaplacianSpectraAndSpanningTrees 2.2 and 3.2, SpanningTreesAndShortestPaths 5.2, GeometricTopology 4.4.5 and DirectedMatrixTreeAndBEST in Checks, Examples and the scope section.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; no supplier addition.
- Elaboration of `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean`: 8 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on a scratch copy: none of the 8 theorems closes. The 14 elaborated signatures were compared with the README: the two reported dropped binders are instances that `forestWeight` and `ust` do not use; no hypothesis of a theorem is lost.
- Headline theorems (projection identity, forest formula for voltages, Kirchhoff's current theorem, determinantal identity, transfer-current theorem, negative correlation, stationarity of the rooted weight, Aldous–Broder): all eight are stated in `Suggested.lean` at the README's generality; none is padding.
- Downstream use: transfer-current theorem (3.2), 5 clauses: network → Tau Ceti `ElectricalNetwork`; connectivity → `N.graph.Connected`; measure → 1.1 `ust`; matrix → 1.1 `transferCurrent` (R01: Tau Ceti `current`); distinct unordered pairs → hypothesis of 3.2.
- Downstream use: Aldous–Broder (4.2), 4 clauses: walk → Tau Ceti `ElectricalNetwork.walk`; path law → Tau Ceti `markovChainLaw`; first-entrance tree → 4.2 `firstEntranceTree`; target law → 1.1 `ust`. Kirchhoff's current theorem (2.2), consumed by the open SquaredRectanglesAndElectricalNetworks, 3 clauses: current → 1.1; signed crossing → 2.2 `pathCrossing`; expectation → 1.1 `ust`.

Overlap check: read CoverTimeBoundsByEffectiveResistance, SquaredRectanglesAndElectricalNetworks, ElectricalNetworksAndRandomWalks, HittingAndCoverTimes, LaplacianSpectraAndSpanningTrees; the unit current is owned by ElectricalNetworksAndRandomWalks 2.3 and restated here as `transferCurrent` (R01); Kirchhoff's resistance formula and the one-edge probability are owned by LaplacianSpectraAndSpanningTrees 3.1 and 3.2 and cited; the three-point voltage identity by CoverTimeBoundsByEffectiveResistance 1.1 and cited; SquaredRectanglesAndElectricalNetworks consumes 1.1, 2.1 and 2.2 of this roadmap and owns none of it.

Source independence: 12 passages compared with 3 sources, none shared; largest share LP, 13 of 18 locators; contents compared with LP (Chapter 2 §4, Chapter 4 §§1–6): independent, the layers take LP §2.4, exercises of Chapter 4, §4.2 and the notes §4.4 in an order LP does not have, and Layer 3 rests on Ly.

Research link: The transfer-current theorem is Burton–Pemantle 1993 (BP Theorem 1.1), extended to determinantal measures on bases by Lyons 2003 (Ly Theorem 5.1); Lyons–Peres 2016 (Chapters 4 and 10, Theorem 10.15) build uniform spanning forests of infinite networks on it. Rests on the README's sources and on LP lines 6033–6040 and 17915.

## Not verifiable

- Aldous 1990 and Broder 1989: not opened; the README attributes them through LP, whose Corollary 4.9 was read.
- Kirchhoff 1847: not opened; the attribution of 2.2 was read in LP's comment on Exercise 4.23.
- The page numbers of the 2016 printing of LP: the README cites the authors' corrected version of 19 August 2026, which is the text read.
- The description's count of "about 208 000 checks" of the author's own enumeration: not reproducible from the pull request; the statements were recomputed independently here.

## Source issues

- none

## For the human reviewers

- **Scope.** LaplacianSpectraAndSpanningTrees (on main, scope section, the sentence "Boundary in one sentence") places with itself statements proved through spanning trees or forests of a simple graph; Layers 2–3 here are such statements, and the README says so. Separate roadmap or that roadmap's Part II is yours to decide.
- **Scope.** CoverTimeBoundsByEffectiveResistance, cited in 1.1, 2.1 and 3.2, is still an open pull request by the same author; this roadmap cannot merge before it.
