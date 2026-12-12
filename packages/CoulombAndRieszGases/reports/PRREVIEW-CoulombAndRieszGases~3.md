# Review of CoulombAndRieszGases (pull request #5420 at 7344e82)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and the full pass over this head found no false, vacuous or unowned statement. The passages changed since then were recomputed and hold: the mass-weighted truncation, the thermal energy in Kullback–Leibler form, the corrected tail, boundary-layer and expansion bounds of §1.7, the eventual hypothesis (A5), and the shift and tightness steps of §2.2. There are five small corrections (four of them carried over unrepaired from the previous review) and one format note, none blocking, and one question for the author. Three points are left for the human reviewers.

## C01 — In the expansion of §1.7 the constant depends on `m`, and one letter `C` cannot stand both in front of and inside the exponential

The list of §1.7 opens with "there is `C` depending only on `V` and `d`" (line 754), and the expansion item (line 780) bounds the error by `Cθ^{(n+γ′)/2}exp(−C log²(θdist(x, ∂Σ)²)) + Cθ^{1+n−m+γ′/2}`. [AS22, Proposition 6.1] gives a constant "depending only on `V`, `d`, `n`", and its proof ends with constants that depend on `m` ((6.11)); for a smooth `V` the item quantifies over every `m`. Inside the exponential the proof has a small constant `c` ((6.11) again), while the prefactor is large: with a single `C` chosen once, `exp(−C log²(…))` is a stronger bound than the source proves. The same slip was repaired in this head for the boundary layer, which now reads `−Cθdist² − C` and `−θdist²/C + C`. Write `C_m θ^{(n+γ′)/2}exp(−log²(θdist(x, ∂Σ)²)/C_m) + C_m θ^{1+n−m+γ′/2}` with `C_m` depending on `V`, `d` and `m`.

## C02 — The module docstring says the Ginibre bridge lacks a carrier, but the Ginibre matrix law is in the pinned Tau Ceti

Unchanged since the previous review. The last sentence of the docstring's list (`Suggested.lean`, line 37) puts "the bridge to the Ginibre ensemble (§2.2)" among the targets that "lack a carrier at the pinned revisions". What it names as missing, RandomMatrices §5.4's eigenvalue density, is a theorem; the carrier `ginibreComplex` is defined in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin. Move the bridge to the targets left out by choice, with §5.4 named as what its proof uses (or state it).

## C03 — The parenthesis on the Bakry–Émery criterion in §2.4 describes only the case `s ≥ 0`

Unchanged since the previous review. The Poincaré and logarithmic Sobolev item (line 1071) glosses the supplier's theorem as the criterion "for a density vanishing on the boundary of a convex domain". For `−1 ≤ s < 0`, `g(0) = 0`, so the density `e^{−U}` of the ordered gas is positive on the walls `x_i = x_{i+1}`. The item is unaffected (MarkovDiffusionOperators §9.2 takes any log-concave `h`). Say "for a log-concave density on a convex domain, vanishing on its boundary or not".

## C04 — Two page numbers of [S] are off by one

In the Conventions, the hypotheses on `V` are given as "([S], pp. 31, 33, 49, 51)" (line 90): (A5) is displayed at the foot of p. 50, and p. 51 opens with Lemma 2.18 (carried over from the previous review). In the same list, "([S, (2.2.3)–(2.2.4)], p. 39)" (line 69): (2.2.4) is on p. 40. Write "pp. 31, 33, 49, 50" and "pp. 39–40". The other 67 page and number locators into [S] agree with the arXiv v1 text.

## C05 — The description still asks to "review only the second commit", and the branch now has five

