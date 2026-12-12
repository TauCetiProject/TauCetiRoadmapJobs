# Review of OddsTheoremAndSecretaryVariants (pull request #3376 at 926ebbd)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 41 lines changed since `fa7633a`: the new second conjunct of `odds_isGreatest`, the new Check of 1.2, the notation sentence of 1.3 and the shortened route of 3.1 were each recomputed and are correct. The previous report had no finding; of its four small corrections one is repaired and three stand, and its two format notes stand, none blocking. Left for a human: Ferguson's text could not be opened, the route of 3.1 is the roadmap's own, and the scope question below.

## C01 — The routes of 1.2, 2.2 and 2.3 use the defining recursion of the Snell envelope, which the supplier contract does not list

Steps 1.2 (e), 2.2 (c) and 2.3 (c) compute the envelope by `U i = max (Z i) (μ[U (i + 1) | 𝓕 i])` with `U (n − 1) = Z (n − 1)`. That is the definition `snellEnvelope` of OptimalStopping 1.1 (its README, lines 73–76), but the three `*Needs:*` lines and "From TauCetiRoadmap.OptimalStopping" still name only 1.4 and 2.1, so an implementer reading the contract does not learn that the unfolding of the definition is consumed. Add OptimalStopping 1.1 (`snellEnvelope`, its recursion and its value at the horizon) to the three `*Needs:*` lines and to the contract. The pinned Tau Ceti now has both declarations, `TauCeti.snellEnvelope` (`TauCeti/Probability/OptimalStopping/SnellEnvelope.lean`) and `TauCeti.isGreatest_integral_stoppedValue` (`TauCeti/Probability/OptimalStopping/Optimality.lean`); the contract would name them.

## C02 — In 3.1 the hypothesis that `X 0` has no atoms is not used by the route

`exists_stoppingTime_pow_le_bestChoice` assumes `μ {X i = x} = 0` for every `i ≤ n`. In the route as it now stands `X 0` enters only in step (d), through `(1 − F 0 z*) A + F 0 z* A = A`, which holds for any law of `X 0`; continuity is used for `F 1, …, F n` alone (steps (a), (b)). So the route proves the statement with `hcont` restricted to `1 ≤ i ≤ n`. The hypothesis is the source's standing assumption, so keeping it is defensible; the statement would be stronger with `∀ i, 1 ≤ i → i ≤ n → …`, or a sentence in 3.1 could say that `i = 0` is kept only to match Allaart and Islas.

## C03 — The description places four Mathlib lemmas in "the routes of Layers 1 and 3"; two of them are used in Layer 2 and not in Layer 3

The description says "Mathlib's `hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`, `condExp_indep_eq` and `iIndepFun.indep_comap_natural_of_lt`, used in the routes of Layers 1 and 3". At this head `condExp_indep_eq` is needed in 1.2, 2.2 and 2.3 and not in Layer 3, `iIndepFun.indep_comap_natural_of_lt` only in 1.2, and the two hitting-time declarations in all three layers. The right text is "used in the routes of Layers 1, 2 and 3". The rest of the description agrees with the head, including its sentence on the revision (the attainment conjunct of 1.2, the shortened route of 3.1).

## N01 — The second conjunct of 1.4 does not depend on `n`

In `oddsValue_uniform_and_isGLB` the `IsGLB` statement quantifies over its own `m` and `q` and uses neither `n` nor `hn`. Two declarations (the uniform value; the greatest lower bound) would each carry exactly its hypotheses.

## N02 — The Check of 2.3 says the formula "is `0`" at `n = 1`, where 2.2 says it "reads `0/0`"

The expression `2⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))` at `n = 1` is `0/0`; it is `0` only by Lean's convention for division. Would read "the formula reads `0/0` (`0` in Lean)", as in 2.2.

## Questions for the author

- 2.1 cites Ferguson "§2.1, p. 2.2, and §2.2, p. 2.4". Which statement of §2.2 is meant, and is §2.2 there about relative ranks? The text could not be opened (see Not verifiable), so neither locator was checked.

