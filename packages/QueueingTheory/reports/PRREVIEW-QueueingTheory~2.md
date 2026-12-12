# Review of QueueingTheory (pull request #3913 at c00a042)

**Verdict:** needs changes

**Summary.** Changes are still needed: the three findings of the previous review (all P2) stand, because the files are exactly as that review read them; only the pull request's description was rewritten. The description now describes a roadmap that was not pushed: a two-hypothesis Little theorem, Tau Ceti's renewal library and LindleyRecursionAndQueueRuinDuality as suppliers, and M/M/1 sojourn targets, none of which is in the README or `Suggested.lean` at this head. There are three small corrections and three format notes; the human reviewers have the same three questions as before.

## R01 (P2) — The limiting Little theorem still assumes `R(T)/T → 0`, which follows from `λ_T → λ` and `W_T → W`

Layer 4 says "assume exactly `λ_T → λ`, `W_T → W` and `R(T)/T → 0`" and "Require the boundary limit explicitly" (README lines 92 and 94), and `little_law` and `little_law_ae` carry the hypothesis `hr` (`Suggested.lean` lines 89 and 182). With it the headline asks for nothing beyond the finite identity: on a scratch copy at this head, `little_law` closes from `little_law_finite` by `(ha.mul hw).sub hr`, `sub_zero`, `Tendsto.congr'` and `eventually_ge_atTop 0`, with no error. The description says the main theorem "assumes only convergence of the arrival rate and the arrival-cohort mean complete sojourn; it derives the vanishing residual correction"; that is the right theorem, and it is not the one in the files.

The hypothesis is redundant for every trace of Layer 1. If `λ = 0`: `0 ≤ L_T = λ_T W_T − R(T)/T` and `R(T) ≥ 0` give `0 ≤ R(T)/T ≤ λ_T W_T → 0`. If `λ > 0`: put `V_m = ∑_{k<m} v_k`, so `S(T) = V_{A(T)}`. Consecutive values `m' < m''` of `A` have `m''/m' → 1` and `V` is nondecreasing, so `V_m/m → W` along all `m`, hence `v_k/k → 0`. Fix `ε > 0` and `λ' > λ`; for large `T`, `A(T) ≤ λ'T` and `v_k ≤ εk` for `k ≥ K`. Each customer `K ≤ k < A(T(1 − ελ'))` has `d_k ≤ T(1 − ελ') + ελ'T = T`, so `∫_{[0,T)} N ≥ V_{A(T(1−ελ'))} − V_K`, and `liminf L_T ≥ λW(1 − ελ')` while `L_T ≤ S(T)/T → λW`. So `L_T → λW` and `R(T)/T → 0`.

The smallest change: drop `hr` from `little_law` and `little_law_ae`, state the two hypotheses in Layer 4 with "the residual term then tends to zero" in the conclusion (the three-hypothesis form may stay as a lemma on the way), and delete "Require the boundary limit explicitly". The two-hypothesis statement, with the residual limit as a second conjunct, elaborates against the file's own definitions.

## R02 (P2) — The arrival times and arrival counts of Layers 2 and 3 are in the pinned Tau Ceti and are still built again here

The description says "Tau Ceti's renewal library supplies partial-sum arrivals and counts", but the README names Mathlib as its only supplier, says of renewal "No result from either roadmap is required, and the present roadmap's arrival counts are constructed directly" (line 109), and `Suggested.lean` defines `QueueInput.arrivalTime` and `QueueInput.arrivalCount` afresh with no `TauCeti` import. At the pin, `TauCeti/Probability/Renewal/Basic.lean` has `TauCeti.Probability.arrival T n ω = ∑ i ∈ Finset.range n, T i ω` and `renewalCount` for any `T : ℕ → Ω → ℝ≥0`, with `monotone_arrival`, `measurable_arrival`, `measurable_renewalCount`, `natCast_le_renewalCount_iff` and `tendsto_arrival_atTop_iff`, none assuming independence; `TauCeti/Probability/Renewal/Count.lean` adds `renewalCountNat`, `le_renewalCountNat_iff` and `measurable_renewalCountNat`.

The smallest change: add a `### From Tau Ceti` subsection citing these, state Layer 2's arrival times and Layer 3's arrival count through them (`A(T) = renewalCount + 1`, since customer zero is counted), or keep the real-valued variant and say in one clause how it differs (gaps in `ℝ`, nonnegative only almost surely); correct line 109 accordingly. The deterministic count of Layer 1 stays this roadmap's own.

## R03 (P2) — The Lindley recursion, its nonnegativity and its monotonicity in the initial value are still stated here as this roadmap's own, though LindleyRecursionAndQueueRuinDuality owns them