The description says: "until that PR merges this one also contains its commit, so please review only the second commit". The branch has two commits for RieszPotentialTheory (the first and the fourth) and three for this roadmap and its supplier statements (the second, third and fifth). The text that would be right: "this one also contains its commits; the commits of this pull request proper are the second, the third and the fifth". Two things a reader of the description is not told: §2.2 now also consumes LargeDeviations §6.2 (exponential tightness of i.i.d. empirical laws), and the planar logarithmic equilibrium measures without field are left to AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (the README's scope section states both).

## N01 — Twenty-two proposed names are still in code font

The "Names" paragraph of the Conventions says which names are declared; the proposed ones (for example `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `IsThermalEquilibrium.density_boundary_layer`) are still typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would settle it at the place of use.

## Questions for the author

- §1.7 and `IsThermalEquilibrium.abs_gasPotential_sub_le` state the bounds for every `θ > 2`, as [S, Theorem 2.2] does. [AS22] uses the kernel `|x|^{2−d}` with `c_d = d(d − 2)|B₁|` ((1.5)), while the README and [S, (1.1.11)] use `|x|^{2−d}/(d − 2)` with `c_d = |S^{d−1}|`; so [AS22]'s `(V, β)` is the README's `((d − 2)V, θ/(d − 2))`, and [AS22, Theorem 1] for `β > 2` covers `θ > 2(d − 2)`. For `d ≥ 4`, is the range `2 < θ ≤ 2(d − 2)` meant to rest on [S]'s statement alone, or on a remark that the threshold in [AS22] is arbitrary (its Lemma 3.3 takes `β ≥ 1`)? What stopped me: checking it needs the proofs of [AS22, §§3–5] reread with a lower threshold, which I did not do.

## Verified sound

Findings of the previous review, at this head: it had none. Its small corrections: C01 (Ginibre docstring) not repaired, "the bridge to the Ginibre ensemble (§2.2) needs RandomMatrices §5.4's eigenvalue density" is still in the list of missing carriers (C02 above); C02 (Bakry–Émery gloss) not repaired, "for a density vanishing on the boundary of a convex domain" (C03 above); C03 ((A5) on p. 50) not repaired, "pp. 31, 33, 49, 51" (C04 above); C04 (description) not repaired (C05 above); N01 not repaired (N01 above).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `truncatedIntegral` (changed) | probability `μ`; `μ = 0`; `c • μ`, `c = 0`, value `⊤` or `⊥` | `∫(K−a)₊ + a = ∫max(K, a)`; `0 + 0 = 0`; each term scales by `c`; `0·⊤ = 0 =` value at `0` | definition is the intended integral | none |
| 1.1 `gasPotential_smul` (new) | `c = 0`; `h^μ = ⊥` (`s < 0`, no moment) | both sides `0`; `c·⊥ = ⊥` for `c > 0` | true; not closed by `rfl` or `simp` | none |
| 1.1 annulus means (changed) | `μ = 0`; `μ = δ₀`; mass `m` | `0/∫g → 0`; ratio `1`; limit `m` | agrees with README | none |
| 1.1 subordination formulas | `q = p/2`; Frullani | `∫(1−e^{−tu})t^{−1−q} = u^qΓ(1−q)/q`, so `c_p = (p/2)/Γ(1−p/2)`; `∫(e^{−t}−e^{−tu})/t = log u` | agree | none |
| 1.2 non-existence route (changed) | `c₀ ≤ 0`; `c₀ ∈ (0, 1)` | `c₀g ≤ c₁g` since `g > 0`; domination gives `h^μ ≤ c₁g`, annulus ratio `1 > c₁` | contradiction as claimed | none |
| 1.2 weak-confinement Check (changed) | `|x| < 1`, `a ≥ 0`; `a < 0` | `sa(|x|^{−s} − 1) ≥ 0`; negative | hypothesis holds exactly for `a ≥ 0` | none |
| 1.2 Riesz quadratic Check | `d = 1`, `s = ½`, `V = x²` | `a = Γ(¼)Γ(7/4) = 3.3322`, `k = 1/a`, `R^{5/2} = a/B(½, 7/4) = 2.3176`, `R = 1.3996`, constant `2R² = 3.9179` | agree | none |
| 1.3 `thermalEnergy` (changed docstring) | algebra of [S, (2.5.3)] | `θ⁻¹KL = θ⁻¹∫μ log μ + ∫(V + g₋) + θ⁻¹ log ū`; interaction `= ½∬g − ∫g₋` | sum is `E + θ⁻¹∫μ log μ` | none |
| 1.3 Check, split form (new) | `d = 1`, `s = ½`, `θ = 1` | `∫e^{−V} = 2[−1/log(e+x)]₀^∞ = 2`; `∫Vρ ≥ ∫dx/((e+x)log(e+x)) = ∞`; `KL(ρ‖ρ) = 0` | true | none |
| 1.4 route, `s = 0` (changed) | density `2/(x log³x)` on `[e, ∞)` | mass `[−1/log²x] = 1`; `∫log x = 2`; `∫x^ε = ∞` | true | none |
| 1.4 Fourier constant | `d = 1`, `s = −1` | `π^{−3/2}/((−1)(−2√π)) = 1/(2π²)` | positive, as needed | none |
| 1.5 Checks | `a_{4,1}`; `b_3`; `α = 0.4` | `1/(Γ(3/2)Γ(5/2)) = 0.848826`; `½(1 − 2 log 2)`; `0.45815 + 0.75·0.51083 = 0.84127` | agree | none |
| 1.5 radial Coulomb, Lean | `d = 1`, `v = r²/2`; slow `w → 1` with `F ∉ P_s` | `μ([−r, r]) = r = v′(r)`; a minimizer in `P_s` forces `F = w` on gaps and tails | true | none |
| 1.7 tails, `d = 2` (changed) | `V = |x|²/2`, `x → 0`; [AS22, (3.9)] | printed bound `C|x|^θe^{−θ(V−C)} → 0` against `μ_θ > 1/C` on `Σ`; source proof has `max(1, log|x|)` | README's `log max(1, |x|)` right | source issue |
| 1.7 boundary layer (changed) | `μ_θ = exp(−θζ + O(1))`; circle law | `α dist² ≤ ζ ≤ C dist²`; `ζ = t + t²/2 − log(1+t) = t² − t³/3 + …` | two coefficients needed | none |
| 1.7 expansion (changed) | `d = 2`, `V = |x|²/2`, `|x| = 1 − 1/θ` | `M(r) ≤ 1 − aθ^{−1/2}`, `(log μ_θ)′ ≤ −(a/2)√θ` on a layer of width `(a/4)θ^{−1/2}`, so `μ_θ ≤ e^{−a²/16}/π`; printed bound `→ 0` | restriction `dist ≥ Kθ^{−1/2}` needed and matches [AS22, (6.7)–(6.11)] | C01 (constants) |
| 1.7 normalization against [AS22] | kernels and `c_d` | `g_AS = (d−2)g`, `β = θ/(d−2)`; potential bound `C/((d−2)β) = C/θ` | forms agree; range of `θ` for `d ≥ 4` | question |
| 2.2 eventual (A5) (changed) | `d = 1`, `s = 0`, `V = 2 log(1+|x|)`, `β = 2` | integrand `≍ |x|^{ε−θ}`; `θ = 1`: never integrable; `θ = 2N`, `ε = ½`: `|x|^{−3/2}` | true; one `N₀` gives a uniform `ε` for `θ ≥ θ_{N₀}` | none |
| 2.2 continuity counterexample | `V = 0` on a segment, `M + |x|²` off it | free energy `→ −M − min E_{|·|²}`; `min E_V ≤ ½ log 2` | continuity needed | source issue |
| 2.2 tightness at fixed `θ` (changed) | Sanov's upper bound on `(K_M)ᶜ` | closure of `(K_M)ᶜ` is everything, infimum `0`; `ρ^{⊗N}(μ̂_N ∉ K_M) = 1` | source step gives no decay; README's route sound: `e^{CNθ − MN}` | source issue |
| 2.2 shift of the rate (changed) | `d = 1`, `s = −1`, `V = x²/2 − 1` | on the unit cube `H_N ≤ −N²/2`, `βN·N²/2 = Nθ/2`, `Z ≥ e^{Nθ/2}` | rate `E + C` needed before normalizing | none |
| 2.2 Check against RandomMatrices §9.3 (changed) | semicircle; translate by `1` | `E_V = ¼ + ½ = ¾`, `E = ⅛ + ¼ = ⅜`; `(β/2)(2E − ¾) = β(E − ⅜)`; cost `¼` | same principle | none |
| 2.2 Lean principles (changed) | rate at `E = ⊤`; fixed `θ` | `(⊤ − m).toENNReal = ⊤`; `gasTheta = θ(N+1)^{s/d−1}(N+1)^{1−s/d} = θ` | README equals Lean; good rate stated | none |
| 2.3 Gamma law and Check (changed) | substitution `x = (1+t)^{−1/a}y`; `a = 0` | `(1+t)^{−(nd/a + n(n−1)b/(2a))}`; `Z ≥ λ^{nd}Z` forces `Z ∈ {0, ∞}` | true | none |
| 2.3 exact laws | β-Ginibre; β-Hermite; general `s` | means `2/β + (N−1)/2`, `2/β + N − 1`; variance `n/(2βγn^{1−s/d})` | agree | none |
| 2.4 constants | `s = 0`, `V = x²/4`, `f = ∑x_i` | `Var = 2/β = (2/(βn))·n` | equality | none |
| 1.2 Checks of [S, Example 2.12] | `V = |x|²`, `d = 2` | density `ΔV/c_d = 4/(2π) = 2/π`, not `1/π` | README's `|x|²/2` right | source issue |
| every declaration, binders and one-tactic probe | `#check @name` on 103 names; `rfl`, `simp`, `infer_instance`, `simp_all` on 60 theorems | all types as in the README; 60 of 60 not closed | no padding by one tactic | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RieszPotentialTheory §1.1 | yes | yes | spatial means, `tendsto_rieszPotential_ballAverage` |
| 1.1 | RieszPotentialTheory §2.1 | yes | yes | `rieszEnergyDiff_nonneg`, `rieszEnergyDiff_eq_zero_iff` |
| 1.1 | RieszPotentialTheory §4.1 | yes | yes | harmonicity type and first maximum principle |
| 1.1 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle, `IsSuperharmonicOn` |
| 1.2 | RieszPotentialTheory §3.2 | yes | yes | `capacity_eq_zero_iff_forall_measure`, `capacity_iUnion_eq_zero` |
| 1.2 | RieszPotentialTheory §4.2 | yes | yes | domination for `α < 2` against an α-superharmonic `f`, here `c₁|x|^{α−n}` |
| 1.2 | CapacityAndFinePotentialTheory §5.1 | yes | yes | domination principle for a nonnegative superharmonic majorant |
| 1.2 (Check) | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §§1.2–1.4 | yes (on main) | yes | not a supplier |
| 1.4 | RieszPotentialTheory §1.2 | yes | yes | `integral_rpow_mul_eq_integral_fourier` |
| 1.4 | RieszPotentialTheory §2.1 | yes | yes | `rieszEnergyDiff_eq_integral_fourier`, finite positive measures |
| 1.5 | RieszPotentialTheory §3.1 | yes | yes | equilibrium measures of balls, `α < 2` |
| 1.5 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle |
| 1.5 | NewtonianPotentialAndKelvinTransform §4.1 | yes | yes | `integral_newtonianKernel_sub_smul_sphere`, `n ≥ 3` |
| 1.5 | SpecialFunctionsHigherSpheres §1.2 | yes | yes | `integral_inner_sphereMeasure`, `n ≥ 2`, continuous `f` |
| 1.5 | SpecialFunctionsHypergeometric §§1.1, 4.2, 6.1, 7.1 | yes | yes | `ordinaryHypergeometric_one`, `tendsto_gaussHypergeometric_one` declared |
| 1.5 (Check) | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §1.4 | yes (on main) | yes | `isEquilibriumMeasure_circleMeasure` |
| 1.6 | CapacityAndFinePotentialTheory §1.1 | yes | yes | as above |
| 1.6 | PDE §§3.2, 3.3, 5.7 | yes | yes | Harnack; interior `W^{2,p}` for `Δu = f` |
| 1.7 | PDE §§3.2, 5.3, 5.4 | yes | yes | maximum principles, Schauder, De Giorgi–Nash–Moser |
| 2.1 (Check) | ZerosOfOrthogonalPolynomials §2.2 | yes | yes | `Polynomial.hermite_equilibrium_iff` |
| 2.2 | RandomMatrices §5.4 | yes (this pull request) | yes | `ginibreComplex_eigenvalue_density` |
| 2.2 | LargeDeviations §1.2 | yes (this pull request) | yes | `normalize` needs finite measures and `⨅ I < ⊤`; `tendsto_log_measure_univ` unconditional |
| 2.2 | LargeDeviations §§1.4–1.5 | yes | yes | weak principle from balls, exponential tightness |
| 2.2 | LargeDeviations §6.2 | yes (on main) | yes | `isExponentiallyTight_empiricalLaw`, Polish space, speed `n + 1` |
| 2.2 (Checks) | RandomMatrices §§9.3, 9.4, 10.3 | yes | yes | speed `(n+1)²`, rate `(β/2)(E_V − ¾)` |
| 2.4 | MarkovDiffusionOperators §9.2 | yes (this pull request) | yes | any log-concave `h`, on `EuclideanSpace` |

- Source locators checked against the text: 69 distinct citations of [S] (arXiv v1) by number and printed page, two off by one page (C04); [S, Theorems 2.2 and 3.3, Example 2.12, Remark 2.17, Lemma 2.18, pp. 69–70] read in full; [AS22] (1.5), (1.14)–(1.30), Lemma 3.3, (3.9), Proposition 6.1 with (6.1)–(6.11); [DOSW] Theorems 2.1 and 2.4, Remarks 2.3 and 2.5, Corollary 2.6.
- Library declarations opened at the pin: `IsGoodRateFunction`, `HasLDP` (`TauCeti/Probability/LargeDeviations/Basic.lean`), `ginibreComplex` (`TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`), `TendstoGamma.tendsto_iInf`, `TendstoGamma.isMinOn_of_tendsto`; 35 further cited Mathlib and Tau Ceti names found by search at the pins, none missing.
- Cross-roadmap citations resolved: 26 rows, all found, on main or in this pull request.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folders the pull request names.
- Elaboration: the targeted build succeeds; `sorry` is the only warning (60 theorems); no `set_option`, no `lemma`, no sorried data.
- Headline theorems stated: existence, uniqueness and Frostman characterization; thermal equilibrium and its Euler–Lagrange equation; extension identity and Fourier form; coincidence set, optimal regularity, identification; thermal approximation; Γ-convergence and minimizers; both large deviation principles with good rates and free energies; exact Gamma and Gaussian laws; Poincaré and logarithmic Sobolev inequalities. Named as not statable: fractional Laplacian, `H¹_loc` obstacle problem, superharmonicity.
- Downstream use: the low-temperature large deviation principle of §2.2, 6 clauses: Gibbs measure → `gasMeasure`; empirical measure → `empiricalMeasure`; speed → `gasInverseSpeed`; principle and goodness → Tau Ceti `HasLDP`, `IsGoodRateFunction`; rate → `gasEnergy` (§1.2); hypotheses → `IsGasAdmissible`, `ThermalIntegrable'` eventually, continuity.
- Downstream use: existence, uniqueness and Frostman characterization of §1.2, 5 clauses: kernel → `gasKernel`; energy → `gasEnergy` through `truncatedIntegral`; class `P_s` → `HasGasMoment`; polar sets → `IsGasPolar`; constant → `gasFrostmanConstant`. Poincaré inequality of the ordered gas, 4 clauses: ordered gas → `orderedGasMeasure`; inequality → Tau Ceti `PoincareInequality`; convexity → Mathlib `StrongConvexOn`; supplier → MarkovDiffusionOperators §9.2.

Overlap check: read RieszPotentialTheory, LargeDeviations, CapacityAndFinePotentialTheory, LogConcaveFunctionalInequalities, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (and RandomMatrices, MarkovDiffusionOperators); Riesz kernels with `s > 0` without field: RieszPotentialTheory; planar logarithmic equilibrium without field, with segment, circle and disc: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (on main), agreements here as Checks; one-dimensional β-ensemble principle: RandomMatrices §9.3; exponential tightness of i.i.d. empirical laws and Sanov's theorem: LargeDeviations §§6.2–6.3; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2; the equilibrium problem with a field, its obstacle problem and the gas: this roadmap.

Source independence: 9 passages compared with 3 sources ([S], [AS22], [DOSW]), none shared beyond formulas, standard names and hypothesis lists; largest share [S], 85 of 155 locators; contents compared with [S]: independent (Layers 1 and 2 cover its Chapters 2 and 3, but §1.3 precedes §1.4, §1.6 merges its §§2.3–2.4, §§1.3 and 1.7 split its §2.5, and §§1.1, 1.5, 2.3, 2.4 have no counterpart). [BHS] and its table of contents could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures (Theorem 3.3), after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022, Theorem 1); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023, Theorem 2.4). Rests on the README's sources, which I read.

