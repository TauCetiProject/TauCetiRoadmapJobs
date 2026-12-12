# Review of DimensionOfBrownianPaths (pull request #3905 at 6d614f9)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the statements are now written on Tau Ceti's `TauCeti.Probability.IsBrownian`, `TauCeti.upperBoxDim` and `TauCeti.lowerBoxDim`, and `Suggested.lean` declares no definition), and a full re-read found no false or unsupported statement: every theorem, route, Check and Bishop–Peres locator was recomputed or read at this head. There is one small correction (a misquoted signature in the Tau Ceti contract) and one format note, neither blocking. Two points are left for the human reviewers: the single source is a 2015 draft on an author's page, and the zero-set equality `1/2` is outside the roadmap.

## C01 — The contract gives `TauCeti.Probability.chiMeasure_eq_withDensity` a hypothesis it does not take

An implementer who applies the lemma as the "From Tau Ceti" list writes it (README line 715, "`TauCeti.Probability.chiMeasure_eq_withDensity (hk : 0 < k) (hs : 0 < s)`") gets an argument mismatch. At the pin, `TauCeti/Probability/Distributions/Chi/Basic.lean` states `theorem chiMeasure_eq_withDensity (hk : 0 < k) : chiMeasure k s = volume.withDensity (chiPDF k s)`, with no hypothesis on `s`. Route step (G) uses it at `s = 1` only, so nothing else changes: drop `(hs : 0 < s)` from that line.

## N01 — Two Checks use a later section that their `*Needs:*` line does not mark

The last Check of 2.2 uses 4.3 (the zero set has dimension at most `1/2`) and the last Check of 4.1 uses 4.2. Neither creates a cycle; a reader of the `*Needs:*` lines would be helped by "§4.3 (Check only)" in 2.2 and "§4.2 (Check only)" in 4.1.

## Earlier findings

The previous review (at 4042d86) had one finding, two small corrections and one format note.

