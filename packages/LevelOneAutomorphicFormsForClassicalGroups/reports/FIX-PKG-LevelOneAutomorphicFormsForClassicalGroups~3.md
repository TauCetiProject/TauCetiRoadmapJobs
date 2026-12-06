# Repair report: LevelOneAutomorphicFormsForClassicalGroups, package round 3

This round resolves the twelve findings R01–R12 of `REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2`.

**Base text.** This roadmap is on the content repository's main branch (`TauCetiRoadmap/LevelOneAutomorphicFormsForClassicalGroups/`, merged at content commit `a52b9382`). The board's package folder still held the earlier pre-port draft, which main has since superseded: main restructures several sections and keeps ids such as §§2.10–2.12, 3.10–3.13, 4.14–4.17, 5.5, 7.5–7.7 and 8.4–8.6 as bold items, and it carries later repairs. Repairing the stale draft would have produced a text that drops material from main's record. So the package README, `Suggested.lean` and `metadata.toml` were first set to main's text, and the findings were then settled against that text:

- **Already settled in main's text:** R01, R04, R07 and R08 in full, and parts of R02 and R12. The package now carries those repairs.
- **Still wrong in main and repaired here:** R02 (negative control), R03, R05 (all three places), R06, R09, R10, R11 and R12 (EP locator, manifest).

The package therefore equals main plus the repairs below. A revision of the roadmap on main would carry exactly these changes. The prior package files are kept in the job's scratch directory only.

## R01 (P2) — applied

Main's text, now in the package, has the repair:
- §2.1 puts the compactly supported `C²` test functions in `WeilTestFunction c F` for every `c ≥ 0`.
- §2.6 applies AnalyticNumberTheoryPartI §1.8 with `c = 1`, using the Jacquet–Shalika bound of §AL.3.3.8.
- Zeros are confined to the critical strip by §AL.3.6.3 and the functional equation.
- The supplier contract under AnalyticNumberTheoryPartI says the same.

`weil_test_function` no longer occurs. No further edit was needed.

## R02 (P1) — applied

The §2.9 statement in main already restricts the shortcut to `δ_i = 0` or `det U_i = 1`. The bullet now gives the full diagonal, `A_F/m_i − J_F(U_i²) − (B_F/4)δ_i(1 − ε(U_i²))`, and states the shortcut for `ε(U_i²) = 1`, in particular for `det U_i = 1`. A new Check adds `U₁ = I₀`: it is admissible, with `ε(I₀²) = −1` and `det I₀ = e`, and its diagonal is `A_F − J_F(I₀²) − B_F/2`.

Proof that `det U = 1` forces `ε(U²) = 1`. Write `U = a + be + Σ c_w I_w` and `s = Σ c_w(w + 1)`. Then `ε(U²) = (−1)^{ab + (a+b+1)s}` and `det U = e^{b+s}`. If `s ≡ b`, the exponent is `2ab + b(b + 1)`, which is even.

Pattern: the §2.17 Check ("`ε(U²) = 1` for every `U` of determinant one") and the Layer 2 Example (`−J_F(I₁₇) − B_F/2`) were rechecked and are correct.

## R03 (P1) — applied

§4.4, old: "`P ↦ P^−` is an involution of `P(G)`". New: an involution for `Sp_{2n}` and `SO_{2n}` (even `d_G` forces `a₁` even); for `SO_{2n+1}` every `P` has `a₁` odd, so `P^− ∉ P(G)`. New Check: in `SO₃`, `Φ₁³ ↦ Φ₂³ ∉ P(SO₃)`, while in `Sp₂`, `Φ₁² ↦ Φ₂²` stays.

Pattern: §§4.5, 4.9, 4.11 and 4.13 use `∼`, which is equality for odd `SO`; they are unaffected.

## R04 (P1) — applied

Main's §5.1, now in the package, has the repair:
- It requires `c ≥ A_{F_{ℓ₀}}/m`.
- It requires `C` to contain every `U ∈ D` with `J_{F_{ℓ₀}}(U²) ≤ c`.
- It takes `S′ ⊂ S` and classes in `Π_alg ∖ S`.
- It derives `U ∈ C` from §2.8.

