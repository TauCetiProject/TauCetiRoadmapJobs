# Review of MetastabilityAndCapacitiesOfMarkovChains (pull request #4858 at 65589da)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the mathematics is sound, but `Suggested.lean` states six of its theorems on a private copy of the mean hitting time, although the pinned Tau Ceti declares that definition and its linear system. Every theorem, Check and worked value was recomputed exactly on the README's networks and tested on random connected networks with no failure, and every locator into the two sources was read at its place. There are also three small corrections and two format notes, none blocking; one licence question is left for the human reviewers.

## R01 (P2) — `Suggested.lean` redefines the mean hitting time, which the pinned Tau Ceti already declares, and the README attributes it and its linear system to a roadmap instead of the library.

The module docstring says the definition is "a verbatim copy of the definition of HittingAndCoverTimes 1.1, made in this namespace because a roadmap's file cannot import another roadmap's module". At the pin no roadmap module is needed: `ProbabilityTheory.Kernel.meanHittingTime` is declared in `TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.lean` with the same body, and `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff` (the statement cited as HittingAndCoverTimes 1.3 in 1.2, 3.1, 3.2, 4.1 and 4.4) is in `TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.lean`. So the six statements of 3.2, 4.1, 4.2, 4.4 and 4.5 are written on a second definition rather than on the library's, an implementer cannot apply the library's lemmas to them without first identifying the two, and the README's Conventions, Summary, Scope and supplier contracts tell the reader the library lacks an object it has.

The smallest change: import `TauCeti.Probability.MarkovChain.MeanHittingTime.LinearSystem`, delete the copied definition and its docstring paragraph, and write `N.walk.meanHittingTime ν A` for `meanHittingTime N.walk ν A`; I made exactly this change on a copy of the file and it elaborates with the same 17 `sorry` warnings and nothing else. In the README, move the definition and the linear system from "From TauCetiRoadmap.HittingAndCoverTimes" to "From Tau Ceti" under the two names above (the hitting time identity of its 1.4 is not in the pinned library and stays a roadmap citation), and adjust the sentence of the Conventions ("copied verbatim"), the Scope bullet on HittingAndCoverTimes and the list "Already in the libraries". The pull request description has the same sentence ("`meanHittingTime` of HittingAndCoverTimes is copied verbatim, marked for replacement").

## C01 — The Dirichlet form, the spectral gap and the stationary measure of the walk are also in the pinned Tau Ceti, so the two gap bounds of 4.5 can be stated on them.

The contracts list `dirichletForm` and `spectralGap` as definitions of MarkovChainMixing 2.4, "used in the bullets of 4.5", and the Summary gives "a Poincaré inequality bounds the spectral gap below by `1/max_y E_y τ_z`" as a headline. At the pin `ProbabilityTheory.Kernel.dirichletForm` and `ProbabilityTheory.Kernel.spectralGap` are in `TauCeti/Probability/MarkovChain/DirichletForm.lean`, and `π(x) = c(x)/c_G` is `TauCeti.ElectricalNetwork.stationaryMeasure` in `TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.lean`. On a copy of the file the statements `1 ≤ ENNReal.ofReal (N.walk.spectralGap N.stationaryMeasure) * ⨆ y, N.walk.meanHittingTime (Measure.dirac y) {z}` and `N.walk.spectralGap N.stationaryMeasure * N.stationaryMeasure.real B ≤ dirichletEigenvalue N B` (connected network, `B` nonempty and proper) elaborate with no further hypothesis. The contract would name the three library declarations; the two bounds would be stated in `Suggested.lean` beside the Poincaré inequality, or the bullets would say that they are stated on the library's `spectralGap`.

## C02 — In 4.2, "`W` the valleys of the deeper points" is not the set the source sums over.

In the proof of BEGK, Theorem 3.5, the contribution outside the valley of `x` is bounded in (3.34)–(3.35) by a sum over every `m ∈ M_N ∖ {x}` of the states of `A(m) ∖ J`, not only over the points deeper than `x`; and that part is handled by the four cases (i)–(iv) before (3.41), not by one ratio `δ`. Write "`W` the valleys of the other metastable points", and, if the cases are worth a clause, that the source bounds that part case by case.

