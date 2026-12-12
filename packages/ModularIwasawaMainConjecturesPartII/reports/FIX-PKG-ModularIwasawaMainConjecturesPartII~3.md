# FIX-PKG-ModularIwasawaMainConjecturesPartII~3

This round repairs the nine findings of `REV-PKG-ModularIwasawaMainConjecturesPartII~2` (R01–R09). The review lists no small corrections and no format notes. All nine findings are correct about the package text, and all nine are applied.

Files changed:
- `README.md`;
- `Suggested.lean`, module docstring only;
- `sources.toml`, only the `locator` fields of BT, Yager and Rubin91. No key was added or removed, and no field recorded by the sources service was touched.

`metadata.toml` and `design/plan.json` are unchanged: no supplier gap was needed.

The repair is the one already submitted earlier in this round, which the package folder no longer contained. I did not take it on trust. I re-checked every hunk against the cached legal texts (JLK, Rubin91, Coleman79, Yager, BT, BKO21), the pinned Tau Ceti `2fd255d9` and Mathlib `1b1ccf4b`, and the supplier sections on main, and recomputed every changed Check. I found nothing to correct.

On the thirteenth run the package folder was again at its state before this round, so I restored this repair byte for byte (compared with `cmp` against the earlier submission). I re-checked it again before restoring it:
- JLK Corollary 2.11: one shift, no inversion (JLK lines 512–522).
- The `p = 5` coordinate change: `5 = 5` against `5c`/`5c²`.
- The Coleman normalization: constant terms `(4/5)log(2/ω(2))` against `2/5`.
- Rubin 1991, Theorems 5.1, 5.3 and 7.7, Lemma 6.2, Proposition 6.3 and Corollary 7.9 (Rubin91 lines 633–678, 751–794, 948–999).
- The `ω(9) = −1` Euler-factor computation.
- BT Theorem 3.1, "even weight" (BT line 224), on printed p. 5, with its proof on p. 6.

I then re-ran every check below. Nothing changed.

On the fourteenth run the package folder was at its state before this round once more, and nothing else had moved:
- The base had not changed since the earlier submission.
- The review is still `REV-PKG-ModularIwasawaMainConjecturesPartII~2`.
- The word diff of the submitted README against the base matched the thirteenth run's, apart from its header.

Before restoring the repair byte for byte (`cmp` against the earlier submission), I re-checked it:
- JLK Conjecture 2.5, Theorem 2.6, the definition of `z_p(η)` and Corollary 2.11 (JLK lines 412–432, 485–491, 512–522).
- BT Theorem 3.1, "of even weight" (BT line 224, printed p. 5), and the kernel of `σ_c ↦ c^{−k/2}` in its proof (line 240, p. 6).
- Rubin 1991, Theorems 5.1 and 7.7 (Rubin91 lines 633–648, 948–951).
- The `p = 5` coordinate change, recomputed: `φ_F(1 + X/c) = (1 + X/c²)∘(cX) = 1 + X/c`, while the coefficientwise `g^φ = 1 + cX`.

Every check below passes again.

## R01 (P1) — applied

§4.2: `ETNC(h⁰(F), ℤ[Gal(F/K)])` → scalar `ETNC(h⁰(F)_E, O_E)` of PS.5.2 (JLK Conjecture 2.5, Theorem 2.6), with no equivariant integrality inferred. `⊗ Det⁻¹ RΓ(…)[1]` → `⊗ Det RΓ(…)[1] = ⊗ Det⁻¹ RΓ(…)`, one operation (JLK Corollary 2.11). The regulator form now assumes every `η(𝔭) ≠ 1`. New Checks: `(1, 7, 7⁻¹)`; valuations `1, −1, +1`; `p = 13`.

## R02 (P1) — applied

