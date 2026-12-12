# Review of EulerAndNorlundPolynomials (pull request #4359 at 6fa3a41)

**Verdict:** accepted

**Summary.** Accepted: no finding. After the move of Layers 5–6 from a local copy of a formal power to Tau Ceti's `PowerSeries.binomialPow`, every identity, Check and route identity of Layers 1–7 was recomputed exactly and holds, the Tau Ceti and Mathlib declarations the README names exist at the pins with the hypotheses it attributes to them, and all 46 DLMF locators agree with the text. There are one small correction and three format notes, none blocking. For the human reviewers: Roman and Comtet could not be read (28 locators), and the scope, the relation to the author's two prior formalizations and two consumer lines in neighbouring roadmaps are theirs to judge.

## C01 — The "Beyond" list attributes the factorization used in 1.5 to the wrong part of DLMF §24.12

In "Beyond this roadmap", the bullet on inequalities and zeros reads "the real zeros of `Eₙ` (DLMF §24.12(ii), p. 594), of which 1.5 uses one factorization". A reader who opens §24.12(ii) (real zeros of the Euler polynomials) does not find `E₅(x) = (x − 1/2)(x² − x − 1)²` there: it is the last sentence of §24.12(iv), on multiple zeros (DLMF §24.12 line 434), which is what 1.5 itself cites. Writing "(DLMF §24.12(ii) and (iv), p. 594), of which 1.5 uses the factorization of (iv)" would make the two places agree.

## N01 — In Conventions, "Statements with the other convention `B₁ = +1/2` are false at `n = 1`; the Checks of 3.2 and 7.1 record this" (lines 79–80): the Check of 3.2 fails at `n = 0` of its statement (it is `B_{n+1} = B₁` that enters, giving `E₀(0) = −1`). "false where `B₁` enters" would cover both. This note was made on the previous head and the sentence is unchanged.

## N02 — `eulerZeroPowerSeries_mul_exp_add_one` (6.1, `G (eᵗ + 1) = 2`) elaborates with an instance argument `[BinomialRing K]` that neither `eulerZeroPowerSeries` nor the statement uses: it is picked up from the section's `variable` line. Stating it before that line, or under `omit [BinomialRing K] in`, would give the statement the generality of the definition it is about.

## N03 — Two *Needs:* lines omit inputs their routes name: 6.2 proves order `1` from "the expansion at `0` of 1.2" and lists 6.1 and 5.2 only; 4.3 uses `Antitone.alternating_series_le_tendsto` and `Antitone.tendsto_le_alternating_series` and lists only `Asymptotics.isEquivalent_of_tendsto_one`.

## Verified sound

