# Review of RuntimeAnalysisOfEvolutionaryAlgorithms (pull request #2982 at 8a8da71)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. The five drift theorems were re-derived line by line with every counterexample recomputed, 2.1 was proved in Lean from the two pinned lemmas its route names, and the OneMax, random-local-search, lower-tail and LeadingOnes values were recomputed in exact rational arithmetic (116 LeadingOnes cases for `n ≤ 5`, 5115 lower-tail cases for `n ≤ 4`). There are three small corrections and three format notes, none blocking. Two questions are left to the human reviewers: the scope of the subject, and the two outside Lean libraries the README names.

## C01 — The source paragraph of 1.5 says Lengler's Theorem 18 bounds the tail "at a real time"; the theorem takes the ceiling, so its time is already an integer

In the source paragraph of 1.5 (README line 230) the theorem is described as giving "the bound at a real time `(r + log (X 0/xmin))/δ`", and the next sentence shows `e^(−r)` failing at a non-integer time. A reader concludes that the cited theorem is false as printed. It is not: Theorem 18 (p. 28, Lengler2018 lines 1219–1227) bounds `Pr[T > ⌈(r + ln(s0/smin))/δ⌉]`, and its proof fixes that integer. The README's computation (`P(T > 1/5) = 1 > e^(−1/10)` for the chain leaving `1` with probability `1/2`) is correct; it shows why the ceiling is there.

Smallest change: "with the bound at the integer time `⌈(r + log (X 0/xmin))/δ⌉`", and introduce the example as the reason the ceiling cannot be dropped. The description's list of statements wider than their sources then reads "1.5 for adapted processes and every real `δ`" in place of "1.5 in integer time for every real `δ`".

## C02 — 2.1 assumes `g` measurable and `ν` a probability measure, and uses neither; it is a rescaling of the pinned supersolution bound

`meanHittingTime_le_of_drift` carries `(hg : Measurable g)` and `[IsProbabilityMeasure ν]` (README line 279: "`g : S → ℝ≥0∞` measurable"; "let `ν` be a probability measure"). The route never uses them: `ProbabilityTheory.Kernel.meanHittingTime_dirac_le` asks nothing of `h`, `ProbabilityTheory.Kernel.meanHittingTime_eq_lintegral` holds for every measure `ν`, and `MeasureTheory.lintegral_mul_const'` needs only a finite constant. I checked this by proving the statement without both hypotheses, at the pins, in nine lines from exactly those three declarations (`rw` with the mixture formula, `lintegral_mono`, then `add_mul` and `ENNReal.mul_inv_cancel`).

Smallest change: drop "measurable" and the probability hypothesis from 2.1 (2.2 needs `Measurable f` for the target set, but not the probability measure either), or say that they are kept for uniformity. Since 2.1 is this short a corollary of the library, it would also help to say in one clause that it is the bridge in which 2.2 is used, so that an implementer does not look for more in it.

## C03 — The Mathlib contract list names three declarations no layer uses and omits one that 2.1 uses

Under "From Mathlib" (README lines 654, 664, 668), `MeasureTheory.Filtration.piLE`, `MeasureTheory.Measure.lintegral_compProd` and `measurable_of_countable` appear in no `*Needs:*` line and no route; they belong to a route of 2.1 that the text no longer has. Conversely `MeasureTheory.lintegral_mul_const'`, in the `*Needs:*` of 2.1 (line 299; `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`), is not listed. Remove the three and add the one.

## N01 — Locators into Doerr's "Probabilistic tools" give theorem numbers without pages (2.2, 3.2, 3.3, 3.4, 3.5), while the other three sources carry printed pages throughout.

## N02 — The Layer 3 section comment of `Suggested.lean` ("elitist mutation chains on bit strings; OneMax") differs from the README heading ("elitist mutation chains; OneMax and lower bounds").

## N03 — The first-step identity that the route of 3.3 derives from the shift law is already a pinned theorem: `TauCeti.Probability.lintegral_markovChainLaw_dirac_hittingAfter_of_notMem` (`TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.lean`), with `F` the indicator of `[0, t + 1]`. The route would be shorter citing it; the `*Needs:*` of 1.3 also writes `Adapted.isStoppingTime_hittingAfter` without its namespace `MeasureTheory`.