## C03 — The route of 1.1 rebuilds a first-step identity that the pinned library states.

The route derives the sum from the Markov property at time `1` and calls it "the computation behind" `TauCeti.Probability.markovChainLaw_dirac_hittingAfter_lt_of_notMem`. The same file, `TauCeti/Probability/MarkovChain/HitBefore.lean`, has `TauCeti.Probability.markovChainLaw_dirac_hittingAfter_one_lt`: from any `x`, the probability that after time one `A` is entered before `B` is the one-step average of `P_y(τ_A < τ_B)`. With it, `escapeProb_eq_sum` needs only that `τ_B` and `τ_B⁺` agree almost surely from `x ∉ B`. Name that lemma in the route and on the *Needs:* line, so that an implementer starts from it.

## N01 — `eq_current_of_flowEnergy_eq` is also the name of the two-vertex theorem `TauCeti.ElectricalNetwork.eq_current_of_flowEnergy_eq` of the pinned library (`TauCeti/Combinatorics/ElectricalNetwork/Flow.lean`).

The namespaces keep them apart here, but the set version cannot keep this name beside the library's; a name with the sets in it, as `isLeast_flowEnergy_capacity` has, would avoid the clash.

## N02 — The module docstring's list of headlines omits the variational principles and the Poincaré inequality, which the README's Summary lists first and last and which the file states.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, `escapeProb_eq_sum` | triangle `A={0},B={2}`; `A={0,1}`; `x=1∈B∖A`; weight-0 vertex | esc `11/12`, cap `3·11/12=11/4`; esc `2/3, 3/4`, cap `5`; at `x=1`: `1` vs `3/4·3/5=9/20` | holds; `x∉B` needed | C03 |
| 1.2 complement and flux | triangle; `B=∅`; one vertex; 7068 and 11052 random cases | `(1,1/4,0)+(0,3/4,1)=1`; flux with `B=∅`: `0=0`; all random cases equal | holds | none |
| 2.1 capacity as energy | triangle; `A=B={0}`; 4948 random disjoint pairs | `D(h)=11/4=cap`; `cap({2},{0})=6·11/24=11/4`; `D=0` vs cap `3` when not disjoint | holds; disjointness needed | none |
| 2.2 Dirichlet's principle | triangle `f=(1,0,0)`; two-well; `A=B=∅` | `3 > 11/4`; `cap({0},{4})=1/42`; `0=0`, minimiser not unique | holds | none |
| 2.3 Thomson's principle | triangle current; `θ(0,2)=1`; Landim's class `F_1(A,B)` | `3/11, 8/11, 3/11`, energy `(9+32+3)/121=4/11=1/cap`; `1/2 > 4/11`; same flow class | holds | N01 |
| 3.1 Green function | triangle `B={2}`; 6002 random entries, `B` disconnecting included | `(3,−1;−1,4)⁻¹=(4,1;1,3)/11`; column `(1,1/4)·4/11`; every entry `h/cap` | holds without BEGK's irreducibility of `Ω` | none |
| 3.2 mean hitting time formula | triangle point and set; two-well; `A∪B=V`; 4948 random pairs | `16/11`, `36/11`, commute `52/11=13·4/11`; `7/5=2/5·16/11+3/5·15/11`; `(121/10)·42=2541/5`; `3/3=1` | holds | R01 |
| 3.3 renewal bound | two-well `y=1`; `A∩B≠∅` (21620 cases); `A=∅`; `B=∅`; 8552 disjoint cases | `1/42 ≤ (1/41)/1`; `0 ≤ 0`; `B=∅`: `1` vs junk `0` | holds; `B≠∅` needed | none |
| 4.1 metastable set, hitting bound | two-well `M={0,4}`; complete graph `n=3,4,6`; `M=∅`; 1000 random `M` | esc `40/41, 20/21, 40/41`; `1/a=1/462`, `ε=1/440`; times `(11/10,21/10,11/10) ≤ 63/20`; `K_n`: `n/(2(n−1))` | holds | R01 |
| 4.2 exit-time bounds | two-well `U={0,1}`, `W={3}`; path `n=4,10,20`; 8552+8552 random | `482/41 ≤ 121/10 ≤ 2496/205`; path: gap `n/8+5/4` (`7/4, 5/2, 15/4`), `115` vs `225/2` | holds | C02, R01 |
| 4.3 principal Dirichlet eigenvalue | triangle `B={2}`; `B=∅`; `B=V` | `12(1−λ)²=1`, `λ=0.711325=1−1/(2√3)`; `0`; empty set, junk `0` | holds | none |
| 4.4 eigenvalue bounds | triangle; two-well `B={1,2,3,4}`; 2264 random | `11/16 ≤ 0.7113 ≤ 11/13`; `λ=1/11`, `E_0τ_B=11`, `Σch²=11`, cap `1` (equalities) | holds | R01 |
| 4.5 Poincaré inequality and gap | triangle `f=(1,0,0)`; two-well; one vertex; 1180 random `f` | `30/13 ≤ 16/11·3=48/11`; gap `0.003073 ≥ 5/2541=0.001968`; `λ_{4}/π(4)=0.003224`; `0 ≤ 0` | holds | C01, R01 |
| Definition 4.1 against BEGK, Definition 1.1 | read at the locator | source: (1.2) all `z`, `≤`, times from step one; at `z∈M` probability `1`; README: `z∉M`, `<`, field `b≤1` | agrees | none |
| Continuous-time convention against Landim (2.1), (14.1) | two-well from `0` to `{1}` | return time counts from first jump; `M=πλ`; escape `1/11` here, `1` there; capacities equal | agrees | none |
| Mean hitting time against the pin | copy of the file on `N.walk.meanHittingTime` | copy and library definition equal by `rfl`; 17 statements elaborate on the library's | duplicate | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HittingAndCoverTimes §1.3 | yes, on main | yes | finiteness of mean hitting times under reachability; also in the pinned library (R01) |
| 3.1 | HittingAndCoverTimes §1.3 | yes, on main | yes | finite mean of `τ_B` for the visits bullet |
| 3.2 | HittingAndCoverTimes §§1.1, 1.3, 1.4 | yes, on main | yes | definition, linear system, single-target identity (bullet only) |
| 4.1 | HittingAndCoverTimes §§1.1, 1.3 | yes, on main | yes | definition and linear system |
| 4.4 | HittingAndCoverTimes §§1.1, 1.3 | yes, on main | yes | `L u = c` outside `B` |
| 4.5 | HittingAndCoverTimes §1.1 | yes, on main | yes | definition |
| 4.5 | MarkovChainMixing §2.4 | yes, on main | yes | `dirichletForm`, `spectralGap`; also in the pinned library (C01) |
| 2.2 | ElectricalNetworksAndRandomWalks §3.1 | yes, on main | yes | escape probability formula, cited as a reading of a bullet |
| 3.2 | ElectricalNetworksAndRandomWalks §3.2 | yes, on main | yes | commute time identity, in a Check |