It also carries the negative-cutoff instance as a Check. No further edit was needed.

## R05 (P2) — applied

Three places were repaired.
- **§2.19.** "For each of these parameters" now excludes `U = 1` (the second family at `n = 0`). The added text notes that the trivial representation of `PGL₁` is excluded by the statement, and that §2.8 gives `J_{F_ℓ}(1) ≤ A_{F_ℓ}` there.
- **§5.8.** "every element of `V`" became "every element of `V` other than `A = I₁ + I₇ + I₁₁ + I₁₅ + I₁₉ + I₂₁ + 2I₂₃`". `A` is retained, and §5.7 leaves at most one class there. A Check `A ∈ V` was added (CT20 proof of Theorem 4).
- **§7.7.** The `Δ₁₁[12]` branch (giving `Δ₁₁[12] ⊕ [25]`) is now separated before the three-block restriction, as CT20 does after Lemma 5.9. A Check was added: the genus-24 parameter has none of the three blocks.

## R06 (P1) — applied

§6.3, old: "self-adjoint for the mass-weighted inner product" and "weights `1/|O(E₈ ⊕ E₈)|`, `1/|O(D₁₆⁺)|`". New:
- `T_p` is self-adjoint for `⟨[L], [M]⟩ = |O(L)|δ_{LM}`, from `N_p(L, M)/|O(L)| = N_p(M, L)/|O(M)|` (CL14 III Scholie 1.7 and Proposition 2.3).
- The reciprocal weights, whose sum is the mass, belong to the dual space of functions.
- The Check now computes the rank-16 case: `18225 · 286 = 12870 · 405 = 5212350`, while the reciprocal weights give `18225/286 ≠ 12870/405`.

Pattern: §6.9 uses `Σ_L |O(L)|⁻¹[L]` as a `T_p`-eigenvector whose orthogonal complement is `ker θ₀`. That holds exactly for the corrected inner product, since `⟨Σ_L [L]/|O(L)|, v⟩ = θ₀(v)`. No change was needed there.

## R07 (P2) — applied

Main's §8.4, now in the package, has the repair:
- It identifies the Golay permutation group with `M24` of SporadicOrders Layer 1 "by CFSGBasicProperties P2-L".
- It treats the coordinates of `TauCeti.leechLattice` as Conway's up to scaling, with no proof target of its own.
- It lists CFSGBasicProperties P2-L in *Needs*, in the scope section and in the supplier contract.

CFSGBasicProperties Layer 8 (P2-L, §8.1) on main supplies this. No further edit was needed.

## R08 (P3) — applied differently

Main's §2.11 Check, now in the package, uses `β = diag(1, −1)`. Omitting `I = {2}` changes the minimum from `−1` to `1`, because `{1, 2}` is ineligible (its least eigenvector is `(0, 1)`). The `[[1, 2], [2, 1]]` Check now claims only that `{1, 2}` is ineligible and `μ = 1`, which is true. The repair is a different distinguishing example from the two the review proposed, and it is correct.

## R09 (P3) — applied

