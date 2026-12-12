# Review of HopfieldModelThermodynamics (pull request #3007 at 4109904)

**Verdict:** accepted

**Summary.** Accepted: every statement was recomputed at its degenerate parameters, the seven sampled targets were read against Barra–Bernacchia–Santucci–Contucci, Bovier–Gayrard and Levin–Peres at their locators, and the move from copied definitions to the Tau Ceti declarations (large deviation principles as `TauCeti.Probability.HasLDP`, Glauber dynamics, mixing times, Curie–Weiss objects) changes no statement; no finding. There are three small corrections and three format notes, none blocking; the three corrections and two of the notes were raised at the previous head and the passage they concern (*Prior formalization*) is unchanged. Four facts are recorded for the human reviewers.

## C01 — Two correspondences in the 1.1 bullet of *Prior formalization* hold only with a qualifier the bullet omits

A reader who wants to reuse the SpinGlass theorems for 1.1 is told the match is closer than it is. Both points follow from the README's own text.

In the bullet for 1.1 (README lines 647–656), "summed over `σ` this is the total weight of the first clause": the identity quoted just before it integrates against the standard Gaussian `γ`, a probability measure, so its sum over `σ` is `Σ_σ exp(−H(σ))`, which the lead paragraph identifies with `hopfieldPartition ξ β`. The total weight of the first clause of 1.1 is taken against Lebesgue measure and is `(2π)^{P/2} hopfieldPartition ξ β`. For `N = 2`, `P = 1`, `ξ = (1, 1)`, `β = 1` the two numbers are `2e + 2 ≈ 7.44` and `√(2π)(2e + 2) ≈ 18.64` (the value of the first Check of 1.1).

In the same bullet, "Up to the scaling `z ↦ √(βN) z`, that convolution is the hidden marginal of the fourth clause": the density displayed there, `exp ψ(z)` with `ψ(z) = −(Nβ/2)‖z‖² + Σ_i log cosh(β η_i·z + h)`, carries the field `h`; the fourth clause of 1.1 has none, and the scaling is invertible only for `β > 0` and `N ≥ 1`. The next bullet does say "At `h = 0`".

The smallest change: "summed over `σ` and multiplied by `(2π)^{P/2}` this is the total weight of the first clause", and "At `h = 0` and for `β > 0`, up to the scaling …".

## C02 — In the lead paragraph of *Prior formalization*, `hopfieldEnergy` in code font is SpinGlass's energy, not the declaration of that name in this roadmap

A name of this roadmap's own in code font is read as the declaration of `Suggested.lean`, and this roadmap declares `hopfieldEnergy`. The sentence "the energy `hopfieldEnergy` has Gibbs weight `exp((βN/2)‖m(σ)‖²)`" (README lines 642–643) is false of this roadmap's declaration: by the Conventions, `hopfieldEnergy (hebb ξ) 0 x = PN/2 − ½ Σ_μ (Σ_i ξ^μ_i σ_i)²`, with no `β` and no `1/N` inside, and its Gibbs law is taken at `β/N`. The sentence is about the SpinGlass object of the same name. Writing it without code font, as the other SpinGlass names of the passage are written ("its energy, also called hopfieldEnergy there, with `β` and `N` inside: `−(βN/2)‖m(σ)‖²`"), removes the ambiguity.

## C03 — The pull request's description does not mention the *Prior formalization* passage

The description's **Prior work** section ends "No outside formalisation was used", which the README confirms ("Nothing in this roadmap's files was taken from these repositories"), but a reader of the description does not learn that the README's scope section records that the identity of 1.1 and ingredients of the routes of 2.1 and 2.2 are proved, in Talagrand's normalisation, in an outside Lean repository. One sentence would do: "The README's scope section records prior formalization: SpinGlass (M. Cipollina) proves the identity of 1.1 and ingredients of 2.1–2.2 in Talagrand's normalisation; HopfieldNet2 and MCMC prove convergence of the samplers without mixing-time bounds."

