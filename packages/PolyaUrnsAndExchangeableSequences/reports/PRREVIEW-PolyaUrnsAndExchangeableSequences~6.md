# Review of PolyaUrnsAndExchangeableSequences (pull request #5442 at 7f3a1a6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 73 lines changed since `cccde23`: the four small corrections of the previous review are repaired (Pemantle's printed pages, the Tau Ceti name of the simplex injectivity, "the roadmap" for ConjugatePriorsAndPosteriorUpdates, a source or derivation clause on six targets), and three sentences are made exact (the fallback of `polyaUrnLaw`, the one-colour Check of 1.1, the weight-zero remark of 2.3); each was checked against the source, the pinned libraries or by computation. Accepted, with no finding. One small correction (the description does not state the three exactness changes, one of which changes a Check) and two format notes carried from before, none blocking. Nothing is left for a human to decide.

## C01 — The description says that no Check of this roadmap changes, and leaves out three changes of this head

The description's opening paragraph says that outside the listed items "no statement, hypothesis, source locator or Check changes", and its paragraph on this roadmap ("The fourth is in `PolyaUrnsAndExchangeableSequences`…") lists the pages, the injectivity name, the word "open" and the source clauses only. This head also changes: the one-colour Check of 1.1 (line 102), which now assumes `a > 0`; the remark in the Checks of 2.3 (line 342) on a colour of weight `0`, which now assumes nonnegative weights with positive total; and the description of the fallback of `polyaUrnLaw` in the Conventions (line 62) and in its docstring in `Suggested.lean` (`p₀` where the weights `(x c).toNNReal` do not sum to `1`, instead of "off the simplex").

A sentence to add to that paragraph: "Three sentences are made exact without changing a statement: the one-colour Check of 1.1 assumes `a > 0`; the remark of 2.3 on a colour of weight `0` assumes nonnegative weights with positive total; and the Conventions and the docstring of `polyaUrnLaw` say that the fallback `p₀` is used where the weights `(x c).toNNReal` do not sum to `1`." The opening paragraph would then name "two Checks" of this roadmap among its exceptions.

## N01 — The Gamma identity (Conventions, line 70) and the cylinder argument of 2.3 re-derive pinned Tau Ceti lemmas

`Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma/Basic.lean`) and `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`) give both steps; citing them would shorten the routes.

## N02 — The last sentence of the Layer 2 example (line 389) reports a simulation, not a computed value

The exact Checks of 2.1 already carry its content.

## Previous findings

