# Repair of ModularIwasawaMainConjecturesPartII (package, round 3)

Findings settled: REV-PKG-ModularIwasawaMainConjecturesPartII~2, R01–R09.

**Basis of this round.** The roadmap is on the content repository's main branch: it merged as `TauCetiRoadmap/ModularIwasawaMainConjecturesPartII`, after the later package and pull-request review rounds. The package text that REV-PKG~2 reviewed was the round-2 draft. Its README was last changed at the package submission. I therefore based the package on main's text: main's `README.md` and `Suggested.lean` were copied into the package, with `metadata.toml` already byte-identical. I then checked every finding against main's text, recomputing the witness of each finding there. Main settles all nine findings, so each is reported `applied`, with the place on main where the repair stands and the values I recomputed. Beyond the copy, this round makes four small corrections, listed after the findings. None of them changes a statement.

## R01 (P1) — applied

§4.2 on main states the scalar Tamagawa number conjecture for `h⁰(F)` with PeriodsAndSpecialValues PS.5.2 at scalar order ℤ (and its extensions to `O_p`), not `ℤ[Gal(F/K)]`. It says explicitly that equivariant integrality is not asserted. The character-wise identification is `⊗_η Det⁻¹ RΓ(O_K[1/p], O_p(η⁻¹)(1))`, with the stated convention `Det(C[1]) = Det⁻¹(C)`: one inversion. §4.3 uses the same unshifted `Det⁻¹`.

Evidence: JLK Corollary 2.11 identifies `⊗_η r_p(z_p(η)O_p)` with `⊗_η Det_{O_p} RΓ(O_K[1/p], O_p(η⁻¹)(1))[1]` (JLK line 518–522). By the stated convention this equals main's `Det⁻¹ RΓ`. Conjecture 2.5 and Theorem 2.6 are over `O_p` with `T_p = ⊕ O_p(η)` (JLK lines 410–425), a scalar order. The §4.2 Checks carry both witnesses of the finding. Valuation 1 gives −1 after the shift. In `ℤ₇[C₃] ≅ ℤ₇³`, the tuple `(1, 7, 1/7)` has determinant 1 but component valuations `(0, 1, −1)`.

## R02 (P1) — applied

§5.1 on main defines the transported Frobenius `Φ_θ(g) = ((g∘θ)^φ)∘θ⁻¹` and the derivation `D_θ = θ′(0)D_F`. It states interpolation, the norm law `Ng_u = Φ_θ(g_u)` and the trace law with these operations. It also says that coefficientwise φ is not substituted without descent data.

The finding's coordinate-change test is a §5.1 Check, which I recomputed. Take `θ(T) = cT` with `c³ = 1`, `φ(c) = c²`, and `F(X,Y) = X + Y + XY/c`. Then `F(cT₁, cT₂) = c(T₁ + T₂ + T₁T₂)`, so θ is a homomorphism.

- For `g = 1 + X/c`, `g∘θ = 1 + T`, so `Φ_θ(g) = g` and the interpolation returns `ζ_{p^{n+1}}`.
- With `λ_F = c·log(1 + X/c)`, `D_F log g = c⁻¹` and `D_θ log g = 1`, so the trace law reads `5 = 5`.
- Coefficientwise φ gives `g^φ = 1 + cX` and `5c ≠ 5c²`.

In general `D_θ` is the transport of `(1+T)d/dT`, because `λ_F∘θ = θ′(0)·log(1+T)`.

## R03 (P1) — applied

Main keeps the two-variable Coleman map with its exact image `J_loc,χ` (§5.1). It adds a one-variable control theorem for every quotient `B = A/(a)`: the control maps `α_Y` with kernels `K_Y` and cokernels `D_Y`, the Tor sequence, and the divisor specialization formula with its `Y[a]` term. §4.8's classical form is scoped to the full two-variable extension. §5.3 has the corrected formula `div_B(X′) = div(B/L′) + div(X[a]) + div(D_X) − div(K_X)`.

Recomputed:

- The norm `N(ζ₂₅) = ζ₂₅^{1+6+11+16+21} = ζ₂₅^{55} = ζ₅`, so the root system is a nonzero norm-compatible element killed by `σ − κ(σ)`.
- For `C = A/(S−a, T−b)` and `B = A/(T−b)`, both `C ⊗ B` and `Tor₁(C, B)` are `B/(S−a)`, of length 1.

## R04 (P1) — applied

§5.2 on main states the exact image `J_aux,χ·ν_𝔭^χ`. It says the image need not be principal and that its divisorial hull is `(ν_𝔭^χ)`. It derives the characteristic-ideal equality after the `C_loc` correction. The §§2.4, 5.2 Checks say that a single factor `N(a) − σ_a` need not be a unit at height one, while the generated ideal is.

