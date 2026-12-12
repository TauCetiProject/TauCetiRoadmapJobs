# Review of MetastabilityAndCapacitiesOfMarkovChains (pull request #4858 at 40385f3)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (the statements now stand on the pinned `ProbabilityTheory.Kernel.meanHittingTime`), and every theorem, Check and worked value was recomputed in exact arithmetic on the README's networks and on 60 random connected networks with no failure; every locator into the two sources was read at its place. There are one small correction (a stale sentence of the description) and two format notes, none blocking; one licence question is left for the human reviewers.

## C01 — The description still speaks of copied definitions, which the head no longer has.

The description's last paragraph says the review "confirmed the copied definitions character for character against main". At this head `Suggested.lean` copies nothing: the private copy of the mean hitting time is gone, and the six statements of 3.2, 4.1, 4.2, 4.4 and 4.5 are on Tau Ceti's `ProbabilityTheory.Kernel.meanHittingTime`, as the description's own second paragraph says. A reader of the description alone would look for copied definitions in the file. Drop the clause, or write "confirmed that every definition used from Tau Ceti is the pinned library's own declaration".

## N01 — In the monotonicity bullet of 2.2 (line 211), "(L, (14.2))" covers only the second argument; monotonicity in the first argument is the unnumbered display after (14.3) in Landim's §14.1.

## N02 — In "From Mathlib" (line 731), `Matrix.submatrix` is listed on the line of `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`; it is defined in `Mathlib/LinearAlgebra/Matrix/Defs.lean`.

## Verified sound