## Not verifiable

- [BHS] (25 locators): a Springer monograph behind a paywall; no legal copy read.
- [L] (5 locators): Springer Grundlehren, not readable; the statements are those RieszPotentialTheory quotes.
- [SZ]: read in its arXiv version; the numbering of the EMS book was not compared.
- [CS07], [Fre72], [Caf98], [PSU], [CSS08], [BGL], García-Zelada: cited for attribution or route; not read.
- [Dyd12]: cited without a theorem number; the formula was checked by computing the case `d = 1`, `s = ½`.
- [S, (2.5.25)] and [AS22, (1.23)]: the text extraction does not show whether the two sides carry `θ/C` or `θC`, so the printed form was not compared with the README's.

## Source issues

- **Error** in S at (2.5.23), printed p. 55, and in AS22 at (1.21) and (3.8): the source says the planar tail bound has `log|x|` in the exponent for every `x`; it should be `log max(1, |x|)`, as in the proof's (3.9), the printed bound vanishing at the origin; affects a stated result.
- **Error** in S at (2.5.31), printed p. 55, and in AS22 at (1.29) and (6.4): the source says a norm over the whole droplet is bounded by a quantity depending on the point; it should be a local bound at points at distance at least a multiple of `θ^{−1/2}` from the boundary; affects a stated result.
- **Gap** in S at the proof of Theorem 3.3, Step 3, printed p. 70: the source says Sanov's upper bound on the complement of an entropy sublevel gives exponential tightness; it should use the exponential tightness of i.i.d. empirical laws, that complement being dense with probability one; affects the proof.
- **Error** in S at Theorem 3.3, first item, printed p. 65: the source says the low-temperature principle holds for finite-valued lower semicontinuous potentials; it should assume the potential continuous, since changing it on a null segment changes the rate but not the Gibbs measure; affects a stated result.
- **Error** in S at Example 2.12, printed pp. 34–35: the source says the potential `|x|²` gives the uniform law on the unit disc; it should be `|x|²/2` for the energy (2.0.2), the density being `ΔV/c_d`; affects nothing.

## For the human reviewers

- Not tested: [BHS] carries 25 of 155 locators and neither its text nor its table of contents could be read; wording and arrangement were compared with [S], [AS22] and [DOSW] only.
- Scope and arrangement: the description presents the roadmap as "after Serfaty, *Lectures on Coulomb and Riesz gases* (Chapters 2–3)"; Layers 1 and 2 cover those two chapters, with four sections (§§1.1, 1.5, 2.3, 2.4) that have no counterpart there.
- Sources: the README departs from [S] and [AS22] in places it documents (continuity in Theorem 3.3, the tail and expansion bounds of Theorem 2.2, the tightness step, the constants of (1.1.13), the range `−1 ≤ s < d − 2`); the first four were recomputed here.