## Verified sound

| Statement | Instances tried | Values computed (claimed side / my side) | Result | Change |
|---|---|---|---|---|
| 1.1 additive upper | stay w.p. 2/3 else jump to −2; `δ = 0`, `X = 1`; three paths on `{0,2}` | bound 1, mean 3; `ofReal(1/0)=0 < ⊤`; `P(X_t=2)=11/20`, drift `18/11`, `E X0=11/10`, `P(τ=⊤)=1/10` | route re-derived; true | none |
| 1.2 additive lower | `X→0` or `2X−1`, `δ=1/2`; `δ=−1`, `X0=−1`, `τ=0`; `c<0` | drift `1/2`, bound 4, mean 2; `ofReal 1` vs 0; `c<0` forces `τ=0`, both sides 0 | true | none |
| 1.3 variable drift | start `0/1` w.p. ½, `h=1/4` below 1; `h=4` on `[1,2)`, `h 2=1`; `y<xmin`, `xmin≤y<x`, `y≥x` | RHS `1−2=−1`, mean `1/2`; bound `1/2`, mean 2; `g y ≤ g x + (y−x)/h x` in all three ranges | true; inner integral integrable | none |
| 1.4 multiplicative | `h x=δx`; jump to −1 w.p. ½; `δ=0` | `xmin/h xmin=1/δ`, integral `log(X0/xmin)/δ`; bound 1, mean 2; RHS 0, `T=⊤` | true | none |
| 1.5 tail | `δ=2`, `X=1/2`, `xmin=1`; chain `1→0` w.p. ½; `xmin=0`; `1−δ<0` step | `(1−δ)E X0=−1/2 < 0=μ`; `2^(−t) ≤ e^(−t/2)`; RHS 0 vs `μ=1`; `∫Z(t+1) ≤ 0` | true | C01 (source description) |
| 2.1 drift bound | two states `q=1/2,1/3,2/5`; `g=0`, `δ=0`; Lean proof without `hg`, without probability `ν` | `(1−q)/q+1=1/q`, means `2, 3, 5/2`; `0/0=0` vs mean `≥1`; proof elaborates | true | C02 |
| 2.2 fitness levels | LeadingOnes `n=3`, rate `1/3`; levels `0→1→{2,0}`; `p i=0`; `p i=⊤` | `345/32` vs exact `57/8`; bound 3, mean 4; RHS `⊤`; level empty | potential inequality re-derived | none |
| 3.1 definitions | `1101`, `0111`; needle `n=2`, `p=1/3`; `n=1`, `p=1`; `n=2`, `p=1` | 3, 2, 0; mean 6 with ties, 9 strict; `1/2`; one step from `00` | objects determined | none |
| 3.2 OneMax upper | `n=0..6`, every start | `n=2`: 4 (bound 6), 4 (bound 4), uniform 3; `n=3`: `189/22` (bound `99/8`), `1161/176`; equality at one zero, `n ≤ 6` | true | none |
| 3.3 lower tail | `n ≤ 3` all targets, `n=4` three targets; five objectives; rates `0,1/n,1/3,1/2,2/3,1`; `t ≤ 10` | 5115 exact cases, 0 violations; per-start bound 0 violations; `n=1,p=½`: `1−2^(−(t+1))` both sides | true | none |
| 3.4 lower bound | `n=0..6` | RHS `0,0,0,0.513,1.314,2.317,3.472`; exact OneMax means `n=3`: `6.60`; `(1−1/n)^s ≥ 2/n` for `s ≤ L` | true | none |
| 3.5 random local search | `n=1..6`, every start | `1, 3, 11/2, 25/3, 137/12, 147/10`; `n H_k` at every start; `1+kH_(k−1)=kH_k` | true | none |
| 4.1 LeadingOnes formula | `n=0..5`; ten mask laws incl. correlated, suffix, prefix, all-or-none; ties and strict | exact mean = formula in 116 of 116 cases; `n=4`: `350/27`, RLS 8; all-or-none `n ≥ 2`: `⊤` both | true | none |
| 4.2 closed form | `n=0..6`, `p=1/3,1/2,2/3` | exact mean = formula in 21 cases; `n=1`: `1/(2p)`; `n=0`: 0 | true | none |
| 4.3 rate `1/n` | `n=2..6`; `n=1` | `3, 57/8, 350/27, 10505/512, 93093/3125`; lower bound attained at `n=2`; `n=1`: `1/2 < 1` | true | none |
| Layer 4 Examples | `c=1`, `c=1.59`; `n=2` | coefficients `0.85914`, `0.77207`; saving `10.13%`; `n=2` at rate `0.795`: `3.6969 = 24100/6519` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope; supplier contracts | MarkovChainsAndRenewal, Conventions 1 | yes, on main | yes: `markovChainLaw ν κ` and the kernel `x ↦ P_x` | used through Tau Ceti only |
| Scope; supplier contracts | MarkovChainsAndRenewal §1.2 | yes, on main | yes: path-valued Markov property | used through `Measure.markovChainLaw_map_shift_iterate` |
| Scope; supplier contracts (2.1, 3.4, 3.5, 4.1) | HittingAndCoverTimes §§1.1–1.3 | yes, on main | yes: the mean, the least solution, the real linear system | pinned declarations cover the general state space of 2.1 |