Previous review (at 65589da), finding by finding: R01 repaired (module docstring: "The mean hitting time `E_ν τ_A` is Tau Ceti's `N.walk.meanHittingTime ν A`"; the copied definition is deleted; the contracts list `meanHittingTime` and `meanHittingTime_ne_top_and_eq_iff` under "From Tau Ceti"). C01 repaired (`one_le_spectralGap_mul_iSup_meanHittingTime` and `spectralGap_mul_le_dirichletEigenvalue` are stated on `ProbabilityTheory.Kernel.spectralGap` and `stationaryMeasure`). C02 repaired ("`W` the valleys of the other metastable points; the source bounds the part on `W` case by case, in its cases (i)–(iv) before (3.41)"). C03 repaired (route and *Needs:* of 1.1 name `markovChainLaw_dirac_hittingAfter_one_lt`). N01 repaired (`eq_current_of_flowEnergy_eq_one_div_capacity`). N02 repaired (the docstring lists the variational principles and the Poincaré inequality).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, `escapeProb_eq_sum` | triangle `A={0},B={2}`; `A={0,1}`; `x=1∈B∖A` | esc `11/12`, cap `11/4`; esc `2/3, 3/4`, cap `5`; at `x=1`: `1` vs `3/4·3/5` | holds; `x∉B` needed | none |
| 1.2 complement, flux | triangle; `B=∅`; edgeless 3 vertices; 3192 + 4744 random cases | `(1,1/4,0)+(0,3/4,1)=1`; `0=0`; both potentials `0` at isolated vertex | holds; connectivity needed | none |
| 2.1 capacity as energy | triangle; `A=B={0}`; 2112 random disjoint pairs | `9/16+2+3/16=11/4`; `cap({2},{0})=6·11/24=11/4`; `D=0` vs cap `3` | holds; disjointness needed | none |
| 2.2 Dirichlet's principle | triangle `f=(1,0,0)`; two-well; `A=B=∅`; 2112 random competitors | `3 > 11/4`; `cap({0},{4})=1/42`; `0=0` non-unique; `D(f)>cap` unless `f=h` | holds | N01 |
| 2.3 Thomson's principle | triangle current; `θ(0,2)=1`; 2112 random pairs; Landim's class `F₁(A,B)` | `3/11, 8/11, 3/11`, energy `44/121=4/11=1/cap`; `1/2 > 4/11`; current is a unit flow of energy `1/cap` | holds | none |
| 3.1 Green function | triangle `B={2}`; 2568 random entries; `B=∅` | `(3,−1;−1,4)⁻¹=(4,1;1,3)/11`; column `(1,1/4)·4/11`; every entry `h/cap`; junk `0=0` | holds | N02 |
| 3.2 mean hitting time formula | triangle point, set, `A∪B=V`; two-well; 2112 random pairs | `16/11`, `36/11`, sum `52/11=13·4/11`; `7/5=2/5·16/11+3/5·15/11`; `3/3=1`; `(121/10)·42=2541/5` | holds | none |
| 3.3 renewal bound | two-well `y=1`; 12328 random cases with `A∩B≠∅` and `A=∅` included; `B=∅` | `1/42 ≤ (1/41)/1`; `0 ≤ 0`; `B=∅`: `1` vs junk `0` | holds; `B≠∅` needed | none |
| 4.1 metastable set, hitting bound | two-well `M={0,4}`; `K_n`, `n=3,4,6`; `M=∅`; 480 random `M` with `b=min` | esc `40/41, 20/21, 40/41`; `1/462`, `1/882`; `ε=1/440`; times `(0,11/10,21/10,11/10,0) ≤ 63/20`; `K_n`: `3/4, 2/3, 3/5` | holds; `b>0` needed | none |
| 4.2 exit-time bounds | two-well `U={0,1}`, `W={3}`; two states `δ<0`; path `n=4,10`; 3568 + 3568 random | `482/41 ≤ 121/10 ≤ 2496/205`; `(1−δ)·1 ≤ 1` fails; `81/4` vs `22`, `225/2` vs `115`; inner esc `≥ 2/15` | holds; `δ≥0` needed below | none |
| 4.3 principal Dirichlet eigenvalue | triangle `B={2}`; `B=∅`; `B=V`; loops only | `12(1−λ)²=1`, `λ=0.711325`; `0`; empty set, junk `0`; eigenvalue set `{0}` | holds | none |
| 4.4 eigenvalue bounds | triangle; two-well `B={1,2,3,4}`; 1016 random | `11/16 ≤ 0.7113 ≤ 11/13`; `λ=1/11`, `E=11`, `Σch²=11`, cap `1` (equalities) | holds | none |
| 4.5 Poincaré inequality | triangle `f=(1,0,0)`; one vertex; 144 random `f` | `390/169=30/13 ≤ 16/11·3=48/11`; `0 ≤ 0` | holds | none |
| 4.5 gap bounds | triangle; two-well; one vertex; isolated state; 144 + 480 random | `γ=(17−√3)/12=1.27233 ≥ 11/16`; `γπ(B)=0.5872 ≤ 0.7113`; `0.003073 ≥ 0.001968`; `0.003224`; `0<1`; `2 > 0` | holds; hypotheses needed | none |
| Definition 4.1 against BEGK, Definition 1.1 | read at the locator | source: (1.2) all `z`, `≤`, times from step one, probability `1` on `M`; README: `z∉M`, `<`, field `b≤1` | agrees | none |
| Continuous-time convention against Landim (2.1), (14.1) | two-well from `0` to `{1}` | return time from first jump; weight `M=πλ`; escape `1/11` here, `1` there; capacities equal | agrees | none |
| Signature binders and precedence | `⨆`, `∑` bodies in 4.2, 4.4, 4.5 read against the notation's precedence | `⨆ y, E ∧ …` ends before `∧`; sums parenthesised before `+`, `/`; only instance binders unused | agrees with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ElectricalNetworksAndRandomWalks §3.1 | yes, on main | yes | `P_a(τ_z < τ_a⁺) = 1/(c(a) R(a ↔ z))`, the reading of a bullet |
| 3.2 | HittingAndCoverTimes §1.4 | yes, on main | yes | `meanHittingTime_walk_eq_sum`, `E_a τ_z = Σ c v`, the case `A={a}`, `B={z}` |
| 3.2 | ElectricalNetworksAndRandomWalks §3.2 | yes, on main | yes | commute time identity, in a Check |
| Scope | MarkovChainMixing §2.4 | yes, on main | yes | owner of the Dirichlet form and spectral gap, used from the pinned library |

