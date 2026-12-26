# Repair of LevelOneAutomorphicFormsForClassicalGroups (package, round 3)

Review answered: `reports/REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2.md` (needs changes, 12 findings,
7 blocking). Files changed: `README.md`, `sources.toml`, `metadata.toml`; new file `additions.json`
(`{"additions": []}`). `Suggested.lean` and `design/plan.json` (gaps `[]`) are unchanged. Line numbers below
refer to `packages/LevelOneAutomorphicFormsForClassicalGroups/README.md` after the repair.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R01 (P2) — applied

§2.6 (line 791): "with `c = 0`" → `c = 1`, which the AL.3.3.8 bound permits, after dividing by a constant `κ`
to match ANT-I's gamma shape. Zeros lie in the open strip by AL.3.6.3. §2.1 → `WeilTestFunction c F`, every
`c ≥ 0`. Pattern: §1.1's "absolute value one by purity" → the AL.3.3.8 bound. Contract and Needs
updated.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R02 (P1) — applied

§2.9 (line 869): "The diagonal entry is `A_F/m_i − J_F(U_i²)`" → the general entry
`A_F/m_i − J_F(U_i²) − (B_F/4)δ_i(1 − ε(U_i²))`, which reduces to `A_F/m_i − J_F(U_i²)` when `δ_i = 0` or
`det U_i = 1` (this forces `ε(U_i²) = 1`). Added the negative control `U₁ = I₀`, whose entry is
`A_F − J_F(U₁²) − B_F/2`.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R03 (P1) — applied

§4.4 (line 1531): "`P ↦ P^−` is an involution of `P(G)`" → restricted to `Sp_{2n}` and `SO_{2n}` (`a₁ + a₂`
even). For `SO_{2n+1}`, `a₁` is odd, so `P^−` leaves `P(G)`. Added the Check `(X − 1)³ ↦ (X + 1)³` (`a₂ = 3`,
not in `P(SO₃)`), with `Φ₁² ↦ Φ₂²` in `Sp₂` passing.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R04 (P1) — applied

§5.1 (line 1846): a cover of "every represented parameter … with `J ≤ c`" → fixed `ℓ₀`,
`c ≥ A_{F_{ℓ₀}}/m`, `C` containing all `U ∈ D` with `J ≤ c`, finite known `S ⊇ S′`; conclusion for `m` distinct
classes outside `S`, via §2.8. Added the Check `D = {1}`, `c < J(1)`; §2.8 joins Needs.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R05 (P2) — applied

§2.19 (line 1039): the bound now applies only at rank ≥ 2; parameter `1` is `PGL₁`'s trivial class. §5.8
(line 2004): "every element of `V`" → every element except `A`, giving at most one class, at `A`. §7.7
(line 2494): `Δ₁₁[12] ⊕ [25]` is separated before the sign test. Checks: `dim A = 16`; dimension `49`.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R06 (P1) — applied

§6.3 (line 2117): "self-adjoint for the mass-weighted inner product" → self-adjoint on `ℂ[X_n]` for
`([L]|[M]) = |O(L)|δ` (CL14 III Proposition 2.3, p. 61). The transpose on functions is self-adjoint for
`Σ f f̄′/|O(L)|`. Check: `18225·286 = 12870·405 = 5212350`, while reciprocal weights give `63.7 ≠ 31.8`. The
mass Check moved to functions.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R07 (P2) — applied

§8.4 (line 2697): "define `M₂₄` … Prove: its order is `244823040`" → by CFSGBasicProperties §8.1 it is
SporadicOrders' `M24`, of order `244823040`. "(compared with Rank24LatticeConstructions Layer 6)" → the
comparison is by CFSGBasicProperties §8.2. The Needs, Scope and contracts cite §§8.1–8.2. The orientable-orbit
theorem, the `M₂₄` average and the Mathieu forms stay here.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R08 (P3) — applied differently

§2.11 (line 918): "omitting `I = {1}` … would give no candidate at all" → for `β = diag(1, −1)`, omitting
`I = {2}` leaves only `I = {1}` and gives `1` instead of `−1`; `{1, 2}` is ineligible, with least eigenvector
`(0, 1)`. The review suggested `diag(0, 1)`; this example has the same effect.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R09 (P3) — applied