Earlier remarks, at this head. The previous review (at 3378dfc) had no finding. Its C01 (the description recorded two open suppliers at stale heads and one neighbour as open) is repaired: the description now lists StirlingLahAndBellNumbers and ExponentialFormulaAndLabelledStructures "On main", says "FormalLagrangeInversion (on main) is not a supplier", and names AnalyticCombinatoricsSingularityAnalysis without a number. Its N01 is not repaired (N01 above).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, monic, generating function | `n ≤ 14`; `+½` variant | `E₃ = x³ − (3/2)x² + ¼`, `E₅ = x⁵ − (5/2)x⁴ + (5/2)x² − ½`; all monic of degree `n`; variant `E₁ = x + ½` | holds |
| 1.2 derivative, translation | `n ≤ 14`; `n ≤ 9` at 36 rational pairs `(x, h)`; `n = 0` | both sides equal; `n = 0`: `0 = 0` | holds |
| 1.3 difference, reflection, negative argument, value at 1 | `n ≤ 14`; `n = 0` | equal as polynomials; `E₀(1) = 1`, `−E₀(0) = −1` | holds |
| 1.3 uniqueness | `𝔽₂` | `1 ↦ 1 + 1 = 0`; over `ℚ` the map doubles the leading coefficient | holds |
| 1.4 alternating sums | `n, m ≤ 8`; `(3,2)`; DLMF form at `(0,1)` | `14 = 55/4 + 1/4`; DLMF form doubled: `2` against `0` | holds |
| 1.4 odd multiplication | `m = 1,3,5,7`, `n ≤ 7`; `m = 2, n = 0` | equal; `m = 2`: `1` against `0` (excluded by `Odd m`) | holds |
| 1.4 product formula | `n ≤ 8`, 36 pairs `(x, h)` | equal; `2G + 2G′ = 4/(eᵗ+1)² = G²` | holds |
| 1.5 Sheffer, not orthogonal | three-term attempt | `α₀..₃ = ½`, `β = ¼, ½, ¾`; residual `−1/8`; `E₅ = (x − ½)(x² − x − 1)²` expands equal | holds |
| 2.1 `sech`, sign, 24.5.4, 24.5.5 | `n < 20` | zigzag `1,1,1,2,5,16,61,272,1385,7936,50521`; `E₀…E₁₀ = 1,0,−1,0,5,0,−61,0,1385,0,−50521`; product `= 2`; 24.5.4 at `n = 0`: `1` | holds |
| 2.2 midpoint, expansion at ½, sums of products | `n ≤ 14` | `E₄ = 16 · 5/16`; `n = 2`: `−2 = −8 · ¼`; second form with `B_{n+2}` equal | holds |
| 3.1 `euler_eq_bernoulli`, 24.4.22, 24.4.14, Raabe, even multiplication | `n ≤ 14`; `m = 2,4,6`; `m = 3` | all equal as polynomials; even formula false at `m = 3, n = 1` | holds |
| 3.2 `Eₙ(0)`, Genocchi, tangent, `Bₙ(1/4)` | `n ≤ 14` incl. `n = 0` | `Eₙ(0) = 1,−½,0,¼,0,−½,0,17/8,0,−31/2`; `G₁..₈ = 1,−1,0,1,0,−3,0,17`; `B₁(¼) = −¼`, `B₃(¼) = 3/64`; `n = 0`: `1 = 1` | holds |
| 3.3 24.4.17, 24.4.15 | `n ≤ 8` incl. `n = 0` | `n = 0`: `1 = 1`; `n = 1`: `−1`, `1/6` | holds |
| 4.1 Fourier series | `n = 1, 2`; `x = 0, 1/7, ¼, ½, 5/6, 1, 3/2` | sine series agree to `10⁻⁸`, cosine to `10⁻⁵`; `x = 3/2`: `−0.968946` against `−2.906838` | holds |
| 4.2 beta values, partial sums, odd reciprocal powers | `n = 0,…,5` | `0.7853981634`, `0.9689461463`, `0.9961578281`, `0.9995545079`, `0.9999496842`, `0.9999943750`; `N = 10⁴`: `0.7853731634`; `π²/8 = 1.2337005501` | holds |
| 4.3 growth | `n = 1,…,5` | ratio `= β(2n+1)`; lower bounds `0.962963`, `0.995885`, `0.9999943550` | holds |
| 5.1 order `−1`, reflection | 10 coefficients; 14 rational orders | `F⁻¹ = 1, ½, 1/6, 1/24`; `F² = 1, −1, 5/12, −1/12` (ordinary square); `F(−t) = 1 + t/2 + t²/12` | holds |
| 5.2 generating function, orders 0, 1, derivative, addition, difference, complementary argument, recurrence | `n ≤ 10`, 14 orders (identities of degree `≤ n` in `a`); addition `n ≤ 6` | `B₁^{(a)} = x − a/2`, `B₂^{(a)} = x² − ax + a²/4 − a/12`; `B₂^{(2)}(0) = 5/6`; `B₁^{(−1)}(0) = ½`; `tF′ = F − F²eᵗ` | holds |
| 5.2 closed form and its route | `n ≤ 10`; control `q` | `B_n^{(n+1)} = (x−1)⋯(x−n)`; `q` satisfies difference and complementary argument, `q ≠ B₂^{(3)}` | holds |
| 5.3 Nörlund polynomial, special orders | `n ≤ 10`, `k ≤ 7` incl. `k = 0`, `1 ≤ m ≤ n ≤ 10` | `−x/2`, `x²/4 − x/12`, `−x³/8 + x²/8`; `n`-th difference `/n! = (−½)ⁿ`, `(n+1)`-st `= 0`; `3 · 1 = S(3,2)`; `H₂ = 3/2`; `n = 0`: `1 ≠ H₀` | holds |
| 6.1 `G`, order `−1`, reflection | 10 coefficients, 14 orders | `G = 1, −½, 0, 1/24, 0, −1/240`; `G⁻¹ = 1, ½, ¼, 1/12`; `G² = 1, −1, ¼, 1/12`; `G(eᵗ + 1) = 2` | holds |
| 6.2 all identities, `sech²` | `n ≤ 10`, 14 orders | `E₂^{(a)}(0) = a²/4 − a/4`, `E₃^{(a)}(0) = −a³/8 + 3a²/8`; order 2: `1, −1, ½, ½, −1`; `2E_n^{(−1)} = xⁿ + (x+1)ⁿ`; `2ⁿE_n^{(2)}(1) = n![tⁿ]sech²` | holds |
| 7.1, 7.2, 7.3 and their routes | `n ≤ 13` | `n = 1`: `−½`, `−½`, `½`; `L((x)_k) = (−1)^k k!/(k+1)` for `k ≤ 9`; `L(p(x+1)) = L(p) + p′(0)` on `xⁿ`, `n ≤ 11`; interpolation step `n ≤ 10`; signed control `−3/2` | holds |