## Previous findings

The previous report (of `fa7633a`) had no finding (no R-numbered remark); its small corrections and format notes are accounted for here.

- C01 (previous) — repaired: `odds_isGreatest` now ends `… ∧ μ[stoppedValue (lastSuccessReward n I) (hittingBtwn I {1} (oddsThreshold p n) (n - 1))] = oneSuccessProb p (oddsThreshold p n) n`; no new problem.
- C02 (previous) — not repaired: "*Needs:* 1.1; OptimalStopping 1.4 (`isGreatest_integral_stoppedValue`); Mathlib …"; no mention of OptimalStopping 1.1. Written again as C01.
- C03 (previous) — not repaired: "`μ {X i = x} = 0` for every `i ≤ n` and every real `x`". Written again as C02.
- C04 (previous) — not repaired: "used in the routes of Layers 1 and 3". Written again as C03.
- N01 (previous) — not repaired: the `IsGLB` conjunct still stands under `{n : ℕ} (hn : 1 ≤ n)`. Written again as N01.
- N02 (previous) — not repaired: "the value is `1`, and the formula is `0`". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `odds_isGreatest`, new second conjunct | all `p ∈ {0,1/4,1/3,1/2,2/3,1}^n`, `1 ≤ n ≤ 5` (9330 vectors), incl. empty threshold set | threshold `s < n` always; rule from `s` by enumeration = `oneSuccessProb p s n` = backward-induction optimum; 0 mismatches | true; `k < n` of 1.1 met since `n ≥ 1` | none |
| 1.2 new Check (non-uniqueness) | `n = 2`, `p = (1, 1/2)` | `A 1 = B 1 = 1/2`, threshold `1`; rule wins `1/2`; stop at `0` wins `p 0 (1 − p 1) = 1/2`; optimum `1/2` | Check true | none |
| 1.3 route, changed sentence | `A`, `B` restated in place; `m = n`; `p = (1, 1/2)` | `A n = 1 > 0 = B n`; `s = 1`, `A 1 = 1/2 ≤ B 1 = 1/2`; agrees with 1.2's `A`, `B` | consistent | none |
| 3.1 route (c) | exactly one `X j > z*` | rule stops at `j`; `X j > z* ≥ X i`, so `X j` is the maximum | sound | none |
| 3.1 route (d) | 2000 random `(F 0, r_1..r_n)` with `Σ r_i = 1`, `n ≤ 7`, exact rationals; `F 0 ∈ {0, …, 1}` | `P(exactly one of n+1 exceeds) = (1 − F 0)A + F 0·φ·A = A` in all; independent of `F 0` | sound | C02 |
| 3.1 route (e) | same samples; `r_i = 1/n`, `n = 1..5` | `A ≥ (n/(n+1))^n` in all, largest ratio bound/`A` = `1`; equality values `1/2, 4/9, 27/64, 256/625, 3125/7776` | sound, tight | none |
| 3.1 Check `n = 1` | `φ z* = 1` with one term | `F 1 z* = 1/2`, `A = 1/2` | true | none |

The rows for the untouched statements (1.1, 1.3, 1.4, 2.1, 2.2, 2.3, 3.2, the definitions) stand as in the previous review, of `fa7633a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | OptimalStopping 1.4 (`isGreatest_integral_stoppedValue`) | yes, on main (README 1.4; `Suggested.lean` line 82) | yes: `Z n` `𝓕 n`-strongly measurable and integrable for `n ≤ N`; the mean of the envelope at `0` is the greatest value over `τ ≤ N` | the route also unfolds the envelope of 1.1 (C01) |

- Source locators checked against the text: 6 in or beside the changed passages (AI15 Theorem 1.1 at line 60, bound `(1 − 1/n)^{n−1}` for `n` observations; Theorem 2.1 line 100; Theorem 2.2 line 150; Lemma 2.3 line 155; Lemmas 3.2–3.6 lines 266–405; proof of Theorem 1.1 line 529).
- Library declarations at the pin: `TauCeti.snellEnvelope` (`TauCeti/Probability/OptimalStopping/SnellEnvelope.lean`), `TauCeti.isGreatest_integral_stoppedValue` (`TauCeti/Probability/OptimalStopping/Optimality.lean`); no `IsRelativeRanks`, odds threshold or last-success reward in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: OptimalStopping, now on main: 1.1, 1.4, 2.1 (`IsRelativeRanks`, body identical to the copy), 2.3 (the ten values, `secretaryThreshold 2 = 1`), its out-of-scope line on the full-information problem.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (nine). One-tactic probe of the changed `odds_isGreatest` (`rfl`, `simp`, `simp` with the three definitions, `infer_instance`, a pair of `simp`s): none closes. `#check @odds_isGreatest` compared with README 1.2: all binders present, both conjuncts as the README states.
- Automatic checks: all passed at this head; no change outside the roadmap folder against the base.
- The description and title read against the head: one sentence out of date (C03).

