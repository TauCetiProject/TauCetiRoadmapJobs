# Review of RandomTelegraphProcess (pull request #3206 at 6d417dc)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 113 lines changed since `d4f7455`, all in the README's routes, Checks, `*Needs:*` lines and supplier list; each changed argument was recomputed and none is false, no statement changed, and the Lean file is untouched and elaborates. Both earlier small corrections are repaired. Three format notes remain, none blocking. Durrett's text is still unread, and the status of its host is left to a human.

## N01 — Layer 3 has one title in the README and another in the Lean file

The README heading is "Layer 3: Kac's equations and the diffusive limit"; the section comment of `Suggested.lean` (line 111) is still "Layer 3: Kac's equations". One title for both would be tidier.

## N02 — The overview gives `sinh(rt)/r` with no word on `r = 0`

In the overview (README line 25) the characteristic function is written with `sinh(rt)/r`; 3.4 handles `r = 0`, and "(read as `t` when `r = 0`)" would make the overview agree with it.

## N03 — The Dependencies of Layer 3 attach Tau Ceti's exponential renewals to 3.3 only

The new clause "Tau Ceti's exponential renewals (3.3)" (README line 431) names 3.3, but the `*Needs:*` line of 3.1 also lists `TauCeti.Probability.ae_tendsto_arrival_atTop_of_expMeasure`. "(3.1, 3.3)" would match the two lines.

## Previous findings

