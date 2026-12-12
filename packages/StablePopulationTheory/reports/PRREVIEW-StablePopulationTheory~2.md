# Review of StablePopulationTheory (pull request #4772 at 7d0d254)

**Verdict:** accepted

**Summary.** Accepted: no finding. The new route of 2.1 through the pinned Tau Ceti lattice renewal theorem is sound (the three declarations it uses exist at the pin with the stated hypotheses), every statement of Layers 1–3 was recomputed in exact and floating-point arithmetic, every Check holds, and the three sources support the statements at their locators. The previous review's three small corrections and two format notes are all still open and are repeated below, with one further format note; none blocks. Two facts are left for the human reviewers.

## C01 — The periodic limits of Li–Schneider are on p. 10 of their §5, not §4

A reader who opens §4 of [LS] for the periodic statement cited in 3.6 finds the refined comparison theorem and no limit along residues. In arXiv:math/0109008v1, §4 begins on p. 7 and §5 ("Demographic interpretations") on p. 9; the passage on an irreducible projection matrix whose `d`-th power is a direct sum of primitive matrices is the first paragraph of p. 10, inside §5. The body of 3.6 (line 441) gives only "p. 10", which is right; the References entry (line 598) says "§4, p. 10". Replace it by "§5, p. 10". The pull request description has the same "§4, p. 10" in its Sources list.

## C02 — 3.4 and 3.6 take the gcd of two different sets, and nothing says that they agree under the hypotheses of 3.4

