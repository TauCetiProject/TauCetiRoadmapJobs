# Review of UniformSpanningTreesAndTransferCurrents (pull request #3276 at a56fd30)

**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review is repaired (`transferCurrent` is now defined as Tau Ceti's unit current and the roadmap claims only its matrix reading and algebra), and so are its three small corrections and three format notes. Every statement, Check and printed value was recomputed in exact rational arithmetic on 21 networks (empty, one-vertex, looped and disconnected included) and 160 014 instances of the determinantal identity, with no failure, and every source locator was read at its place. There are no small corrections and no format notes; two questions of scope are left to the human reviewers.

## Verified sound

Previous review (at f0ebac6, one finding).

- R01 there (the transfer current restated Tau Ceti's unit current without citing it): repaired. `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean` now has `transferCurrent N e f := N.current e.1 e.2 f.1 f.2` with `TauCeti.Combinatorics.ElectricalNetwork.Flow` imported; 1.1 reads "The object is that of ElectricalNetworksAndRandomWalks 2.3; what is owned here is its reading as a matrix and the algebra of that matrix"; `current`, `current_self`, `current_eq_zero_of_not_connected` and `isUnitFlow_current` are listed under "From Tau Ceti" and in the `*Needs:*` of 1.1. On a scratch copy, `transferCurrent N e f = N.cond f.1 f.2 * (N.voltage e.1 e.2 f.1 - N.voltage e.1 e.2 f.2)` holds by `rfl`.
- C01 there (Green's identity derived by hand): repaired; step 3 of 1.2 cites "Green's identity, Tau Ceti `TauCeti.ElectricalNetwork.dotProduct_laplacian_mulVec`, no hypotheses", and the `*Needs:*` line lists it.
- C02 there (step 7 of 4.2 pointed to step 5): repaired; "the chain stays in that set, since `treeStep T r y` is a spanning tree whenever `T` is one and `c(r, y) > 0` (4.1)", and 4.1 now proves that remark.
- C03 there (the description called DeterminantalPointProcesses open): repaired; the description reads "Bastiaan Braams's DeterminantalPointProcesses lists …".
- N01 there: repaired ("Substituting `c(r, r') = c(r) p(r, r')`"). N02 there: repaired ("On a disconnected network there is no spanning tree `T'`, and the statement has no instance"). N03 there: repaired (the path-mass lemma "for every initial measure `ν`"; `ProbabilityTheory.Kernel.existsUnique_invariant_probability` named in both contracts).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `ust`, `transferCurrent`, `Y(e,e) = c(e)R(e)`, reciprocity of voltages, reciprocity law, sign changes | 21 networks, all ordered pairs `e`, `f` | Unit triangle `2/3, −1/3, −2/3`. Weighted: `−6/11`, `−3/11`; masses `3/11, 2/11, 6/11`; doubled edge `2/5, 2/5, 1/5`. `Z > 0` iff connected. | holds | none |
| 1.1 `transferCurrent` against the library | `rfl` against `c(f)(v_e(f.1) − v_e(f.2))` on a scratch copy | elaborates; `current` at the pin is `N.cond x y * (N.voltage a z x - N.voltage a z y)` | same object, cited | none |
| 1.2 projection identity | 21 networks, all `e`, `f` incl. loops, non-edges, disconnected | Triangle `e = 01`, `f = 12`: `−2/9 − 2/9 + 1/9 = −1/3` both. `K₄`: `1/4 + 1/4 = 1/2`. Disconnected `0 = 0`. | holds | none |
| 2.1 voltage through forests (filter as in Lean) | all `a ≠ z`, `x` on 21 networks | Path: `(2, 1, 0)`. Weighted triangle `a = 0, z = 2`: `3/11, 1/11` both. Disconnected `0 = (·)/0`. `a = z` control: `0` vs `1`. | holds; `a ≠ z` needed | none |
| 2.2 Kirchhoff's current theorem (`pathCrossing` as in Lean) | all quadruples on 21 networks | 4-cycle `(0,2;0,1)`: `1/2 = 2/4`; reversed `−1/2`. Triangle `(0,1;0,2)`: `1/3`. Bridge `1`. `a = z`, loops, non-edges `0 = 0`. | holds | none |
| 3.1 determinantal identity | 160 014 instances: entries in `{−1,0,1,2}`, `p, |E| ≤ 3` (300 random `3 × 3`, the rest exhaustive), all `S`, three `x`; `p = 0`, `p > |E|`, `E = ∅` | `3 × 4`: `2 = 4·(9/16 − 1/16)`. `A = (1 1)`: `0 = 2·0`. Singular `0 = 0`. `p = 0`: `Π x_e` both. | holds | none |
| 3.2 transfer-current theorem (a), (b) | connected networks on ≤ 4 vertices, `k ≤ 3` (`≤ 2` on four), all orientations, loops, non-edges, three `t` | `K₄`: `1/2`, adjacent `3/16`, disjoint `1/4`, triangle `0`, path and star `1/16`. Weighted triangle `det Y_e = 0`. Repeated pair `2/3` vs `0`. | holds; injectivity, connectivity needed | none |
| 3.2 in Lean, `k = 0` and `k = 1` | scratch statements derived from the theorem | total mass `1`; `P(s(a,z) ∈ T) = N.cond a z * N.effResistance a z` by `simpa` | consistent with LaplacianSpectraAndSpanningTrees 3.2 | none |
| 3.2 Foster Check and Layer 3 example | weighted triangle | rows `(5,−6,6)/11`, `(−3,8,3)/11`, `(2,2,9)/11`; trace `2 = n − 1`; `det = 0` | true | none |
| 3.3 negative correlation | all disjoint `S₁, S₂` of size ≤ 2 (loops, non-edges incl.) on networks with ≤ 4 vertices | `K₄`: `3/16 ≤ 1/4`, `1/4 = 1/4`, `0 ≤ 3/32`. Bridge `2/3 = 2/3·1`. Disconnected `0 ≤ 0`. `S₁ = S₂`: `2/3 > 4/9`. | holds; disjointness needed | none |
| 3.3 route, step 2 | by hand | `K(d′,d) = √(c(d′)/c(d))·c(d)Y(d,d′)/c(d′) = K(d,d′)`; `K² = K` from 1.2 | symmetric idempotent | none |
| 4.1 rooted-tree chain (`treeStep` as in Lean) | every `(r′, T′)` on 21 networks; `treeStep` of a tree along an edge is a tree | Unit triangle `2 = 2·1`. Looped weighted triangle `15 + 3 + 9 = 27 = 9·3`. Control without `c(r)`: `14/5 ≠ 3`. | holds | none |
| 4.2 Aldous–Broder (`firstEntranceTree` as in Lean) | exact law from all 56 starts on the 15 connected networks | Weighted triangle from `0, 1, 2`: `3/11, 2/11, 6/11`. One vertex (with or without loop): point mass at `∅` both sides. | holds | none |
| 4.2 route, steps 5, 6 and 9 | 2 800 random covering paths on 7 networks, 6 651 extensions | `FET(rev w) = LET(w)`; `LET(w y) = treeStep (LET w) r y`; the chain run along `w` from a random tree ends at `LET(w)` | holds | none |
| 4.2 route, step 4 | by hand | mass `c_G⁻¹ Π c(w_i, w_{i+1}) / Π_{0<i<m} c(w_i)`, symmetric under reversal | holds | none |
| 3.2 route, step 5 | by hand from the three-resistance formula | `Δ_d(v_{az} − v_{bz}) = (R(b,d⁻) − R(a,d⁻) − R(b,d⁺) + R(a,d⁺))/2 = Δ_d v_{ab}`; `Q = D⁻¹ Y_Sᵀ D` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ElectricalNetworksAndRandomWalks §1.1 | on main | yes | networks, walk |
| 1.1 | ElectricalNetworksAndRandomWalks §2.1 | on main | yes | Laplacian, voltage, effective resistance |
| 1.1 | ElectricalNetworksAndRandomWalks §2.3 | on main | yes | the unit current `(x, y) ↦ c(x, y)(v x − v y)`, unit flows |
| 1.1 | ElectricalNetworksAndRandomWalks §2.5 | on main | yes | `effResistance_comm` |
| 1.1 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | `spanningTrees`, `rootedForests`, `forestWeight` (same body) |
| 1.1 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | `voltage_eq_effResistance`, every network, all `a, z, x` |
| 2.1 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | |
| 2.1 | LaplacianSpectraAndSpanningTrees §3.1 | on main | yes | `effResistance_eq_sum_rootedForests_div`, `a ≠ z`, no connectivity |
| 2.1 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | |
| 2.2 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | |
| 3.2 | LaplacianSpectraAndSpanningTrees §2.1 | on main | yes | |
| 3.2 | CoverTimeBoundsByEffectiveResistance §1.1 | open head | yes | |
| 3.2 | ElectricalNetworksAndRandomWalks §2.5 | on main | yes | |
| 4.2 | ElectricalNetworksAndRandomWalks §1.1 | on main | yes | walk |
| 4.2 | ElectricalNetworksAndRandomWalks §3.2 | on main | yes | commute time identity in `ℝ≥0∞`, connected |
| 4.2 | MarkovChainsAndRenewal §3.2 | on main | yes | `existsUnique_invariant_probability`, finite, irreducible |

- Source locators checked against the text: 13 in LP (LP lines 2343–2386 with printed pages 34–35, 6033–6040, 6445–6456, 6469–6474, 6511–6515, 6879–6881, 7027–7032, 31162–31166, 31185), 4 in Ly (Ly lines 491, 518–522, 842–843, 877–882), 1 in BP (BP lines 84–89, printed page 3). All agree with the README, hypotheses included (BP: regular graphs; LP Exercise 4.23: finite or recurrent networks, `a ≠ z`).
- Library declarations opened at the pins: Tau Ceti `ElectricalNetwork` (`cond`, `graph`, `edgeCond`, `weight`), `walk`, `voltage`, `voltage_self`, `voltage_apply_right`, `voltage_eq_zero_of_not_connected`, `laplacian_mulVec_voltage`, `effResistance`, `effResistance_comm`, `voltage_add_voltage`, `IsUnitFlow`, `current`, `current_self`, `current_eq_zero_of_not_connected`, `isUnitFlow_current`, `dotProduct_laplacian_mulVec`, `spanningTrees`, `rootedForests`, `numSpanningTrees_pos_iff`, `plucker`, both Cauchy–Binet forms, `PosSemidef.det_fromBlocks_le`, `markovChainLaw`, `markovChainLaw_eq_comp`, `markovChainLaw_dirac_ae_apply_zero`, `markovChainLaw_map_prefix_apply_singleton`, `Kernel.existsUnique_invariant_probability`; Mathlib `Matrix.det_one_add_mul_comm`, `det_succ_column`, `det_reindex_self`, `PosSemidef.submatrix`, `SimpleGraph.IsTree.existsUnique_path`, `IsTree.card_edgeFinset`, `isTree_iff_connected_and_card`, `Measure.ext_of_singleton`, `Finset.instMeasurableSpace`, `Finset.instMeasurableSingletonClass`. Each exists with the hypotheses the README gives.
- Cross-roadmap citations resolved: the 16 of the table, and ElectricalNetworksAndRandomWalks 3.3, LaplacianSpectraAndSpanningTrees 2.2 and 3.2, SpanningTreesAndShortestPaths 5.2, GeometricTopology 4.4.5, DirectedMatrixTreeAndBEST and DeterminantalPointProcesses in Checks, Examples, the scope section and the description.
- Duplication by object: the pinned Tau Ceti and Mathlib have no uniform spanning tree measure, transfer-current identity, forest formula for voltages, first-entrance tree or rooted-tree chain; `forestWeight` is not in Tau Ceti, so the local copy stands.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; no supplier addition.
- Elaboration of `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean`: 8 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `aesop`) on a scratch copy: none of the 8 theorems closes. The 14 elaborated signatures were compared with the README: the two reported dropped binders are instances that `forestWeight` and `ust` do not use; no hypothesis of a theorem is lost.
- Headline theorems (projection identity, forest formula for voltages, Kirchhoff's current theorem, determinantal identity, transfer-current theorem, negative correlation, stationarity of the rooted weight, Aldous–Broder): all eight are stated in `Suggested.lean` at the README's generality; none is padding. The pull request's title and description agree with the head (8 theorems, 5 new definitions, 5 Tau Ceti modules, the open supplier named).
- Downstream use: transfer-current theorem (3.2), 5 clauses: network → Tau Ceti `ElectricalNetwork`; connectivity → `N.graph.Connected`; measure → 1.1 `ust`; matrix → 1.1 `transferCurrent` (Tau Ceti `current`); distinct unordered pairs → hypothesis of 3.2.
- Downstream use: Aldous–Broder (4.2), 4 clauses: walk → Tau Ceti `ElectricalNetwork.walk`; path law → Tau Ceti `markovChainLaw`; first-entrance tree → 4.2 `firstEntranceTree`; target law → 1.1 `ust`. Kirchhoff's current theorem (2.2), consumed by the open SquaredRectanglesAndElectricalNetworks, 3 clauses: current → 1.1; signed crossing → 2.2 `pathCrossing`; expectation → 1.1 `ust`.

Overlap check: read CoverTimeBoundsByEffectiveResistance, SquaredRectanglesAndElectricalNetworks, ElectricalNetworksAndRandomWalks, HittingAndCoverTimes, LaplacianSpectraAndSpanningTrees; the unit current is owned by ElectricalNetworksAndRandomWalks 2.3 and used here as the body of `transferCurrent`; Kirchhoff's resistance formula and the one-edge probability are owned by LaplacianSpectraAndSpanningTrees 3.1 and 3.2 and cited; the three-point voltage identity by CoverTimeBoundsByEffectiveResistance 1.1 and cited (its scope lists uniform spanning trees, transfer currents and Aldous–Broder as not treated); SquaredRectanglesAndElectricalNetworks consumes 1.1 and 2.2 of this roadmap and owns none of it.

Source independence: 10 passages compared with 3 sources, none shared; largest share LP, 13 of 18 locators; contents compared with LP (Chapter 2 §4, Chapter 4 §§1–6): independent, the layers take LP §2.4, an exercise of §4.6, §4.2 and the notes §4.4 in an order LP does not have, and Layer 3 rests on Ly.

Research link: The transfer-current theorem is Burton–Pemantle 1993 (BP Theorem 1.1), extended to determinantal measures on matroid bases by Lyons 2003 (Ly Theorem 5.1); Lyons–Peres 2016 (LP Chapters 4 and 10) build uniform spanning forests of infinite networks on it. Rests on the README's sources and on LP lines 2382–2383 and 6033–6040.

## Not verifiable

- Aldous 1990 and Broder 1989: not opened; the README attributes them through LP, whose Corollary 4.9 was read.
- Kirchhoff 1847: not opened; the attribution of 2.2 was read in LP's comment on Exercise 4.23.
- The page numbers of the 2016 printing of LP: the README cites the authors' corrected version of 19 August 2026, which is the text read.
- The description's count of "about 208 000 checks" of the author's own enumeration: not reproducible from the pull request; the statements were recomputed independently here.

## Source issues

- **Misprint** in Ly at the remark after Theorem 6.5, printed page 21: the source says the probability of containing a union of two sets is at most the product, leaving their disjointness implicit; it should say disjoint sets, since one edge taken twice fails; affects nothing.

## For the human reviewers

- **Scope.** LaplacianSpectraAndSpanningTrees (on main, scope section, "Boundary in one sentence") places with itself statements proved through spanning trees or forests of a simple graph; Layers 2–4 here are such statements, and the README says so. Separate roadmap or that roadmap's Part II is yours to decide.
- **Scope.** CoverTimeBoundsByEffectiveResistance, cited in 1.1, 2.1 and 3.2, is still an open pull request by the same author; this roadmap cannot merge before it.
