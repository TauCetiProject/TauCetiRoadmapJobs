# FIX-PKG-LevelOneAutomorphicFormsForClassicalGroups~3

Repair round for the twelve findings R01–R12 of `REV-PKG-LevelOneAutomorphicFormsForClassicalGroups~2`.
Files changed: `packages/LevelOneAutomorphicFormsForClassicalGroups/README.md`,
`packages/LevelOneAutomorphicFormsForClassicalGroups/Suggested.lean` (one docstring sentence, no
declaration), `packages/LevelOneAutomorphicFormsForClassicalGroups/sources.toml` (CT20 locator).
`metadata.toml` and `design/plan.json` are unchanged: no repair needs a new supplier gap, since every new
supplier citation (AutomorphicLFunctionsAndLocalFactors §AL.3.3.8; CFSGBasicProperties P2-L §§8.1–8.3)
is to a roadmap on main.

**Maintainer, read this first.** This roadmap is on the content repository's main branch
(`TauCetiRoadmap/LevelOneAutomorphicFormsForClassicalGroups`, merge commit `a52b9382`). The package is the
copy from before the merge: main's README (3254 lines) differs from the package's and is the text readers
see. The repairs below are made in the package, as this job asks, and none of them reaches main by
itself. Comparing each finding with main:

- main already settles R01, R02, R04, R07, R08 and the table and (5.2.x) parts of R12 with the same
  mathematics. Each of main's repairs checked out, and the package now uses main's wording where it
  applies.
- main still has R03 (§4.4 involution bullet), R05 (§2.19 "For each of these parameters", §5.8 "every
  element of `V`", the (H2) sentence "forces a summand among"), R06 (§6.3 self-adjointness bullet and
  the `ℂ[X₁₆]` Check), R09 (§2.1 triangle Check), R10 (§4.7 hyperbolic-plane Check), R11 (§6.4
  rescaling Check) and the EP locator of R12 (§3.14 "(1.4.1)"). A revision of main's README is needed
  to carry these. The package sections named below give the exact replacement text.

## R01 (P2) — applied

Verified: AnalyticNumberTheoryPartI §1.8 (main) needs `|α_i(p)| ≤ p^c`; §AL.3.3.8 gives only
`p^{−1/2} < |α| < p^{1/2}`. §2.6: `c = 0` → `c = 1`, the gamma constant `κ` divided out, zeros confined to
`0 < Re s < 1`; two new Checks. `weil_test_function(0, F)` → `WeilTestFunction c F` (§2.1, contract). Same
pattern: §1.1's "absolute value one by purity" → the §AL.3.3.8 bound.

## R02 (P1) — applied

§2.9 bullet: the diagonal is now `A_F/m_i − J_F(U_i²) − (B_F/4)δ_i(1 − ε(U_i²))`, reducing to
`A_F/m_i − J_F(U_i²)` when `δ_i = 0` or `det U_i = 1`. Proof added as a Check:
`ε(U²) = (−1)^{xy+(x+y+1)N}` and `det U = e^{y+N}`. Also added: the `I₀` negative control, and §1.1 in
*Needs:* (because the determinant matches the central character).

## R03 (P1) — applied

§4.4: "`P ↦ P^−` is an involution of `P(G)`" → restricted to even `d_G`. The reason: since
`a₁ + a₂ ≡ d_G mod 2` (as `φ(m)` is even for `m ≥ 3`), odd `d_G` forces an odd `a₁`, so `P^−` never lies in
`P(G)`. Added the Check `(X − 1)³ ↦ (X + 1)³` in `SO₃` (`a₂: 0 → 3`), against `Φ₁² ↦ Φ₂²` in `Sp₂`.

## R04 (P1) — applied

§5.1 restated. It fixes `w, δ, m, ℓ₀` and a real `c ≥ A_{F_{ℓ₀}}/m`, a finite known set `S`, and triples
with `S′ ⊂ S`. Its conclusion concerns `m` distinct classes outside `S`, which lie in `C` by §2.8
(`J ≤ A/m ≤ c`). The first API bullet and *Needs:* (now including §2.8) are updated. A negative-cutoff
Check is added. The wording follows main's §5.1.

## R05 (P2) — applied

Verified at CT20 §4.3, proof of Theorem 4 (`A` retained, `B` excluded) and §5.3.2 (the
`[25] ⊕ Δ₁₁[12]` branch is separated first). §2.19: the strict inequality is claimed only for the second
family with `n ≥ 1`, and rank one is trivial. §5.8: exclusions over `V ∖ {A}`; `A` is retained, giving
uniqueness, not existence. §7.7: that branch is separated first. A Check is added for each.