- R01 (the three definitions of Layer 1 were local copies of pinned Tau Ceti declarations): repaired. Section 1.1 now reads "Nothing is defined here", `Suggested.lean` imports `TauCeti.Probability.BrownianMotion.Vector.InnerProduct` and `TauCeti.Topology.MetricSpace.BoxCountingDimension` and states Layer 2 on `TauCeti.Probability.IsBrownian X P` and Layers 3–4 on `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim`; route step (M) cites the five Tau Ceti lemmas.
- C01 (two route steps were library theorems): repaired. (V) cites `TauCeti.Probability.exists_stronglyMeasurable_continuous_indist` and its Brownian case; 2.2 cites `TauCeti.Probability.IsPreBrownian.hasLaw_sub_of_le`.
- C02 (the bracket sentence in Scope): repaired; it now reads "StochasticCalculus states the bracket of an Itô integral (3.3) and the Skorokhod maps (6.6) in prose only".
- N01 (Mathlib names missing from the contract): repaired; every library name used in a route or a `*Needs:*` line is in the contracts.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, box dimensions | `∅`; unbounded set; definition at the pin | `N(ε, ∅) = 0`, exponent `0` qualifies, dimension `0` (closes by `simp`); not totally bounded gives `⊤` (`upperBoxDim_eq_top_of_not_totallyBounded`) | as stated | none |
| (G) negative moments | `n=2, α=1`; `n=3, α=2`; `E = 0` with `α >, =, < 0` | `2^(−1/2)Γ(1/2)/Γ(1) = √(π/2)`; `2⁻¹Γ(1/2)/Γ(3/2) = 1`; `∞, 1, 0` against `α < 0` | true; `n ≥ 1` needed | C01 (contract line only) |
| (H), (V) | library types at the pin | `γ : ℝ≥0`, `γ < 1/2`, all `T`, `HolderOnWith C γ _ (Iic T)`, one null set; `Y` strongly measurable, all paths continuous, indistinguishable | match the quoted statements | none |
| Layer 1 example | `d = 2`, `α = 1` on `[0,1]²` | `2∫₀¹(1−u)u^(−1/2)du = 8/3`; times `√(π/2)` | matches BP (6.4.2) | none |
| 2.1 uniform upper bound | `d = 0`; `d = 1`, `A = [0,1]`; `γ = 1/2 − 1/k`, `k ≥ 3` | point, `0 ≤ 0`; bound `2` against `1`; `γ ≥ 1/6 > 0`, `dimH A/γ ↓ 2 dimH A` since `dimH A ≤ 1` | true | none |
| 2.2 McKean | `d=1, A=[0,1]`; `d = 0`; harmonic set; zero set with `d=1`; kernel bound | `2 ≤ 1` fails and `dimH = 1 ≠ 2`; forces `dimH A = 0`, `0 = 0`; both `0`; uniform version would give `0`; `r^(−α) ≤ n^(s−α) r^(−s)` for `r ≤ n` | true; BP Thm 7.1.2 has the same hypotheses | none |
| 2.3 range | `d = 1`; `ℚ≥0 ∩ [0,1]`; `[0, ∞)` | `1`; countable image, `0`; `2 ≤ dimH X(I) ≤ 2 dimH I ≤ 2` | true | none |
| 3.1 graph | covering count; `α = 1.2`, `3/2`; unbounded `I` | `(2n/ε)(2Cε^(γ−1)+2) ≤ 4n(C+1)ε^(γ−2)` for `ε ≤ 1 ≤ n`; `0.798·6 = 4.79`, exponents `−0.7`, `−0.6`; `−1`, divergent; box dimensions `∞` | true | none |
| 4.1 hitting zero | `ε = a, 3a, a/3, 0`; `a = 0` | `1/2, 2/3, 1/3, 0`; `1 − (2/π)arctan√(a/ε) = (2/π)arctan√(ε/a)`; at `a = 0` probability `1`, Lean value `0`, excluded by `0 < a` | true; BP Exercise 6.12 | N01 |
| 4.2 level bound | constant; `ε = a`, `c = 0`; `ε = 0` | `(2√ε/√(2πa))·√(2/π) = (2/π)√(ε/a)`; `1/2 ≤ 0.637`; `0 ≤ 0` | true | none |
| 4.3 level sets | `m = 4`; `m = 10`; general `m`; scale change; unbounded `I` | `Σ = 6.414 ≤ 7.746`, `5.08 ≤ 12`; `1 + (2/π)·62.52 = 40.8 ≤ 96`; `1 + (4/π)2^(m/2) ≤ 3·2^(m/2)`; `2^(m+1) ≤ 2n/ε`; `∞` | true | none |
| 4.4 record times | `y = 0`; `0 < y ≤ M T`; `T = 0`; window `[s, T]` | first time at level `y` is a record time, `[0, M T] ⊆ B(R)`; `1 ≤ dimH R/γ` gives `γ ≤ dimH R`; `{0}`, dimension `0`; `B < −1 < 0 ≤ M s` | true; route differs from BP Lemma 6.10.3 | none |
| 4.4 positive maximum | `a = 1/k`, `t = 1/j` | `2P{1/k ≤ B t} ↑ 2P{0 < B t} = 1` | true; reflection needs `a > 0` | none |
| Tau Ceti contract, chi density | signature at the pin | `chiMeasure_eq_withDensity (hk : 0 < k)`, no `hs` | README line misquotes | C01 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, Conventions, (M) | FractalGeometry §2.1, §2.2, §2.4 | yes, on main | yes: both box dimensions, comparison with `dimH`, monotonicity | named as the bodies Tau Ceti has; used in Tau Ceti's form |
| 2.2 Check | FractalGeometry §2.3 | yes | yes: `{0} ∪ {1/(n+1)}` has both box dimensions `1/2` | |
| 2.2, 3.1 | FractalGeometry §3.3 | yes | yes: `hausdorffMeasure_eq_top_of_energy_ne_top`, `μ A ≠ 0`, `0 < s`, Borel metric space, `μ A` outer | used on `E` and `ℝ × ℝ` |
| 2.2 | ProjectionsSlicesAndKakeya §1.1 | yes | yes: `capacity s A`, supremum over probability measures with `μ Aᶜ = 0` of the inverse energy | |
| 2.2 | ProjectionsSlicesAndKakeya §1.2 | yes | yes: `dimH_eq_iSup_capacity` for compact `K` in a finite-dimensional real normed space | used with `K ⊆ ℝ` |
| 1.1, Scope | StochasticCalculus §6.4 | yes | yes: `IsBrownianVector P B`, coordinates `IsBrownianReal` and independent paths | |
| 4.3 Check | StochasticCalculus §6.3 `brownian_lil` | yes | yes: limsup `1`, liminf `−1` at infinity | |
| Scope | StochasticCalculus §§3.3, 6.1, 6.6; YoungIntegrationAndRoughPaths 7.2 | yes | named as owners, not used; 3.3 has the bracket identity in prose, 6.6 the Skorokhod maps in prose | |