## N01 — One sentence of *Prior formalization* is time-bound

"The author states that the Hopfield material is being formalized there" (README lines 673–674) reports an intention, not a fact a reader can check at the commits the passage pins, and it will date. It would be dropped; the commit-pinned facts around it are fine as they stand.

## N02 — Talagrand's book is cited by locator but has no entry under References

*Prior formalization* cites Talagrand Vol. I §4.2–4.3, Lemma 4.2.1 and Theorem 4.3.2 and Vol. II Theorem 10.3.1. An entry (M. Talagrand, *Mean Field Models for Spin Glasses*, Vols. I–II, Springer, 2011), marked as cited through the repository's own locators, would let a reader find it.

## N03 — The docstring of `overlapRate` names a larger set than the README does

The docstring (`Suggested.lean`, line 225) says the rate is `⊤` off the convex hull of the column-type spin vectors; the route of 3.1 proves the sharper statement that it is `⊤` off `Z_ν = {Σ_η ν(η) a_η spinVec η | a_η ∈ [−1, 1]}`. For uniform types and `P = 2` the hull is the square `[−1, 1]²` and `Z_ν` is the diamond `|m_1| + |m_2| ≤ 1`. The docstring is true (`Z_ν` lies in the hull); naming `Z_ν` would make the two texts agree.

## Previous findings

The previous review (of ff40931) had no finding. Its three small corrections and two format notes all concern the *Prior formalization* passage, which this head does not change:

- C01 (qualifiers in the 1.1 bullet) — not repaired: "summed over `σ` this is the total weight of the first clause" and "Up to the scaling `z ↦ √(βN) z`, that convolution is the hidden marginal of the fourth clause" stand. Raised again as C01.
- C02 (`hopfieldEnergy` in code font) — not repaired: "the energy `hopfieldEnergy` has Gibbs weight `exp((βN/2)‖m(σ)‖²)`" stands. Raised again as C02.
- C03 (description) — not repaired: the description still ends its prior-work section with "No outside formalisation was used" and no mention of the passage. Raised again as C03.
- N01 (time-bound sentence) — not repaired; N01 above. N02 (Talagrand under References) — not repaired; N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `gaussBinaryLaw_hubbardStratonovich`, total weight | `N=2,P=1,ξ=(1,1)`; `N=0`; `P=0`; `β<0` | `Z=2e^β+2`, weight `√(2π)Z`; `N=0`: both sides `(2π)^{P/2}`; `P=0`: both `2^N`; `β=−1`: aligned mass `e^{−1}/(2e^{−1}+2) ≠ 1/4` | true for `β ≥ 0`; hypothesis needed |
| 1.1 decompositions and hidden marginal | completing the square; `N=1,P=1` | weight `= e^{‖a‖²/2}e^{−‖z−a‖²/2}`, `‖a‖²/2 = βN‖m‖²/2`; Gibbs weight at `β/N` is `e^{−βP/2}e^{βN‖m‖²/2}`; `P(σ=1|z) = (1+tanh(√β z))/2` | true; BBSC (2)–(5), (9)–(11) match after `z ↦ √β z` |
| 2.1 lower half `pressureFunctional_columnFreq_le_log_div` | `N=1,P=1`; `N=0`; `β=−1` | `log2+log cosh(βm)−βm²/2 ≤ log2+β/2`; `N=0`: `log 2 ≰ 0`; `β=−1`: `log2−½ < log2` | true; `Nonempty` and `0 ≤ β` both in the Lean signature |
| 2.1 upper half `exists_log_hopfieldPartition_div_le` | `N=1,P=1,m=1`; `N=0`; any sign of `β` | `e^β ≤ e^β+e^{−β}`; `N=0`: `0 ≤ log 2` at `m=0`; group count `≤ (N+1)^P`, each `≤ e^{NΦ(m)}` | true for every real `β` |
| 2.1 limit `tendsto_log_hopfieldPartition_div` | `β=0`; `P=0`; `P=1,β=−1` | `β=0`: `log 2` both sides; `P=0`: `2^N`, `log 2`; `β=−1`: `⨆ = 0` junk vs `≥ log2−½ ≈ 0.193` | true for `β ≥ 0`; fails for `β<0` as the Check says |
| 2.2 `pressureFunctional_le_pressure` | Jensen for `log cosh(β√t)`; two equal patterns; `P=0` with `λ<0`; `β=0` | `Φ−log2 ≤ log cosh(bu)−bu²/2`, `b=βλ`, `u=‖m‖/√λ`; `λ=2`: `sup = pressure(2β)`; `P=0`: `log2 ≤ pressure(b,0)` for all real `b` | true; `λ ≥ 1` when `P ≥ 1` |
| 2.2 `isMaxOn_pressureFunctional_uniform_iff` | `P=2,3`, `β=1.2,1.5,3` numerically; mixed state `(u,u)` | `Φ(m*e_1) = pressure β 0` to `1e−10` (0.71725, 0.80834, 1.50251); random search never exceeds; `2·4^k < 8^k`, `k ≥ 2` | true; `P ≥ 1`, `β>1` needed |
| 3.1 `overlapRate`, `hasLDP_overlap` | `P=1`; `P=0`; `β=0`; `N=0` term; off `Z_ν` | `P=1`: `freeEnergy β m + pressure β 0`; `P=0`: rate `0`; off `Z_ν`: `⊤−r+s = ⊤` with `s ≥ 0`; inverse speed `0` at `N=0` only | true; Gärtner–Ellis and tilting hypotheses met (`F = (β/2)min(‖m‖²,P)` bounded) |
| 3.1 translation to `HasLDP` | definitions side by side | both: l.s.c., `limsup ε log μ(F) ≤ −inf_F I`, `−inf_U I ≤ liminf`; `ε_N = (N:ℝ≥0)⁻¹` equals `(a N)⁻¹` for `a N = N ≥ 0` | same predicate |
| 3.2 `setOf_overlapRate_eq_zero` | Fenchel–Young at `(βy,y)`; `β=0`; `P=0` | `J(y) ≥ log2−Φ(y)`, equality at `∇Λ(βm)=m`; `β=0`: zeros `{0}` vs all maximisers; `P=0`: set empty, `0 ≤ e^{−cN}` | true for `β>0`; decay lemma gives `exp(−c/ε_N) = e^{−cN}` |
| 4.1 `exp_le_mixingTime_glauber_hopfieldLaw` | cone `U`; `β=0`; `P=0` | `μ(A) ≤ ½` by flip; `dist(m*e_0,Uᶜ) = m*/√2`; `Φ(A) ≤ e^{−cN/2}`; `d(t) ≥ ½−te^{−cN/2}` | true; LPW 15.4(ii) is the `P=1` case |
| 4.2 `glauber_gibbs_ising_fastMixing`, first clause | `N=2`, `tanh(βa)=½`, exact rational chain; `N=1`; `ε ≥ N`; `N=0` | `d(0)=7/8`, `d(t)=½(¾)^t` for `t=1..5`; bound `2(¾)^t`; `t_mix(¼)=3 ≤ 9`; `N=1,c=1`: `d(t)=0`, `t ≥ 1` | true; contraction `1−c/N` uses `|tanh(a+b)−tanh(a−b)|/2 ≤ tanh|b|` |
| 4.2 Hebbian clause | `|hebb_ij| ≤ P`; `P=0`; `P=2` example | sum `≤ (N−1)tanh(|β|P/N) ≤ |β|P`; `P=0`: `c=1`; `P=2`: in-class weight `±2`, across `0`, sum `≤ 2|β|(k−1)/N` | true; instance of the first clause at `β/N` |
| C01: summed identity vs first clause | `N=2,P=1,ξ=(1,1),β=1` | `Σ_σ exp(−H) = 2e+2 = 7.437`; total weight `√(2π)·7.437 = 18.64` | factor `(2π)^{P/2}` unstated |
| C02: `hopfieldEnergy` here vs the sentence | Conventions | here `PN/2 − ½Σ_μ(Σ_iξσ)²`, Gibbs at `β/N`; sentence: weight `exp((βN/2)‖m‖²)` directly | name denotes two objects |
| N03: domain of the rate | uniform, `P=2` | hull: square `[−1,1]²`; `Z_ν`: diamond `|m_1|+|m_2| ≤ 1` | docstring true, less sharp |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HopfieldNetworks §1.1 | yes (open head) | yes | `hopfieldEnergy`, identical body |
| 1.1 | HopfieldNetworks §4.1 | yes (open head) | yes | `hebb`, identical body, zero diagonal |
| 1.1 | SimulatedAnnealing §3.1 | yes (main) | yes | Gibbs law `∝ exp(−βU)`; `TauCeti.gibbs` |
| 1.1 | QuantumOptimization §1.1 | yes (main) | yes | `spin`, `ising` over ordered pairs |
| Layer 1 Examples | CurieWeissModel §§1.1, 3.1, 4.1, 4.2, 5.1 | yes (main) | yes | `curieWeiss N β 0 ∝ exp(βM²/2N)`; partition functions agree |
| 2.2 | CurieWeissModel §§1.2, 2.1, 2.2 | yes (main) | yes | pressure, `m*`, solutions of `tanh(βm)=m` |
| 3.1 | LargeDeviations §§1.1, 4.1 | yes (main) | yes | good rates, `legendreRate` |
| 3.1 | LargeDeviations §2.4 | yes (main) | yes | bounded continuous `F`, probability measures, `a → ∞` |
| 3.1 | LargeDeviations §5.3 | yes (main) | yes | `0` interior, steep form with empty frontier, l.s.c. |
| 3.1 | RandomMatrices §9.1 | yes (main) | yes | the principle at speed `a` |
| 4.1 | MarkovChainMixing §§1.2, 1.3, 3.1, 6.1 | yes (main) | yes | `d(t) ≥ 1 − tΦ(A) − π(A)` for `π(A)>0` |
| 4.2 | MarkovChainMixing §§1.2, 1.3, 4.1, 6.1 | yes (main) | yes | Markovian couplings, coupling bound |
| 4.2 Checks | GlauberDynamicsOfTheIsingModel §§3.1, 3.2 | yes (main) | yes | same `d(t)` and `t_mix` bounds, `c = 1 − Δ tanh β` |
| Scope | HopfieldNetworks §4.2; MarkovChainMixing §5.3; GlauberDynamicsOfTheIsingModel §1.2 | yes | yes | named only |