The description says that roadmap "supplies the shared Lindley recursion", but Layer 0 defines the recursion and asks for "nonnegativity when `c ≥ 0`, monotonicity in `c`" with no citation (README lines 23–29), the scope section claims them, and `Suggested.lean` declares its own `lindley`. LindleyRecursionAndQueueRuinDuality 1.1 (an open pull request adding a new roadmap) defines `lindley w ξ`, proves both facts, and its scope section now records the split: it owns the one-increment recursion with these two facts, and this roadmap owns the joint comparison in gaps, services and initial value, the bound `w_n ≤ ∑_{i<n} s_i`, the FIFO queue, traces and Little's law. The recursion here is `lindley c (fun n ↦ s n − u n)` there.

The smallest change: in Layer 0 cite LindleyRecursionAndQueueRuinDuality 1.1 for the recursion, nonnegativity and monotonicity in the initial value, say that the two-sequence form is that recursion at `ξ = s − u`, and keep the joint comparison, the bound and the vanishing when `s_n ≤ u_n` as targets; list that roadmap under the supplier contracts and in the scope paragraph.

## C01 — The description describes a roadmap other than the one at this head

Four of its sentences are contradicted by the files. (a) "Its main theorem assumes only convergence of the arrival rate and the arrival-cohort mean complete sojourn": the head has three hypotheses (R01). (b) "Tau Ceti's renewal library supplies partial-sum arrivals and counts, and PR #3277 supplies the shared Lindley recursion and the waiting-tail result used by the M/M/1 sojourn application": the README names neither as a supplier (R02, R03) and has no M/M/1 application. (c) "The M/M/1 targets concern the physical queue and customer-indexed transient and limiting sojourn laws": README line 109 excludes "M/M/1 and M/G/1 distribution formulas" and says there are no targets in those topics; no declaration of `Suggested.lean` mentions an exponential law. (d) "The final scope edit removes the equilibrium-law targets from the suggested interface; no Lean rebuild was run after that edit": the pull request has one commit, whose file never held such targets, and that file elaborates.

If the revised files exist, push them; the description then needs a rebuild reported for the pushed head. If the head is meant to stay, the description should say what it has: the three-hypothesis conditional theorem, Mathlib as the only supplier, no M/M/1 target.

## C02 — No statement carries a locator into a source

As before: the two papers are cited as whole articles, so no target can be matched to a published statement. Give the equation of Lindley's paper for Layer 0 (or cite it through LindleyRecursionAndQueueRuinDuality 1.1, which gives locators) and, for the two-hypothesis theorem, a source that states it with its theorem number.

## C03 — Three targets ask an implementer for nothing

As before: `serviceStart_succ` holds for all real inputs (after unfolding it is `a + u + max(0, x − u) = max(a + u, a + x)`); "prove that it is a probability measure" for the law of `w_n` is Mathlib's instance for the image of a probability measure; the "identification form" of Layer 4 is the limit theorem with uniqueness of limits. Mark them as sanity checks, or state `serviceStart_succ` together with `a_n ≤ b_n ≤ d_n ≤ b_{n+1}`, which does need the physical event.

## N01 — Mathematics is written with TeX delimiters throughout

Lines 12–18, 23–31, 37–43, 51–58, 78–92 and the worked examples use `$…$` and `$$…$$`; the house style is Unicode, in code spans where ASCII is needed.

## N02 — Form of the Lean file

Most definitions have no docstring; the declared names (`lindley`, `CustomerPath`, `QueueInput`, …) appear nowhere in the README; the count specification is for `T ≥ 0` in the README and for every real `T` in Lean (both true; use one).

## N03 — Process narrative in the README, and no numbered targets

"this proposal", "a prototype's spelling", the "Prototype provenance" entry and "Place implementations under …" describe the contribution, not the mathematics; the layers have no `### k.n` subsections, so no target can be cited by number.

## Previous findings