Supplier citations of the sections (the roadmap is new, so every section is in the change):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §2.1 | yes (main) | yes | `IsOrthogonalityMeasure`, `pairing`; local copies agree with its Lean file |
| 1.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §2.3 | yes (main) | yes | `IsOrthogonal`; `isOrthogonal_iff` gives the monic family |
| 1.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §3.3 | yes (main) | yes | three-term recurrence with `βₙ > 0` for `n ≥ 1` |
| 1.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §10.3 | yes (main) | yes | `IsSheffer` over a `ℚ`-algebra; Bernoulli model with residual `−1/24 + 1/30` |
| 2.1 | ClassicalArithmeticCompletion §2.4 | yes (main) | yes | zigzag recursion, signed numbers, odd-index Bernoulli formula |
| 2.1 | ClassicalArithmeticCompletion §2.30 | yes (main) | yes | `(∑ Eₙ Xⁿ/n!) cos X = 1 + sin X` over every `ℚ`-algebra |
| 2.2, 3.3, 4.2, 4.3 | ClassicalArithmeticCompletion §2.4 | yes (main) | yes | `eulerNumber` only |
| 3.2 | ClassicalArithmeticCompletion §2.4 | yes (main) | yes | `eulerNumber` and the tangent–Bernoulli formula |
| 5.3 | ExponentialFormulaAndLabelledStructures §2.2 | yes (main) | yes | `k! ∑ S(n,k) Xⁿ/n! = (eˣ − 1)^k` over `ℚ`; 5.3 uses it over `ℚ` |
| 5.3 | StirlingLahAndBellNumbers §1.1 | yes (main) | yes | `s(n, k) = (−1)^{n−k} [n, k]` |
| 5.3 | StirlingLahAndBellNumbers §1.2 | yes (main) | yes | coefficient of `Xᵏ` in the falling factorial over every ring |
| 5.3 | StirlingLahAndBellNumbers §2.2 | yes (main) | yes | `[n + 1, 2] = n! Hₙ` in `ℚ` |
| 7.3 | StirlingLahAndBellNumbers §1.2 | yes (main) | yes | coefficient of `Xᵏ` in the rising factorial over every semiring |