- Source locators checked against the text: 13 (BBSC (2)–(3) p. 3, (4)–(5) p. 4, (9)–(11) p. 6; Bovier–Gayrard p. 3, §3.1 (3.1)–(3.2) p. 18, (5.14) p. 36, (6.4) and (6.7) p. 40, Lemma 6.3 and Proposition 6.4 p. 43; LPW Theorem 15.1 pp. 215–216, Theorem 15.4 p. 218); all agree, with printed page numbers.
- Library declarations opened at the pins: 32 named in the README resolve (elaborated with `#check`); definitions read in `TauCeti/Probability/LargeDeviations/Basic.lean`, `RateFunction.lean`, `LegendreRate.lean`, `TauCeti/Probability/Kernel/Glauber.lean`, `TauCeti/Probability/MarkovChain/Mixing.lean`, `Bottleneck.lean`, `Coupling/Mixing.lean`, `TauCeti/Probability/CurieWeiss/FreeEnergy.lean`, `MeanFieldEquation.lean`, `TauCeti/Analysis/Convex/Conjugate.lean`, and Mathlib's `tvDist`.
- Cross-roadmap citations resolved: 14 rows above; `TauCetiRoadmap.LargeDeviations.LargeDeviationPrinciple.tilted`, `gartnerEllis`, `IsEssentiallySmoothSteep` and the two GlauberDynamicsOfTheIsingModel names are declared in those roadmaps' Lean files on main.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. Signatures compared with the README, all 26; `hebb` does not mention `Fintype ι`, which its type does not need. One-tactic probes (`simp`, `rfl`, `infer_instance`, `exact?`) close none of the ten theorems.
- Headline theorems: Hubbard–Stratonovich, the sandwich (two halves) and its limit, the Curie–Weiss bound, the Mattis states, the overlap principle, zeros and concentration, slow mixing, fast mixing; all ten are stated.
- Downstream use: the free energy and its maximisers (Summary; description), 5 clauses: Hopfield partition function → 1.1; column frequencies and `Φ_ν` → 2.1; convergence `ν_N → ν` → hypothesis of 2.1; Curie–Weiss pressure and `m*` → `TauCeti.CurieWeiss`; Mattis states → 2.2.
- Downstream use: the overlap principle and slow mixing, 6 clauses: overlap laws → 1.1; `HasLDP`, good rate → Tau Ceti; rate → 3.1; zeros → 3.2; Glauber dynamics and `t_mix` → Tau Ceti (MarkovChainMixing 1.3, 6.1); bottleneck → MarkovChainMixing 3.1.

