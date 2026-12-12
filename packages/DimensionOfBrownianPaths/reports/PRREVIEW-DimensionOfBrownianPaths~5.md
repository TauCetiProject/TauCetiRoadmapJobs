# Review of DimensionOfBrownianPaths (pull request #3905 at 4042d86)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the three definitions that Layer 1 copies into `Suggested.lean` (`IsBrownianVector`, `upperBoxDim`, `lowerBoxDim`) are declarations of the pinned Tau Ceti, which also has Brownian motion in an inner-product space and the box-dimension facts of route step (M), so five of the eight headline statements are written on local duplicates of library carriers. The mathematics is sound: every statement, the new routes for (H) and 4.4, the Checks and the Bishop–Peres locators were recomputed or read at this head without a defect. There are two small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P2) — The three "copied definitions" of Layer 1 are declarations of the pinned Tau Ceti, and the headline statements are written on local copies of them

An implementer who proves 2.1–2.3, 3.1 and 4.3 as `Suggested.lean` states them proves theorems about three constants of the roadmap's own namespace, not about the library's objects, and the README sends the reader to FractalGeometry and StochasticCalculus sections for definitions and facts that the library already has. Section 1.1 (README line 130) says "Copy verbatim, in this roadmap's namespace, `IsBrownianVector` from StochasticCalculus §6.4 and `upperBoxDim`, `lowerBoxDim` from FractalGeometry §2.1", and `Suggested.lean` (lines 34, 40, 45) declares them with `import Mathlib` only. At the pin:

- `TauCeti/Topology/MetricSpace/BoxCountingDimension.lean` defines `TauCeti.upperBoxDim` and `TauCeti.lowerBoxDim` with the same bodies, and proves `TauCeti.lowerBoxDim_le_upperBoxDim`, `TauCeti.upperBoxDim_mono`, `TauCeti.lowerBoxDim_mono`, `TauCeti.dimH_le_lowerBoxDim` and `TauCeti.dimH_le_upperBoxDim`, which are all of route step (M) (cited there as FractalGeometry 2.1, 2.2, 2.4).
- `TauCeti/Probability/BrownianMotion/Vector/Basic.lean` defines `TauCeti.Probability.IsBrownianVector B P` (independent coordinate paths, each `IsBrownianReal`; `TauCeti.Probability.isBrownianVector_iff` is the roadmap's conjunction).
- `TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean` defines `TauCeti.Probability.IsBrownian W P` for `W : ℝ≥0 → Ω → E` in a real inner-product space, with `TauCeti.Probability.isBrownian_iff_isBrownianVector (b : OrthonormalBasis ι ℝ E)`: this is "the standard Brownian motion in `E`" of the Conventions, without a chosen basis.

I checked it by elaboration: with those modules imported, `upperBoxDim A = TauCeti.upperBoxDim A` and the lower one close by `rfl`, the roadmap's `IsBrownianVector P B` is equivalent to the library's by `isBrownianVector_iff`, and 2.3 elaborates as

    theorem ae_dimH_image_eq_two [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
        (hd : 2 ≤ Module.finrank ℝ E) {X : ℝ≥0 → Ω → E} (hX : TauCeti.Probability.IsBrownian X P) :
        ∀ᵐ ω ∂P, ∀ I : Set ℝ≥0, (interior I).Nonempty → dimH ((fun t => X t ω) '' I) = 2

The smallest change: import the three Tau Ceti modules in `Suggested.lean`, delete the three local definitions, and state 3.1 and 4.3 with `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim` and Layer 2 either with `TauCeti.Probability.IsBrownian X P` (then `d` is `Module.finrank ℝ E`, and the hypotheses above are the ones the probe needed) or, keeping the basis, with `TauCeti.Probability.IsBrownianVector (fun i t ω => b.repr (X t ω) i) P`. In the README, 1.1 then names these declarations instead of copying, "From Tau Ceti" lists them with the five lemmas of (M), (M) cites those lemmas, and the Scope bullets and the Conventions entry on box dimensions say that the library has them; FractalGeometry §3.3 and ProjectionsSlicesAndKakeya §§1.1–1.2 stay as they are. The description's sentence on "3 definitions are verbatim copies" and "`import Mathlib` only" follows.

## C01 — Two route steps presented as derived here are theorems of the pinned Tau Ceti

Route step (V) (line 75) constructs an everywhere continuous version with measurable evaluations by hand. `TauCeti/Probability/Process/Version.lean` has `TauCeti.Probability.exists_stronglyMeasurable_continuous_indist` (an almost surely continuous process with a.e. strongly measurable evaluations has an indistinguishable version, strongly measurable at every time and continuous on every path), and `TauCeti/Probability/BrownianMotion/Version.lean` has its Brownian case `ProbabilityTheory.IsBrownianReal.exists_stronglyMeasurable_continuous_indist`. The bullet "The Gaussian increment" of 2.2 (line 196) derives the law of `X x − X y` from the coordinates; `TauCeti.Probability.IsPreBrownian.hasLaw_sub_of_le` states it (`W t − W s` has the law of `√(t − s) · G`, `G` standard Gaussian in `E`). Citing them, as (H) now cites the Hölder theorem, would shorten both steps and keep the contract complete; the joint measurability sentence of (V) still needs `measurable_uncurry_of_continuous_of_measurable`.

## C02 — StochasticCalculus does state the bracket of an Itô integral, in prose

In "Not treated here" (line 538): "StochasticCalculus states no bracket of an Itô integral and states the Skorokhod maps in prose only". StochasticCalculus 3.3 on main states the measure identity for `Y = ∫ X dM` and calls it "the measure form of the bracket identity `⟨∫X dM⟩=∫X² d⟨M⟩`"; only its Lean file has no such statement. The sentence would be right as "StochasticCalculus states the bracket of an Itô integral (3.3) and the Skorokhod maps (6.6) in prose only". This was C01 of the previous review and stands unchanged.

## N01 — Five Mathlib names used in routes are missing from the Mathlib contract

`Real.dimH_univ_eq_finrank` ((R), 2.1), `gaussianReal_map_const_mul` and `iIndepFun_iff_map_fun_eq_pi_map` (2.2), `IsPreBrownianReal.congr` and `IndepFun.congr` (4.1) are cited in routes and `*Needs:*` lines and exist at the pin, but "From Mathlib" does not list them.

## Earlier findings

The previous review (at de93416) had no finding. Its small correction C01 (the bracket sentence) is not applied: C02 above. Its format note N01 (five Mathlib names absent from the contract) is not applied: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 copied definitions | bodies against `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim`, `TauCeti.Probability.IsBrownianVector` at the pin | both box dimensions equal by `rfl`; predicate equivalent by `isBrownianVector_iff` | duplicates of library declarations | R01 |
| (H) Hölder step | Tau Ceti statement: `γ : ℝ≥0`, `γ < 1/2`, all `T`; vector case | one null set; `‖x‖₂ ≤ Σ|xᵢ|`, constant = sum of `d` constants; `d = 0`: constant path | matches `ae_exists_holderOnWith` | none |
| (G) negative moments | `n=2, α=1`; `n=3, α=2`; `E = 0`, `α > 0, = 0, < 0` | `2^(−1/2)Γ(1/2)/Γ(1) = √(π/2)`; `2⁻¹Γ(1/2)/Γ(3/2) = 1`; `∞, 1, 0` against `α < 0` | true; `n ≥ 1` needed | none |
| (V) version | compared with `TauCeti.Probability.exists_stronglyMeasurable_continuous_indist` | library gives the same version, indistinguishable | derivation correct, duplicated | C01 |
| 2.1 uniform upper bound | `d = 0`; `d = 1, A = [0,1]`; `γ = 1/2 − 1/k`, `k ≥ 3` | point, `0 ≤ 0`; bound 2 against 1; `γ ≥ 1/6 > 0`, `dimH A/γ ↓ 2 dimH A` as `dimH A ≤ 1` | true; BP Cor. 6.4.2 p. 171 (per set, `d = 1`) | none |
| 2.2 McKean | `d=1, A=[0,1]`; `d=0`; `A = {0} ∪ {1/n}`; zero set, `d=1`; kernel | `2 ≤ 1` fails, `dimH = 1 ≠ 2`; forces `dimH A = 0`; both 0; uniform version would give `0`, not `1/2`; `r^(−α) ≤ n^(s−α) r^(−s)`, `r ≤ n` | true; BP Thm 7.1.2 p. 199, same hypotheses | none |
| 2.3 range | `d = 1`; `I = ℚ≥0 ∩ [0,1]`; `I = [0,∞)`; on `IsBrownian` | 1; countable image, 0; `2 ≤ dimH X(I) ≤ 2 dimH I ≤ 2`; probe elaborates with `finrank ≥ 2` | true; BP Thm 6.4.3 p. 172 | R01 (carrier) |
| 3.1 graph | covering count; `α = 1.2`, `3/2`; unbounded `I` | `(2n/ε)(2Cε^(γ−1)+2) ≤ 4n(C+1)ε^(γ−2)`; `0.798·6 = 4.79`, exponents `−0.7, −0.6`; `−1` diverges; box dimensions `∞` | true; BP pp. 171–174, Lemma 5.1.2 pp. 136–137 | R01 (carrier) |
| 4.1 hitting zero | `ε = a, 3a, a/3, 0`; `a = 0` | `1/2, 2/3, 1/3, 0`; `1 − (2/π)arctan√(a/ε) = (2/π)arctan√(ε/a)`; at `a = 0` probability 1, junk value 0, excluded | true; BP Exercise 6.12 | none |
| 4.2 level bound | constant; `ε = a, c = 0`; `ε = 0` | `(2√ε/√(2πa))·√(2/π) = (2/π)√(ε/a)`; `1/2 ≤ 0.637`; `0 ≤ 0` | true; BP Lemma 6.10.4 p. 185 has `C√(ε/(a+ε))` | none |
| 4.3 level sets | `m = 4`; `m = 10`; general `m`; unbounded `I` | `6.41 ≤ 7.75`, `5.08 ≤ 12`; `1 + (2/π)·62.5 = 40.8 ≤ 96`; `1 + (4/π)2^(m/2) ≤ 3·2^(m/2)`; `∞` | true; BP Lemma 6.10.5 p. 186 | R01 (carrier) |
| 4.4 record times (new route) | `y = 0`; `0 < y ≤ M T`; `T = 0`; `γ → 1/2` | first time `t` at level `y`: `t = 0`; `B s ≤ y` for `s < t` by intermediate values, so `t ∈ R`, `[0, M T] ⊆ B(R)`; `{0}`, dimension 0; `1 ≤ dimH R/γ` gives `γ ≤ dimH R` | true; BP Lemma 6.10.3 p. 184 (other proof) | none |
| 4.4 positive maximum | `a = 1/k`, `t = 1/j` | `2P{1/k ≤ B t} ↑ 2P{0 < B t} = 1`; `M` nondecreasing, so `M T > 0` for all `T > 0` | true; `measure_exists_le_ge` needs `a > 0` | none |
| Layer 1 example | `d = 2, α = 1` on `[0,1]²` | `∫∫|t−s|^(−1/2) = 8/3`, times `√(π/2)` | matches | none |
| Scope, bracket sentence | StochasticCalculus 3.3 on main | bracket identity stated in prose there | sentence inaccurate | C02 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StochasticCalculus §6.4 | yes, on main | yes: `IsBrownianVector`, same body | library has it: R01 |
| 1.1, (M), 3.1, 4.3 | FractalGeometry §2.1 | yes, on main | yes: both box dimensions, `lowerBoxDim ≤ upperBoxDim` | library has it: R01 |
| (M), 3.1, 4.3 | FractalGeometry §2.2 | yes | yes: `dimH_le_lowerBoxDim` on an `EMetricSpace` | library has it: R01 |
| (M), 3.1, 4.3 | FractalGeometry §2.4 | yes | yes: both dimensions monotone in the set | library has it: R01 |
| 2.2, 3.1 | FractalGeometry §3.3 | yes | yes: `hausdorffMeasure_eq_top_of_energy_ne_top`, `μ A ≠ 0`, `s > 0`, Borel metric space | used with `ℝ × ℝ` and `E` |
| 2.2 | ProjectionsSlicesAndKakeya §1.1 | yes | yes: `capacity s A` over probability measures with `μ Aᶜ = 0` | |
| 2.2 | ProjectionsSlicesAndKakeya §1.2 | yes | yes: `dimH_eq_iSup_capacity` for compact `K` in a finite-dimensional normed space | used with `K ⊆ ℝ` |
| Scope | StochasticCalculus §§6.1, 6.3, 6.6; YoungIntegrationAndRoughPaths 7.2 | yes | named as owners, not used | |

- Source locators checked against the text: 18 in the Bishop–Peres draft (Lemma 5.1.2; Corollaries 6.4.1, 6.4.2; Theorem 6.4.3 and both parts of its proof; Theorems 6.4.5, 6.4.6; Remark 6.4.7; (6.4.2); Theorems 6.8.2, 6.9.5; Lemmas 6.10.3–6.10.5; Theorem 6.10.6; Exercises 6.12, 7.1; Theorems 7.1.2, 7.1.5); every printed page as cited (BishopPeres lines 6108, 7548–7653, 7999, 8084–8207, 8698, 8739, 8826).
- Library declarations: 48 cited Mathlib and Tau Ceti names elaborated with `#check` at the pins, none missing; types read for the two new Tau Ceti citations (`TauCeti/Probability/BrownianMotion/Regularity.lean`, `TauCeti/Probability/BrownianMotion/Reflection.lean`), which state what the contract quotes; the pinned Tau Ceti has no Hausdorff or box dimension of a Brownian set and no zero-hitting probability.
- Cross-roadmap citations resolved on main: 10 (table above, with StochasticCalculus `brownian_lil` in the Check of 4.3).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorried data. Elaborated types compared with the README statements: no binder lost, same generality. One-tactic probe: `simp` closes neither 4.2 nor 4.4; the others were decided by reading (no dimension statement on a Brownian set exists at the pin).
- Headline theorems (range 2.3, McKean 2.1–2.2, graph 3.1, level sets 4.3, record times 4.4, hitting probability 4.1) are all stated; the docstring names none as not statable, correctly.
- Downstream use (statements from the Summary's headline list; the README names no consumer): range `dimH X(I) = 2`, 4 clauses: Brownian motion in `E` → 1.1's local copy, where the pinned `TauCeti.Probability.IsBrownian` is the provider (R01); `d ≥ 2` → hypothesis; all `I` with interior → (R); `dimH` → Mathlib.
- Downstream use: McKean, 3 clauses: closed `A` → `IsClosed`; `2 dimH A ≤ d` → hypothesis in `ℝ≥0∞`; capacitary measure → ProjectionsSlicesAndKakeya §§1.1–1.2. Graph, 4 clauses: `IsBrownianReal` → Mathlib; product metric → Conventions; box dimensions → local copies, provider `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim` (R01); boundedness → `Bornology.IsBounded`.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, LevyProcesses (main) and SelfAffineCarpets, GraphDirectedSystemsAndSchiefsTheorem (open), with a search of all open heads for dimension doubling, Brownian graph, zero-set and record-time statements; nothing shared between roadmaps: box dimensions and the energy criterion are FractalGeometry's, capacity is ProjectionsSlicesAndKakeya's, and no other roadmap states a dimension of a Brownian set. The shared objects are with the pinned Tau Ceti (R01).

Source independence: 18 locators and 5 further passages (route steps (V) and (H), the routes of 4.3 and 4.4, the module docstring) compared with 1 source, none shared beyond formulas; largest share BishopPeres, all of the README's source locators; contents compared with BishopPeres: independent (Layer 2 joins the second half of §6.4 with §7.1, Layer 3 the first half of §6.4 with §5.1, Layer 4 part of §6.10 with its own route for the record times; Layer 1 has no counterpart).

Research link: The headlines are Taylor's (1953) dimensions of the Brownian graph and range and McKean's (1955) dimension doubling, with Kaufman's (1968) uniform version and Lévy's (1940) planar measure theorem named as outside; attributions as the Bishop–Peres draft gives them in §6.4 and §7.1, which the README cites.

## Not verifiable

- The outside formalisations credited in the *Prior formalization* paragraph (formal-papers, formal-papers-2023, atlas-lean, lean-CKMA, LeanPool, lean-fractal-geometry) were not opened in this round; their file and declaration names are taken as the README gives them.
- The published Cambridge University Press edition of Bishop–Peres was not read; the README cites the 2015 draft by that draft's page numbers.

## Source issues

- **Gap** in BishopPeres at Theorem 6.4.4, printed p. 172: the source says the image of every subset of the half-line has dimension the minimum of twice its dimension and `d`; it should be noted that only closed sets of dimension at most `d/2` are proved (Theorem 7.1.2); affects nothing.

## For the human reviewers

- Scope: the equality `dimH {t | B t = 0} = 1/2` (BP Theorem 6.10.6) is excluded (README Scope, "Not treated here"); StochasticCalculus 3.3 and 6.6 state the inputs of the pathwise route in prose, not in Lean.
- Licence: the only source is the 1 December 2015 draft of Bishop–Peres on Bishop's Stony Brook course page (an author's page); the numbering of the published 2017 book was not compared.
