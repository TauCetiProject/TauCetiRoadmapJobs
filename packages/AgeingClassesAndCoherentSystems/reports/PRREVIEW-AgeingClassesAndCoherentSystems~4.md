# Review of AgeingClassesAndCoherentSystems (pull request #4779 at af8b651)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and the 83 changed lines introduce none. The new counts in the last Check of 1.6 (125 coherent systems; `p₀ = 0` for 32, `p₀ = 1` for 32, interior for 61) and the relocated Checks of 2.3, 2.4 and 3.3 were recomputed and hold. There are four small corrections, none blocking: the three of the previous review stand unchanged, and the description's sentence on the hazard-rate order is out of date now that the branch has merged main and the pin has moved. The questions for the human reviewers on the two unreadable sources and on licences stand.

## C01 — The Mathlib contract places `MeasureTheory.tendsto_measure_iUnion_atTop` in a file that does not contain it

In the Mathlib contracts (line 615) the declaration is located in `Mathlib/MeasureTheory/Measure/MeasureSpace.lean`. At the pin it is in `Mathlib/MeasureTheory/Measure/Continuity.lean`, and the cited file has no declaration of that name. Change the file name. (Carried from the previous review; the line is unchanged.)

## C02 — "See the last Check for when it is" in 1.6 points at the wrong Check

The paragraph on the meaning of "S-shape" (line 258) sends the reader to the last Check for when the crossing is interior. The last Check is the exact computation, which now gives the count of interior cases (61) but not the condition; the condition is in the Check before it. Would say "see the Check on the interior case". (Carried from the previous review.)

## C03 — In the interior-case Check, `univ ∈ W` is not obtained "as in step 4"

The Check (line 297) says "As in step 4, `∅ ∉ W` and `univ ∈ W`". Step 4 gets `univ ∈ W` from a working singleton, which the hypothesis of this Check excludes. Here `univ ∈ W` because a set of `n − 1` components works and `W` is closed upwards. The conclusion is right; would replace the reason. (Carried from the previous review.)

## C04 — The description says the hazard-rate order "is not at the pin"; at this head it is

The description's paragraph "Builds on" says: "Tau Ceti main has, after the pin, a hazard-rate order `HazardRateLE` (`TauCeti/Probability/StochasticOrder/HazardRate.lean`); it is not at the pin, so the roadmap cites the StochasticOrders statement." The branch has since merged main, which moved the pin, and the pinned Tau Ceti now has `TauCeti.HazardRateLE` in that file, with the body the contract for StochasticOrders 3.1 quotes (`μ.real (Ioi y) * ν.real (Ioi x) ≤ μ.real (Ioi x) * ν.real (Ioi y)` for `x ≤ y`). The pinned library still has no convolution closure for it, so the citation of StochasticOrders 3.4 in 2.3 is right as it stands.

The text that would be right: "The pinned Tau Ceti has the hazard-rate order `TauCeti.HazardRateLE`; its closure under convolution with an IFR law is not in the library, so 2.3 cites StochasticOrders 3.4." The README's list of what it uses from Tau Ceti would then also name `TauCeti.HazardRateLE` beside the StochasticOrders 3.1 entry.

## Questions for the author

- 3.1 says "(Enger, Sats 4, for monotone systems.)". Does Enger state it for monotone systems, or for coherent ones with the extension made here? The text was not readable from a legal place.
- The new reference to Esary–Proschan (1963) is given "as cited by Mteza, §3.2". Would 1.3 carry a locator into that paper (the theorem with the two bounds)? Neither Mteza's dissertation nor the Technometrics article could be read, so only the bibliographic record was checked.

## Previous findings

- C01 (previous review) — not repaired: "continuity from below, `Mathlib/MeasureTheory/Measure/MeasureSpace.lean`"; raised again as C01.
- C02 (previous review) — not repaired: "Brown–Mol call `h` S-shaped when the crossing is interior; see the last Check for when it is"; raised again as C02.
- C03 (previous review) — not repaired: "As in step 4, `∅ ∉ W` and `univ ∈ W`"; raised again as C03.

The previous review had no finding (R); its three small corrections are the bullets above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.6 last Check (counts) | all up-closed families, `n = 0..4`, exact Sturm sequences on `h(p) − p` | up-closed 2, 3, 6, 20, 168; coherent 2, 1, 2, 9, 114 (125 for `n = 2..4`); `p₀ = 0`: 1+4+27 = 32; `p₀ = 1`: 32; interior: 0+1+60 = 61; no system with two roots | holds | C02 (pointer) |
| 1.6 interior-case Check (cited by the changed Check) | the 61 interior systems | each has no working singleton and all `(n−1)`-sets working; root lies in `[1/|W|, 1 − 1/|dual W|]` in all 61 | holds | C03 (reason) |
| 1.1 Check, series and parallel | `ι` nonempty; `ι` empty | series `{univ}`: alive set is `univ` iff `min > t`; parallel: nonempty iff `max > t`; for empty `ι` no real min or max, hence the new restriction | holds | none |
| 2.3 Check, `Gamma(2, 1)` IFR | `S(t) = (1 + t)e^(−t)` for `t ≥ 0`, `1` for `t < 0`; grid of `x ≤ y`, `h ≥ 0` including negatives | `(log S)′ = 1/(1+t) − 1`, `0` at `0⁺`, decreasing; minimum of `S(x+h)S(y) − S(y+h)S(x)` on the grid `= 0` | holds | none |
| 2.4 Check, DFR not closed under convolution | exponential rate 1; `Gamma(2, 1)` at `s = 0`, `t = 2`, weights `1/2` | exponential: equality in the DFR inequality; `S(1) = 0.73576 > √(S(0)S(2)) = 0.63719` | holds | none |
| 3.3, "first implication of 2.2 is strict" | `S(t) = e^(−t) + e^(−2t) − e^(−3t)`; `x = 2, y = 3, h = 1`; IFRA on a grid of `t`, `α` | `S(4)S(2) = 0.0028186 > S(3)² = 0.0027188` (not IFR); minimum of `S(αt) − S(t)^α` is `0` at `α = 1` (IFRA) | holds | none |