## R06 (P1) — applied

Verified: CL14 III Proposition 2.3, `(x|y) = |O(x)|δ_{x,y}`; III §3.1 `T₂` gives the counts
`12870, 18225`; III §3.2 gives the ratio `405/286`. §6.3: self-adjoint for automorphism-order weights on
the free basis. The mass weights `1/|O(L)|` belong to the dual function space, through `[L] ↦ |O(L)|1_{[L]}`.
Check: `12870·405 = 18225·286 = 5212350`.

## R07 (P2) — applied

Verified: CFSGBasicProperties (main) §8.1 identifies the SporadicOrders `M24` with the Golay automorphism
group, and §8.2 compares coordinates. §8.4: the order target is gone, replaced by the import from
§8.1. `N` now acts in `TauCeti.leechLattice` coordinates, with a proved Check that it preserves
`K ∪ (s + K)`. The scope, the contract, `From Tau Ceti` and *Needs:* are updated.

## R08 (P3) — applied differently

The review offered two replacements: omit both singletons, or use `diag(0, 1)`. The package uses
`β = diag(1, −1)` instead, which is main's Check. Omitting `{2}` gives `1` instead of `−1`, because
`{1, 2}` is not eligible (its least eigenvector is `(0, 1)`). One clause notes that in `[[1, 2], [2, 1]]`
omitting `{1}` changes nothing.

## R09 (P3) — applied

§2.1 Check: the transform `sin²(2πξ)/(πξ)²` is stated for `ξ ≠ 0`, with value `4` (the triangle's
integral) at `0`. On `iℝ` it is `sinh²(2πy)/(πy)²` for `y ≠ 0` and `4` at `0`, positive throughout.

## R10 (P3) — applied

§4.7 Check: the formulas `Q(−1) = (1 + t)²/t` and `Q(1) = −(1 − t)²/t` are restricted to `t ≠ ±1`, where
`a = b = 0` and `Q = P`. The endpoints are treated separately: `t = 1` gives `(a, b, Q) = (2, 0, 1)` and
`t = −1` gives `(0, 1, 1)`. Both have `Q(±1) = 1`, of valuation `0`, against the unreduced `(4, 0)` and
`(0, 4)`.

## R11 (P3) — applied

§6.4 Check: rescaling every genus to `θ′_g = θ_g/|O(L)|` keeps `Φθ′_g = θ′_{g−1}` by linearity. It fails
only because the constant coefficient becomes `1/|O(L)|` and `θ′₀[L] ≠ 1` (for `E₈`, `1/696729600`). The
normalization is pinned by the constant coefficient `1` and by `θ₀[L] = 1`.

## R12 (P3) — applied

Read in the manifest's HAL version. §7.8 now cites Table 6, p. 58 (nonscalar) and §7.9 cites Table 5,
p. 59 (scalar). §3.11 cites (5.2.4) and (5.2.5)–(5.2.7); §3.12 cites (5.2.8), (5.2.10) and the congruence
(5.2.9). §3.14 cites the EP definition at §1.4, p. 8, not (1.4.1). `sources.toml` now reads (5.2.1)–(5.2.10),
Tables 5–6, §1.4 (p. 8). §4.3's "(1.4.1)–(1.4.2)" is correct as it stands.

## Checks run

**Elaboration.** `lake env lean` on `packages/LevelOneAutomorphicFormsForClassicalGroups/Suggested.lean`,
run from the content checkout, exits 0 with exactly four `declaration uses 'sorry'` warnings (lines 81,
124, 137, 149) and nothing else. No `TauCeti.*` object file needed building.

**Signatures.** I made a scratch copy of the file with `#check @name` for all eight declarations
(`IsRegularIntegralForm`, `specialOrthogonalPoints`, `spinor_charpoly_obstruction`,
`invariantAlternatingForms`, `thetaCoefficient`, `finrank_invariantAlternatingForms_of_rootless`,
`invariantAlternatingForms_eq_bot_of_roots_span`, `exists_thetaCoefficient_ne_zero_of_rootless`) and
elaborated it once (exit 0). Every elaborated type keeps its hypotheses:

- §4.7: `IsRegularIntegralForm c`, `Q(1)Q(−1) ≠ 0`, and the local hypothesis at every prime;
- §8.5: `IsEven`, `IsUnimodular`, `IsPosDef`, rank 24, rootless;
- §8.5: the root-span hypothesis and `0 < g`;
- §8.6: `g ∈ {8, 12, 16, 24}`, with `ω` invariant and nonzero.