- Downstream use: the Euler polynomials are Sheffer and not orthogonal (the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral, still there on main and at both open revisions), 3 clauses: the polynomials → 1.1; Sheffer → that roadmap's §10.3; orthogonality measure and system → its §§2.1, 2.3; stated in Lean and elaborates.
- Downstream use: `β(2n+1)` for `n ≥ 1`, 3 clauses: `HasSum` of a real series → Mathlib; `E_{2n}` → ClassicalArithmeticCompletion §2.4 (local copy); `n ≥ 1` → hypothesis `n ≠ 0`; stated in Lean and elaborates.
- Downstream use: `F^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!` over a commutative `ℚ`-algebra, 3 clauses: `F^a` → Tau Ceti `PowerSeries.binomialPow` (needs `[BinomialRing K]`, which Conventions states); `F` → Mathlib `bernoulliPowerSeries`; `B_n^{(a)}` → 5.2; stated and proved in Lean.
- Source locators checked against the text: 46 DLMF locators in the layers (equations of §§24.2, 24.4, 24.5, 24.8, 24.11, 24.14, 24.15, 24.16, Table 24.15.1, §24.12(iv)), all agreeing in statement and printed range; the sampled targets 1.1–1.4, 3.2, 3.3, 4.1, 4.2, 7.1, 7.3 through DLMF; 1.5 through §24.12(iv) and the supplier sections; 5.1 through its computation (it carries no locator); 5.2, 5.3 and 6.2 only through DLMF 24.16.1, 24.16.2, 24.16.9 (their Roman locators are under Not verifiable).
- Library declarations opened at the pins (Tau Ceti f98bd9c, Mathlib 9a422c5): in `TauCeti/RingTheory/PowerSeries/Binomial.lean`, `PowerSeries.binomialPow` and `binomialPow_zero`, `_one`, `_add`, `_neg_mul`, `_neg_natCast`, `_mul`, `mul_derivative_binomialPow`, `rescale_binomialPow`, `map_binomialPow`, `subst_exp_smul_logOf`, each with `constantCoeff f = 1` except `_zero`, as the contract says; `TauCeti.bernoulliFun_ratCast`, `TauCeti.bernoulli_eval_inv_two`, `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`, `TauCeti.fwdDiff_descPochhammer_succ_eval`, `TauCeti.moduleNNRat`, `DirichletCharacter` L-values (primitive `χ`, `2 ≤ k`, the formula Scope quotes); Mathlib's `BinomialRing` instance for a `ℚ≥0`-module; the 34 `#check` lines elaborate with the statements the README attributes to them. Neither pinned library has Euler polynomials, zigzag or signed Euler numbers, Genocchi numbers, Nörlund or higher-order polynomials, Sheffer sequences, or a Bernoulli–Stirling identity.
- Cross-roadmap citations resolved: 20, all on main with the cited content (the 13 rows above; ClassicalArithmeticCompletion headings 2.25, 2.29, 2.44, 2.48, 2.49; FormalLagrangeInversion §1.1 `powOf f a = exp(a • logOf f)`; AsymptoticExpansions §1.4; SpecialFunctionsGamma §4.3; AnalyticCombinatoricsSingularityAnalysis §2.1).
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 49 `sorry` warnings and nothing else. The elaborated types of the 69 declarations were compared with the README statements: no difference of generality; one unused instance argument (N02).
- One-tactic probe on the 49 admitted theorems (`rfl`, `simp`, `infer_instance`; then `simp` with the eight owned and copied definitions unfolded): none closes (second pass: 44 fail, 5 time out).
- Automatic checks: all passed at this head; none set aside.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, SpecialFunctionsOrthogonalPolynomialsGeneral (main and both open revisions), AsymptoticExpansions, FormalLagrangeInversion; shared objects each have one owner: `IsSheffer` and the orthogonality vocabulary (SpecialFunctionsOrthogonalPolynomialsGeneral), Appell sequences in general (FiniteOperatorCalculus §4.2; not defined here), formal powers (Tau Ceti `PowerSeries.binomialPow`; FormalLagrangeInversion §1.1 for `exp(a log f)`), signed Stirling numbers and factorial-power coefficients (StirlingLahAndBellNumbers), zigzag and Euler numbers (ClassicalArithmeticCompletion). A search of every roadmap on main and at the open heads for Nörlund, Genocchi and Dirichlet beta found no other owner. No package on the board was listed to compare against.