§2.1 Check: the formula `sin²(2πξ)/(πξ)²` → given for `ξ ≠ 0`, with value `4 = 2·2` at `ξ = 0`. On
`ξ = iy` the transform is `sinh²(2πy)/(πy)² > 0` for `y ≠ 0` and `4 > 0` at `y = 0`.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R10 (P3) — applied

§4.7 Check (line 1622): the formulas `Q(−1) = (1+t)²/t`, `Q(1) = −(1−t)²/t` → stated for `t ≠ ±1`, with
`a = b = 0`. For `t = 1`, `(a, b, Q) = (2, 0, 1)`; for `t = −1`, `(a, b, Q) = (0, 1, 1)`. Both residual values
are `1`.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R11 (P3) — applied

§6.4 Check: "breaks `Φθ_g = θ_{g−1}`" → the rescaling `θ′_g[L] = θ_g[L]/|O(L)|` keeps `Φθ′_g = θ′_{g−1}` by
linearity, but has constant coefficient `1/|O(L)|` and `θ′₀[L] ≠ 1`, which is `1/696729600` for `E₈`. The
normalization `θ₀[L] = 1` excludes it.

## REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2/R12 (P3) — applied

- §3.11: "(5.2.5)–(5.2.8)" → (5.2.4) for the identity and (5.2.5)–(5.2.7) for the characters.
- §3.12: "(5.2.9)–(5.2.12)" → (5.2.8) and (5.2.10), with the congruence (5.2.9).
- §3.14: "(1.4.1)" → "§1.4, p. 8".
- §7.8 now cites Table 6 and §7.9 cites Table 5.
- `sources.toml`: CT20 "(5.2.1)-(5.2.12)" → "(5.2.1)-(5.2.10)".

## Evidence and source lines

- CT20 (HAL v1): (5.2.4) is at line 1872, (5.2.5) at 1874, (5.2.6) at 1890, (5.2.7) at 1898, (5.2.8) at 1907,
  (5.2.9) at 1911 and (5.2.10) at 1923, and there is no (5.2.11). The EP definition is at lines 337–342, under
  the running head of printed page 8 (line 300). Table 6 (nonscalar) is at line 2373 and Table 5 (scalar) at
  line 2411.
- The weight-23 exclusions under GRH are at CT20 lines 1584–1594 (the exception `B` falls at `ℓ = 6.36`; `A`
  remains). The separation of `[25] ⊕ Δ₁₁[12]` is at CT20 lines 2158–2164, and the three-block list (5.3.2) at
  lines 2165–2181. Theorem 4's "unique element" is at CT20 line 270.
- CL14: Proposition 2.3 is at lines 2347–2351 (page footer 61). The matrix of `T₂` on `ℤ[X₁₆]`, with entries
  `20025, 18225 / 12870, 14670`, is at lines 2402–2408. Both row sums are `32895 = c₁₆(2)`.
- R01: AnalyticNumberTheoryPartI §1.8 (on main) requires `|α_i(p)| ≤ p^c`, with zeros summed over
  `−c ≤ Re ρ ≤ 1 + c` and the gamma factor `A^s ∏ Γ(a_i s + b_i)`. Its §1.3 admits every compactly supported
  `C²` function for every `c`. The weighted function and the quotient `(F(x) − F(0))/x` both have bounded
  variation.

## Check outcomes

- `lake env lean` on `packages/LevelOneAutomorphicFormsForClassicalGroups/Suggested.lean`, run from the
  content checkout: exit 0. The output is exactly four warnings,
  `Suggested.lean:80:8`, `:123:8`, `:136:8`, `:148:8`: "declaration uses `sorry`". There are no errors.