Each agrees with its README statement. Nothing changed, because no statement changed in this round.

**Dependency check** (the brief's command, run on the edited README):

```text
depcheck: 22 roadmaps, 111 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. `roadmaps resolve` on the edited README finds no cross-roadmap citation
and no Lean name that resolves nowhere.

**Ownership.** No repair states a new construction. R07 removes a duplicate: the Golay–`M24`
identification is now imported from CFSGBasicProperties, which is on main. The two new citations,
§AL.3.3.8 and P2-L §§8.1–8.3, were read on main. The overlaps report lists no open pull request that
changes this roadmap or drops an id it cites. I did not search the 14 open roadmap pull requests again,
because no repair adds an object that another roadmap could own.

**Gate failures.** None were listed for this round.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result / change |
|---|---|---|---|
| §1.1 Satake bullet | roots `5^{±1/4}` (complementary series, `p = 5`) | `|α| = 1.495, 0.669`, both in `(0.447, 2.236)`; neither has modulus one | "absolute value one" not available; replaced by the §AL.3.3.8 bound |
| §2.6 `c` | products of two such roots, `p = 5` | `{0.447, 1, 1, 2.236}`; maximum `2.236 > 5⁰ = 1` but `< 5¹` | `c = 0` fails, `c = 1` holds |
| §2.6 `κ` | `(1, Δ₁₁)`; `(1, 1)` | `Γ(s, I₁₁) = 2(2π)^{−11/2}(2π)^{−s}Γ(s + 11/2)`, `κ = 8.148·10⁻⁵`; for `(1, 1)`, `κ = 1` | division only rescales; same `κ` on both sides since `L(π∞)` is self-dual |
| §2.6 zero range | `Re s ≥ 1`, `Re s ≤ 0` | §AL.3.6.3: no zeros on `Re s ≥ 1`; FE reflects to `Re s ≤ 0`; gamma factors have no zeros there | the supplier's `−1 ≤ Re s ≤ 2` contains all zeros |
| §2.1 `WeilTestFunction c F` | even `C²` `F`, support `[−b, b]`, any `c ≥ 0` | `F·e^{(1/2+c+ε)|x|}` compactly supported, of bounded variation; `q(x) → F′(0) = 0` at `0`, `q′ → F″(0)/2`; `q = −F(0)/x` off the support | admissible for every `c` |
| §2.1 triangle Check | `ξ = 0`, `ξ → 0`, `ξ = iy` | integral `2·2 = 4`; `(2πξ)²/(πξ)² → 4`; `sin(2πiy)²/(πiy)² = sinh²(2πy)/(πy)²` | value `4` at zero added |
| §2.9 diagonal | `U = I₀`, `δ = m = 1`; 20000 random `U` with up to three `I_w` | `ε(I₀²) = i² = −1`, `det I₀ = e`, root term `−B/2`; formula `(−1)^{xy+(x+y+1)N}`: 0 mismatches; `det U = 1 ⇒ ε(U²) = 1`: 0 failures | full diagonal stated; simplified form only under the condition |
| §2.11 omitted face | `diag(1, −1)`; `[[1, 2], [2, 1]]` | eligible faces `{1}: 1`, `{2}: −1`; `{1, 2}` ineligible (eigenvector `(0, 1)`); omitting `{2}` gives `1 ≠ −1`. Second matrix: omitting `{1}` still gives `1` | new Check separates the two procedures |
| §2.19 Miller | first family `n = 0..12`; second `n = 0`, `n = 1` | ranks `2..26` and `1..25`; at `n = 0` the parameter is `1`, and §2.8 gives `J(1) ≤ A` | strict inequality only for `n ≥ 1` in the second family |
| §4.4 negation | all degrees `2..9`; `Φ₁³ ∈ P(SO₃)`; `Φ₁² ∈ P(Sp₂)` | `P^− ∈ P(G)`: `5/5, 0/5, 19/19, 0/19, 59/59, 0/59, 165/165, 0/165`; quotients `3, 12, 32, 92` match §4.9; `a₂`: `0 → 3` and `0 → 2` | involution only for even `d_G` |
| §4.7 hyperbolic Check | `t = 3, 1, −1` | `t = 3`: `(Q(−1), Q(1)) = (16/3, −4/3)`; `t = ±1`: `Q = 1`, `(1, 1)`; unreduced `(4, 0)` and `(0, 4)` | restricted to `t ≠ ±1`, endpoints separate |
| §5.1 covers | `w = 0`, `D = {1}`, `m = 1`, `c < J(1)`, `C = R = S = ∅`; the repaired chain | old statement wrongly excludes the trivial class; new: `J(1) ≤ A ≤ c` puts `1 ∈ C`, and a triple at `1` would contradict §2.17 | hypotheses `c ≥ A/m`, `S′ ⊂ S` added |
| §5.1 consumers | §5.4 (`U₂` at `A/2`, `U₁` at `A`); §5.9 (all `1260` of the finite `D`) | `c = A/2` for `m = 2`, `c = A` for `m = 1`; `C = D` | the hypotheses are met |
| §5.8 GRH | `A`, `|V|` | `dim A = 8·2 = 16`; exclusions over `181 − 1 = 180`; at `A`, §5.7 gives `|T| ≤ 1` | `A` retained; uniqueness, not existence |
| §6.3 pairing | rank 16, `p = 2` (columns of `T₂` sum to `32895`) | `12870·405 = 5212350 = 18225·286`; reciprocal weights give `31.78 ≠ 63.72`; under `[L] ↦ |O(L)|1_L` the mass weight is `|O(L)|²/|O(L)| = |O(L)|` | weights corrected; transpose is self-adjoint for mass weights |
| §6.4 rescaling | `E₈`, genera 1 and 0 | `Φθ′₁[E₈] = 1/696729600 = θ′₀[E₈]`; constant coefficient `1/696729600 ≠ 1` | Check now names the constant coefficient |
| §7.7 (H2) | `Δ₁₁[12] ⊕ [25]`; `Δ₁₇[8] ⊕ [9] ⊕ [7] ⊕ [1]` | dimensions `24 + 25 = 49`, `16 + 9 + 7 + 1 = 33`; number of blocks among `Δ₁₇[4], Δ₁₇[8], Δ₂₁[4]`: `0` and `1` | branch separated first |
| §8.4 `N ⊂ O(Leech)` | `γ ∈ M₂₄`; sign changes along `C` with `|C| = 8, 12, 16, 24`, `0 ∈ C` or not; `x ∈ K` | `γs − s = 2e₀ − 2e_{γ(0)}`, sum `0`; `ε_C s − s` has sum `−|C|` (`−8, −12, −16, −24`) or `4 − |C|` (`−4, −8, −12, −20`) and reduces to `C`; `ε_C x − x = −2x|_C` with sum `≡ 0 mod 4` | `N` preserves `K ∪ (s + K)` in the pinned coordinates |
| §8.4 sign action | `T = {p}`, octad `S ∋ p` | `σ_{{p}} = Σ e_i` ↦ eight `−1` and sixteen `+1` coefficients, not `±σ` | the old Check (scalar action, "negated by the complement") was false and is replaced |
| §8.4 order | `M₂₄` | `244823040` via P2-L §8.1 | no duplicate target |
| Locators | CT20 page heads | marker 9 = printed 8 (EP); marker 59 = printed 58 (Table 6, nonscalar); marker 60 = printed 59 (Table 5, scalar); (5.2.4) relation, (5.2.5)–(5.2.7) even, (5.2.8)/(5.2.10) odd, (5.2.9) congruence | corrected |

## Anything else

- One further correction in a section this round already edits: the §8.4 Check "An element `S ∈ G₂₄`
  acts on `σ_T` by `(−1)^{|S ∩ T|}` … `C + {p}` is negated by the complement of `C`" was false. Sign
  changes act diagonally on wedge monomials, and for `T = C + {p}` the sign `(−1)^{|S ∩ γT|}` varies with
  `γ`. It is replaced by main's corrected Check.
- Same pattern as R07: the `Suggested.lean` module docstring said the Leech lattice was absent at the
  pin, which is false (`TauCeti.leechLattice`, `TauCeti/LinearAlgebra/IntegralLattice/Rank24/Leech/Basic.lean`).
  It now uses main's sentence: the lattice is pinned, while the subgroup `2¹²M₂₄`, the forms `ω_g` and
  the `Q_g` are absent. I searched the pin for an `M24`/Golay action on the lattice and found none. No
  declaration changed.
- Names other roadmaps cite: none changed. No Lean declaration was added, renamed or removed, and no
  layer or section id changed.
- No source was fetched, and no `needs-references.toml` entry is needed. KT87 remains the settled
  uncertified citation.
- No suspicious instruction was found in the review or in the texts read.