Someone who combines 3.4 with 3.6 to get the strong ergodic theorem for a primitive Leslie matrix (the case the Summary's last sentence announces: "irreducible of period `d`, so it is primitive exactly when `d = 1`") is left with a goal no target provides. In 3.4 (line 373) the period is the gcd of `{a | 1 ≤ a ≤ n, f (a − 1) > 0}`; in 3.2 and 3.6, `d` is the gcd of the support of `leslieMaternity n f s`. I wrote that corollary against `Suggested.lean` from `period_leslie` and `tendsto_leslie_pow_mulVec`: it elaborates, and what remains is exactly the equality of the two sets, which took a dozen lines (positivity of the survivorship from `s a > 0`). The sets agree on 300 random matrices satisfying the hypotheses of 3.4; with a zero survival probability they differ (`n = 2`, `f = (0, 1)`, `s 0 = 0`: the first is `{2}`, the second is empty).

The smallest change is one sentence in 3.4: under its hypotheses the survivorship is positive, so the set of fertile ages is the support of the net maternity of `L` and this gcd is the `d` of 3.2 and 3.6. Stating the conclusion of 3.4 with the support of `leslieMaternity n f s` would do the same.

## C03 — BDM's sentence after (3.28) does not say that the denominator is the discounted mean age, and the denominator is `ρ μ`

The locator in 3.3 (lines 347–349) cites BDM "for the denominator of (3.28) as the discounted mean age of the parent of a newborn". BDM (p. 15) calls that denominator `ρ⁻¹` times the expected discounted age; computing it, `U (I − ρ⁻¹T)⁻² V = ∑_s s ρ^(−(s−1)) k(s) = ρ μ` (and the denominator of (3.27) is `ρ⁻¹ μ`). The roadmap's own identity `v ⬝ w = μ`, with `v 0 = 1`, `w 0 = 1`, is correct: it holds exactly on 345 random Leslie matrices, negative rates and negative roots included, and in both Checks of 3.3. Only the attribution needs a word: "for the denominator of (3.28), which is `ρ` times the discounted mean age of the parent of a newborn" (BDM normalise `Ψ Φ = 1` and `‖Φ‖ = 1` instead).

## N01 — "The open roadmap ReducibleNonnegativeMatrices" in Scope and ownership dates the text

Lines 486–487: the word "open" describes the state of that roadmap on one day. "The roadmap ReducibleNonnegativeMatrices (its §3.1)" says the same and stays true.

## N02 — `μ` names two things in the Summary, and "the term is zero for `μ = ∞`" does not say which term

In the Summary `μ` is the mean age of childbearing in the Lotka bullet (line 19) and an eigenvalue in the Leslie bullet (line 26, "the `μ` with `μᵈ = ρᵈ`"), one line before it is the mean again; the layers use `λ` for the eigenvalue. In the Lotka bullet, "the term is zero for `μ = ∞`" follows "a term tending to zero" and reads as if the difference vanished; "the subtracted sum is zero for `μ = ∞`" is what is meant.

## N03 — The Mathlib contract list omits declarations the *Needs:* lines use

`hasSum_lt`, `hasSum_zero_iff_of_nonneg`, `Submodule.mem_span_image_iff_exists_fun`, `MeasureTheory.Measure.conv_comm`, `MeasureTheory.Measure.conv_smul_left`, `MeasureTheory.Measure.dirac_conv`, `Finset.sum_comm`, `finRotate` and `Polynomial.derivative` are named in the layers (all exist at the pin) and not under "From Mathlib". Adding them there would make the list complete.

## Verified sound

Previous review (head 98b7f88): it had no finding. Its remarks at this head: C01 not repaired (line 598 still "§4, p. 10"); C02 not repaired (3.4 unchanged, lines 371–374); C03 not repaired (lines 347–349); N01 not repaired (line 486); N02 not repaired (lines 19 and 26). All repeated above under the same numbers.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `existsUnique_eulerLotka_root` | `k = (1, 2)`; `k 0 = 1`; `k(s) = 1/(2 s² 2ˢ)` | `z² − z − 2 = 0`, `ρ = 2`; `F ≡ 1`, every `z` a root; `F(1/2) = π²/12 ≈ 0.822 < 1`, divergent below `1/2` | holds; both controls real | none |
| 1.2 `eulerLotka_root_compare` | `k = (1, 2)`; `k(1) = c`; `k(2) = 1`; `k ≡ 1` on `s ≥ 1` | `R₀ = 3`, `1 < 2 < 3`; `ρ = c = R₀`; `ρ = R₀ = 1`; `∑ 2⁻ˢ = 1`, `ρ = 2`, `tsum = 0` | holds; summability needed, in the Lean | none |
| 1.3 `eulerLotka_complex_roots` | `k = (1, 2)`; `k(2) = 4`; `k 0 = 1` | roots `2, −1`, `d = 1`; roots `±2`, `d = 2`; `setGcd {0} = 0`, all `z` roots | holds; `d ≥ 1` from `k 0 = 0` and a root | none |
| 2.1 `renewalSeq`, `tendsto_renewalSeq` | uniform on `{1, 2}`; on `{2, 4}`; `p(0) = p(1) = 1/2` | `1, 1/2, 3/4, 5/8, 11/16, 21/32, 43/64`; odd terms `0`, `u(60) = 0.66666666698`, `d/μ = 2/3`; `u = 2⁻ⁿ` against `d/μ = 2` | holds; `p 0 = 0` needed | none |
| 2.1 route against the pin | `a = 1` in `isGreatest_setGcd_mul`; hypotheses of `tendsto_renewalMeasure_real_mul` | greatest span `setGcd {n | 0 < n ∧ 0 < F {n}} · 1 = d` since `p 0 = 0`; limit `d · (∫⁻ t ∂F)⁻¹.toReal`, `F` a probability measure | matches the pinned statements | none |
| 2.2 `tendsto_lotka` | `k = (1, 2)`, `g = δ₀`; `k(2) = 4`; `k(3) = 2, k(6) = 1`, signed infinite `g` | `b = 1, 1, 3, 5, 11, 21`, `2⁻²⁹ b(29) = 0.6666666660`; `b = 1, 0, 4, 0, 16`; errors `1.7·10⁻⁹` at `t = 50`, `10⁻¹⁴` at `t = 100` | holds | none |
| 3.1 `charpoly_leslie` | 200 random real `f`, `s` of both signs, `n ≤ 7`, 10 rational points each | `det (x − L)` equals `xⁿ − ∑ f a ℓ a x^(n−1−a)` exactly at every point; `n = 0`: `1 = 1` | holds | none |
| 3.2 `leslie_peripheral_spectrum` | 178 random nonnegative matrices, `n ≤ 6`, 41 with `d > 1`, 58 with a zero survival; `ρ = −2` | `L w = ρ w` exact; `d` roots `ρ ζ` with `P′ ≠ 0`; exactly `d` roots of modulus `ρ`, none larger; `4/(−2)² = 1` | holds | none |
| 3.3 `reproductiveValue_vecMul_leslie` | 345 random real cases, negative rates and roots; `[[1,2],[1,0]]` at `ρ = 2` and `ρ = −1` | all four identities exact; `v ⬝ w = 3/2`; at `ρ = −1` pairing `3`, `ℝ≥0∞` mean `4` | holds without sign hypotheses | C03 (attribution) |
| 3.4 `period`, `period_leslie` | 300 random matrices with the hypotheses, `n ≤ 7`; `n = 1`; `[[1,0],[1,0]]` | irreducible, period by Boolean powers equals the gcd, primitive iff gcd one, in all; `L² = L` not positive | holds; `period` equals the supplier's definition | C02 |
| 3.5 `leslieForcing`, `leslie_births_renewal` | 345 random real cases, `t ≤ 14`; `[[1,2],[1,0]]`, `x = (1,0)` | renewal equation, `(Lᵗx) i = ℓ i b(t − i)`, `g = 0` from `n` on, `∑ g ρ⁻ᵗ = v ⬝ x`, all exact; `(1,0),(1,1),(3,1),(5,3),(11,5)` | holds for every real `f, s, x` | none |
| 3.6 `tendsto_leslie_pow_mulVec` | the 178 matrices of 3.2, random `x`, `t = 4000` to `4000 + 2d` | largest distance to the periodic term `2.9·10⁻¹¹`; to `((v ⬝ x)/μ) w` for `d = 1`, `2.9·10⁻¹¹` | holds | C02 |
| Summary, Leslie bullet | period against `d` under 3.4's hypotheses | gcd of fertile ages equals gcd of the maternity support in 300 cases | holds | C02, N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PeriodicNonnegativeMatrices §1.1 | yes, on main | yes: `period A i = Nat.setGcd {k | 0 < k ∧ 0 < (A ^ k) i i}` | copied character for character |
| 3.4 | PeriodicNonnegativeMatrices §1.2 | yes | yes: `period_eq_setGcd_cycleLengths` for irreducible `A`, cycles as injective `Fin k → n` | 3.4 proves irreducibility first |
| 3.4 | PeriodicNonnegativeMatrices §1.4 | yes | yes: `isPrimitive_iff_period_eq_one`, every index | none |
| Scope | PeriodicNonnegativeMatrices §2.2 | yes | yes: peripheral eigenvalues `μᵈ = rᵈ`, simple, for irreducible `A`, `d ≥ 2` | boundary, not a dependency |
| Scope | ClassicalErgodicTheory §8.6 item 1 | yes | yes: `Bⁿ/ρⁿ → v uᵀ/(u ⬝ v)` for primitive `B` | boundary |
| Scope | MarkovChainsAndRenewal §5.3, §6.3 | yes | yes: lattice renewal theorem; key renewal theorem for nonincreasing `h` only | boundary; the route now uses the pinned library |
| Scope | ReducibleNonnegativeMatrices §3.1 | yes, at its open head | yes: multiplicity of `ρ` is the number of basic classes | not a dependency |

- Downstream use: strong ergodic theorem for a primitive Leslie matrix (Summary, last sentence of the Leslie bullet; [LS] Theorem 2.4), 6 clauses: matrix → `leslie`; positivity hypotheses → 3.4; primitive ⟺ gcd one → 3.4 with PeriodicNonnegativeMatrices §1.4; root `ρ` → 1.1 or hypothesis; limit `((v ⬝ x)/μ) w` → 3.6 with 3.3; the gcd of 3.4 equals the `d` of 3.6 → no stated provider, holds by unfolding with positive survivorship (C02). Written against the Lean file; it elaborates with no further hypothesis.
- Downstream use: the discrete Lotka theorem 2.2, 6 clauses: maternity and root → Conventions, 1.1; `d` → Mathlib `Nat.setGcd`; `μ ∈ (0, ∞]` → Conventions (`ℝ≥0∞`); renewal equation → hypothesis; renewal sequence limit → 2.1 from Tau Ceti `IsLatticeSpan.tendsto_renewalMeasure_real_mul`; dominated convergence → Mathlib `tendsto_tsum_of_dominated_convergence`.
- Source locators checked against the text: 14 (BDM 9: p. 5 after (2.4), items (i)–(iii), the disc and the periodic roots, Theorem 2.1, (3.18), (3.24), item (i) after (3.25), (3.25)–(3.28), Example 3.1; LS 3; Als 2); 13 agree, 1 wrong section (C01).
- Library declarations opened at the pin: 29 Mathlib names by `#check` (all present; `Polynomial.one_lt_rootMultiplicity_iff_isRoot` over a commutative ring, `Matrix.IsIrreducible` and `Matrix.IsPrimitive` both carry entrywise nonnegativity) and 7 Tau Ceti names read in `TauCeti/Probability/Renewal/Measure.lean`, `Lattice/Basic.lean`, `Lattice/Blackwell.lean`, `TauCeti/MeasureTheory/Group/Convolution/Power.lean`, `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Convergence.lean`; all as the README states them. Nothing on Leslie matrices, the Euler–Lotka equation or renewal sequences is in the pinned Mathlib or Tau Ceti; `TauCeti/Probability/Renewal/Nat.lean` has the recursion for measures on `ℕ` only.
- Cross-roadmap citations resolved: 7 (table above). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; no `set_option`; seven definitions with real bodies; `#check @period` shows all three section binders. One-tactic probe (`rfl`, `simp`, `simp` with the roadmap's definitions, `simp_all`): no theorem closes.
- Credits to outside Lean libraries: 17 of 17 declaration names found in the named files at the named commits (atlas-lean `9b10bd32`, formal-papers-2026 `b24c2267`, MCMC `581afc0b`); `Ergodicity.lean` has one `sorry`, the others none.
- Overlap check: read PeriodicNonnegativeMatrices, MarkovChainsAndRenewal, PopulationDynamics, ReducibleNonnegativeMatrices; nothing shared. The lattice renewal theorem for measures is MarkovChainsAndRenewal's and Tau Ceti's and is cited; the sequence form 2.1 is stated nowhere else. The period of a matrix is PeriodicNonnegativeMatrices' and is copied only as the definition `period_leslie` needs. No other roadmap, open or on main, mentions Leslie matrices, the Euler–Lotka equation, renewal sequences or reproductive value.
- Source independence: 19 passages compared with 3 sources, none shared; largest share BDM, 9 of 14 locators; contents compared with BDM (§2.1 scalar equation, §2.2 systems, §3.1 one state-at-birth, §3.2 several, §4, §5): independent. Layers 1 and 2 draw on part of its §2.1 and Layer 3 on part of its §3.1 together with material it does not contain (3.2 clauses 2–4, 3.4, 3.6 for every period).
- Research link: The headline targets are Feller's renewal theorem for the discrete Lotka equation as stated in Boldin–Diekmann–Metz (2023), the fundamental theorem of demography and the `R₀` comparison of Li–Schneider (2002), and the lattice Blackwell theorem (Erdős–Feller–Pollard, 1949, as named in Alsmeyer's notes). Rests on the README's sources, which were read.

## Not verifiable

- W. Feller, vol. I, §XIII.10: not opened; the README cites it only as the source BDM give for their Theorem 2.1, and no route uses it.
- The README's statements about what the outside libraries do not contain (for instance that MCMC does not state the gcd criterion for Leslie matrices): only the named files were read, not the whole repositories.
- The Tau Ceti declarations were read in the pinned source, not elaborated: the library's object files for those modules are not built on this machine.

## Source issues

- **Misprint** in BDM at the sentence after (3.28), printed page 15: the source says the denominator of (3.28) is `ρ⁻¹` times the expected discounted age of the parent of a newborn; it should be `ρ` times it (`ρ⁻¹` times is the denominator of (3.27)); affects nothing.
- **Misprint** in LS at §5, first paragraph of printed page 10: the source says the population at time `kd + i` divided by `rᵏ` converges to `wᵢ`; it should be divided by `r^(kd)` (or `r^(kd+i)`), inside the limit; affects nothing.

## For the human reviewers

- Scope: the subject is mathematical demography (topic `math.PR`). BDM (J. Difference Equ. Appl., 2023) and Li–Schneider (J. Math. Biol., 2002) are refereed; [Als] is a set of unpublished lecture notes (2010) read from its author's page, cited for the classical lattice Blackwell theorem in 2.1.
- Licence: facebookresearch/atlas-lean `Domains/Biology/Ecology/Leslie.lean` (header: Meta, licence in the repository's LICENSE file, not opened) defines `leslieMatrix` and `survivorship` on `Fin n → ℝ`; `Suggested.lean` has `leslie` and `survivorship` on `ℕ → ℝ`, same matrix, different form. The README credits the library.