- `#check @name` for all eight declarations, in a scratch copy of `Suggested.lean` followed by the eight
  commands: exit 0, the same four `sorry` warnings, and these signatures:
  - `IsRegularIntegralForm : {n : ℕ} → Matrix (Fin n) (Fin n) ℤ → Prop`.
  - `specialOrthogonalPoints : {n : ℕ} → Matrix (Fin n) (Fin n) ℤ → (R : Type u_1) → [CommRing R] → Set (Matrix (Fin n) (Fin n) R)`.
  - `spinor_charpoly_obstruction`: for a regular `c`, `a b : ℕ`, `Q : ℚ[X]` with `eval 1 Q * eval (-1) Q ≠ 0`
    and, at every prime `p`, some `γ ∈ specialOrthogonalPoints c ℤ_[p]` with charpoly
    `(X − 1)^a (X + 1)^(2b) Q`, it concludes `(b = 0 → ∃ m, |eval (-1) Q| = m^2) ∧ (a = 0 → ∃ m, |eval 1 Q| = m^2)`.
  - `invariantAlternatingForms : … → TauCeti.IntegralLattice V → (g : ℕ) → Submodule ℚ (V [⋀^Fin g]→ₗ[ℚ] ℚ)`.
  - `thetaCoefficient : … → TauCeti.IntegralLattice V → {g : ℕ} → V [⋀^Fin g]→ₗ[ℚ] ℚ → Matrix (Fin g) (Fin g) ℚ → ℚ`.
  - `finrank_invariantAlternatingForms_of_rootless`: for an even, unimodular, positive definite `L` with
    `finrank ℚ V = 24` and no norm-2 vector, the finrank is `if g ∈ {0, 8, 12, 16, 24} then 1 else 0`.
  - `invariantAlternatingForms_eq_bot_of_roots_span`: if the norm-2 vectors span, the module is `⊥` for `0 < g`.
  - `exists_thetaCoefficient_ne_zero_of_rootless`: under the same rootless hypotheses, for `g ∈ {8, 12, 16, 24}`
    and a nonzero invariant `ω`, there is `T` with `thetaCoefficient L ω T ≠ 0`.
- `gate --sections`: `sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD block)`, exit 0.
  The unrepaired README gives two findings at the same moment, the UNRESOLVED lines at 1130 and 2679 listed
  in the brief.
- `gate --depcheck --movable`: `depcheck: 63 roadmaps, 239 edges, 0 problem(s)`, exit 0. The unrepaired
  README, run at the same moment, gives `63 roadmaps, 238 edges, 0 problem(s)`. The extra edge is the new
  citation of EndoscopicTransferAndUnitaryTraceComparison. An earlier run during the round printed
  `61 roadmaps, 229 edges` for the repaired file, with 228 for the unrepaired one, so the totals moved
  between runs; the difference stayed one edge.
- A search of `README.md`, `sources.toml` and `Suggested.lean` for `gap:`, `must provide`, `requested`, `P2-L`
  and `weil_test_function` finds nothing.

## Gate failures

- **UNRESOLVED ModularityAndLanglandsExtensions §3.15 (line 1130).** That roadmap leaves §3.15 unused, and the
  local packets are EndoscopicTransferAndUnitaryTraceComparison §11.0g (on main, earlier in the merge
  order). §3.3's Needs, Layer 3's Dependencies, Scope and the MLE contract now cite ET §11.0g. A new
  contract subsection states it, including the fixed Whittaker datum the old contract carried.
- **UNRESOLVED CFSGBasicProperties §P2 (line 2679).** Every "P2-L" now names sections of CFSGBasicProperties
  Layer 8:
  - §8.1: the Golay automorphism group is `M24`.
  - §8.2: the Leech coordinates, `Co₀`, its generators and its order.
  - §8.3: the simplicity of `Co₁`.
  - §8.5: the conjugacy classes and the average characteristic polynomial.

  The places changed are Scope, the contract, and §§8.4, 8.5 and the Layer 8 Dependencies.
- **gap:sp2g-lowest-weight-modules (line 219)** → AutomorphicFormsOnReductiveGroups §6.9. The contract bullet,
  §3.4's text and Needs, Scope and the Layer 3 Dependencies are updated.
- **gap:siegel-adelic-lift (line 226)** → AutomorphicFormsOnReductiveGroups §7.8. The contract, §6.2's Needs,
  §7.1's text and Needs, and the Layer 6 and Layer 7 Dependencies replace "§7.2a with the extension requested
  there".
- **gap:gross-volume-rationality (line 272)**: removed, with no supplier needed. §4.2 now proves rationality
  by induction on rank:
  - `EP(G; λ)` is an integer equal to `T_geom` (AutomorphicSpectralTheory §6.20).
  - The Levi terms are rational by §4.3 and induction.
  - The traces `tr(c | V_λ)` are rational, and the characters separate the finitely many classes.
  - So the masses solve a rational linear system with a unique solution.

  The Gross-motive sentence and its Check on `ζ(2)` are replaced by a Check that every `λ` is needed.