- Source locators checked against the text: 19 in the Bishop–Peres draft (Lemma 5.1.2; Corollaries 6.4.1, 6.4.2; Theorem 6.4.3 and both parts of its proof; Theorems 6.4.5, 6.4.6; Remark 6.4.7; (6.4.2); Theorems 6.8.2, 6.9.5; Proposition 6.9.6; Theorem 6.10.1; Lemmas 6.10.3–6.10.5; Theorem 6.10.6; Exercises 6.12, 7.1; Theorems 7.1.2, 7.1.5), every printed page as cited (BishopPeres lines 6108, 7548–7653, 7999, 8039, 8055, 8084–8207, 8698, 8739, 8826).
- Library declarations: 65 cited Mathlib and Tau Ceti names elaborated with `#check` at the pins, none missing; types compared with the contracts, one misquote (C01). The pinned Tau Ceti has reflection, level-hitting times and the strong Markov property (`TauCeti/Probability/BrownianMotion/`), but no dimension of a Brownian set and no window-hitting probability.
- Cross-roadmap citations resolved on main: 12 (table above). Outside credits: 12 declaration names of the *Prior formalization* paragraph found in the named files at the named commits of formal-papers, formal-papers-2023, atlas-lean, lean-CKMA, LeanPool and lean-fractal-geometry.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorried data, no definition. Elaborated types of all eight declarations compared with the README statements: no binder lost, same generality. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`): none of the eight closes.
- Headline theorems (range 2.3, doubling 2.1–2.2, graph 3.1, level sets 4.3, record times 4.4, hitting probability 4.1) are all stated; the docstring names none as not statable, correctly.
- Downstream use (statements taken from the Summary's headline list; the README names no consumer): range `dimH X(I) = 2`, 4 clauses: Brownian motion in `E` → pinned `TauCeti.Probability.IsBrownian`; `d ≥ 2` → `2 ≤ Module.finrank ℝ E`; every `I` with interior, one null set → 2.1, 2.2, (R); `dimH` → Mathlib.
- Downstream use: McKean, 3 clauses: closed `A` → `IsClosed`; `2 dimH A ≤ d` → hypothesis in `ℝ≥0∞`; capacitary measure → ProjectionsSlicesAndKakeya §§1.1–1.2 and FractalGeometry §3.3. Graph, 4 clauses: `IsBrownianReal` → Mathlib; product metric → Conventions; box dimensions → `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim`; boundedness → `Bornology.IsBounded`.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, LevyProcesses (main) and SelfAffineCarpets, GraphDirectedSystemsAndSchiefsTheorem (open), with a search of all open heads and main for dimension doubling, Brownian graph, zero-set and Brownian Hausdorff-dimension statements; nothing shared: box dimensions and the energy criterion are FractalGeometry's (and Tau Ceti's), capacity is ProjectionsSlicesAndKakeya's, and no other roadmap states a dimension of a Brownian set.

Source independence: 19 locators and 6 further passages (route steps (V) and (G), the routes of 2.2, 3.1, 4.3 and 4.4, the module docstring) compared with 1 source, none shared beyond formulas; largest share BishopPeres, all of the README's source locators; contents compared with BishopPeres: independent (Layer 2 joins the second half of §6.4 with §7.1, Layer 3 the first half of §6.4 with §5.1, Layer 4 part of §6.10 with its own routes for 4.1 and 4.4; Layer 1 has no counterpart).

Research link: The headlines are Taylor's (1953) dimensions of the Brownian graph and range and McKean's (1955) dimension doubling, with Kaufman's (1968) uniform version and Lévy's (1940) planar measure theorem named as outside; attributions as the Bishop–Peres draft gives them in §6.4 and §7.1, which the README cites.

## Not verifiable

- That the outside collections contain no further dimension statement on Brownian sets (the README's "apart from these" sentence): only the named files were opened, not the whole repositories.
- The published Cambridge University Press edition of Bishop–Peres was not read; the README cites the 2015 draft by that draft's page numbers.

## Source issues

- **Gap** in BishopPeres at Theorem 6.4.4, printed p. 172: the source says the image of every subset of the half-line has dimension the minimum of twice its dimension and `d`; it should be noted that only closed sets of dimension at most `d/2` are proved (Theorem 7.1.2); affects nothing.

## For the human reviewers

- Scope: the equality `dimH {t | B t = 0} = 1/2` (BP Theorem 6.10.6) is excluded (README Scope, "Not treated here"); StochasticCalculus 3.3 and 6.6 state the inputs of the pathwise route in prose, not in Lean.
- Licence: the only source is the 1 December 2015 draft of Bishop–Peres on Bishop's Stony Brook course page (an author's page); the numbering of the published 2017 book was not compared.