Source independence: 8 passages compared with 1 source (DLMF chapter 24: the prose of §24.2(ii), §24.4(iii), 24.4.26 with its erratum note, §24.8, §24.12(iv), §24.15(i), §24.16(i), 24.16.9), none shared beyond formulas and forced hypotheses; largest share DLMF, 46 of 74 locators in the layers; contents compared with DLMF chapter 24: independent (Layer 1 draws on §§24.2, 24.4, 24.5, 24.12, 24.14; Layer 3 on §§24.4, 24.15; Layer 7, from §24.15, follows Layer 5, from §24.16, because 7.2 needs 5.3). Roman and Comtet were not readable: wording, and the correspondence of Layers 5 and 6 with Roman's two subsections, were not tested.

Research link: The README names no research article. Its targets are the classical identities of Dilcher's DLMF chapter 24 (2010) and the higher-order polynomials of Nörlund (1924, as DLMF §24.16 cites) and Roman (1984); the named use is the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral. Rests on the README and DLMF §24.16.

## Not verifiable

- Roman, *The Umbral Calculus*, §4.2.2–4.2.3, pp. 93–106 (23 locators, among them (4.2.4), (4.2.6), (4.2.7), (4.2.11) and the Stirling formulas of p. 99; they carry the sampled targets 5.2, 5.3 and 6.2): the sources service found no legal copy.
- Comtet, *Advanced Combinatorics*, §1.14 p. 48, Chapter 1 Exercise 37 p. 89, Chapter 5 Exercise 4 p. 220 and Exercise 18 pp. 227–228 (5 locators): resolves only to a paywalled page.
- The printed page numbers of the NIST Handbook (pp. 588–597), and the sentence of 3.2 that the printed Handbook gives no range for 24.4.26: the equations were read in the online DLMF, which has the same numbering and no pages.
- The Check of 4.1 that the series agree "to `7 × 10⁻⁵¹`": recomputed here to `10⁻⁸` only.

## Source issues

- **Error** in DLMF at 24.4.8 (§24.4(iii)): the source states the alternating power sum from `k = 1` with no restriction on `n` at the equation; it should be restricted to `n ≥ 1` (at `n = 0`, `m = 1` the sides are `1` and `0`); affects nothing.
- **Error** in DLMF at 24.4.7 (§24.4(iii)): the source states the power sum from `k = 1` as a difference of Bernoulli values with no restriction on `n` at the equation; it should be restricted to `n ≥ 1` (at `n = 0` the sides are `m` and `m + 1`); affects nothing.

## For the human reviewers

- **Scope.** The README's sources are a handbook chapter (DLMF 24) and two monographs (Roman 1984, Comtet 1974); it names no research article, and its "Downstream consumers" section says no roadmap on main consumes it.
- **Licence.** The README's "Prior formalization" lists lean-COMB and lean-DLMF, both by the pull request's author and stated there as Apache-2.0; several `Suggested.lean` names coincide with names it lists (`bernoulli_eq_sum_stirlingSecond`, `sum_stirlingFirst_mul_bernoulli`, `euler_eq_bernoulli`). The repositories were not opened.
- **Not tested.** Roman's and Comtet's texts could not be read: Layers 5 and 6 carry 23 locators into Roman §4.2.2 and §4.2.3, in that order, and neither their wording nor their arrangement was compared with it.
- **Neighbouring roadmaps.** On main, `TauCetiRoadmap/FormalLagrangeInversion/README.md` (Downstream consumers) says this roadmap carries a verbatim copy of `powOf`, and `TauCetiRoadmap/StirlingLahAndBellNumbers/README.md` says its 7.1 uses §1.3; at this head neither holds (Tau Ceti declarations are used instead).