- Source locators read at the text: 21. BEGK (arXiv v1): (1.1), Definition 1.1 with (1.2)–(1.3), Theorem 1.3 (i)–(iv), Corollary 2.3, Lemma 2.5 with (2.14), Theorem 3.1, Corollary 3.4 with (3.20), Theorem 3.5 with (3.25), (3.26), cases (i)–(iv) and (3.41), Lemma 4.2 with (4.9), Theorem 5.1. Landim (arXiv v1): (2.1), (14.1), (14.2), (14.5), (14.6), (14.7), (14.11), Theorems 14.2 and 14.3, the flow class `F₁(A,B)`. All support the statements as written (N01 on one locator).
- Library declarations opened at the pin: 40 by `#check` or in source, all present under the names and files the README gives, among them `hitBefore` with its boundary values and harmonicity, `markovChainLaw_dirac_hittingAfter_one_lt`, `meanHittingTime`, `meanHittingTime_ne_top_and_eq_iff`, `dirichletForm`, `spectralGap`, `le_spectralGap`, `spectralGap_le_dirichletForm_div_variance`, `stationaryMeasure`, `variance_fintype`, `voltage` (an entry of the inverse grounded Laplacian), `IsUnitFlow`, `existsUnique_harmonic_extension` (N02 on one file). The pinned Tau Ceti has no escape probability, capacity, equilibrium measure, killed Green function, Dirichlet eigenvalue of a network or metastability object.
- Cross-roadmap citations resolved on main: 4 rows above; the scope claims on ElectricalNetworksAndRandomWalks ("effective resistance between sets of vertices" outside its scope), HittingAndCoverTimes ("hitting times of sets in terms of resistance between sets" not treated), SimulatedAnnealing (Hajek outside), LargeDeviations (Freidlin–Wentzell beyond) were read in those READMEs. The open revision of ElectricalNetworksAndRandomWalks and HittingAndCoverTimes keeps 3.1, 3.2 and 1.4.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed; the pull request changes nothing outside the folder.
- `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `simp` with the five definitions unfolded) closes none of the 19. Elaborated types compared with the README: the unused binders are instance arguments only (`DecidableEq`, the σ-algebra); no hypothesis is lost.
- Outside credits: the eleven declaration names of google-deepmind/formal-papers (commit 91adefe) and joshlf/pnp (commit e2b67d8) named in the Scope are present in the files named in the description; the pnp file contains no `sorry`.
- Downstream use: mean exit time through one capacity (3.2 point case, BEGK (3.26)), 5 clauses: walk → pinned `TauCeti.ElectricalNetwork.walk`; `E_x τ_B` → pinned `ProbabilityTheory.Kernel.meanHittingTime`; `cap({x},B)` → 1.1; `h_{{x},B}` → pinned `hitBefore`; finiteness → pinned `meanHittingTime_ne_top_and_eq_iff`. Stated in `Suggested.lean`.
- Downstream use: spectral gap bounds of 4.5, 4 clauses: `γ` → pinned `ProbabilityTheory.Kernel.spectralGap`; `π` → pinned `stationaryMeasure`; `max_y E_y τ_z` → pinned mean hitting time; `λ_B` → 4.3. Both stated in `Suggested.lean`, with `Nontrivial V` and `B ≠ univ` as the README says.

Overlap check: read ElectricalNetworksAndRandomWalks and HittingAndCoverTimes (main and their open revision), CoverTimeBoundsByEffectiveResistance, UniformSpanningTreesAndTransferCurrents, SpectralSparsification; nothing shared (resistance and hitting times between sets are outside the scope of the first three; CapacityAndFinePotentialTheory treats continuum capacities only).

Source independence: 21 passages compared with 2 sources, none shared; largest share BEGK, 10 of 19 locator sentences in the layers; contents compared with BEGK (§1 introduction, §2 notation, §3 mean transition times, §4 Laplace transforms and spectra, §5 low lying eigenvalues, §6 distribution function): independent, Layers 1–2 have no counterpart there and Layer 4 draws on §§1, 3 and 4.

Research link: Layers 3–4 state the capacity estimates of Bovier, Eckhoff, Gayrard and Klein (2002) for mean metastable exit times and principal Dirichlet eigenvalues; Layers 1–2 are the reversible potential theory surveyed by Landim (2019, §14). Rests on the README's Summary and on both texts.

## Not verifiable

- The published numbering of the two sources (Comm. Math. Phys. 228; Probab. Surveys 16) was not opened; the README cites the arXiv v1 numbering and says so.
- The description's survey of other outside indexes of Lean libraries could not be reproduced.

## Source issues

- **Misprint** in BEGK at Theorem 1.3, printed page 5 (arXiv v1): the source says the chain is generic in the sense of Definition 2.1; it should be Definition 1.2, where genericity is defined; affects nothing.

## For the human reviewers

- Licence: the README's Scope credits two outside Lean developments (google-deepmind/formal-papers, joshlf/pnp; the description gives Apache-2.0 and Apache-2.0/MIT) as related and not suppliers; the statements here use other carriers. Their licence files were not read.