- R01 — not repaired: README line 92 still reads "assume exactly … `R(T)/T → 0`"; `little_law` and `little_law_ae` still carry `hr`. Only the description states the two-hypothesis theorem.
- R02 — not repaired: no `From Tau Ceti` subsection, no `TauCeti` import; line 109 still says the arrival counts "are constructed directly". Only the description names the renewal library.
- R03 — not repaired: Layer 0 still defines the recursion and claims nonnegativity and monotonicity in `c` with no citation. Only the description names the other roadmap.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `little_law` (README Layer 4, line 92) | scratch proof from `little_law_finite`; λ=0; λ>0 | closes in five lines; λ=0: `0 ≤ R/T ≤ λ_T W_T → 0`; λ>0: `liminf L_T ≥ λW(1−ελ')`, `L_T ≤ S/T → λW` | true; `hr` redundant | R01 |
| Two-hypothesis form with `R(T)/T → 0` in the conclusion | scratch statement on the file's definitions | elaborates, `sorry` only | statable | R01 |
| Arrival time and count (Layers 2–3) | Tau Ceti at the pin | `arrival T n = ∑_{i<n} T i`, `arrival T 0 = 0`; `n ≤ N(t) ⇔ arrival n ≤ t`; here `A = N + 1` | duplicated | R02 |
| Lindley recursion (Layer 0) | other roadmap's 1.1 at its head; n=1 | here `max(0, c+s₀−u₀)`; there `max(c+ξ₀, 0)` with `ξ = s−u`: equal | same function, two owners | R03 |
| `serviceStart_succ` | `simp` with the definitions | residual goal `a+u+max(0, w+s−u) = max(a+u, a+w+s)`, no hypothesis used | true unconditionally | C03 |
| Description: "M/M/1 targets" | search of README and Lean file | README line 109 excludes them; 0 declarations with an exponential law | contradicted | C01 |

The rows for the untouched statements stand as in the previous review, of `c00a042`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| description, paragraph 2 | LindleyRecursionAndQueueRuinDuality 1.1 (recursion) | yes, at its open head | yes: recursion, nonnegativity, monotonicity in `w` | the README does not cite it (R03) |
| description, paragraph 2 | LindleyRecursionAndQueueRuinDuality 4.1 (waiting tail) | yes, at its open head | states the M/M/1 stationary tail | nothing at this head uses it (C01) |
| description, paragraph 2 | Tau Ceti renewal library | yes, at the pin | yes: partial-sum arrivals, counts, measurability | the README does not cite it (R02) |

- Source locators checked against the text: 0 (the README has none; the seeded sample found no numbered target).
- Library declarations opened at the pin: `TauCeti/Probability/Renewal/Basic.lean` (`arrival`, `arrival_zero`, `monotone_arrival`, `measurable_arrival`, `renewalCount`, `measurable_renewalCount`, `natCast_le_renewalCount_iff`, `tendsto_arrival_atTop_iff`), `TauCeti/Probability/Renewal/Count.lean` (`renewalCountNat`, `le_renewalCountNat_iff`, `measurable_renewalCountNat`).
- Cross-roadmap citations resolved: LindleyRecursionAndQueueRuinDuality conventions, 1.1, 4.1 and scope at its open head; MarkovChainsAndRenewal and ContinuousTimeMarkovChains on main (scope boundaries only).
- Elaboration: `lake env lean` on `Suggested.lean` gives eleven `sorry` warnings and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Automatic checks: TeX delimiters and the missing numbered targets are real and are N01 and N03.
- The live pull request was read: one commit, head `c00a042`, three files; the description is the one reviewed here.

Overlap check: read LindleyRecursionAndQueueRuinDuality (open), QueueingModels, QueueingNetworksAndReversibility (main); the Lindley recursion on real sequences with its nonnegativity and monotonicity in the initial value is shared with LindleyRecursionAndQueueRuinDuality, which owns it (R03); QueueingModels and QueueingNetworksAndReversibility place Little's law and the recursion outside their scope.

Source independence: changed passages only; 0 passages compared with 0 sources (the description cites no source and the README has no locators); neither cited paper could be read, so wording and arrangement were not compared; no layer added, removed or reordered.

Research link: Layer 0 is the recursion of Lindley (1952) and Layer 4 the sample-path form of `L = λW` of Little (1961), both by the README's References only; neither text was read. The open roadmap LindleyRecursionAndQueueRuinDuality builds the stationary theory on the same recursion.

## Not verifiable

- Lindley 1952 (doi 10.1017/S0305004100027638) and Little 1961 (doi 10.1287/opre.9.3.383): no legally readable copy; no statement checked against them.
- Whether a revised README and `Suggested.lean` exist off the pull request: only the pushed head can be read.

## Source issues

- none

## For the human reviewers

- **Scope.** The README gives no locator for any target; its two references are cited as whole articles, one called historical (README line 124). The limiting headline at this head follows from the finite identity in five lines (R01).
- **Licence.** `Suggested.lean` is drafted from the proposer's unpublished Lean project `QueueingTheory` (README line 125); the description now says the proposer authorizes its reuse; no public repository and no licence is stated.
- **Not tested.** Neither cited paper could be read legally, so wording and arrangement were not compared with any source.