§5.1: coefficientwise `φ` → transported `φ_F(g) = ((g∘θ)^φ)∘θ⁻¹`, which is independent of `θ`, with `D_θ = θ′(0)λ_F′⁻¹d/dX`. Interpolation is now `φ_F^{−n}(g_u)(ξ_n) = u_n`, and the norm, equivariance and derivative laws use these operators. Good reduction above `𝔭` is required. The Coleman map uses `(1 − p⁻¹φ̃_F)(log g_u)`. New Checks: the review's coordinate change (`5 = 5`) and an integrality test.

## R03 (P1) — applied

§5.1: one-variable injectivity and push-forward → an injective two-variable `Col` with exact image `J_loc^χ` (Yager Lemma 24; Rubin Theorem 5.1(ii)), plus a four-item control theorem for `ℤ_p`-subextensions (Rubin Theorems 5.1, 5.3, Lemma 6.2, Proposition 6.3). §5.2 is two-variable only; §5.3 adds the one-variable formula with both corrections; §5.4 is recomputed; §4.8's classical form is two-variable.

## R04 (P1) — applied

§5.2: "`Col(𝒞̄_∞)^χ` generates the Katz ideal" → `Col(𝒞̄_∞ ⊗̂ Ô)^χ = L_𝔭^χ·(J(𝒢)J_μ)^χ` (Rubin Theorem 7.7(i)), `J_μ` the ideal the auxiliary factors generate; the image equals its hull `(L_𝔭^χ)` only where both ideals are trivial. Check "`N(a) − σ_a`, a unit at height one" → `𝔍 = (S − c, T − b)`: `𝔍L ≠ (L)`, `(𝔍L)^{**} = (L)`, length `0`.

## R05 (P1) — applied

§1.5 and §6.3(c): "inertia-trivial ⇒ nonunit `1 − Frob_𝔩⁻¹`" → on the `χ`-component the factor is `1 − χ(δ_𝔩)⁻¹γ_𝔩⁻¹` (`Frob_𝔩 = δ_𝔩γ_𝔩`), a nonunit exactly when `χ(δ_𝔩) ≡ 1` modulo the maximal ideal. Checks, Layer 6 Examples and the tame worked example compute `(ω∘χ_cyc)^j` at `ℚ(i)`, `p = 5`, `f = (3)`: `1 − (−1)^jγ⁻¹`, a unit for odd `j`.

## R06 (P2) — applied

§8.7: "the central specialization at the kernel of `σ_c ↦ c^{−k/2}`" → "For even `k`, …", citing BT Theorem 3.1 (p. 5, stated for even weight) and its proof (p. 6). For odd `k` no such character exists, while §8.6 holds for every `k ≥ 2`. New Check: at `k = 3`, `h(σ_{−1})² = −1` contradicts `σ_{−1}² = 1`.

## R07 (P3) — applied

- §1.1: `μ_{p^∞}(K′)` as invariants of the lattice → `T_2μ_4 = 0`, plus a transition-map Check.
- §1.2: the cross-reference → a transverse-norm argument.
- §2.5: "nontrivial `χ`" added; trivial-character control `−(log 9)/4`.
- §4.8: four → sixteen components for `K(E[5^∞])`, distinct from the conductor-one tower.
- §5.2: type `(1, 0)` → `(1, 0)` on ideals, `(−1, 0)` idelic.

## R08 (P3) — applied

`Suggested.lean` docstring: "Tau Ceti has … `RayClassGroup` but no ray class field" → `TauCeti.ClassFieldTheory.rayClassField` and `rayClassArtinEquiv` exist; missing are the norm-limit modules, elliptic units and theta functions. New bullet: the §5.5 functional equation and λ-identity need Katz's measure. The README's "From Tau Ceti" contract names both declarations. No declaration was added: nothing became statable.

## R09 (P3) — applied

