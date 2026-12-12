# Review of CoverTimeBoundsByEffectiveResistance (pull request #3122 at 47f4f42)

**Verdict:** accepted

**Summary.** Accepted: no finding. The six statements were recomputed exactly on every unit graph with at most five vertices (with and without random loops), every number printed in a Check was reproduced, every cited library declaration was opened at the pins, the route of 1.1 was elaborated as a Lean proof from the cited Tau Ceti lemmas, and all source locators were read in the two books. There are two small corrections (the lower bound in the Examples of Layer 2 is not a consequence of Matthews' theorems; one Mathlib declaration is listed under the wrong file) and one format note, none blocking. Three points are left for the human reviewers.

## C01 — The lower bound in the Examples of Layer 2 is not a form of Matthews' bound and does not follow from HittingAndCoverTimes

The first Example of Layer 2 is headed "Matthews' bounds by the largest resistance", and the scope section says "the resistance forms of Matthews' bounds in the Examples of Layer 2 are two-line consequences of its theorems" (of HittingAndCoverTimes 4.2 and 4.3). That holds for the upper bound only. The lower bound `max(E_a τ_cov, E_b τ_cov) ≥ c_G R_max / 2` is derived, as the Example itself says, from `τ_b ≤ τ_cov` and the commute time identity of ElectricalNetworksAndRandomWalks 3.2; HittingAndCoverTimes 4.3 with `A = {a, b}` gives only `min(E_a τ_b, E_b τ_a)`, which on the unit edge `01` with a loop of conductance `5` at `0` (the network of a Check of 2.1) is `min(6, 1) = 1`, below `c_G R_max / 2 = 7/2`. A reader looking for the dependency on 4.3 finds none, and the supplier contracts rightly list 4.2 only.

The smallest change: in the Example, call the second inequality the lower bound by the commute time; in the scope sentence, say that the upper form is a consequence of 4.2 and the commute time identity and the lower one of the commute time identity alone, and drop "and 4.3" unless 4.3 is used somewhere. The description's bullet "Matthews' bounds in resistance form … derived in two steps from HittingAndCoverTimes 4.2 and the commute time identity" has the same slip for the lower bound.

## C02 — `SimpleGraph.Connected.induce_compl_singleton_of_degree_eq_one` is listed under the wrong Mathlib file

In "From Mathlib" the declaration stands in the entry for `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`. At the pin it is in `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`, the file of the next entry (with `SimpleGraph.Connected.mono`). Move it there.

## N01 — One `*Needs:*` line serves 2.1 (a) and 2.1 (b)

The two targets have different needs: (b) uses (a), `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.IsTree.card_edgeFinset`, `SimpleGraph.sum_degrees_eq_twice_card_edges` and the three flow declarations, and none of the path-law items; (a) uses none of the flow items. Two lines would let an implementer of (b) see that it rests only on (a). In the same line, `hittingAfter`, `ae_lt_top`, `lintegral_add_left`, `lintegral_map` stand without the namespace `MeasureTheory` that the supplier contracts give them.

## Previous findings

The previous review (of `e01fdca`) had no finding, no small correction and no format note. Its one earlier finding (a second proof, inside the route of 1.1, of the quadratic-form identity that SpectralSparsification 2.1 owns) stays repaired at this head in another way: the route of 1.1 now reads "Superposition (Tau Ceti `TauCeti.ElectricalNetwork.voltage_add_voltage`, which has no hypotheses)" and uses neither that identity nor SpectralSparsification, which is no longer a supplier.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `voltage_eq_effResistance` | 396987 triples: all unit graphs on 1–5 vertices, each also with two random loop sets, disconnected included; path `0–1–2` | path: voltage `(2,1,0)`, `(2+1−1)/2 = 1`; edge plus isolated vertex: `0 = 0`; all triples exact | holds | none |
| 1.1 route | Lean: symmetry from `voltage_apply_of_ne`, `isSymm_groundedLaplacian`, `Matrix.IsSymm.inv`; then two superpositions and `linarith` | elaborates with no error (superposition taken as a hypothesis, its module not being built here; read in source) | correct | none |
| 1.2 `inv_add_inv_le_effResistance` | 12882 edges of connected graphs with loops; `K₂`, `K₄`, path, star | `K₂`: `1 = 1/2+1/2`; `K₄`: `1/2 = 1/4+1/4`, variant `2/3 > 1/2`; path: `5/6 ≤ 1`; numerator `s² − 4p = (α−β)²` rederived | holds | none |
| 1.2 without connectivity | edge plus isolated vertex | `R = 0 < 1` | hypothesis needed, as the Check says | none |
| 1.3 `meanHittingTime_walk_eq_sum_effResistance` | 56544 pairs against the linear system; path by hand | `(0,2)`: terms `4,4,0`, half `4`; `(1,2)`: `2,4,0`, half `3`; exchanged variant `1 = E_2 τ_1` | holds | none |
| 2.1 (a) `meanCoverTime_le_sum_effResistance` | 8408 (network, spanning tree) pairs against exact cover times | path `5 ≤ 8`; triangle `3 ≤ 8`; 4-cycle `6 ≤ 18` (`R = 3/4`); edge of conductance `1/4`: `1 ≤ 2` | holds | none |
| 2.1 (b) `meanCoverTime_le_totalWeight_mul` | 2316 connected networks, loops included | loop `5` at `0`: `6 ≤ 7`, `2m(n−1) = 2`; conductance `1/4`: `1 > 1/2`; one vertex `0 ≤ 0` | holds; hypotheses needed | none |
| 2.2 `meanCoverTime_le_three_mul_sq` | 20 connected regular graphs on ≤ 5 vertices; listed values | `K₄` `11/2`, `C₅` `10`, `K₇` `147/10`, cube `1996/95`, `C₈` `28`; `(3n−d−3)/(d+1)` rederived; cube bound `108` | holds | none |
| 2.2 negative controls | 4-cycle `100,1,100,1`; `K₁₅` plus path of 7; two vertices with loops `12` | cover `10401/100 > 48`; hitting time `1533 > 1452`; cover `13 > 12` | each hypothesis needed | none |
| Examples of Layer 2 | all connected networks above; 4-cycle; path with unit loops | `c_G R_max/2 ≤ max cover ≤ c_G R_max H_{n−1}` always; `4 ≤ 6 ≤ 44/3`; `17/2`, `c_G = 7`, between `8` and `14` | true; attribution see C01 | C01 |
| Tau Ceti definitions against ElectricalNetworksAndRandomWalks 1.1, 2.1 and HittingAndCoverTimes 1.1, 4.1 | `walkPMF`, `groundedLaplacian`, `voltage`, `effResistance`, energies, `meanHittingTime`, `coverTime`, `meanCoverTime` | bodies agree; `IsUnitFlow` differs only in how antisymmetry and the node law are written | same objects | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ElectricalNetworksAndRandomWalks 1.1, 2.1 | yes, on main | yes | stated there on a local `Network`; bodies equal Tau Ceti's |
| Conventions | HittingAndCoverTimes 1.1, 4.1 | yes, on main | yes | same definitions as Tau Ceti's `Kernel.meanHittingTime`, `Kernel.meanCoverTime` |
| 1.3 | HittingAndCoverTimes §1.4 | yes, on main | yes | `meanHittingTime_walk_eq_sum`, connected, `ENNReal.ofReal` form |
| 2.1 | ElectricalNetworksAndRandomWalks §3.2 | yes, on main | yes | connected; both sides in `ℝ≥0∞`; `c_G` counts a loop once |
| 2.2 | ElectricalNetworksAndRandomWalks §3.3 | yes, on main | yes | connected; double sum `2(n − 1)`, loop terms vanish |
| Examples of Layer 2 | HittingAndCoverTimes 4.2 | yes, on main | yes | every Markov kernel on a finite state space; 4.3 named in the scope but not used (C01) |
| Scope | GeometricTopology 4.4.5 | yes, on main | yes | holds the weighted matrix-tree identity; not used |

- Source locators checked against the text: 8 of 8. LP (version of 19 August 2026, text lines 3927, 3954, 4183, 4400; running heads 65, 69, 73): Exercises 2.62, 2.68, 2.108, 2.132 (a), (d). LPW 2nd ed. (text lines 7905–7956; running heads 154, 155): Theorem 11.5, (11.12), Theorem 11.6; attributions at line 8101 and LP's comments on 2.68, 2.108, 2.132.
- Library declarations opened at the pin: 21 Tau Ceti names (13 by `#check`; 8 read in source: `voltage_add_voltage`, `effResistance_comm`, `isLeast_dirichletEnergy`, `dirichletEnergy`, `IsUnitFlow`, `flowEnergy`, `effResistance_le_flowEnergy` and the strong Markov theorem) and 14 Mathlib names by `#check`; hypotheses as the README states them.
- No target is in the pinned libraries: Tau Ceti has no commute time, Tetali or cover time bound; searched `effResistance`, `meanHittingTime`, `meanCoverTime` by object.
- Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. Signatures compared with the README: equal; `[DecidableEq V]` is omitted on purpose in the last two and their types do not use it.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `positivity`, `aesop`, `exact le_top`, `exact zero_le _`, `simp` with `effResistance_def`): none of the six closes.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing in the pull request lies outside the folder.
- Automatic checks: all passed.
- Pull request text: title and description agree with the head (six theorems, no definitions, three Tau Ceti modules, two roadmap suppliers) apart from the wording noted in C01.