- Previous review: C02 repaired ("Of the applications only the OneMax upper bound uses Layer 2"); C03 repaired (Layer 2 now has `variable {S : Type*} [MeasurableSpace S]` and uses the library's `meanHittingTime`); C01, N01, N02 not repaired, raised again above.
- Source locators checked against the text: 26 (KK2018: 11; Lengler2018: 4; DoerrTools: 5; DoerrDomination: 6), one inaccurate description (C01).
- Library declarations opened at the pin: 31, all present where cited, among them `ProbabilityTheory.Kernel.meanHittingTime`, `meanHittingTime_eq_lintegral`, `meanHittingTime_dirac_le`, `isLeast_meanHittingTime` (`TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.lean:130, 156, 297, 316`), `meanHittingTime_ne_top_and_eq_iff` (`.../LinearSystem.lean:216`), `Measure.markovChainLaw_map_shift_iterate` (`TauCeti/Probability/MarkovChain/MarkovProperty.lean:142`), `markovChainLaw_map_prefix_apply_singleton` (`TauCeti/Probability/Process/MarkovChain.lean:439`), `hittingAfter` (`Mathlib/Probability/Process/HittingTime.lean:65`), `bernoulliMeasure` (`Mathlib/Probability/Distributions/Bernoulli.lean:45`, mass `p` at the first point).
- Cross-roadmap citations resolved: 3 (table above). Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. No change outside the roadmap folder.
- Duplication by object: no drift theorem, fitness-level bound, OneMax or LeadingOnes object in the pinned Mathlib or Tau Ceti, nor in a roadmap on main or at an open head (searched "additive/multiplicative drift", "drift theorem", "fitness level", "OneMax", "LeadingOnes", "Foster", "coupon", "Lyapunov").
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. One-tactic probe (`simp`; `rfl`; `infer_instance`, `norm_num`, unfolding the mean then `simp`): none of the 14 theorems closes. Elaborated types compared with the README statements: all agree, no dropped binder. Automatic checks: all passed.
- Headline theorems (README summary): additive drift upper and lower, multiplicative drift and its tail, the OneMax bounds, the random-local-search value, the LeadingOnes formula and its rate-`1/n` bounds; all stated in `Suggested.lean`, none declared not statable.
- Pull request text: title and description agree with the head (new roadmap, 14 theorems, 7 definitions, 3 instances, both suppliers and the Tau Ceti declarations named); only the phrase of C01.

Downstream use: additive drift upper bound (1.1), 6 clauses: adapted integrable process → Mathlib `Adapted`, `Integrable`; stopping time → Mathlib `IsStoppingTime`; nonnegativity up to `τ` → hypothesis of 1.1; drift on `{t < τ}` → Mathlib `condExp`; event of `ℱ 0` → `Filtration`; mean → `lintegral` of `ENat.toENNReal`.
Downstream use: OneMax upper bound (3.2), 5 clauses: chain → 3.1 `elitistKernel`, `bitFlipMask`; rate `1/n` → `unitInterval` with `(p : ℝ) = 1 / n`; start with `k` zeros → `oneMax`; mean → Tau Ceti `Kernel.meanHittingTime`; bound → Mathlib `harmonic`, 2.2.
Downstream use: LeadingOnes formula (4.1), 4 clauses: mask law → probability measure on `Fin n → Bool`; chain → 3.1 `elitistKernel leadingOnes`; uniform start → Mathlib `uniformOn`; `q_i` and the sum in `ℝ≥0∞` → measure of an explicit set. The README names no downstream consumer; the three statements are taken from its summary.

Overlap check: read HittingAndCoverTimes, ElectricalNetworksAndRandomWalks, PopulationDynamics (main) and MetastabilityAndCapacitiesOfMarkovChains, CoverTimeBoundsByEffectiveResistance, CountableMarkovChainErgodicTheoremAndCLT (open); the mean hitting time is owned by HittingAndCoverTimes 1.1 and used here through Tau Ceti's declaration; nothing else shared.

Source independence: 14 passages compared with 4 sources, none shared; largest share KK2018, 12 of 29 locators; contents compared with KK2018: independent (1.1, 1.2, 1.3, 1.4 fall in the order of its Sections 3.1, 3.2, 4, 5, where "1.3 needs 1.1" and "1.4 needs 1.3" force the order; one theorem is taken from each, its bounded and hit-the-target variants are not, the route of 1.3 uses another potential, and 1.5 and Layers 2–4 come from elsewhere).

Research link: Layer 1 is the drift analysis of He–Yao and Hajek in the form of Kötzing–Krejca (2018), with the multiplicative tail of Doerr–Goldberg as given by Lengler (2018); Layer 4 is the exact LeadingOnes runtime of Böttcher–Doerr–Neumann and Sudholt as formulated by Doerr (2018). Rests on the README's sources, read here.

## Not verifiable

- Droste–Jansen–Wegener (OneMax domination), Böttcher–Doerr–Neumann and Sudholt (exact LeadingOnes mean): cited only through Doerr's two texts; the primary papers were not opened. The statements depending on them (3.2, 4.2) are proved in the README and were recomputed.
- The two outside Lean libraries named under "Prior formalization" were not opened; the README's description of their theorems was not checked.
- Ownership against open pull requests was checked through the roadmap search over all open heads, and by reading the scope of the six closest roadmaps, not by reading every folder.

## Source issues

- **Error** in DoerrTools at Theorem 1.9.4, printed page 37: the source says the optimum is found by time `(1−ε)(n−1) ln(n/2)` with probability at most `exp(−n^ε)`; it should be `exp(−n^ε / 2^ε)`, since each bit stays wrong with probability at least `2^(−ε) n^(−1+ε)` (at `ε = 1`, `2^(−n) > e^(−n)`); affects nothing.
- **Gap** in DoerrDomination at Theorem 3, printed page 9: the source says the formula holds for every (1+1) algorithm of its Algorithm 1; it should be restricted to mutations whose changed bits are independent of the parent's later bits, as its proof assumes; affects nothing.
- **Misprint** in DoerrDomination at Theorem 3, printed page 9: the source says the reciprocal is read as infinite when `p_i = 0`; it should be `q_i = 0`; affects nothing.
- **Misprint** in DoerrDomination at Section 2.3, printed page 8: the source says LeadingOnes is the minimum of the indices `i` whose first `i` bits are ones; it should be the maximum; affects nothing.
- **Misprint** in DoerrDomination at the bullet on the (1 + 1) EA after Corollary 4, printed page 12: the source says the fitness-dependent rate gives `(e/4) n² ≈ 0.77 n²`; it should be `≈ 0.68 n²`; affects nothing.
- **Error** in DoerrDomination at Section 2.3, printed page 8: the source says rate `1.59/n` makes the runtime smaller by 16%; it should be about 10%, from its own leading coefficients `0.86` and `0.77` on page 12 (exactly `0.85914` and `0.77207`); affects nothing.

## For the human reviewers

- Scope: the subject is runtime analysis of randomized search heuristics (theory of evolutionary computation); the README's four sources (References, README lines 713–723) are cited in their arXiv versions only, with no journal or book venue given.
- Licence: the README (lines 629–638) names two Apache-2.0 Lean libraries, ECRuntime and its extract in lean-pool, with theorems matching 3.5 and 4.2; their files were not opened here, and the declaration names in `Suggested.lean` differ from the two names the README quotes.