- Source locators read at the text: 20 (BEGK: (1.1), Definition 1.1 with (1.2)–(1.3), Theorem 1.3 (i)–(iv), Corollary 2.3, Lemma 2.5 with (2.14), Theorem 3.1, Corollary 3.4 with (3.20), Theorem 3.5 with (3.25), (3.26), (3.28)–(3.41), Lemma 4.2 with (4.9), Theorem 5.1; Landim: (2.1), (14.1), (14.2), (14.5), (14.6), (14.7), (14.11), Theorems 14.2 and 14.3, the flow classes of §14.4). All support the statements as written, except the wording of C02.
- Library declarations opened at the pin: 24, all present in the files the README names (`hitBefore` with its boundary values and harmonicity, `walk`, `weight`, `totalWeight`, `graph`, `laplacian`, `voltage`, `effResistance`, `dirichletEnergy`, `dirichletEnergy_eq_add_dirichletEnergy_sub`, `dirichletEnergy_eq_zero_iff_of_preconnected`, `isLeast_dirichletEnergy`, `flowEnergy`, `IsUnitFlow`, `isLeast_flowEnergy`, `existsUnique_harmonic_extension`, `markovChainLaw_eq_comp`, the Markov and strong Markov statements, `markovChainLaw_dirac_hittingAfter_lt_of_notMem`); and four the README does not name (R01, C01, C03). No capacity, escape probability, killed Green function or metastability object in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: 9 rows above; boundary claims read in the scope sections of ElectricalNetworksAndRandomWalks, HittingAndCoverTimes, MarkovChainMixing, SimulatedAnnealing, LargeDeviations and MarkovChainsAndRenewal.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. The automatic checks all passed; the pull request changes nothing outside the folder.
- `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. Elaborated types compared with the README: the eight dropped binders are instance arguments the types do not mention (`DecidableEq`, the σ-algebra, `MeasurableSingletonClass` on the copied definition); no hypothesis is lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions) closes none of the 17.
- Earlier remarks (review at 4efbb2e): C01 repaired ("They are conditional estimates … nothing here derives such ratios from metastability", with the factor of (3.25)); C02 repaired ("Theorem 1.3 (ii)–(iii) and Theorem 5.1"); N01 partly (the README now says the bound uses two fields; the structure's docstring does not); N02 not repaired (N01 above); N03 repaired.
- Downstream use: mean exit time through one capacity (3.2 point case, BEGK (3.26)), 5 clauses: walk → pinned `TauCeti.ElectricalNetwork.walk`; `E_x τ_B` → pinned `ProbabilityTheory.Kernel.meanHittingTime` (R01); `cap({x},B)` → 1.1; `h_{{x},B}` → pinned `hitBefore`; finiteness → pinned linear system.
- Downstream use: spectral gap bounds of 4.5, 4 clauses: `spectralGap`, `dirichletForm` → pinned library (C01); `π` → pinned `stationaryMeasure`; `max_y E_y τ_z` → pinned mean hitting time; `λ_B` → 4.3. Both elaborate on a copy of the file with no further hypothesis.

Overlap check: read ElectricalNetworksAndRandomWalks and HittingAndCoverTimes (main and their open revision, which keeps the cited ids), CoverTimeBoundsByEffectiveResistance, UniformSpanningTreesAndTransferCurrents, SpectralSparsification; nothing shared (resistance between sets is outside the scope of the first three; CapacityAndFinePotentialTheory treats continuum capacities only).

Source independence: 20 passages compared with 2 sources, none shared; largest share BEGK, 11 of 17 locators in the layers; contents compared with BEGK (§1 introduction, §2 notation, §3 mean transition times, §4 Laplace transforms and spectra, §5 low lying eigenvalues, §6 distribution function): independent, Layers 1–2 have no counterpart there and Layer 4 draws on §§1, 3 and 4.

Research link: Layers 3–4 state the capacity estimates of Bovier, Eckhoff, Gayrard and Klein (2002) for mean metastable exit times and principal Dirichlet eigenvalues; Layers 1–2 are the reversible potential theory surveyed by Landim (2019, §14). Rests on the README's Summary and on both texts.

## Not verifiable

- The published numbering of the two sources (Comm. Math. Phys. 228; Probab. Surveys 16) was not opened; the README cites the arXiv v1 numbering and says so.
- The eleven declaration names of the two outside Lean developments credited in the Scope were not opened this round; the previous review opened them at the stated commits.
- The description's survey of other outside indexes of Lean libraries could not be reproduced.

## Source issues

- **Misprint** in BEGK at Theorem 1.3, printed page 5 (arXiv v1): the source says the chain is generic in the sense of Definition 2.1; it should be Definition 1.2, where genericity is defined; affects nothing.

## For the human reviewers

- Licence: the README's Scope credits two outside Lean developments (google-deepmind/formal-papers, joshlf/pnp) as related and not suppliers; the statements here use other carriers. Their licences were not read in this review.