Overlap check: read OptimalStopping, DiscreteTimeFinance, RuinTheory (main), SequentialAnalysis, PatternRacesAndPenneysGame, LevyProcesses (open); nothing shared: the Snell envelope, the value theorem, the classical secretary problem and `IsRelativeRanks` are OptimalStopping's and are cited, the predicate copied under this roadmap's namespace.

Source independence: changed passages only; 4 passages (the Check of 1.2, the sentence of 1.3, steps (c)–(e) of 3.1) compared with 1 source (AI15), none shared; largest share AI15, 10 of 21 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again (independent in the previous review). Ferguson's text not read.

Research link: Layer 1 is the odds theorem of Bruss (2000) with the bound of Bruss (2003) sharpened by Allaart and Islas (2016, Theorem 2.2); Layer 3 is their Theorem 1.1; Layer 2 states the results of Vanderbei (2011 preprint) and Bayón et al. (2017). Rests on AI15, Den12, Van11, BAG+17 as read.

## Not verifiable

- Ferguson, *Optimal Stopping and Applications*, §2.1 p. 2.2 and §2.2 pp. 2.4–2.5 (cited in 2.1): not read; the sources service did not accept the author's page in the previous review, and the passage is untouched.
- Bruss (2000), Bruss (2003) and Rose (1982): cited only through AI15, Den12, Van11 and BAG+17; the originals were not opened.
- The prior-formalization paragraph (cslib-frontier, atlas-lean, lean-pool): outside repositories, not opened.
- The counts in the Checks of 1.2 (400 families with labels, the grid at `n = 6`) and 3.1 (300 families): reproduced on my own samples (grid to `n ≤ 5`, 2000 exact instances of step (d)), not on the author's.

## Source issues

- **Misprint** in Den12 at §1, application 1 (classical secretary problem), p. 2: the source says the odds of a record at time `k` are `1/(1 − k)`; it should be `1/(k − 1)`; affects nothing.
- **Misprint** in Den12 at Theorem 1, p. 2: the source says the sum over `j` from `k` to `n` has summand `r_k`; it should be `r_j`; affects nothing.
- **Misprint** in Van11 at the proof of Theorem 1, second claim, p. 5: the source says the claim is equivalent to `k0(n − n0) ≥ k(k − 1)`; it should be `k0(n − k0) ≥ k(k − 1)`; affects nothing.

## For the human reviewers

- **Scope.** The sources as cited are three arXiv preprints (AI15, Den12, BAG+17), one preprint on its author's page (Van11) and an online text (Ferguson); Bruss's two Annals of Probability papers are cited through them. Subject: secretary-problem variants.
- **Scope.** The route of 3.1 (README lines 388–408) is the roadmap's own; AI15 lines 89–92 say its authors found no more direct proof than their reduction. I checked steps (a)–(e) by hand and on exact instances and found no gap.
- **Licence.** README lines 494–519 describe three outside Lean libraries and say nothing is taken from them; I did not open those repositories.
- **Not tested.** Ferguson's text (2 of 21 locators) could not be read; AI15, the source with the largest share, was read at every locator cited.