- **gap:same-type-pair-root-number (line 283)** → ModularityAndLanglandsExtensions §3.33, in the contract, the
  §1.8 Needs, Scope and the Layer 1 Dependencies.
- **gap:boecherer-theta-image (line 310)**: Böcherer's criterion is now a target of this roadmap. §6.12 states
  it for every `n ≡ 0 mod 8`, `g, ν ≥ 1` and Hecke eigenform `F ∈ S_{n/2+ν}(Γ_g)` (BoechererNote p. 1,
  Böcherer's Theorem 5; CT20 Proposition 5.12). It then names the five cases §8.8 uses. MetaplecticAutomorphicForms
  §6.14 is cited only as the adelic counterpart, and Scope lists the criterion as owned here.
- **gap:integral-spinor-norm-units (line 335)** → GeometryOfNumbersAndQuadraticArithmetic §2.10.
  - Its hypotheses cover `ℤ₂`: a local domain whose fraction field has characteristic ≠ 2, and a form
    nondegenerate as a quadratic module. A regular form (`det(c + cᵀ) = ±1` in even rank, `±2` in odd rank)
    has a unit polar determinant, respectively a unit half-discriminant.
  - The contract records why that spinor norm agrees with `CliffordAlgebra.orthogonalSpinorNorm`: both are
    `q(v)` on reflections, which generate `O(q_K)`.
  - Updated: §4.7's Needs, Scope and the Layer 4 Dependencies.
- **gap:conway-group-average-charpoly (line 382)** → CFSGBasicProperties §8.5, in the contract, §8.5's text and
  Needs, Scope and the Layer 8 Dependencies.
- **gap:split-orthogonal-regular-form (line 393)** → ReductiveGroups §9B.6. It covers the adjoint `B_n` and
  `D_n` (`n ≥ 2`) models; the permitted `SO_{4n}` has rank at least 4. Updated: the contract, §1.3's Needs, Scope
  and the Layer 1 Dependencies.
- **`additions.json` missing**: written as `{"additions": []}`; there are no supplier additions.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AutomorphicFormsOnReductiveGroups §§2.5, 3.5, 4.2, 5.1 | yes | yes | unchanged items |
| §1.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | `p^{−1/2} < \|α\| < p^{1/2}` for unitary cuspidal, unramified `p` |
| §1.3 | ReductiveGroups Layer 9, §9B.6 | yes | yes | adjoint `B_n`, `D_n` (`n ≥ 2`) models of the regular forms over `ℤ` |
| §1.8 | ModularityAndLanglandsExtensions §3.4 | yes | yes | type of a self-dual class |
| §1.8 | ModularityAndLanglandsExtensions §3.33 | yes | yes | same-type root number `1` (Arthur 1.5.3(b)) |
| §1.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | functional equation |
| §2.1 | AnalyticNumberTheoryPartI §1.3 | yes | yes | `WeilTestFunction c F`; compactly supported `C²` is admissible for every `c` |
| §2.6 | AnalyticNumberTheoryPartI §1.8 | yes | yes | needs `\|α\| ≤ p^c` and gamma factor `A^s ∏ Γ(a s + b)`: supplied with `c = 1` and `κ` |
| §2.6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.8, AL.3.6, AL.3.9.2 | yes | yes | Satake bound, poles, functional equation, boundary nonvanishing, strip bounds |
| §3.3 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | local packets and pairings, split `Sp`, quasi-split `SO`, characteristic 0 |
| §3.3 | ModularityAndLanglandsExtensions §3.17 | yes | yes | multiplicity formula, with standing premises |
| §3.4 | AutomorphicFormsOnReductiveGroups §§6.7–6.9 | yes | yes | §6.9: EHW criterion, infinitesimal character, discrete series for `k_g > g` |
| §3.4 | ModularityAndLanglandsExtensions §3.22 | yes | yes | unchanged |
| §3.14 | AutomorphicSpectralTheory §§4.4–4.5, 6.19; AutomorphicFormsOnReductiveGroups §2.2 | yes | yes | locator change only |
| §4.2 | AutomorphicSpectralTheory §6.20 | yes | yes | `EP(G; λ) = T_geom(G; λ)` at level one, finite-dimensional `L²` cohomology |
| §4.2 | LieHighestWeight Layer 6; ClassicalGroups Layers 3–5 | yes | yes | characters of `V_λ` |
| §4.7 | GeometryOfNumbersAndQuadraticArithmetic §2.4.2 | yes | yes | odd `p` |
| §4.7 | GeometryOfNumbersAndQuadraticArithmetic §2.10 | yes | yes | unit spinor norms over a local domain; covers `ℤ₂` |
| §5.1 | ComputationalNumberTheory §5.1 | yes | yes | unchanged |
| §6.2 | AutomorphicSpectralTheory §4.10 | yes | yes | unchanged |
| §6.2 | AutomorphicFormsOnReductiveGroups §7.8 | yes | yes | `Sp_{2g}` adelization at level `Sp_{2g}(Ẑ)` |
| §6.3 | AutomorphicFormsOnReductiveGroups §§7.4–7.5; OrthogonalTamagawaAndLatticeMass §§3.1, 4.1–4.2; Completed/IntegralLattices Layer 1; IntegralLattices §4G | yes | yes | the pairing change uses only the neighbour relation and automorphism orders |
| §6.4 | ThetaSeries Layers 1, 5; MetaplecticAutomorphicForms §§3.21, 5.1 | yes | yes | Check change only |
| §6.12 | MetaplecticAutomorphicForms §6.14 | yes | yes | cited only as the adelic counterpart; the criterion is a target here |
| §7.1 | AutomorphicFormsOnReductiveGroups §7.8 | yes | yes | as §6.2 |
| §8.4 | CFSGBasicProperties §§8.1–8.2 | yes | yes | Golay–`M24` equivalence; Conway-coordinate comparison with scaling |
| §8.4 | AlgebraicCodingTheory Layer 5; SporadicOrders Layer 1; Rank24LatticeConstructions Layer 6 | yes | yes | unchanged |
| §8.5 | CFSGBasicProperties §§8.2, 8.3, 8.5 | yes | yes | `Co₀ = O(Leech)`, simplicity of `Co₁`, average `t²⁴ + t¹⁶ + t¹² + t⁸ + 1` |
| §8.5 | OrthogonalTamagawaAndLatticeMass §4.2; Rank24LatticeConstructions Layer 6 | yes | yes | unchanged |

## Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 Satake bound | complementary series with roots `p^{±1/4}`; tempered root | `p^{1/4} < p^{1/2}`, admitted; the old "absolute value one" fails at `p^{1/4} ≠ 1`; `\|e^{iθ}\| = 1 < p^{1/2}` | bound is what AL.3.3.8 supplies | purity claim replaced |
| §2.1 admissibility and triangle Check | triangle `T = 1_{[−1,1]} ∗ 1_{[−1,1]}` at `y = 0, 0.1, 0.5` | numeric `∫T e^{2πxy}`: `4.0000`, `4.55488157`, `54.05419521`; formula: `0/0` (extended to `4`), `4.55488157`, `54.05419521` | agrees with the extension at `0` | R09 |
| §2.6 `κ` and `c = 1` | `(1, Δ₁₁)`, `(Δ₁₁, Δ₁₁)`, `(1, 1)`; the `Γ` identities at `s = 0.37` | `κ = 2(2π)^{−11/2} = 8.1478·10⁻⁵`; `κ = 2(2π)^{−11}π^{−1/2} = 1.8727·10⁻⁹`; `κ = 1`; `Γ_ℝ(s+1) − π^{−1/2}π^{−s/2}Γ(s/2+1/2) = 0`; `Γ_ℂ(s+11/2) − 2(2π)^{−11/2}(2π)^{−s}Γ(s+11/2) = −8.7·10⁻¹⁹` | the supplier's shape holds after dividing by `κ`; pair root `p^{1/2} ≤ p¹`, but `> p⁰` | R01 |
| §2.9 diagonal | `I₀`; `I₁₁`; `I₁₀`; all `a·1 + b·e + Σ c_w I_w`, `a, b, c_w ∈ {0,1,2}`, `w ∈ {1,2,3,10}` | `ε(I₀²) = i² = −1`, `det = e`; `ε(I₁₁²) = i²³·i = 1`, `det = 1`; `ε(I₁₀²) = −1`, `det = e`; 728 elements, 0 with `det = 1` and `ε(U²) ≠ 1`, 189 with `det = e` and `ε(U²) = −1` | `det U = 1 ⇒ ε(U²) = 1` holds; the general term is needed otherwise | R02 |
| §2.11 Check | `diag(1, −1)` | eigenvalues `1, −1`; least eigenvector `(0, 1)` is not positive; faces `{1}`: `1`, `{2}`: `−1`; omitting `{2}` gives `1 ≠ −1` | the omission is detected | R08 |
| §2.19 Miller | `n = 0` of both families; `n = 12` | ranks `2` (`I₁`) and `1` (`1`); `J(1) ≤ A` by §2.8, so no strict inequality at rank one; ranks `26`, `25` | range `2 ≤ N ≤ 26` unchanged | R05 |
| §4.2 rationality route | `SO₃`, `j = 0, 1, 5, 6`, masses `(−1/12, 1/4, 1/3, 0, 0)` | traces `(1,1,1,1,1)`, `(3,−1,0,1,2)`, `(11,−1,−1,1,−1)`, `(13,1,1,−1,1)`; `T_ell = 1/2, −1/2, −3/2, −1/2`; `T_ell + 1/2 = 1, 0, −1, 0` equals `EP` (`1`, `−dim S₄ = 0`, `−dim S₁₂ = −1`, `−dim S₁₄ = 0`); `det [[1,1],[3,−1]] = −4 ≠ 0` | the linear system determines the masses rationally | Gross route replaced |
| §4.4 negation | all of `P(G)` for degrees 2, 3, 4, 5, 6, 7, 16, 17 | sizes `5, 5, 19, 19, 59, 59, 4877, 4877`; `P^− ∈ P(G)` for `5, 0, 19, 0, 59, 0, 4877, 0` of them | even degree: always; odd degree: never | R03 |
| §4.7 hyperbolic Check | `(p, t) = (2,3), (2,7), (5,3), (3,2), (5,4)`; `t = ±1` | `v₂(16/3) = 4`, `v₂(−4/3) = 2`; `v₂(64/7) = 6`, `v₂(−36/7) = 2`; `v₅ = 0, 0`; `v₃(9/2) = 2`, `v₃(−1/2) = 0`; `v₅(25/4) = 2`, `v₅(−9/4) = 0`; at `t = 1` the old formulas give `(4, 0)`, while `Q = 1` gives `(1, 1)` | even valuations; endpoints corrected | R10 |
| §4.7 `ℤ₂` supplier fit | `x₁x₂`, `x₁x₃ + x₂²`, `x₁² + x₂²` | polar determinants `−1`, `−2` (half-discriminant `−1`), `4`: units/unit/non-unit, as §2.10 requires | regular forms meet §2.10 | gap removed |
| §5.1 cover | `w = 0`, `D = {1}`, `m = 1`, `c < J(1)`; `m = 2` at `I₂₃` | §2.8: `J(1) ≤ A ≤ c` contradicts `c < J(1)`; `J(I₂₃²) ≤ A/2 ≤ c` | the empty cover is now disallowed | R04 |
| §5.8 GRH route | `A`, `B` | `dim A = 6·2 + 2·2 = 16`, `dim B = 4·2 + 2·2 = 12`; `B` is excluded at `ℓ = 6.36`, `A` is retained; classes at `A` are at most `1` | conclusion: at most one class | R05 |
| §6.3 pairing | `ℂ[X₁₆]`, `p = 2` | `18225·286 = 5212350 = 12870·405`; reciprocal `18225/286 = 63.72`, `12870/405 = 286/9 = 31.78`; `\|O(E₈²)\|/\|O(D₁₆⁺)\| = 405/286`; row sums `32895 = Σ_{m≤14}2^m + 2⁷`; mass `691/277667181515243520000` | `\|O(L)\|` weights on classes, reciprocal weights on functions | R06 |
| §6.4 normalization | `E₈`, rescaled family | `Φθ′₁ = θ′₀` on both sides (`1/696729600`); constant coefficient `1/696729600 ≠ 1` | normalization, not compatibility, excludes it | R11 |
| §6.12 Böcherer | the five `(g, n, ν)` | `k = n/2 + ν = 8 + 5 = 13` and `12 + 1 = 13`; `n ≡ 0 mod 8` for `16, 24`; `L`-points `n/2 − g = 0, 4, 0, −4, −12` | the general statement specializes to the five cases | gap removed |
| §7.7 (H2) branches | `Δ₁₁[12] ⊕ [25]`; `Δ₁₇[8] ⊕ [9] ⊕ [7] ⊕ [1]` | dimensions `24 + 25 = 49 = 2·24 + 1` and `16 + 9 + 7 + 1 = 33 = 2·16 + 1`; the first has `0` blocks among (5.3.2), the second `1` | the first is separated before the sign test | R05 |
| §8.4 `M₂₄` | order | `2¹⁰·3³·5·7·11·23 = 244823040` | the imported identification gives the same order | R07 |
| §8.5 Conway input | `g = 0, 1, 8, 12, 16, 24` | `(−1)^g`·coefficient of `t^{24−g}` in `t²⁴ + t¹⁶ + t¹² + t⁸ + 1`: `1, 0, 1, 1, 1, 1` | matches `finrank_invariantAlternatingForms_of_rootless` | citation only |
| §§3.11–3.12, 3.14, 7.8–7.9 locators | equation lines and tables in CT20 | (5.2.4) at line 1872, … (5.2.10) at 1923; EP on p. 8; Table 6 nonscalar (line 2373), Table 5 scalar (line 2411) | locators now match the HAL version | R12 |

## Notes for the maintainer

- **This package is behind main.** The roadmap is on main
  (`TauCetiRoadmap/LevelOneAutomorphicFormsForClassicalGroups/README.md`, 3261 lines). Main has merged
  sections, for example §2.9 for 2.9–2.12 and §8.3 for 8.3–8.6, and carries later changes. This package is the
  older text the review read. Porting it as is would revert main. Main already contains the repairs for R01,
  R02, R04, R08 and R12, and part of R07; their wording here follows main's.
- **Main still carries five of these errors.** Each needs a separate change on main:
  - R03: main line 1284, the involution of `P(G)`.
  - R05: main §2.19, line 1780 (§5.8, "every element of `V`") and line 2376 (§7.7).
  - R06: main line 1928, the mass-weighted self-adjointness.
  - R09: main line 415, the triangle transform at `0`.
  - R11: main line 1972, "breaks `Φθ_g = θ_{g−1}`".
- **Rationality of masses (§4.2)** no longer depends on Gross's motive. CT20 attributes rationality to Gross
  and Siegel (CT20 lines 422–425). The route here uses only the integrality of `EP`, §4.3 and the separation of
  classes by characters, and is the route main's §4.2 uses. No AutomorphicSpectralTheory rationality target is
  needed.
- **Böcherer's criterion** is owned here (§6.12) and is no longer asked of MetaplecticAutomorphicForms.
- **Changed suppliers:**
  - The local Arthur packets moved from ModularityAndLanglandsExtensions §3.15 (unused there) to
    EndoscopicTransferAndUnitaryTraceComparison §11.0g, on main and earlier in the merge order.
  - Every citation of CFSGBasicProperties now names a section (§§8.1–8.3, 8.5).
- **Nothing other roadmaps cite was renamed.** No section, heading or Lean name changed. One convention did
  change: §6.3 now states self-adjointness of `T_p` on the class basis for the `|O(L)|` pairing, and on
  functions for the reciprocal pairing. SiegelModularForms, which consumes §§6.4 and 6.7, uses neither
  pairing.
- **`sources.toml`:**
  - MR18's `cited_for` dropped the stale entry `Exact supplier contracts (gap:scalar-lowest-weight-packet-character)`.
    The README text does not cite MR18 directly; its packet characters reach §§3.9, 3.11 and 3.12 through
    CT20. Main cites them through ModularityAndLanglandsExtensions §3.34, which this package does not add.
  - The CT20 locator now ends at (5.2.10).
- **`metadata.toml`:** `core = true` was added after `topic = "math.NT"`, as the core-roadmap rule requires for
  number theory; main's file has it.
- **Ownership against open work:**
  - The overlap scan of 410 open roadmap pull requests finds none that changes this roadmap, none that drops a
    cited id, and none that is the only definer of a cited id.
  - The citation scan finds no cross-roadmap citation or Lean name found nowhere.
  - The closest open roadmap by vocabulary, OrthogonalTamagawaAndLatticeMass, is only a supplier (§§3.1,
    4.1–4.2).