The previous report had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the route of 3.5 now reads "At `t = 0` the position is `0` and the limit law, the centred Gaussian law of variance `0`, is `δ_0`; so let `t > 0`", and gives the reason `e^(−(r_m + a_m)t) → 0`.
- C02 — repaired: the description now says "negative speed and non-symmetric initial laws for the position"; no section 2.4 is named.
- N01 — not repaired: `Suggested.lean` line 111 still has "Layer 3: Kac's equations" (N01 above).
- N02 — partly repaired: the Examples of Layer 3 now say "the centred Gaussian law of variance `t`"; the overview is unchanged (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.1 route, step 2 (rewritten) | `m` even and odd; `n = 0`, `1`; start in `1` | On `E_m`: `N_s` for `s ≤ t` depends on `S_1..S_m` only; `N_(t+u) = m + N'_u`; first rate `ρ_m` = rate of state `m mod 2`; sum over parity gives `P(C,Y_t=i)P(u)_ij`; `Σ_i P(s)_ki P(u)_ij = P(s+u)_kj` | sound | none |
| 2.1 `measureReal_twoStateProcess_eq` (Needs gains 1.1) | `n = 0` | left `P(Y_(t₀) = i₀) = P(t₀)_(0 i₀)`, right `exp(t₀Q)_(0 i₀)` with empty product `1`; statement names `twoStateGenerator` of 1.1 | Needs line correct | none |
| 2.2 API: measurability of `(s, ω) ↦ V_s(ω)` | `s < 0`; `n = 0`; explosive `ω` | `s.toNNReal = max(s,0)`; `s = −1`: `S_0 = 0 ≤ 0 < S_1` iff `T 0 > 0`, count `0`; explosive: count `0` by definition, so in the `n = 0` set only | true | none |
| 2.3 route, step 2 (support) | `T 0 < t`, `T 1` small and large; `T 0 = 0` | velocity `cσ` on `[0,T 0)`, `−cσ` on `[T 0, min(T 0+T 1,t))`, lengths `T 0 > 0` and `min(T 1, t−T 0) > 0`, so `|X_t| ≤ |c|(t − 2·min(…)) < |c|t`; with `T 0 = 0` allowed and `T 1 > t`, `X_t = −cσt` | sound; positivity needed and now cited | none |
| 2.3 Needs (2.1 dropped) | each input of the route | atoms: Poisson count at `n=0`; support: positivity, nonexplosion; step 3: product law, Fubini; nothing of 2.1 used | correct | none |
| 3.1 route: law of the real sequence | carrier | `expMeasure a` is a measure on `ℝ`, `T n` is `ℝ≥0`-valued; the product law is that of `(T n : ℝ)` on `ℕ → ℝ` | corrected sentence true | none |
| 3.3 route, step 1 (continuity of `v`) | `r₀ = 0`; `r₀ > 0`; `m = 0` | `r₀=0`: `V_r = V_0` on `[0, T 0)`, `T 0 > 0` a.s.; `r₀>0`: `N` constant near `r₀` unless `S_m = r₀`; `gammaMeasure m a = volume.withDensity …`, so `P(S_m = r₀) = 0` for `m ≥ 1`; `S_0 = 0 ≠ r₀` | sound | none |
| 3.5 route | `t = 0`; `t > 0`; `s = 0`; `ξ = 0` | `t=0`: `X = 0`, `N(0,0) = δ_0`; `t>0`: `e^(−at)cosh(rt) = (e^((r−a)t) + e^(−(r+a)t))/2 → e^(−stξ²/2)/2`; sign term `≤ (|c_m||ξ|/r_m) e^((r_m−a_m)t) → 0`; `ξ=0`: `r=a`, value `(1+e^(−2at))/2 + (1−e^(−2at))/2 = 1` | theorem and route true | none |
| 3.5 Check: `a_m → ∞` needed | `a_m = c_m = 1`, `t = 1` | mass of `{−1,1}`: `P(σ=1)e^(−1) + P(σ=−1)e^(−1) + ν({±1}) = e^(−1) + 0`; portmanteau: limit mass `≥ limsup = e^(−1)`; `N(0,1)({±1}) = 0` | Check true | none |
| 3.5 Check and Examples: `a_m = m + 1` | `m = 0` | `a_0 = 1 > 0` (with `a_m = m`, `expMeasure 0 = 0` and the hypotheses fail at `m = 0`); `c_m²/a_m = s` | true | none |

The rows for the untouched statements stand as in the previous review, of `d4f7455`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ContinuousTimeMarkovChains 2.2 | yes, on main | yes | hypotheses `P 0 = 1`, semigroup law for `s, t ≥ 0`, row stochastic, continuity at `0` within `[0,∞)`; step 2 now derives the semigroup law from either starting state, step 3 the other three |

- Source locators checked against the text: 0 in this round (the changed passages carry no source locator; the 9 of the previous review stand).
- Library declarations opened at the pins: 13. Tau Ceti: `ae_pos_of_hasLaw_expMeasure` (`TauCeti/Probability/Distributions/Exponential/Basic.lean`), `ae_tendsto_arrival_atTop_of_expMeasure`, `hasLaw_arrival_gammaMeasure` (requires `n ≠ 0`), `measureReal_renewalCountNat_eq_of_expMeasure` (`TauCeti/Probability/Renewal/Exponential/Basic.lean`, the path the README now gives), `renewalCountNat`, `renewalCountNat_eq_iff`, `measurable_renewalCountNat`, `arrival_add`, `measurable_arrival`. Mathlib: `gammaMeasure` (a `withDensity` of Lebesgue measure), `iIndepFun_iff_map_fun_eq_infinitePi_map`, `hasDerivAt_exp_smul_const`, `TendstoInDistribution.of_tendsto_charFun`.
- Cross-roadmap citations resolved on main: ContinuousTimeMarkovChains 2.2 (README and `Suggested.lean`).
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks rerun on this head: all pass; one note on the bare `import Mathlib`, which is not a remark.
- Elaboration of `TauCetiRoadmap/RandomTelegraphProcess/Suggested.lean`: 9 `sorry` warnings, nothing else; the file is unchanged since `d4f7455`, so the signature comparison and the one-tactic probe of the previous review stand.
- No change outside the roadmap folder against the base; no `set_option`, no sorry'd data; no layer added, removed or reordered.
- Title and description read against this head: nothing contradicted (9 theorems, 4 definitions, the suppliers and the boundaries are as described).

Overlap check: read MarkovChainsAndRenewal, RuinTheory, MartingaleCentralLimitTheorem, ShotNoiseAndCampbellTheorem, LindleyRecursionAndQueueRuinDuality, SeriesOfIndependentRandomVariables as in the previous review (the third list is empty; the change adds no object); nothing shared.

Source independence: changed passages only; 6 passages compared with 2 sources (Kolesnik2014, IacusYoshida2006), none shared: the changed text is the roadmap's own proof routes, which neither source contains; largest share Kolesnik2014, 7 of 11 locators; contents not compared again (no layer added, removed or reordered). Durrett's text and contents could not be read.

Research link: The headline targets are the Goldstein (1951) and Kac (1974) telegraph model; Kolesnik (2014) uses the law and the characteristic function (its (2.1)–(2.12)) for sums of telegraph processes, and Iacus and Yoshida (2006) use the moments (their (2.1), (2.2)) for estimation. Rests on the two sources read.

## Not verifiable

- Durrett, *Essentials of Stochastic Processes*, §4.1 pp. 127–128 with (4.3) (cited in 2.1) and §4.2 Example 4.8 p. 132 (cited in 1.1): not read, as in the previous review; both locators are in untouched text and attribute statements the roadmap proves itself.
- Kac (1974), Goldstein (1951), Orsingher (1990): cited for origin only, with no locator; not opened.

## Source issues

- **Gap** in Kolesnik2014 at (2.12), printed page 5: the source says the hyperbolic branch, with the square root of `λ² − c²ξ²` in a denominator, applies for `|ξ| ≤ λ/c`, endpoint included; it should be read at `|ξ| = λ/c` as the limit `e^(−λt)(1 + λt)`; affects nothing.

## For the human reviewers

- **Licence.** The README reads Durrett's book at `sites.math.duke.edu/~rtd/EOSP/EOSP2021.pdf` (README References); the sources service could not classify that host as the author's own page.
- **Scope.** The sources read are two arXiv preprints (Kolesnik2014, IacusYoshida2006) citing Goldstein (1951) and Kac (1974); 2.1, 3.1, 3.2 and 3.5 are marked "proved here" with no source stating them in this form.
- **Not tested.** Durrett's text and table of contents were not read; the wording of 1.1 and 2.1 was not compared with it (2 of 11 locators).