The rows for the untouched statements stand as in the previous review, of `a4a9bb5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 (*Needs:*, Layer 1 Dependencies) | ImportanceSamplingAndVarianceReduction §4.1 | yes, on main | yes: `covariance_nonneg_of_monotone`, finite `ι`, probability `ν i`, monotone `f, g` in `MemLp 2`, `0 ≤ covariance` | hypotheses as the contract states them |
| 2.3 (*Needs:*, Layer 2 Dependencies) | StochasticOrders §3.1 | yes, on main | yes: `HazardRateLE` with the inequality quoted in the contract | also `TauCeti.HazardRateLE` at the pin (C04) |
| 2.3 (*Needs:*, Layer 2 Dependencies) | StochasticOrders §3.4 | yes, on main | yes: `HazardRateLE.conv`, `ρ` a probability measure with `TauCeti.LogConcave fun x ↦ ρ (Ioi x)` | not in the pinned Tau Ceti |

- Source locators checked against the text: none in the changed passages has a readable text; the added reference (Esary–Proschan, Technometrics 5 (1963) 191–209) agrees with the publisher's bibliographic record for its DOI (title, authors, volume, year, pages).
- Library declarations opened at the pin (the pin moved with the merge of main): `TauCeti.HazardRateLE` (`TauCeti/Probability/StochasticOrder/HazardRate.lean`), `TauCeti.LogConcave` and `LogConcave.mul` (`TauCeti/Analysis/Convex/LogConcave.lean`), `measureReal_Ioi_expMeasure` (`TauCeti/Probability/Distributions/Exponential/Basic.lean`), `MeasureTheory.tendsto_measure_iUnion_atTop` (`Mathlib/MeasureTheory/Measure/Continuity.lean`), the additive forms of `mconv_dirac`, `mconv_assoc`, `mconv_comm` (`Mathlib/MeasureTheory/Group/Convolution.lean`), `Measure.bind_apply` (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`). No ageing class, coherent system or reliability function in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 3 (the table above). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration at the new pin: `Suggested.lean` (unchanged since `a4a9bb5`) elaborates with `sorry` as the only warning (16 declarations); no `set_option`, no sorry'd data. The one-tactic probe and the signature comparison stand as in the earlier reviews, the file being unchanged.
- Pull request text read against this head: one sentence out of date (C04); the title and the rest agree. The pull request changes no file outside the roadmap folder (the folder's three files are its whole difference from main).
- Automatic checks: all passed; none set aside.

Overlap check: read StochasticOrders (main and open revision), IdentifiabilityOfFiniteMixtures, GaussianTailsAndOrthantProbabilities, ImportanceSamplingAndVarianceReduction; nothing shared (the change adds no object; the hazard-rate order stays with StochasticOrders and is cited).

Source independence: changed passages only: the 6 passages the diff adds (Checks of 1.1, 1.6, 2.3, 2.4, the sentence of 3.3, one reference entry) are the roadmap's own computations and cite no source text, so 0 passages were compared with a source; largest share Enger, 7 of 15 locators (Mteza 6), neither readable; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 1 states the Esary–Proschan bounds and the fixed-point results of Birnbaum, Esary and Saunders (1961) that Brown and Mol (2017) compare node reliability against; Layers 2–3 are the ageing classes StochasticOrders names as the reliability side of its transform orders. Rests on the README and Brown–Mol §1.

## Not verifiable

- Enger, *Om IFRA-fördelningar* (locators of 1.4, 2.2, 3.1, 3.3): no legal copy found by the earlier reviews; not looked for again, the change does not touch these locators.
- Mteza, MSc dissertation (locators of 1.1, 1.2, 1.3, Example 9, and the new "as cited by Mteza, §3.2"): as in the earlier reviews.
- Esary–Proschan (1963): paywalled; only the bibliographic record was read.
- The declarations credited to PaperLib, atlas-lean and viridis-canon: those repositories were not opened.

## Source issues

- **Error** in BrownMol at §1, second listed result of Birnbaum–Esary–Saunders, p. 2: the source says every coherent set system of order at least 2 has at most one fixed point in the open unit interval, with coherence defined without relevance; it should be restricted to systems in which every component is relevant (the sets containing one fixed element, order 2, have reliability `p`); affects nothing.

## For the human reviewers

- **Scope.** 13 of 15 locators point to a three-page KTH course note in Swedish (Enger) and an MSc dissertation (Mteza); the refereed literature (Esary–Proschan 1963, Birnbaum–Esary–Saunders 1961) is named second-hand only, in the README's References.
- **Licence.** Enger's note is on a course page and Mteza's dissertation on its university repository; neither host could be classified, and neither text states a licence that could be read.
- **Licence.** The README credits three outside Lean libraries (PaperLib, Apache-2.0; atlas-lean; viridis-canon) and says 2.2 restates PaperLib results in its own shape; the Lean was not compared with those files.
- **Not tested.** The two sources with the largest shares of locators (Enger 7, Mteza 6 of 15) could not be read, so wording and arrangement were never compared with them.