Overlap check: read CurieWeissModel, GlauberDynamicsOfTheIsingModel, RestrictedBoltzmannMachines, HopfieldNetworks, MeanFieldAndBeliefPropagation, LargeDeviations, MarkovChainMixing; the one-pattern model is owned by CurieWeissModel (cited through the gauge, not restated); fast mixing on graphs is owned by GlauberDynamicsOfTheIsingModel 3.1 (4.2 here is the real-coupling statement and recovers it as a Check); binary hidden units are owned by RestrictedBoltzmannMachines and Gaussian hidden units here; the Hopfield energy and Hebbian weights are owned by HopfieldNetworks and copied with the owner named; nothing else shared.

Source independence: 8 passages compared with 3 sources (1.1 and the Conventions with BBSC; 2.1, 3.1 and the two statements of 2.2 with Bovier–Gayrard; 4.1 and 4.2 with LPW), none shared beyond formulas; largest share Bovier–Gayrard, 6 of 12 locator groups; contents compared with Bovier–Gayrard (its sections on random mean-field models, large deviation estimates, random matrices, induced measures, global and local estimates): independent. Talagrand's book could not be read.

Research link: Layers 1–3 give, for a fixed number of patterns and deterministic column laws, the free energy, Mattis states and overlap large deviations that Bovier–Gayrard (1996) treat for random patterns; Layer 4 extends Levin–Peres (2017), Theorems 15.1 and 15.4, to Hebbian and real couplings. Rests on the README's citations and the three texts read.

## Not verifiable

- Talagrand, *Mean Field Models for Spin Glasses*, the locators of *Prior formalization*: the book is behind a paywall.
- The outside repositories named in *Prior formalization* (SpinGlass, HopfieldNet2, MCMC) were not opened again this round; the passage is unchanged since the head at which the previous review read them at the commits it names.

Automatic checks set aside as false positives: the report that the tilting theorem of LargeDeviations, named with a dot inside its last component, is declared nowhere; it is declared in that roadmap's Lean file on main.

## Source issues

- none

## For the human reviewers

- **Scope.** By the description's account, the routes of 2.1, 2.2, 3.1, 3.2, 4.1 (for `P ≥ 2`) and 4.2 (real couplings) are the author's proofs, not found in the cited sources in this form; each was recomputed here by hand and, for 2.2 and 4.2, numerically.
- **Licence.** LPW was read from the copy on David Levin's own page, an author's page; the README cites it as "the edition made available by the authors".
- **Licence.** The README names three outside Lean repositories (SpinGlass and MCMC, Apache-2.0 as stated; HopfieldNet2, licence not stated) and says nothing was taken; only the name `hopfieldEnergy` coincides, with a different signature.
- **Not tested.** HopfieldNetworks, whose two definitions are copied, is still an open pull request by the same author; the description lists it as merging first.