Recomputed for `J = (S−a, T−b)` in the three-dimensional regular `A = Ô[[S,T]]`:

- `A/J ≅ Ô` has codimension 2, so every height-one localization of `J` is `A`.
- `Jν ≠ Aν`, while `(Jν)^{**} = Aν`.
- `char(J_loc/J_aux ν) = (ν)`, because both auxiliary quotients are pseudo-null.

## R05 (P1) — applied

On main, the §1.5 Check, §6.3(c), the §4.6 Check and the tame worked example keep the exact projected factor `1 − χ(δ_𝔩)⁻¹γ_𝔩⁻¹`. The trivial component carries the nonunit `1 − γ_𝔩⁻¹`. A component that is only inertia-trivial can carry a unit.

Recomputed for `K = ℚ(i)`, `p = 5`, `f = (3)`:

- The inertia group `I_(3)` is the image of `𝔽₉^×`, of order 8, and meets the diagonal `μ₄` trivially.
- For `χ = ω∘χ_cyc`, `χ(Frob_(3)) = ω(9) = ω(4) = −1`. The factor `1 + γ⁻¹` has augmentation 2, a 5-adic unit.
- On the trivial component, `1 − γ⁻¹` has augmentation 0.
- In general, `1 − χ(δ)⁻¹γ⁻¹` is a unit exactly when `χ(δ) − 1 ∈ O^×`.

## R06 (P2) — applied

§8.7 on main reads "For even k, the central specialization at the kernel of `σ_c ↦ c^{−k/2}` …". A Check excludes `k = 3`: `h(−1)² = 1`, whereas `(−1)^{−3} = −1`. §8.6 keeps every `k ≥ 2`.

Recomputed: at `k = 2` the character is `c ↦ c⁻¹`, with quotient `O_λ` of characteristic 0. On `Δ = μ_{p−1}` it restricts to `ω⁻¹`. BT Theorem 3.1 assumes even weight (BT line 224).

## R07 (P3) — applied

All four Checks are corrected on main. I recomputed each.

- **§1.1, `H⁰` and roots of unity.** The Check now reads `H⁰(K′, ℤ_p(1)) = T_p μ_{p^∞}(K′) = 0`. For `ℚ(i)` at `p = 2`, the root group `μ₄` is finite, so `T₂μ₄ = 0`. The transverse-norm argument for the zero norm limit is a separate §1.2 Check.
- **§2.3, the order of vanishing.** The Check now assumes a nontrivial χ, with the trivial character as negative control. For the trivial character, `d/ds[ζ_K(s)(1 − 9^{−s})]` at `s = 0` is `ζ_K(0)·log 9 = −log(9)/4 ≠ 0`, so the order is 1. A nontrivial χ has a simple zero from the complex place, and the extra Euler factor raises the order to at least 2.
- **§4.8, the number of components.** The Check now counts sixteen components for the division tower `K(E[5^∞])`. The image of `ψ_E` mod 5 is `(O_K/5)^×`, of order 16, by the Chinese remainder theorem with `(1+i)³`. The conductor-one tower `K(5^∞)` has `16/4 = 4` components.
- **§5.2, the infinity type.** The Check now distinguishes the idelic type `(−1, 0)` from the ideal type `(1, 0)`. The value `a₅ = 6 − 8 = −2` and the Euler product `((6−2i)/5)² = (32−24i)/25` are unchanged.

## R08 (P3) — applied

Main's `Suggested.lean` docstring names the native `TauCeti.ClassFieldTheory.rayClassField` and `TauCeti.ClassFieldTheory.rayClassArtinEquiv` as present. It lists the missing arithmetic objects instead (norm limits, theta and elliptic-unit classes, Katz measure, Coleman map), and accounts for §5.5. The README's "From Tau Ceti" contract cites both declarations with their file.

Verified at the pinned Tau Ceti, in `TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.lean`:

- `def rayClassField` is at line 123.
- The `FiniteDimensional`, `NumberField` and `IsAbelianGalois` instances are at lines 135, 139 and 143.
- `def rayClassArtinEquiv : RayClassGroup 𝔪 ≃* Gal(rayClassField 𝔪/K)` is at line 209.

## R09 (P3) — applied

Main's References list Coleman79 (*Division values in local fields*, Invent. Math. 53, Theorem A, p. 92; Theorem 11 and Corollary 12, p. 102) and BKO21 (Annals 194, Theorems 6.1–6.2). Main has eleven references, which match the eleven manifest keys one to one, Schutt09 included. No key was added or renamed.

## Other changes in this round