§2.1 Check, old: "`sin²(2πξ)/(πξ)²` … equals `sinh²(2πy)/(πy)² > 0` at `ξ = iy`". New: the transform is that quotient for `ξ ≠ 0` and `4` at `ξ = 0` (the triangle's integral `2 · 2` and the limit). On `iℝ` it is `sinh²(2πy)/(πy)²` for `y ≠ 0` and `4` at `y = 0`.

## R10 (P3) — applied

§4.7 Check, old: "`t ∈ ℤ_p^×` … `Q(−1) = (1 + t)²/t`, `Q(1) = −(1 − t)²/t`". New:
- The formulas are stated for `t ≠ ±1`, where `a = b = 0` and `Q = P`.
- At `t = 1` the factorisation is `(a, b, Q) = (2, 0, 1)`; at `t = −1` it is `(0, 1, 1)`. In both cases the values of `Q` at `−1` and `1` are both `1`.
- The unrestricted expressions would give `(4, 0)` and `(0, 4)` at those points.

## R11 (P3) — applied

§6.4 Check, old: rescaling by `1/|O(L)|` "breaks `Φ θ_g = θ_{g−1}`". New: rescaling every genus keeps `Φ θ′_g = θ′_{g−1}` by linearity, so that relation does not detect the change. The normalisation does: the constant coefficient and `θ′₀[L]` equal `1/|O(L)|`, which is `1/696729600` for `E₈`.

## R12 (P3) — applied

Main already cites the following correctly:
- Table 6 for the nonscalar parameters (§7.8) and Table 5 for the scalar ones (§7.9), matching the captions (CT20 lines 2373 and 2411).
- (5.2.5)–(5.2.7) for §3.11 and (5.2.8)–(5.2.10), which include (5.2.9), for §3.12.

Two repairs were made here:
- §3.14: the EP definition is cited as "CT20 §1.4, p. 8" instead of "(1.4.1)". (1.4.1) is `EP = T_geom` (CT20 line 392); the EP display is on printed p. 8 (lines 339–342).
- `sources.toml`: the CT20 range "(5.2.1)-(5.2.12)" became "(5.2.1)-(5.2.10)". CT20 has no (5.2.11) or (5.2.12); its last is (5.2.10) at line 1923.

The citation of (1.4.1)–(1.4.2) in §4.3, for the trace formula and the Levi terms, is correct and was kept.

## Checks run

- **Elaboration.** `lake env lean packages/LevelOneAutomorphicFormsForClassicalGroups/Suggested.lean`, run from the content checkout, exited 0. It printed exactly four warnings, "declaration uses `sorry`", at lines 92, 135, 148 and 160, and nothing else. No object-file build was needed; all five `TauCeti.*` modules are built at the pin. `Suggested.lean` is byte-identical to main's.
- **Signatures.** A scratch file with `#check @name` for all eight declarations was elaborated once. Every declaration keeps its hypotheses:
  - `spinor_charpoly_obstruction` keeps `IsRegularIntegralForm c`, `Q(1)Q(−1) ≠ 0` and the all-primes `ℤ_[p]` hypothesis.
  - The two rootless Leech theorems keep `IsEven`, `IsUnimodular`, `IsPosDef`, `finrank = 24` and the no-norm-2 hypothesis.
  - `invariantAlternatingForms_eq_bot_of_roots_span` keeps the span hypothesis and `0 < g`.
  
  Each agrees with its README statement (§§4.7, 8.5, 8.6). No signature changed in this round.
- **Dependency check.** Output of the command in the brief: `depcheck: 22 roadmaps, 111 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Citations.** `roadmaps resolve` on the package README, checked against content main `bca0053` and the 301 open heads, listed no cross-roadmap citation and no Lean name that resolves nowhere.
- **Gates.**
  - `scan_folder`, given the roadmaps on content main and the pinned Tau Ceti sources: every count is 0 (`imports=0`, `depcheck=0`, `dropped=0`, `layer-ids=0`, `target-ids=0`), result OK.
  - `gap_reference_problems`: `[]`.
- **Overlaps.** No open pull request changes this roadmap, none drops an id it cites, and no id it cites exists only in an open revision. The open revisions of IntegralLattices, RepresentationTheory and OrthogonalSpinGroups keep the layers this README cites.
- **Sources.** `sources check` on `sources.toml` reported 0 problems. No source was fetched and no text was requested; `needs-references.toml` was not written.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.1 triangle transform | `ξ = 0`, `ξ = 1/4`, `ξ = iy` with `y → 0` | integral of `max(0, 2 − |x|)` is `4`; quotient at `1/4` is `16/π²`; `sinh²(2πy)/(πy)² → 4` | value `4` at the origin is now stated |
| §2.9 diagonal | `U = I₀`, `I₁₁`, `e` with `δ = 1` | `ε(I₀²) = −1` with `det e`; `ε(I₁₁²) = i²³·i = 1` with `det = 1`; `ε(e²) = 1` with `det e` | `det = 1 ⇒ ε(U²) = 1` (proved), not conversely; the `I₀` Check is added |
| §4.4 negation | `SO₃`: `Φ₁³`, `Φ₁Φ₃`; `Sp₂`: `Φ₁²`, `Φ₃`; `SO₄`: `Φ₁²Φ₃` | `Φ₂³` and `Φ₂Φ₆`: exponent of `Φ₂` is `3` and `1` (odd); `Φ₂²`, `Φ₆`, `Φ₂²Φ₆` stay in `P(G)` | restricted to even `d_G` |
| §4.7 hyperbolic Check | `t = 1`, `−1`; `t = 2` at `p = 3` | `(Q(−1), Q(1)) = (1, 1)`, `(1, 1)`; `(9/2, −1/2)` with `v₃ = 2, 0` | the `t ≠ ±1` restriction is necessary |
| §2.19 route | `n = 0` in both families; `n = 12` | `U = 1` (the trivial class, where `J ≤ A` holds); `I₁` has rank 2; ranks `26, 25` | `U = 1` is separated |
| §5.8 route | `A`, `U_exc` | `dim A = 16`, `A ∈ V`; `dim U_exc = 14`, `U_exc ∉ V`, `U_exc ≠ A` | `A` is retained, with at most one class |
| §7.7 branches | `(24, 13)`, `(16, 13)` | `[2(g − k) + 3] = [25]`, `[9]`; dimensions `25 + 24 = 49 = 2·24 + 1` and `9 + 16 + 7 + 1 = 33`; `ψ′` dimension `24 = 2k − 2` in both | genus-24 survivor has 0 of the three blocks; the branch is separated first |
| §6.3 pairing | `X₁₆`, `p = 2` | `T₂` columns `(20025, 12870)` and `(18225, 14670)`, each summing to `32895 = (2⁸ − 1)(2⁷ + 1)`; `|O(E₈²)|/|O(D₁₆⁺)| = 2·|W(E₈)|²/(2¹⁵·16!) = 405/286`; `18225·286 = 12870·405 = 5212350`; `18225/286 ≈ 63.72` vs `12870/405 ≈ 31.78` | weights `|O(L)|` on `ℂ[X_n]` |
| §6.9 consistency | `v ∈ ker θ₀` | `⟨Σ_L[L]/|O(L)|, v⟩ = Σ_L v_L = θ₀(v)` for the corrected inner product | complement statement now consistent |
| §6.4 rescaling | `E₈`, genus 0 and 1 | `Φθ′₁ = θ′₀ = 1/696729600`; constant term `1/696729600 ≠ 1` | normalisation, not `Φ`, detects it |
| §3.14 locator | CT20 §1.4 | EP display on printed p. 8; (1.4.1) is `EP = T_geom` on p. 10 | locator corrected |

## Maintainer notes

- **Stale board copy.** The package folder held the pre-port draft, although later reviews (rounds 3–7), the port and six pull-request reviews exist, and the roadmap is on content main. This job was dispatched against review round 2 of that draft. The package now equals main's text plus the eight repairs above, all corrections of statements still wrong on main. They should reach main as a revision of the roadmap; this job opens nothing.
- **plan.json.** The plan's top-level `gaps` gained `scalar-lowest-weight-packet-character` (ModularityAndLanglandsExtensions §3.22, MR18 Proposition 18.3 and Remarque 18.4). Main's README declares this gap under "Exact supplier contracts", and the stale plan lacked it. Nothing else in the plan changed.
- **Names and other roadmaps.** No section id, heading or Lean name changed, so no other roadmap is affected. No new construction was introduced, so no ownership question arises. No open pull request changes this roadmap, and none drops an id it cites (overlaps report).
- **Repeated dispatch.** This job was submitted twice already (2026-12-04 20:01 and 21:43; the second is board commit `43e4f5d18`, which exists only on the fork branch of this job). Each time it was dispatched again with the package folder reset to the pre-port draft. The earlier output was restored unchanged, byte-identical to `43e4f5d18` except for this report's check results. Content main (`bca0053`) has not changed this roadmap since it merged at `a52b9382`. Its mathematics was verified again: the parity proof of R02, the negation exponents of R03, the `t = ±1` factorizations of R10, the CL14 counts of R06 and the CT20 locators of R05 and R12. Every check above was rerun. The reset is a worker or board problem, not a defect in the package.
- **Untrusted text.** No suspicious instruction was found in the review or the sources.
