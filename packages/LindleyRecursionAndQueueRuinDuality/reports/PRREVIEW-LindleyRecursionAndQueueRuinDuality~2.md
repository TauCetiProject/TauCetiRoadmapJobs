# Review of LindleyRecursionAndQueueRuinDuality (pull request #3277 at a6939b1)

**Verdict:** needs changes

**Summary.** Needs changes, for one point of ownership and none of mathematics: no statement, Check or route was found false, every numerical Check was recomputed and agrees, and all nineteen source locators, Durrett's included, match the texts. The one finding is that the deterministic Lindley recursion is now also defined and owned by the open roadmap QueueingTheory, and neither text names the other; one sentence in the scope section settles it. There are no small corrections and two format notes. Left for a human: the sources are a textbook and two sets of lecture notes, and the two queueing pull requests have different authors.

## R01 (P2) — The Lindley recursion on real sequences has two owners: this roadmap and the open roadmap QueueingTheory

An implementer who reads both plans is asked twice for the same definition and the same first lemmas, under two signatures, and neither plan says which one the library should have. QueueingTheory (pull request #3913, a draft by another author, adding a new roadmap) defines in its Layer 0 (`TauCetiRoadmap/QueueingTheory/README.md`, line 21) the recursion `w₀ = c`, `wₙ₊₁ = max(0, wₙ + sₙ − uₙ)` for arbitrary real sequences `u`, `s` and an arbitrary initial value, with nonnegativity for `c ≥ 0` and monotonicity in `c`; its `Suggested.lean` (line 26) declares `lindley u s initial`; and its scope (line 107) says it "owns deterministic single-server waiting-time comparison". That recursion is `lindley c (fun n ↦ s n − u n)` of 1.1 here, and the two properties are the two bullets of 1.1. Here the scope section opens (line 501) with "This roadmap owns … the Lindley recursion on real sequences", and names QueueingModels, RandomWalkFluctuationTheory, ShotNoiseAndCampbellTheorem, ContinuousTimeMarkovChains and MarkovChainsAndRenewal as neighbours, but not QueueingTheory. The Lean names differ by namespace, so nothing clashes at elaboration; the duplication is of the object.

This roadmap is listed in the merge order and QueueingTheory is not yet, so the recursion can stay here. The smallest change is one item in "Left to other roadmaps and stated differently here" that says so: this roadmap owns the recursion in the single-increment form `lindley w ξ`, its nonnegativity, its monotonicity in `w`, the pathwise identity and the Skorokhod characterization (1.1–1.3); QueueingTheory's Layer 0 recursion in gaps and services is the case `ξ n = s n − u n`; and QueueingTheory owns what is not stated here, namely the comparison in the gaps and the service times, the FIFO construction, customer traces and Little's law. The "Boundaries" paragraph of the description would name QueueingTheory in the same way. If the author prefers the other direction, 1.1 would instead cite QueueingTheory's Layer 0 for the recursion and its two properties and keep the definition in `Suggested.lean` only as what the headline statements need.

## N01 — In the Check of 3.4 on `ξ = 1` (line 411) the set the kernel sends into `[0, 1)` is `(−∞, 0)`, not `[−1, 0)`

`max (x + 1) 0 ∈ [0, 1)` exactly when `x < 0`, so invariance gives `ν [0, 1) = ν (Iio 0) = 0`. The values and the conclusion are as written, since `ν (Iio 0) = 0` by 3.1; `ν (Iio 0)` is the step 3.1 supplies. (Carried over from the previous round; the text is unchanged.)

## N02 — Two routes use a declaration their `*Needs:*` line does not list

The route of 3.4 (b) applies 2.2 to independent, identically distributed increments, which needs Tau Ceti's `TauCeti.Probability.Exchangeable.of_iIndepFun_identDistrib` (listed in 2.3, not in 3.4); the route of 4.1 uses Mathlib's `MeasureTheory.prob_compl_eq_one_sub` (listed in 3.3, not in 4.1).

## Verified sound

Previous findings at this head: C01 (the Check on `λ ≥ μ` in 4.1) repaired, the text now reads "For `λ ≥ μ > 0` the right side is the zero measure" (line 480); N01 not changed, restated above; N02 (the unqualified Lundberg name) repaired another way: the inequality is now Tau Ceti's `TauCeti.Probability.ruinProb_le_exp`, cited with its namespace (line 422), and the local copy of `ruinProb` is gone in favour of `TauCeti.Probability.ruinProb`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 recursion `lindley` | `ξ = (1, −2, 2)`, `w = 0`, `w = 1`; `w = −1`, `n = 0` | `0, 1, 0, 2` and `1, 2, 0, 2`; Lean `norm_num [lindley]` gives `2` at `n = 3`; `lindley (−1) 0 0 = −1` by `rfl` | intended object; same object as QueueingTheory Layer 0 with `ξ = s − u` | R01 |
| 1.2 pathwise identity | all integer `ξ ∈ {−2..2}ⁿ`, `n ≤ 5`, `w ∈ {0, 1/2, 1, 3}`; `n = 0`; `w = −1` | 0 mismatches in 15 624 cases; `n = 0`: `w = max w 0`; `w = −1`: left `−1`, right `0` | true; `w ≥ 0` needed | none |
| 1.3 Skorokhod problem | `ξ = (1, −2, 2)`, `w = 0`; `ξ = 0` with `z = l = n` and with `z = l = 1` | regulator `0, 0, 1, 1 = max 0 (max (−xₖ))`; each control violates exactly the hypothesis named | true; both hypotheses needed | none |
| 2.1 law of running maximum | uniform ordering of `(−2, −1, 0, 1, 3)`; deterministic `(1, −1)`; `n = 0` | `P(W₅ > 1) = P(max > 1) = 5/8`; `> 2`: `11/24` both; deterministic: `W₂ = 0`, max `1`; `n = 0`: `0 = 0` | true; exchangeability needed | none |
| 2.2 duality | `±1`, `p = 1/3`, `n = 8`; steps `−1, 0, 2`; `ξ = 0`; null path `1, −1, 0, …` | `1003/2187 < 1/2`; `860033/1679616 < 2/3`; `P(Wₙ ≥ 0) = 1` against `ruinProb = 0`; `S₁ = 1 > 0`, `W₂ = 0` | true; strictness matters | none |
| 2.3 forgetting `W₀` | `ξ = −1`, `W₀ = 5`; `ξ = 0`, `W₀ = 1`; route step `Aₙ ⊆ Bₙ ∪ Cₙ` | `max (5 − n) 0 = 0` from `n = 5`; `P{0 < Wₙ(1)} = 1` against `0`; `W₀ + Sₙ > u ≥ Wₙ ≥ 0` | true; mean hypothesis needed | none |
| 3.1 kernel | `±1`, `p = 1/3`, geometric law; `m = 0`; `dirac (−1)` | `π{0} = (2/3)(3/4) = 1/2`; `π{j} = (1/2)^j (1/6 + 1/3)`; `lindleyKernel 0 = 0` by `simp`; `dirac 0` invariant | real body, intended object | none |
| 3.2 invariant law kept | dependent pair: `ξ₀ = −1` if `W₀ ≥ 1`, with probability `1/3` if `W₀ = 0` | `P(ξ₀ = −1) = 1/2 + 1/6 = 2/3`; `P(W₁ = 0) = 1/4 + 1/6 = 5/12 ≠ 1/2` | true; independence needed | none |
| 3.3 negative drift | steps `−1, 0, 2`; `±1`, `p = 1/3`; `u < 0` | balance: `2/9 + 1/9 = 1/3`, `2/27 + 1/27 = 1/9`, `24/162 = 4/27`; iteration `0.333333, 0.111111, 0.148148, 0.086420`; tails `2/3, 5/9, 11/27, 26/81`; `u < 0`: both `1` | true | none |
| 3.4 positive drift | `±1`, `p = 2/3`, `n = 8`; `ξ = 1` | `2006/2187`, `152/243`; `ν [0, 1) = ν (Iio 0) = 0` | true | N01, N02 |
| 4.1 M/M/1 | `λ = 1, μ = 2`; rate-`μ` variant; `λ = 0`; `λ ≥ μ > 0` | `(1/2)(e⁻²/3) + (1/2)(e⁻¹ − e⁻²/3) = e⁻¹/2`; variant `(7/9 − 1/2) e⁻² = (5/18) e⁻²`; `λ = 0`: left false, right `dirac 0`; right side `0` | true under `0 < λ < μ` | N02 |
| Layer 3 Examples (atom, exponential tail) | `±1`, `p = 1/3` | `π{0} = 1 − 1/2 = 1/2 > 0`; Lundberg hypotheses of `ruinProb_le_exp` read at the pin: measurable, i.i.d., `R ≥ 0`, integrable, `mgf ≤ 1`, every real `u` | true | none |
| `ruinProb` convention | Tau Ceti body against RuinTheory 1.1 on main | both `P {ω | ∃ n, u < ∑ i ∈ range n, Y i ω}`; `u < 0` gives `P univ` | same object | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RuinTheory §1.3 `ruinProb_eq_one` | yes, on main | yes: measurable i.i.d., `0 < ∫ Y 0`, value `1` for every real `u` | RuinTheory's `ruinProb` has the body of Tau Ceti's |
| Layer 3 Examples | RuinTheory §1.3 `ruinProb_lt_one_and_tendsto_zero` | yes, on main | yes: `∫ Y 0 < 0` gives `< 1` for `u ≥ 0`, used at `u = 0` | |
| 4.1, Layer 4 Examples | RuinTheory §4.2 `ruinProb_eq_of_exponential_claims_and_waiting_times` | yes, on main | yes: with `c = 1`, `δ = μ`, `lam = λ` the value is `(λ/μ) exp (−(μ − λ) u)`, `u ≥ 0`, under `lam < c δ` | increments there are `Z i − c * T i` |
| Layer 2 Examples | RuinTheory §1.1, Checks | yes, on main | yes: `(p/q)^(⌊u⌋ + 1)` for `u ≥ 0` | |

Downstream use: stationary law of the GI/G/1 waiting time (3.3, named in the scope section as what a consumer cites), 6 clauses: increments measurable i.i.d. → Mathlib `iIndepFun`, `IdentDistrib`; negative mean → Bochner integral; kernel → 3.1 `lindleyKernel`; invariance → Mathlib `Kernel.Invariant`; tail → Tau Ceti `ruinProb`; uniqueness → 2.3 and 3.2. Stated in `Suggested.lean`, elaborates.
Downstream use: queue–ruin duality (2.2), 4 clauses: exchangeable increments → Tau Ceti `Exchangeable`; waiting time → 1.1; ruin by time `n` → explicit event; limit → Tau Ceti `ruinProb`. Stated, elaborates.
Downstream use: M/M/1 stationary waiting time (4.1), 4 clauses: increment law → Mathlib `expMeasure`, `Measure.prod`, `Measure.map`; kernel → 3.1; candidate law → `dirac`, `expMeasure`; equivalence → 3.3 and RuinTheory 4.2. Stated, elaborates.

- Source locators checked against the text: 19 of 19. Durrett 10 (Durrett lines 15674–15685, 15858–15878, 15881–15906, 15907–15975, 15991–15999; printed pages 323, 327, 328, 329, 330 read from the running heads); Adan–Resing 7 (AdanResing lines 2209, 2211–2220, 2230, 2233–2239, 2277–2278, 2296–2300); Kevei 2 (Kevei lines 2346, 2396).
- Library declarations opened at the pins: 51 by `#check` on a separate file (Mathlib 46, Tau Ceti 5) and 7 more read in source (`ruinProb`, `ruinProb_def`, `ruinProb_le_exp`, `measure_Ioi_expMeasure`, `integral_id_expMeasure`, `integrable_pow_expMeasure`, `Exchangeable.of_iIndepFun_identDistrib`), all with the hypotheses the supplier contracts state; `expMeasure r = 0` for `r ≤ 0` is `ProbabilityTheory.expMeasure_of_nonpos` in Tau Ceti. No Lindley recursion, reflected walk or waiting-time law in either library.
- Cross-roadmap citations resolved: 4 into RuinTheory on main (table above); scope statements of QueueingModels, QueueingNetworksAndReversibility, RandomWalkFluctuationTheory (main) and ShotNoiseAndCampbellTheorem, QueueingTheory (open) read.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the targeted build passed in the automatic checks, all of which passed; `sorry` is the only warning, no `set_option`, no sorry'd data, two definitions with real bodies.
- One-tactic probe (`simp [lindley]`, `rfl`, `infer_instance`) on a separate copy of the file: none of the nine theorems closes. The eleven elaborated signatures were compared with the README statements; none differs and none lost a binder.
- No change outside the roadmap folder.

Overlap check: read QueueingTheory, SequentialAnalysis (search only), ShotNoiseAndCampbellTheorem, MarkovChainsAndRenewal, RuinTheory, QueueingModels, QueueingNetworksAndReversibility, RandomWalkFluctuationTheory; shared objects: the deterministic Lindley recursion with QueueingTheory Layer 0, owner this roadmap (it is the one in the merge order), not yet stated by either (R01); the ruin probability, owner Tau Ceti and RuinTheory 1.1, cited here. QueueingTheory excludes stationary laws, M/M/1 and Pollaczek–Khinchine; QueueingNetworksAndReversibility and QueueingModels leave Lindley's recursion and waiting-time laws outside their scope.

Source independence: 12 passages compared with 3 sources (Durrett, Adan–Resing, Kevei), none shared beyond formulas; largest share Durrett, 10 of 19 locators; contents compared with Durrett §5.8 (5.8.1 recurrence and transience, 5.8.2 stationary measures, 5.8.3 convergence theorem, 5.8.4 the queue): independent, the four layers here do not follow those subsections.

Research link: The stationary waiting time as the maximum of a negative-drift random walk is the object whose tails Kevei §11.2 treats following Foss, Korshunov and Zachary, and the input to the Pollaczek–Khinchine formulas of Adan–Resing §7.4–7.6 and Durrett, Example 5.8.15; rests on those texts and the README's scope section. No research article is cited.

## Not verifiable

- none

## Source issues

- **Misprint** in Durrett at Example 5.8.15, printed p. 329: the source says the exponential tail of the reversed increment follows from "Exercise 5.8.13"; it should be Lemma 5.8.13 (the exercises of the section stop at 5.8.7); affects nothing.

## For the human reviewers

- **Scope.** The three sources are a textbook (Durrett) and two sets of lecture notes (Adan–Resing, Kevei); 1.2, 2.1, 2.2 and 3.4 are attributed to textbook exercises, and no research article (Lindley, Loynes) is cited. The later theory named is GI/G/1 queueing and ruin theory.
- **Licence.** Durrett was read from the author's page at `sites.math.duke.edu/~rtd/PTE/PTE5_011119.pdf`; the README gives the same file under `services.math.duke.edu`. Adan–Resing and Kevei were read on their authors' pages.
- **Scope.** Pull request #3913 (QueueingTheory, a draft by another author) and this one both define the Lindley recursion; R01 asks this text to state the boundary, and the other text would need the matching citation.