Downstream use: Tetali's formula, 5 clauses: connected network → Tau Ceti `ElectricalNetwork`, `graph`; walk and `E_a τ_z` → Tau Ceti `walk`, `Kernel.meanHittingTime`; weights → `weight`; resistances → `effResistance`; equality → 1.1 and HittingAndCoverTimes 1.4.
Downstream use: spanning tree bound, 5 clauses: spanning tree → Mathlib `SimpleGraph.IsTree`, `T ≤ N.graph`; cover time → Tau Ceti `Kernel.meanCoverTime`; `c_G` → `totalWeight`; edge sum → the double sum of the Conventions; inequality → ElectricalNetworksAndRandomWalks 3.2 and the strong Markov theorem.
Downstream use: `3n²` for regular graphs, 4 clauses: unit conductances and no loops → hypotheses on `cond`; regularity → constant `weight`; connectivity → `graph.Connected`; bound → 1.2, 2.1 (a), ElectricalNetworksAndRandomWalks 3.3.

Overlap check: read HittingAndCoverTimes, ElectricalNetworksAndRandomWalks, SpectralSparsification (main) and UniformSpanningTreesAndTransferCurrents (open); nothing shared. Hitting-time identity by voltages and Matthews' bounds: HittingAndCoverTimes, cited; commute time and Foster: ElectricalNetworksAndRandomWalks, cited; the voltage at a third vertex, Tetali's formula and the cover time bounds: this roadmap (HittingAndCoverTimes lists them as not treated; UniformSpanningTreesAndTransferCurrents cites them from here).