References: added **Coleman79** (Inventiones 53, 91–116; Theorem A, p. 92; Theorem 11 and Corollary 12, p. 102) and **BKO21** (Annals 194, 943–966; Theorems 6.1–6.2, p. 962; NSF public copy), under their existing manifest keys. The list now has the ten works the README cites. The Rubin91 and Yager entries add the newly cited §§5–7 and Lemma 24.

## Evidence and the other places repaired

### R01

What JLK says (witness lines are in the worker's extraction):
- `M(F) := h⁰(F)_E`, where `E` contains the character values (JLK line 148).
- Conjecture 2.5 is an equality of `O_p`-modules for `T_p = ⊕_η O_p(η)` (lines 412–420).
- Theorem 2.6 proves Conjectures 2.4–2.5 for `M(F)` and every `p` (lines 425–432). This is the scalar theorem.
- Line 500: the individual `z(η)` are not known to be integral.
- Corollary 2.11 reads `⊗_η Det_{O_p} RΓ(O_K[1/p], O_p(η⁻¹)(1))[1]`: one shift and no inversion (lines 512–522). Its proof (line 534) uses the unshifted `Det⁻¹`, which agrees.

The package's `Det⁻¹ … [1]` inverted the line twice.

The removed factor can vanish. `z_p(η) = ∏_{𝔭∣p}(1 − η(𝔭))z(η)` (lines 485–491), so `z_p(η) = 0` when some `η(𝔭) = 1`, and a zero element cannot generate an invertible line. The regulator form is therefore stated under `η(𝔭) ≠ 1`. Otherwise the compactly supported form of Corollary 2.8 is used. JLK apply Corollary 2.11 only to characters ramified above `p` (Corollary 3.10), where `η(𝔭) = 0`.

Same pattern elsewhere:
- the Scope bullet now says "the scalar Tamagawa number conjecture";
- the PS.5.2 contract adds "used in §4.2 only with the scalar order `O_E`".

§4.3 already used the unshifted `Det⁻¹`, so it is unchanged.

### R02

Coleman's Theorem A (Coleman79 lines 61–89, p. 92) concerns a Lubin–Tate group over the Frobenius-fixed base `O_K`, with an unramified coefficient field `H`. It therefore applies to `Ĝ_m` over `Frac(Ô)`, and not coordinatewise to an arbitrary `F` over `Ô`.

Verified for the new §5.1:
- `(g∘θ)^φ = g^φ∘θ^φ`, because `φ` is a ring automorphism of `Ô`.
- Every `Ô`-isomorphism `Ĝ_m → F` is `θ∘[a]`, `a ∈ ℤ_p^×`, and `[a]^φ = [a]`, so `φ_F` does not depend on `θ`.
- `λ_F∘θ = θ′(0)·log(1 + T)`, so `D_θ` corresponds to `(1 + T)d/dT`.

The same pattern was in the Coleman-map paragraph, which used coefficientwise `φ` and the non-integral operator `(1 − φ/p)·D log`.
- That operator is now `(1 − p⁻¹φ̃_F)(log g_u)`, with `φ̃_F(h) = φ_F(h)∘[p]_F`.
- By the norm law this equals `p⁻¹log(g_u^p/∏_η g_u(X ⊕ η))`.
- The product is `≡ g_u^p mod p`: through `θ`, `N h ≡ h^φ` and `h^φ(T^p) ≡ h(T)^p`. So the series is integral.
- It agrees with IntegralIwasawaTheory §7.2: `D∘φ̃ = pφ̃∘D`, and for norm-fixed `h` both `(1 − p⁻¹Φ)log h` and `(1 − Φ)D log h` lie in `ker ψ`.

The Scope bullet on NoncommutativeAndEquivariantIwasawa now says "any CM curve with good reduction above `𝔭`".

### R03

Verified in Rubin91:
- Theorem 5.1(i): for `Γ ≅ ℤ_p²` and split `p`, `ker π_U = 0` and `coker π_U = Λ_F/J_{P∩T(F)}Λ_F` (lines 633–637, p. 39).
- Theorem 5.1(ii): `U_∞` has torsion `lim μ_{p^∞}(K_∞ ⊗ K_𝔭)` exactly when `Γ ≅ ℤ_p` and that group is infinite (lines 638–648).
- Theorem 5.3(i)–(iii), (v) (lines 671–678, p. 40). Item (v) is credited to Greenberg and Perrin-Riou (lines 724–726).
- Lemma 6.2(i)–(ii) (lines 751–763, pp. 41–42).
- Proposition 6.3(i): `X_∞^H = 0` for `Γ ≅ ℤ_p²`, `H ≠ 1` (lines 782–794, p. 42).
- Remark (1) after Theorem 4.1 names only the two-variable tower and the `𝔭`-ramified line (lines 556–562).

Yager Lemma 24 (Chapter 8, lines 1262–1296, printed p. 48) gives the injective component map, with an ideal image on the exceptional component.

New text:
- §5.1 now has the two-variable `Col` and a four-item control theorem.
- §5.3 adds the one-variable formula. I recomputed its bookkeeping from the two exact sequences: `char X(F′)·char(Λ_{F′}/J_{T∖P}) = (L_𝔭 mod a)·char ℤ_p`.
- §5.4, step 2, applies it with `T(F′) = ∅` and `θ ≠ 1`.
- §4.8 scopes the classical form to the two-variable ray tower and reaches `ℤ_p`-extensions through Corollary 7.9(i) (lines 996–999, p. 48).

Rubin's Corollary 6.4 is not cited. It assumes `Γ ≅ ℤ_p` with `K_∞/K₀` unramified outside `𝔭` (line 812). The two-variable fact "`char(X_∞)` is prime to `a`" is Proposition 6.3(i) with Lemma 6.2(i), and that is what is cited.

### R04

Rubin's Theorem 7.7(i) gives `𝒞̄_∞ ≅ J(𝒢)J_μ` for `Γ ≅ ℤ_p²` (lines 948–951, p. 46), where `J_μ` is the annihilator of `μ(K_∞)` (line 947).

I verified the rest of the argument:
- `Hom(I, A) = A` for an ideal `I` of height at least two in the normal domain `A = Ô[[S, T]]`. So the injective `Col` maps `𝒞̄_∞ ⊗̂ Ô` onto `x^χ·(J(𝒢)J_μ)^χ`.
- `J_μ` is the kernel of the cyclotomic character when `μ_p ⊂ K₀`. It is generated by the `N(a) − σ_a`: the ideal they generate is closed, since `Λ` is Noetherian, and the `σ_a` are dense by Chebotarev.
- When `μ_p ⊄ K₀`, `J_μ = Λ`, because `K_∞/K₀` is pro-`p` and `[K₀(μ_p) : K₀]` is prime to `p`.

§2.6 already speaks of the ideal `J` and of non-zero-divisors, so it needed no change.

### R05

The criterion: on `O[[Γ]]`, `1 − χ(δ)⁻¹γ⁻¹` reduces to `1 − χ(δ)⁻¹` in the residue field. Changing the splitting moves `δ_𝔩` by an element of `p`-power order, so the congruence class of `χ(δ_𝔩)` does not change. §6.1 (nontrivial inertia) and §8.3 (conductor-ramified components) are correct and unchanged.

### R06

BT, Theorem 3.1 (line 224, printed p. 5) assumes "a CM newform of even weight". Its proof (line 240, p. 6) uses the kernel of `σ_c ↦ c^{−k/2}`. §8.7 is the only place this central character is used.

### R07–R09

Each Check was recomputed (see the table). BKO21's public copy carries the header "Annals of Mathematics 194 (2021), 943–966", and Theorems 6.1–6.2 (lines 799–823) are on printed p. 962.

## Changes beyond the findings

- **IntegralIwasawaTheory contract.** §5.1 cites IntegralIwasawaTheory §§7.1–7.2, so the contract names them. Both were read on main:
  - §7.1 is the integral norm and the interpolation over a finite unramified `E/ℚ_p`, with `Nf = Σf` and the twist `σ^{1−a}`, matching §5.1;
  - §7.2 is `arithmeticColeman = −Amice⁻¹(H((1 − Φ)δf))`, for odd `p`.
- **Source locators.** The package cited 54 places by line numbers of the worker's text extractions (for example `BT line 136`), which a roadmap may not contain.
  - Where a theorem, section and page locator stood beside them, they are deleted.
  - The bare ones became printed locators: Rubin 1991, Remark (2), p. 37; BT, Theorem 2.1, p. 4; BT, proof of Theorem 2.6, p. 5.
  - No mathematics changed in these edits.

## Checks run

- **Lean.** `lake env lean` on `packages/ModularIwasawaMainConjecturesPartII/Suggested.lean`, run from the content checkout after the last edit: **exit 0, no output, no warnings** (13 s; on the thirteenth run, 5.5 s, and on the fourteenth, 6 s against content main `a26bbf0b`, again exit 0 and no output).
  - The file has one `import Mathlib`, no `TauCeti.*` import, no `set_option` and no declaration.
- **Signature audit.** `Suggested.lean` declares nothing, so the per-declaration `#check @name` audit has no targets, and nothing changed.
  - I also elaborated `#check @…` once, in two scratch files, for every library name that the README and the docstring cite. All of them resolve at the pins.
  - Tau Ceti: `TauCeti.ClassFieldTheory.rayClassField` (an `IntermediateField K (SeparableClosure K)` of a `Modulus K`), `numberField_rayClassField`, `isAbelianGalois_rayClassField`, `rayClassArtinEquiv`, `TauCeti.GlobalNumberFields.{Modulus, RayClassGroup, HeckeCharacter}`, `HeckeRing.GL2.Newform`, `TauCeti.completedGroupAlgebra`.
  - Mathlib: `NumberField.Units.{regulator, regulator_ne_zero, torsion}`, `NumberField.IsTotallyComplex`, `IsCyclotomicExtension`, `cyclotomicCharacter`, `Module.length`, `Ideal.height`, `IsLocalization.AtPrime`, `ClassGroup`.
- **Dependency check** (the brief's command):

  ```text
  depcheck: 1 roadmaps, 18 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line. On the thirteenth run, against content main `1dd3a0a`, and on the fourteenth, against `a26bbf0b`, the repaired README and the unedited one both give this same line.
- **Citations.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that is found nowhere.
- **Style scans.** The README, `Suggested.lean` and `sources.toml` contain no TeX delimiters, no extraction `line N` locators, no machine paths and no process references.
- **Ownership.** I searched the roadmaps on main and the open heads by object, through the roadmap service, whose index includes the 14 open roadmap folders the brief lists.
  - Searched: Rubin 1991's control statements (Theorems 5.1, 5.3, 7.7, Lemma 6.2, Proposition 6.3, Corollary 7.9), `J(𝒢)J_μ`, and the transported Frobenius `θ^φ∘θ⁻¹`.
  - The only roadmap that states them is main's own copy of this roadmap. Other matches are different Rubin texts, or unrelated "transported Frobenius" constructions in rigid cohomology and Fargues–Fontaine roadmaps.
  - They belong to this roadmap's area. AnticyclotomicLocalUnits §1.1 owns only height two, and ColemanPowerSeries only the cyclotomic case.
- **Gate failures.** None were listed for this round.

## Adversarial pass on the changed statements

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| §4.2 scalar, not group-ring | `ℤ_7[C_3] ≅ ℤ_7³`, `(1, 7, 7⁻¹)` | product `1`; component valuations `0, 1, −1` | scalar predicate only; Check |
| §4.2 one determinant operation | `C = [O_p →p O_p]` in degrees 0, 1 | `Det C = pO_p` (val `1`); `Det C[1] = p⁻¹O_p` (`−1`); `Det⁻¹ C[1] = pO_p` (`+1`) | `Det(…)[1]` kept, inversion dropped |
| §4.2 vanishing Euler factor | `K = ℚ(i)`, `η` of `K(3) = K(√3)`, `p = 13`; `p = 3` | `13 = (3+2i)(3−2i)`, `4² = 16 ≡ 3 mod 13`, so `η(𝔭) = 1` at both and `z_13(η) = 0`; at 3, `η((3)) = 0` and the factor is `1` | hypothesis `η(𝔭) ≠ 1` |
| §5.1 transported Frobenius | `p = 5`, `c³ = 1 ≠ c`, `θ = cT`, `F = X + Y + XY/c` | `θ^φ∘θ⁻¹ = cX`; `φ_F(1 + X/c) = (1 + X/c²)∘(cX) = 1 + X/c`; value `ζ_{5^{n+1}}`; `D_θ log g = 1`, law `5 = 5`. Coefficientwise: `g^φ = 1 + cX`, `g^{φ^{−1}}(ξ_1) = 1 + c²(ζ_25 − 1)`; with `λ_F′⁻¹d/dX`, sides `5c` and `5c²` | transported form; Check |
| `φ_F` against Coleman for Lubin–Tate over `ℤ_p` | `F` Lubin–Tate for `π = pu` | `θ^φθ⁻¹ = [u]_F`; `φ_F^{−n}(g)(ξ_n) = g^{φ^{−n}}([u^{−n}]ξ_n)`; `[π][u^{−n−1}]ξ_{n+1} = [u^{−n}]ξ_n` | agrees with Theorem A |
| `φ_F` independent of `θ`; `D_θ` | `θ ↦ θ∘[a]` | `[a]^φ = [a]`; `D_θ ↦ aD_θ`; `λ_F∘θ = θ′(0)log(1+T)` gives `D_θ ↔ (1+T)d/dT` | as stated |
| Coleman normalization | `Ĝ_m`, `p = 5`, `g = (2+T)/ω(2)` | `∏_ζ(1+ζY) = 1+Y⁵`, `ω(2)⁵ = ω(2)`, so `Ng = g`; `(1 − φ̃/5)log g` constant `(4/5)log(2/ω(2)) ∈ ℤ_5`; `(1 − φ̃/5)D log g` constant `1/2 − 1/10 = 2/5` | log form; Check |
| Integrality of `(1 − p⁻¹φ̃_F)log g` | general `g`; `p = 2` and odd `p` | `= p⁻¹log(1 + pw)`; terms `p^{k−1}w^k/k` have `v_p ≥ 0` for all `k ≥ 1` (at `p = 2`, `k = 2`: `2/2 = 1`) | integral |
| Height one needs good reduction | `y² = x³ − x` at 5 | `Δ = 64`, a unit; affine points `1+1+2+2+1 = 7`, `#E(𝔽_5) = 8`, `a_5 = −2`: ordinary | hypothesis stated |
| §5.1 item 2, one-variable torsion | `ℚ(i)`, `p = 5`, `K₀ = K(μ_5)`, `F′ = K(μ_{5^∞})` | `ζ_25^{1+6+11+16+21} = ζ_25^{55} = ζ_5`; `(σ − κσ)u = 0`; `5^m u ≠ 0` | no injective one-variable map |
| `𝔭` has one prime in `K₀K̃` | `𝔭 = (2+i)`; `i ≡ 7 mod 25` at `𝔭̄` | `ι_𝔭̄(2+i) ≡ 9 mod 25`; `9⁴ ≡ 11 mod 25`, so the Frobenius generates `U¹_𝔭̄`; `D_𝔭(K̃) = Gal(K̃/K)`; `K₀` totally ramified at `𝔭`; coprime orders give `D_𝔭 = 𝒢` | `Λ/J_loc = ℤ_5(1)⊗Ô` on the `ω`-part, killed by `γ₁ − 1` |
| §5.1 item 1, Tor term | `J = (S − c, T − b)`, `a = T − b` | `Λ/J ≅ Ô`, char `(1)`; both terms `Ô[[S]]/(S − c)`, length `1` at `(S − c)` | `(S − c) = (1)·(S − c)` |
| §5.1 item 3 | `Y = Λ/(S)`, `a = T`; `Y = Λ/(T)` | first: `Y/aY = Λ′/(S)`, `Y[a] = 0`; second: `Y/aY = Λ′`, rank `1` | formula iff `a ∤ char Y` |
| §5.1 item 4 and §5.3 | split `p`, `H = ⟨γ₁⟩` | rank `X_∞ = [K_𝔭:ℚ_p] − 1 = 0`; `X_∞^H = 0` (Proposition 6.3(i)); Lemma 6.2(i) gives char prime to `a` | unconditional |
| `T(F′) = ∅` on both lines | `Gal(K̃/K) ≅ U¹_𝔭 × U¹_𝔭̄` | `I_𝔭 = (x, 1)`; `Gal(K̃/K^cyc) = {(x, x⁻¹)}`, `Gal(K̃/K^ac) = {(x, x)}`; both meet `I_𝔭`, `I_𝔭̄` trivially | correction `(γ − 1)` only on the trivial component |
| §5.3 bookkeeping | sequences of `π_X` and of item 4 | `char(X_∞/a)·char(coker) = char(ker)·char X(F′)`; `char(ker)·char ℤ_p = char(Λ_{F′}/J_{T∖P})·char(coker)` | displayed formula |
| §5.2 image against hull | `𝔍 = (S − c, T − b)`, `L ≠ 0` | `1 ∉ 𝔍`; `(L)/𝔍L ≅ Ô`, length `0` at height one | Check |
| §5.2 `Hom(I, Λ) = Λ` | `I = (S, T)` in `Ô[[S, T]]` | `Ts = St` forces `s = Sc`, `t = Tc` | image `x^χ·I` |
| §5.2 `J_μ` | `ℚ(i)`, `p = 5`: `K₀ = K(μ_5)` and `K₀ = K` | first: `9 − σ_{(3)} ∈ J_μ` (`κ(σ_{(3)}) = 9`); second: `J_μ = Λ`, and `9 − σ_{(3)}` has augmentation `8 ∈ ℤ_5^×` | as stated; `p = 2` excluded since `μ_2 ⊂ H` |
| §5.2 type Check | `ψ((π)) = π`, `𝔭 = (2+i)` | idelic `ψ_∞(z) = z⁻¹`, type `(−1, 0) = (1−k, 0)` at `k = 2`; `ψ⁻¹` has ideal value `λ^{β−α} = λ⁻¹` at `(α, β) = (1, 0)`; `(6−2i)²/25 = (32−24i)/25` | labels fixed; values kept |
| §5.4 torsion and `L_θ ≠ 0` | `T(F′) = ∅`, `θ ≠ 1` | `X(F′)^θ` rank `0`; char `= (L_θ) ≠ (0)` | unconditional |
| §1.5, §6.3(c) | `ℚ(i)`, `p = 5`, `f = (3)` | `χ_j(Frob) = ω(9)^j = (−1)^j`; odd `j`: `1 + γ⁻¹`, augmentation `2`, a unit; even `j`: `1 − γ⁻¹`, augmentation `0`, `γ ≠ 1` | criterion `χ(δ_𝔩) ≡ 1` |
| §8.7 parity | `k = 2, 3`; `c = −1` | `k = 2`: `σ_c ↦ c⁻¹`; `k = 3`: `h(σ_{−1})² = −1`, against `1` | `k` even required |
| §1.1 Checks | `ℚ(i)`, `p = 2`; `T = ℤ_p` | `#μ_4 = 4`, `T_2μ_4 = 0`; corestriction `×p`, limit `⋂ pⁿℤ_p = 0`; under restriction `ℤ_p` | replaced |
| §1.2 Check | `H₀ ≅ ℤ_p` with `χ_cyc` injective on it; `#μ(L_∞) = p^c` | `x_m = x_{m+c}^{p^c} = 1`; the cyclotomic line gives `ℤ_p(1)` | replaced |
| §2.5 Check | trivial `χ`, `ℚ(i)`, `f = (3)` | `ζ_K(0) = −hR/w = −1/4`; derivative `−(log 9)/4 ≈ −0.549`, order `1`; nontrivial `χ` with `χ(𝔩) = 1`: order `≥ 2` | hypothesis added |
| §4.8 Check | `K(E[5])/ℚ(i)` | `(O_K/5)^× ≅ (𝔽_5^×)²`, order `16`, all reached by CRT with `α ≡ 1 mod (1+i)³`; `K(5^∞)` torsion `(μ_4×μ_4)/μ_4`, order `4` | sixteen |
| §4.8 route | `F` a `ℤ_p`-extension of `K₀` | `Gal(F/K) ≅ Δ × ℤ_p`, so `F = K₀F₀` with `F₀ ⊂ K̃`; Corollary 7.9(i) cancels the nonzero `char(A_∞) mod a` | as stated |
| §4.8 local modules | split `p`, `D_𝔭` in `Gal(K̃/K)` | `D_𝔭 ⊃ I_𝔭 ≅ ℤ_p`, and the Frobenius has infinite-order image in `U¹_𝔭̄` (else `ι_𝔭̄(π)` would be a root of unity), so `D_𝔭` has rank 2 and `ℤ_p[[G/D_𝔭]]` is finite over `ℤ_p` | pseudo-null in two variables |

## For the maintainer

- **This roadmap is already on main, in a different form.** The content repository has had `TauCetiRoadmap/ModularIwasawaMainConjecturesPartII/` since 2026-11-29, merged from the pull request ported from this package after eight review rounds.
  - Main's README is a later revision with a different division of ownership and different layer subjects. It repairs these nine findings in its own words.
  - This round repairs the package's own text, as the findings ask. It does not reconcile the package with main.
  - Whether to retire this package folder or replace it with main's text is a human decision.
- **Repeated runs.** This result was first produced on the twelfth run of this round and restored unchanged on the thirteenth and fourteenth. The round log records each earlier run as submitted, yet the package files came back each time at the submitted state.
  - Runs 2–4 and 7–9 applied the findings; runs 6, 10 and 11 marked them all not actionable.
  - This result applies them, because every finding concerns text that this package can change. It is the run-9 repair, re-verified, with no further change.
  - Why the earlier submissions did not stick is a question for the worker, not for this package.
- **Disk.** The state directory's disk had 16 GB free during the twelfth run, 12 GB during the thirteenth and 13 GB during the fourteenth. `lake env lean` needs no targeted build here, since there is no `TauCeti.*` import, and it ran normally. A worker check that insists on 20 GB free would be an environmental refusal, not a defect of these files.
- **Unused manifest entry.** `sources.toml` has a `Schutt09` entry, cited for §7.1, which the package README does not cite. I left it, since a manifest key is kept for its lifetime.
- **Source issue.** JLK Corollary 2.11, as printed, fails when some `η(𝔭) = 1` (for example `p = 13` above), because `z_p(η) = 0` there. JLK apply it only to characters ramified above `p`. The README carries the hypothesis.
- **No renamed ids.** No section, layer, heading or Lean name was renamed or renumbered, so no citation in another roadmap breaks.
  - Consumers of §5.3 should note that on `ℤ_p`-lines it carries explicit correction factors.
  - §5.4 keeps its unconditional torsion statement and adds `L_θ ≠ 0`.
