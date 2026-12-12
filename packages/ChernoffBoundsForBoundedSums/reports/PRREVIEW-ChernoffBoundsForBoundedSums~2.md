# Review of ChernoffBoundsForBoundedSums (pull request #4668 at 486c9f0)

**Verdict:** accepted

**Summary.** Accepted: the change replaces the local copy of `klBin` by Tau Ceti's `TauCeti.klBin` (the same formula, by `rfl`), routes 6.1 through Tau Ceti's two-sided tail for linear forms (the row bound of the route closes from that declaration and Hoeffding's lemma in five lines at the pins), and states the library facts of Scope at the pin; all of it is correct, and `Suggested.lean` elaborates with `sorry` as its only warning. The previous report had no finding. Four of its small corrections and two of its format notes are not taken up and are repeated below (four small corrections, two format notes, none blocking). The two licence questions and the unread main source remain for the humans.

## C01 — Impagliazzo–Kabanets, Theorem 1.1 is on page 3 of the author's copy, not page 2

The Source lines of 1.2 (line 122) and 4.2 (line 322) still give "Theorem 1.1, p. 2". In the author's copy named in the References, page 2 is introduction only and the theorem is stated on the page numbered 3. Write "p. 3", or keep the theorem number alone.

## C02 — Scope and Conventions still describe 5.1 for real populations

"Owned here" (line 486) says "Hoeffding's comparison theorem for real populations", and the Sampling convention (line 72) says "A population is `x : κ → ℝ`". Target 5.1 and `integral_sum_sampleWithoutReplacement_le` are stated for `x : κ → E` in a real vector space, as the Summary and the pull request's description say. In line 486 write "for populations in a real vector space"; in the convention, "a population is `x : κ → E` (with `E = ℝ` from 5.2 on)".

## C03 — BallsIntoBinsAndTwoChoices, now on main, states the binomial case of 2.1 and 3.1 and is not named

BallsIntoBinsAndTwoChoices 1.1 (`binomial_chernoff`) proves for `B ~ Bin(N, p)`, `μ = Np`: `P(B ≥ t) ≤ (μ/t)^t e^(t−μ)` for `t ≥ μ` and the same for `P(B ≤ t)`, `0 ≤ t ≤ μ`, and its scope owns "the Chernoff bounds for Mathlib's binomial law". With `t = (1 ± δ)μ` these are the exact forms of 2.1 and 3.1 on a binomial count. The carriers differ (a law on `ℕ` there, any variable with the predicate here), so each statement has one owner, but Scope does not say so. Add one sentence beside the Discrepancy bullet: 1.1 there is the binomial-law form, 2.1 and 3.1 here the general one.

## C04 — The middle bound of 2.1 can be `exp(-δ²m/(2 + 2δ/3))`, which the credited formalisation proves

Unchanged from the previous report: `klFun(1 + δ) ≥ δ²/(2 + 2δ/3)` for all `δ ≥ 0` (at `δ = 1`: `0.3863 ≥ 0.3750 ≥ 0.3333`), it implies both the `2 + δ` form and the `δ²/3` form, and PaperLib's `measureReal_sum_ge_one_add_mul_le_exp`, credited under 2.1, has this exponent. Nothing stated is false. The roadmap would be stronger with the `2 + 2δ/3` exponent; otherwise "Relation to PaperLib" would say that the exponent here is the weaker textbook one.

## N01 — 2.1, 2.2, 3.1 and 3.2 still cite Mitzenmacher–Upfal by chapter and by slide number

6.1 now gives the book's section, theorem and page; lines 90, 163, 189, 225 and 246 still give "Chapter 4" with slide numbers of one year's course file. The book's theorem numbers would be the durable locator there too.

## N02 — The Lean signatures of 5.1 and 5.2 carry `[MeasurableSpace κ] [MeasurableSingletonClass κ]`, which the README does not mention

One clause in the Sampling convention ("`κ` carries a measurable structure with measurable points") would make prose and signature agree.

## Previous findings

- none: the previous report, of `6e01a89`, had no finding (R01, …). Of its other remarks: N01 (the "Tau Ceti main" paragraph and "open roadmap") is repaired, Scope now states what the pinned library has; its question on 6.1 is answered by the new Source line (rectangular matrix, Theorem 4.11); C01–C04, N02 (partly: 6.1 only) and N03 stand, repeated above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `klBin` is `TauCeti.klBin` | body at the pin; `(1,0)` | `rfl` against `a log(a/b) + (1−a) log((1−a)/(1−b))`; `TauCeti.klBin 1 0 = 0` by `simp` | holds | none |
| 4.1, 4.2 with `TauCeti.klBin` | coins `p = 1/2, q = 1`; `p = q` | `1/4 = e^{−2 log 2}` (attained); bound `1`; statements differ from `6e01a89` only by the namespace of `klBin` | holds | none |
| 6.1 route, row bound | `c = 1`, `t = a`, `vᵢ = ∑ⱼ Aᵢⱼ²`; `vᵢ = 0`; `r = 2, n = 1` | library bound `2 exp(−a²/(2·1·vᵢ))`; at `vᵢ = 0` it is `2` (route treats the case apart); `2·exp(−2 log 2) = 1/2`, union `1 = 2/r` | holds | none |
| 6.1 Hoeffding's lemma, proxy | `[a, b] = [−1, 1]`, mean `0` | `((b − a)/2)² = 1`; centring `X − 0 = X`; scratch proof of the row bound elaborates | holds | none |
| Scope: Bennett in pinned Tau Ceti gives exact 2.1 | `b = 1`, `v = m`, `ε = δm` | `(v/b²)·bennettH(bε/v) = m((1+δ) log(1+δ) − δ) = m·klFun(1+δ)`; declaration has hypotheses `MemLp 2`, `X ≤ b`, `∑ E X² ≤ v` | holds | none |
| Scope: binomial case of 2.2 in pinned Tau Ceti | `6np ≤ k` | declaration: `(binomial n p).real (Ici k) ≤ (1/2)^k`; 2.2 with `R = k`, `m = np` gives `2^{−k}` | agrees | none |

The rows of the previous review, of `6e01a89`, stand for the statements this change does not touch (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 5.2, the predicates).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, "Owned elsewhere" | EntropyMethodAndProductConcentration 1.2 | yes, on main, "1.2 Bennett's inequality" | yes | boundary, not a supply |
| Scope, "Discrepancy" | CombinatorialDiscrepancy 1.2 | yes, on main, "1.2 The random colouring bound" | yes, `√(2 s log (2m))` | boundary, not a supply |

- Library declarations opened at the pins: `TauCeti.klBin` (`TauCeti/InformationTheory/KullbackLeibler/Bernoulli.lean`), `ProbabilityTheory.iIndepFun.measureReal_abs_sum_mul_ge_le_of_iIndepFun_const` (`TauCeti/Probability/Concentration/SubgaussianTail.lean`), `iIndepFun.measureReal_sum_sub_ge_le_bennett` (`TauCeti/Probability/Moments/Bennett.lean`), `iIndepFun.measureReal_sum_ge_le_of_ae_le` (`TauCeti/Probability/Moments/Bernstein/Basic.lean`), `TauCeti.Probability.binomial_real_Ici_le_half_pow`, the Hanson–Wright file (constant `1/3200`), and Mathlib `hasSubgaussianMGF_of_mem_Icc`, `measureReal_biUnion_finset_le`, `iIndepFun.precomp`, `iIndepFun.mgf_sum₀`: 10, all as the README describes them.
- Duplication at the new pins: Tau Ceti searched for multiplicative Chernoff tails, `klBin` tails, a convex comparison of the two sampling laws and a set-balancing bound; none found (`Probability/LargeDeviations/Chernoff.lean` is the sample-mean bound, `Probability/PopulationSampling/Discrepancy.lean` total-variation bounds).
- Supplier order: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; the README now names no roadmap as supplier.
- Automatic checks: all passed. `Suggested.lean` elaborated with `sorry` as the only warning (12 theorems, 2 definitions).
- Pull-request text read against the head: no sentence contradicted (two imports beside Mathlib, 12 theorems, 2 definitions, `TauCeti.klBin`, Bennett and Hanson–Wright in the pinned Tau Ceti).
- Source locators checked against the text: 0 new (the one new locator could not be read, below).

Overlap check: read FiniteSamplingDiscrepancy, PACBayesBounds, BallsIntoBinsAndTwoChoices, EntropyMethodAndProductConcentration, CombinatorialDiscrepancy; shared: Bennett's inequality (owner EntropyMethodAndProductConcentration and the pinned Tau Ceti, cited), the binomial-law Chernoff bound (owner BallsIntoBinsAndTwoChoices, not named: C03), `klBin` and the sampling laws (Tau Ceti, cited).

Source independence: changed passages only: 3 passages (Conventions on `klBin`, the route of 6.1, Scope) compared with 0 sources, since they hold library names and no source wording; largest share Mitzenmacher–Upfal, 6 of 13 locators, whose text and contents could not be read; no layer added, removed or reordered.

Research link: Hoeffding (1963) for the relative-entropy bound and the comparison theorem; Panconesi–Srinivasan (1997), as restated by Impagliazzo–Kabanets (2010, Theorem 1.1), for the negative-dependence form; Gross–Nesme (2010) use the comparison for operator Bernstein bounds in low-rank matrix recovery. Rests on the README and on the last two texts as read.

## Not verifiable

- Mitzenmacher–Upfal, 2nd ed., §4.4, Theorem 4.11, p. 76 (the new Source line of 6.1): no open copy of the book; the section, theorem number, page and "rectangular zero-one matrix" were not checked.
- Upfal's slides (1.1, 2.1, 2.2, 3.1, 3.2, and now slides 25–34 for 6.1): the course URL is not accepted as an author's page; slide numbers unchecked.
- Hoeffding (1963) and Panconesi–Srinivasan (1997): no legal copy; cited without locators, and the README proves 4.1, 5.1 and 5.2 itself.
- PaperLib files other than `ChernoffKL.lean` and `MultiplicativeChernoff.lean`, cslib-frontier, formal_podc and overfull-lean: not opened.

## Source issues

- **Error** in Goemans at Section 3.2, end of the proof of Theorem 4, p. 6: the source says the lower tail follows from `ln(1−δ) ≥ −δ + δ²/2` on `0 < δ < 1`; it should be `(1−δ) ln(1−δ) ≥ −δ + δ²/2`; affects the proof.
- **Gap** in Gross–Nesme at Section D, proof of Lemma 2, p. 3: the source says a new value has conditional probability `(1 − |D|/|C|)/(|C| − |D|)` directly from the second rule; it should first show that, given the history, the undrawn sample values are uniform in the complement of `D`; affects the proof.

## For the human reviewers

- **Licence.** `measureReal_sum_ge_le_exp_klBin` and its lower-tail twin have the hypotheses, event and mean bound of PaperLib's `…measureReal_sum_ge_le_exp_neg_card_mul_binaryKLDiv` (google-deepmind/formal-papers, `PaperLib/Probability/Concentration/ChernoffKL.lean`, Apache-2.0 per the README), extended to `p ∈ {0, 1}`; README Scope credits it.
- **Licence.** Upfal's Brown CS155 slides (README References) are on a course page the sources service could not classify as an author's page.
- **Not tested.** Mitzenmacher–Upfal Chapter 4, read by the author through those slides, has 6 of 13 locators; neither text nor contents could be read, so wording and arrangement were not compared with it.
- **Scope.** The located sources are a textbook, course slides and lecture notes (Vershynin, Mitzenmacher–Upfal, Goemans); the refereed papers are Hoeffding 1963, Panconesi–Srinivasan 1997, Impagliazzo–Kabanets 2010, and the Gross–Nesme arXiv note.