- **README: extraction line numbers removed.** Main's README cited sources in 35 places by line numbers of the worker's extractions ("BT line 136", "JLK lines 1412–1487", "Rubin91 lines 565–566", and so on). The roadmap may not carry these. Thirty-one followed a printed theorem, section or page locator after a comma and were deleted with the comma. The other four were rewritten:
  - The two §4.7 Checks now cite "Rubin 1991, Remark (2) after Theorem 4.1, p. 37". Printed page 37 was read from the running head at Rubin91 line 528.
  - §6.2's "Theorem 2.1 (BT lines 152–153)" lost its parenthesis, since the theorem is already named.
  - §8.5 now cites "proof of their Theorem 2.6, p. 5" (BT lines 208–218).

  No statement changed.
- **`sources.toml`: stale entries aligned with main's numbering.** The `cited_for` lists named the draft's §§2.6, 2.7, 3.2 and 3.3, which main does not have.
  - BT now lists §§2.4–2.5 in place of 2.6, 2.7 and 3.1. §3.1 does not cite BT.
  - Kato drops the four absent sections and adds 8.6, 8.7 and Scope and ownership.
  - JLK drops 2.3, 2.6 and 2.7 and adds Summary and 5.1.
  - The Kato locator drops "Theorem 13.5; 13.8", which the README does not cite.
  - The CGLS locator replaces "Theorem 2.2.3" by "proof of Theorem 2.2.2 with (2.11)". Equation (2.11) is inside that proof (CGLS lines 803–839), as the README says.

  `sources check` reports 0 problems.
- **`design/plan.json`: stale gap removed.** The top-level `gaps` is now `[]`. It held `height-one-explicit-reciprocity`, a request to PadicHodgeRegulators §1.4. That gap belonged to the draft's own reciprocity section. Main's README takes the height-one explicit reciprocity law from NonordinaryCMSpecialValues §2.5, which states it (its "The height-one explicit reciprocity law"). Main's README names no `gap:` slug. Nothing else in `plan.json` changed.

## Adversarial pass (main's repaired statements)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2 scalar TNC, `Det⁻¹ RΓ` | valuation-1 lattice; `ℤ₇[C₃]`; `K(3)/ℚ(i)` | shift −1, double inversion +1; `(1,7,1/7)`: det 1, valuations `(0,1,−1)`; `ζ_F*(0) = (−1/4)(R/3) = −R/12 = −h_F R/w_F` with `R = log(2+√3)`, `h_F = 1`, `w_F = 12` | consistent with JLK Cor. 2.11 | none |
| §4.2 vanishing Euler factor | `p = 13`, quadratic η of `K(√3)/ℚ(i)` | `4² ≡ 3 (13)`, `η(𝔭) = 1` at both primes, `z₁₃(η) = 0` | Check correct | none |
| §5.1 `Φ_θ`, `D_θ` | `θ = cT`, `c³ = 1` | `Φ_θ(g) = g`; `D_θ log g = 1`; `5 = 5`; coefficientwise `5c ≠ 5c²` | correct | none |
| §5.1 Teichmüller constant | `u_n = c^{φ^{−n}}` | norm `c^{pφ^{−n−1}} = φ(c)^{φ^{−n−1}} = c^{φ^{−n}}` | correct | none |
| §5.1 control, Tor | `C = A/(S−a,T−b)`, `T = b`; `Y = A/(S)` | `C⊗B = Tor₁ = B/(S−a)`, length 1; `T = 0`: `Y/aY = B/(S)`, `Y[a] = 0`; `S = 0`: rank one | correct | none |
| §5.3 corrected divisor formula | `K_X = D_X = X[a] = 0`; surviving `B/(S−a)` | `div X′ = div L′`; error ±1 | follows from §5.1 exact sequences | none |
| §5.2 exact image | `J = (S−a,T−b)` | `Jν ≠ Aν`, `(Jν)^{**} = Aν`, height-one length 0 | correct | none |
| §1.5, §6.3(c) projected factor | `ℚ(i)`, `p = 5`, `f = (3)`: trivial χ and `ω∘χ_cyc` | augmentations 0 and 2; `#I_(3) = 8`, meets `μ₄` trivially | correct | none |
| §8.7 central character | `k = 2`, `k = 3` | `c ↦ c⁻¹`, quotient `O_λ`, `ω⁻¹` on Δ; `(−1)^{−3} = −1 ≠ h(−1)²` | correct | none |
| §1.1 `H⁰` Check | `ℚ(i)`, `p = 2` | `μ₄` order 4, `T₂μ₄ = 0` | correct | none |
| §2.3 order-of-zero Check | trivial χ, `f = (3)` | derivative `−log(9)/4`, order 1 | correct | none |
| §4.8 component count | `y² = x³ − x`, `p = 5` | `#(O_K/5)^× = 16`; ray tower `16/4 = 4` | correct | none |
| §5.2 type Check | `ψ((2+i)) = −1+2i` | `a₅ = −2`; product `(32−24i)/25` | correct | none |