Source independence: 11 passages compared with 2 sources (the five statements, the routes of 1.2, 2.1 and 2.2, two Checks, one docstring), none shared: the closed walk is built by removing a leaf where LPW use a depth-first search, and the edge bound by a test function where LPW glue vertices; largest share LP, 5 of 8 locators; contents compared with LP §2.11 (exercises 2.62, 2.68, 2.108, 2.132) and LPW §11.4: independent.

Research link: The headline bounds are Tetali (1991), Aleliunas–Karp–Lipton–Lovász–Rackoff (1979) and Coppersmith–Feige–Shearer (1996), as attributed in LP's comments on Exercises 2.68, 2.108, 2.132 and LPW's notes to Chapter 11, which I read; the resistance method precedes Feige's `2n²` and `(4/27 + o(1)) n³` bounds named in the scope.

## Not verifiable

- The original papers of Tetali, of Aleliunas, Karp, Lipton, Lovász and Rackoff, and of Coppersmith, Feige and Shearer were not read; the README gives them no locator and attributes them as LP and LPW do.
- Eight Tau Ceti declarations and the proof of `voltage_add_voltage` were read in source and not elaborated, their modules not being built on this machine.

## Source issues

- none

## For the human reviewers

- **Scope.** Five of the README's eight source locators are exercises of Lyons–Peres (2.62, 2.68, 2.108, 2.132); the others are Theorems 11.5 and 11.6 of Levin–Peres. The refereed papers of 1979, 1991 and 1996 are attributed, not cited with locators.
- **Scope.** The roadmap has two layers and six theorems and supplies exactly what HittingAndCoverTimes (on main, same author) lists as not treated; whether it stands alone or belongs there is yours to decide.
- **Scope.** The two suppliers on main state their theorems on a local copy `Network` of the network; this roadmap states its own on Tau Ceti's `TauCeti.ElectricalNetwork`, whose definitions agree with the copies body for body.
- **Scope.** UniformSpanningTreesAndTransferCurrents (open) cites this roadmap's "1.1 (a)"; at this head that statement is 1.1, with no part (a).