The previous report had no finding (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: 2.4 and 3.5 read "§4.2 … p. 30"; the References read "Theorem 2.1, p. 5", "Lemma 2.5 and equation (2.5), p. 7", "§4.2 "Statistics", pp. 29–30"; each agrees with the running heads.
- C02 — repaired: 3.5, its *Needs:*, Layer 3's Dependencies and the Tau Ceti contracts name `StdSimplex.toFun_comp_weights_injective`, which the pinned Tau Ceti declares; the Mathlib list no longer names it.
- C03 — repaired: the Summary, 3.5 and the Scope read "the roadmap ConjugatePriorsAndPosteriorUpdates"; no "open roadmap" remains.
- C04 — repaired: 1.3, 1.4, 1.5, 2.2 and 3.4 read "No separate source: derived from …"; 2.1 reads "Source: Pemantle, §2.1, the construction before Theorem 2.1, pp. 4–5 (two colours)".
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions and docstring: `p x = p₀` exactly where the weights `(x c).toNNReal` do not sum to `1` | two colours, `x = (1/2,1/2)`, `(−1,1)`, `(−1,2)`, `(2,0)` | sums `1, 1, 2, 2`; `p x = (1/2,1/2)`, `(0,1)`, `p₀`, `p₀`. `(−1,1)` is off the simplex with `p x ≠ p₀`: old wording false there, new wording exact | true | repaired by this head |
| "only off the simplex" (docstring) | `x` in the simplex | `x c ≥ 0`, so `toNNReal` weights are `x`, sum `1`; no fallback | true | none |
| 1.1 Check, one colour with `a > 0` | `a = 2, n = 2`; `a = 0, n = 1`; `a = −1, n = 2` | `(2/2)(3/3) = 1 = 2⁽²⁾/2⁽²⁾`; `0/0 = 0` on both sides, not `1`; factor `i = 1` is `0/0` | true with `a > 0`; hypothesis needed | repaired by this head |
| 2.3 remark: weight `0`, nonnegative weights, positive total | `a = (0,1)`, `n = 2`; `a = (−1/2,1)`, `n = 1` | words `(1,1) ↦ 1`, others `0`, sum `1`; second: word `(0) ↦ −1`, not a law, so the added hypothesis is needed | true | repaired by this head |
| 2.1 source: Pemantle §2.1, pp. 4–5 | text at locator | recursion `R₀ = a, B₀ = b`, red when `U_{n+1} ≤ X_n`, under running heads 4 and 5; Theorem 2.1 follows on p. 5 | supports the predictive rule for two colours | added by this head |
| 2.4, 3.5: Pemantle §4.2, p. 30 | text at locator | posterior `β(R(n), B(n))` and "Dirichlet distributions" (the `d`-sided coin, Dirichlet posterior) both under running head 30 | pages right | repaired |
| References: Theorem 2.1 p. 5; Lemma 2.5, (2.5) p. 7; §4.2 pp. 29–30 | running heads | Theorem 2.1 under head 5; Lemma 2.5 and (2.5) under head 7; §4.2 heading under 29, continues under 30 | pages right | repaired |
| 3.5 route: a simplex point is determined by its weights | pinned Tau Ceti | `Convexity.StdSimplex.toFun_comp_weights_injective`: `Function.Injective fun p : StdSimplex R X ↦ (p.weights : X → R)` | states what the route uses | repaired |
| 2.3 path law (cited by the changed remark) | `a = (1,2)`, word `(0,0,1)` | sequential `(1/3)(2/4)(2/5) = 1/15`; closed form `(1·2)·2/(3·4·5) = 1/15` | true | none |

The rows for the untouched statements stand as in the previous review, of `cccde23`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 (sentence changed) | ConjugatePriorsAndPosteriorUpdates §1.2 | yes, on main | yes: for finite nonempty `ι`, `0 < a i`, multinomial kernel with weights `(x i).toNNReal`, `(κ†π) k = dirichletMeasure (a + k)` (`posterior_multinomial_dirichletMeasure`) | the roadmap is on main, as the changed sentences now say |

- Source locators checked: 9 page locators of Pemantle2007 against the running heads (Pemantle2007 lines 137, 182, 192, 274, 309, 320, 1260, 1297, 1304–1306, 1312–1331), and the construction of §2.1 (lines 178–187).
- Library declarations opened: `Convexity.StdSimplex.toFun_comp_weights_injective`, `extendWeights`, `extendWeights_weights`, `extendWeights_of_notMem_range` (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`); `ae_extendWeights_dirichletMeasure` (`TauCeti/Probability/Distributions/Dirichlet/Measurability.lean`); `StdSimplex.weights_apply_le_one` (`Mathlib/Geometry/Convex/ConvexSpace/Defs.lean`, so its place under Mathlib is right).
- Cross-roadmap citations resolved: 1 (ConjugatePriorsAndPosteriorUpdates §1.2, on main).
- Automatic checks: every check on this folder passed. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else; the only change to the file is the docstring of `polyaUrnLaw`, so no signature changed.
- The record: against the merge base no heading, layer, statement or Lean declaration is added or removed.
- The pull request's text: read against this head; C01 is the one discrepancy. No file changes outside the pull request's nine folders. The other open pull request that changes this folder merges cleanly with this one.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability and FiniteSamplingDiscrepancy; nothing shared. The Dirichlet–multinomial posterior is owned by ConjugatePriorsAndPosteriorUpdates §1.2 and cited by 3.5.

Source independence: 4 passages compared with 1 source (changed passages only): the source sentences of 2.1, 2.4 and 3.5 and the added sentence of the Layer 2 example against Pemantle2007, none shared beyond the subsection title "Dirichlet distributions". Largest share Pemantle2007, named in 9 of the 11 in-layer source sentences. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit, the base case of the reinforcement processes Pemantle's survey treats. Rests on the README's References and on Pemantle2007 §§2.1, 2.2 and 4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed., §4.3.2 (cited in untouched source sentences): no text in the sources cache.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.

Automatic checks set aside as false positives: when the checks are run for this folder alone, the pull request's eight other roadmap folders are counted as changes outside the folder; they are the pull request's own roadmaps, each with a review of its own.

## Source issues

- **Misprint** in Pemantle2007 at §4.2, "Dirichlet distributions", p. 30: the source spells the second author of the cited 1973 paper as McQueen; it should be MacQueen (J. B. MacQueen); affects nothing.
- **Misprint** in Pemantle2007 at §2.1, "Pólya's urn", p. 4: the source starts the recursion for the contents at step n+1 from n ≥ 1, which leaves step 1 undefined; it should be n ≥ 0; affects nothing.

## For the human reviewers

- none