The README's library names were checked at the pins:

- **Mathlib.** `NumberField.Units.logEmbedding_eq_zero_iff`, `NumberField.Units.regulator`, `NumberField.Units.regulator_ne_zero`, `NumberField.IsTotallyComplex`, `cyclotomicCharacter`, `IsCyclotomicExtension`, `Ideal.height`, `IsLocalization.AtPrime` and `Module.length`.
- **Tau Ceti.** `TauCeti.completedGroupAlgebra`, `TauCeti.GlobalNumberFields.Modulus`, `TauCeti.GlobalNumberFields.RayClassGroup`, `TauCeti.GlobalNumberFields.HeckeCharacter` and `HeckeRing.GL2.Newform`.

## Checks run

All checks were run again on the restored files (see "For the maintainer"); the outcomes below are from that run.

- **Elaborate `Suggested.lean`:** `lake env lean` on `packages/ModularIwasawaMainConjecturesPartII/Suggested.lean` from the content checkout exits 0 with no output. The file has `import Mathlib` only and no declarations; its docstring names what each headline lacks.
- **`#check @` comparison:** not applicable. The file declares nothing, so there is no elaborated type to compare.
- **Dependency check:** `depcheck: 1 roadmaps, 17 edges, 0 problem(s)` (earlier runs of the same text printed `21 roadmaps, 113 edges, 0 problem(s)`, `22 roadmaps, 113 edges, 0 problem(s)` and `4 roadmaps, 61 edges, 0 problem(s)`; the counts vary between runs of the tool, the verdict does not). There is no UPWARD, CYCLE or `moved:` line.
- **Gate text scanners:** every count is zero. These are `scan_folder` with the pinned Tau Ceti sources, and `gap_reference_problems`, which finds nothing.
- **`roadmaps resolve`** (main f654ce5, 300 open roadmap pull requests): no cross-roadmap citation and no Lean name is found nowhere. The tool does not check names outside TauCetiRoadmap on this host; I checked the Mathlib and Tau Ceti names listed above at the pins by hand. The supplier sections I relied on were confirmed on main:
  - PeriodsAndSpecialValues PS.5.2.
  - NonordinaryCMSpecialValues §§2.1–2.6.
  - NoncommutativeAndEquivariantIwasawa §4.3, which contains its "Theorem (Rubin's two-variable main conjecture)".
- **`sources check`:** 0 problems; all eleven entries are certified.
- **Overlaps:** no open pull request changes this roadmap or drops an id it cites.
- **Ownership:** this round adds no construction, so ownership against the 14 open roadmap pull requests needed no new check.

## For the maintainer

- The package was stale against main. It now equals main's README and `Suggested.lean`, except for the removal of extraction line numbers. If this package is submitted as a revision of main, the README diff against main consists only of those deletions and the three replacement locators.
- No name that another roadmap cites changed. No layer, section or Check was renumbered or removed.
- Removing the `height-one-explicit-reciprocity` gap withdraws a request to PadicHodgeRegulators §1.4 that main's README no longer makes. NonordinaryCMSpecialValues (on main, earlier in the merge order) states that law in its §2.5.
- This job was dispatched again after its submission, twelve times in a row. Each time the package folder had been reset to the round-2 draft, although the submitted commit (12eb1ff1a, then b3d57bf9f, then 888b37d4b, then 2495199ec, then c43f7d5af, then 8daf2b14a, then 1a8f924ee, then b0cdbcc5a, then ead7c331c, then 2452371ef, then 82d281e05, then b98ab1423, on the job's fork branch only) still holds this round's output. Each time I restored that output byte for byte and rechecked all nine findings against the restored README (§§1.1, 1.5, 2.3, 4.2, 4.8, 5.1–5.3, 6.3, 8.7, References and the `Suggested.lean` docstring). I also reran every check above. Content main (now 1c775730) has not changed this roadmap since it merged: its commits since bca0053 only add CyclicCoverDescent and SingularPerturbationOfODEs, regenerate the README list and issue templates, change three workflow files, and add progress reports. The disk had 13 GB free, below the worker's 20 GB targeted-build threshold; `lake env lean` was unaffected (6 s), and no `TauCeti.*` module needed building. The restored README differs from main's only by the removed extraction line numbers and the three replacement locators, and `Suggested.lean` is byte-identical to main's. The repeated reset is a worker or board problem, not a defect of the package.
