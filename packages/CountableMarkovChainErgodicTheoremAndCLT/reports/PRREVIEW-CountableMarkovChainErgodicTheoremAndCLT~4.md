# Review of CountableMarkovChainErgodicTheoremAndCLT (pull request #3333 at fff1bfd)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 88 lines changed since `f98019e`, all in the README's conventions, proof routes, `*Needs:*` lines and Dependencies paragraphs; no statement and no line of `Suggested.lean` changed. The rewritten excursion decomposition (routes of 1.1 and 3.1), the lower-integral bookkeeping of 2.1 and 2.3 and the added `*Needs:*` items were each recomputed on small chains and are correct. There are no findings, no small corrections and no format notes; the three points left for the human reviewers stand as before.

## Previous findings

The previous report, of `f98019e`, had no finding, small correction or format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 route, assembling | paths `x,y,x` (`n = 2`), `x,y,x,x,y` (`n = 4`), `y,y,x` (`n = 2, 3`) | `N_2 = 1`, 0 complete excursions, last part `k = 0, 1`; `N_4 = 3`, excursions `0, 1` end before `4`, last part `k = 3`; `N = 0`: first sum only; `N_3 = 1`: last part `k = 2` | every time `k < n` counted once; `N_n − 1` complete excursions | none |
| 1.1 route, cycle formula in `[0, ∞]` | two-state chain of 2.1, `h = \|f̄\|`, `x = a` | `E⁺_a Σ_{k<T}\|f̄\| = 2/5 + (2/3)(3/5) = 4/5`; `∫⁻\|f̄\| dπ / π{a} = (12/25)/(3/5) = 4/5` | equal; matches the pinned `lintegral_cycleOccupation`, stated with `∫⁻` | none |
| 2.1 route, lower integrals | same chain, `x = a` | `G(b) = (3/5)·2 = 6/5`; first step `3/5 + (1/2)(6/5) = 6/5`; `P_a(H_b < T) G(b) = 2/5 ≤ 4/5`; `∫⁻ G ∂(κ a) = 2/5 ≤ 4/5` | both inequalities and the first-step identity hold | none |
| 2.3 route, domination | same chain | `E⁺_a Σ_{k<T}\|f̄ ĝ_a\| = (2/3)(18/25) = 12/25`; `E_a W² = 4/25 + 8/25 + 18/25 = 6/5` | `12/25 ≤ 6/5` | none |
| 3.1 route, remainder `R_n` | path `a,b,a`, `x = a`, `n = 2`; `N_n = 0` | `N_2 = 1`, `A_2 = 0`, empty `V`-sum, `R_2 = f̄(a) + f̄(b)`, the whole excursion `0`, `\|R_2\| ≤ W_0`; `N_n = 0`: `S_n − n E_π f = A_n` | `\|R_n\| ≤ W_{N_n−1}`, index `N_n − 1 < n` | none |
| 1.2 Check, exchange chain | started at the first state, `n = 0..4` | law at time `n`: `δ_1, δ_2, δ_1, δ_2, δ_1`; averages `1, 1/2, 2/3, 1/2, 3/5 → 1/2` | true | none |
| `*Needs:*` of 2.4, 3.1, 3.2 and the Dependencies paragraphs | each added item against the route that uses it | 2.4 uses `π{x} > 0`; 3.1 uses `E V_0² = σ²_x(f)/π{x}` (definition of 2.3); 3.2 uses positive mass for 2.2 | each added item is used; the paragraphs agree with the `*Needs:*` lines | none |

The rows for the untouched statements stand as in the previous review, of `f98019e`.

No changed section cites another roadmap: the changed `*Needs:*` lines name this roadmap's own sections and Tau Ceti declarations only, so there is no row for a table of supplier citations.

- Source locators checked against the text: 3 (Durrett, Exercises 5.6.5, 5.6.6 and 5.6.7, printed pages 316–317; Durrett-PTE5 lines 15374–15415), the locators of 1.1, 1.2 and 3.1 whose routes changed. The changed passages add no locator.
- Library declarations opened at the pin: 2 in Tau Ceti (`ProbabilityTheory.Kernel.Invariant.apply_singleton_pos`, `Probability/Kernel/Reachability.lean`: irreducible, invariant probability, `0 < π {x}`; `ProbabilityTheory.Kernel.lintegral_cycleOccupation`, `Probability/MarkovChain/Invariant.lean`: a lower integral of a measurable `ℝ≥0∞`-valued function).
- Cross-roadmap citations: none in the changed passages; the tools list none found nowhere, no dropped id and no other open pull request changing this folder.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `f98019e`): eight `sorry` warnings, nothing else.
- Automatic checks: all passed. No file outside the folder differs from the base.
- Pull request text: title and description read against this head; the change touches routes, conventions and dependency lines only, and nothing the description says is contradicted or left unstated.

Overlap check: read MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees, MartingaleCentralLimitTheorem, MarkovChainsAndRenewal, MarkovChainMixing, HittingAndCoverTimes, RandomWalkFluctuationTheory; nothing shared (as in the previous review; the change adds or moves no object, and the lists of closest roadmaps are the same).

Source independence: changed passages only; 4 passages compared with 1 source (the assembling steps of 1.1 and 3.1 and the routes of 2.1 and 2.3 against Durrett-PTE5, Exercises 5.6.5–5.6.7), none shared; largest share Durrett-PTE5, 12 of 14 locators; the change adds, removes and reorders no layer, so the contents were not compared again: independent as before.

Research link: The headline targets are the countable-state regenerative forms of the Markov chain strong law and central limit theorem, set as Exercises 5.6.5–5.6.7 in Durrett (2019), whose general-state-space versions Jones (2004) surveys (Theorems 1 and 4); the README names Markov chain Monte Carlo error analysis as the use. Rests on the README and both texts.

## Not verifiable

- The README's "Related formal work" account of `or4nge19/MCMC`, `cslib-community/cslib-frontier` and StochBench (arXiv:2609.09264), and the description's account of the same and of `facebookresearch/atlas-lean`: outside repositories, not opened (untouched by the change).

## Source issues

- **Misprint** in Durrett-PTE5 at Exercise 5.6.7, p. 317: the source says the count `N_n(z)` is the number of `m ≤ n` with `X_n = z`; it should be the number of `m ≤ n` with `X_m = z`; affects nothing.

## For the human reviewers

- Scope: the three sourced headline results are cited to exercises of a graduate textbook (Durrett, Exercises 5.6.5–5.6.7); 2.1–2.4 and 3.2 carry "proved here" and no literature locator.
- Licence: Durrett's text carries 12 of the 14 locators and is not recorded in this roadmap's source manifest, which lists Jones2004 only; it was read from the copy other roadmaps' manifests certify from the author's page.
- Licence: the README says nothing is taken from `or4nge19/MCMC` and the other repositories named in "Related formal work"; those repositories were not opened in this review.
