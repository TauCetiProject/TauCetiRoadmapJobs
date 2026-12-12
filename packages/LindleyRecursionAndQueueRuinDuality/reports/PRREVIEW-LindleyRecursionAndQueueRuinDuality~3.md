# Review of LindleyRecursionAndQueueRuinDuality (pull request #3277 at 6ba5ec5)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 41 changed lines introduce no new problem. The scope section now says which roadmap owns the Lindley recursion and what QueueingTheory owns, and that item agrees with QueueingTheory's text at its open head; the two format notes are repaired as well. There are no small corrections and no format notes. Left for a human: the sources are a textbook and two sets of lecture notes, and QueueingTheory's own text does not yet cite this roadmap for the recursion.

## Previous findings

- R01 — repaired: the scope section now has "This roadmap owns the recursion in the one-increment form `lindley w ξ`, its nonnegativity and its monotonicity in `w` (1.1) … QueueingTheory owns the comparison of waiting times when the gaps, the service times and the initial value change together".
- N01 — repaired: the Check of 3.4 now reads `ν [0, 1) = ν (Iio 0) = 0`.
- N02 — repaired: 3.4 lists `TauCeti.Probability.Exchangeable.of_iIndepFun_identDistrib` and its route names it; 4.1 lists `MeasureTheory.prob_compl_eq_one_sub`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2, the route step with the added `max_add_add_right` | `ξ = (1, −2, 2)`, `w = 1`, step `n = 2 → 3` | `max (max 0 0 + 2) 0 = 2`; `max (w + S₃) (max (T₂ + 2) 0) = max 2 2 = 2`; recursion `1, 2, 0, 2` | true; the declaration is `max (a + c) (b + c) = max a b + c` at the pin | none |
| Scope item on QueueingTheory: `lindley c (fun n ↦ s n − u n)` | `u = (1, 1)`, `s = (3, 0)`, `c = −1` | QueueingTheory's recursion `−1, 1, 0`; `lindley (−1) (2, −1)`: `−1, 1, 0`; in Lean `max 0 (w + s − u) = max (w + (s − u)) 0` closes | same object for every real `c` | none |
| 3.4 Check, `ξ = 1` | `x < −1`, `−1 ≤ x < 0`, `x ≥ 0` | `max (x + 1) 0` is `0`, `x + 1 ∈ [0, 1)`, `≥ 1`; preimage of `[0, 1)` is `Iio 0` | true | none |
| 3.4 (b), route with the added declaration | hypotheses of `Exchangeable.of_iIndepFun_identDistrib` at the pin | `iIndepFun X μ` and `∀ i, IdentDistrib (X i) (X 0) μ μ` give `Exchangeable μ X`; no measurability asked | covers the use | none |
| 4.1, route with the added declaration | `prob_compl_eq_one_sub` at the pin | probability measure, measurable `s`: `μ sᶜ = 1 − μ s`; used on `Ioi u`, complement `Iic u` | covers the use | none |

The rows for the untouched statements stand as in the previous review, of `a6939b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RuinTheory §1.3 `ruinProb_eq_one` | yes, on main | yes: measurable i.i.d., `0 < ∫ Y 0`, value `1` for every real `u` | citation unchanged; the Needs line gained a Tau Ceti declaration only |
| 4.1 | RuinTheory §4.2 `ruinProb_eq_of_exponential_claims_and_waiting_times` | yes, on main | yes: `lam < c δ`, `u ≥ 0`, value `(lam/(c δ)) exp (−(δ − lam/c) u)` | citation unchanged; the Needs line gained a Mathlib declaration only |

- Source locators: the diff adds and changes none; the nineteen checked in the previous review stand.
- Library declarations opened at the pins: 3 by `#check` (`max_add_add_right`, `TauCeti.Probability.Exchangeable.of_iIndepFun_identDistrib` in `TauCeti/Probability/Exchangeability/IID.lean`, `MeasureTheory.prob_compl_eq_one_sub` in `Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`), each with the stated form.
- Cross-roadmap citations resolved: 2 into RuinTheory on main (table above); QueueingTheory read at its open head: its Layer 0 has the joint comparison in gaps, services and initial value and the bound `0 ≤ wₙ ≤ ∑ sᵢ` for `c = 0` and nonnegative inputs; its Layers 1–4 have the FIFO queue, customer traces and Little's law; its scope excludes stationary laws and M/M/1. Each clause of the new scope item matches.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning; the file did not change since `a6939b1`.
- No change outside the roadmap folder against the base.
- Title and description read against this head: the "Boundaries" paragraph states the QueueingTheory boundary as the scope section does; no sentence is contradicted.

Overlap check: read QueueingTheory, RuinTheory, QueueingModels; shared object: the deterministic Lindley recursion with QueueingTheory Layer 0, owner this roadmap (the one in the merge order), now stated in its scope section; the ruin probability, owner Tau Ceti and RuinTheory 1.1, cited here.

Source independence: changed passages only; 3 passages compared (the scope item, the route sentence of 3.4, the Check of 3.4) with 3 sources (Durrett, Adan–Resing, Kevei), none shared; largest share Durrett, 10 of 19 locators; contents compared with Durrett §5.8 in the previous review: independent, and the diff adds, removes and reorders no layer.

Research link: The stationary waiting time as the maximum of a negative-drift random walk is the object whose tails Kevei §11.2 treats following Foss, Korshunov and Zachary, and the input to the Pollaczek–Khinchine formulas of Adan–Resing §7.4–7.6 and Durrett, Example 5.8.15; rests on those texts and the README's scope section. No research article is cited.

## Not verifiable

- none

## Source issues

- **Misprint** in Durrett at Example 5.8.15, printed p. 329: the source says the exponential tail of the reversed increment follows from "Exercise 5.8.13"; it should be Lemma 5.8.13 (the exercises of the section stop at 5.8.7); affects nothing.

## For the human reviewers

- **Scope.** The three sources are a textbook (Durrett) and two sets of lecture notes (Adan–Resing, Kevei); 1.2, 2.1, 2.2 and 3.4 are attributed to textbook exercises, and no research article (Lindley, Loynes) is cited. The later theory named is GI/G/1 queueing and ruin theory.
- **Licence.** Durrett was read from the author's page at `sites.math.duke.edu/~rtd/PTE/PTE5_011119.pdf`; the README gives the same file under `services.math.duke.edu`. Adan–Resing and Kevei were read on their authors' pages.
- **Scope.** Pull request #3913 (QueueingTheory, a draft by another author) still defines the recursion and lists its nonnegativity and monotonicity in the initial value in its Layer 0, without citing this roadmap; this text now states the boundary, the other does not yet.
