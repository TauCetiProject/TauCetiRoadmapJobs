# Review of IntegralIwasawaTheoryPartII (pull request #5277 at 45c28d2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `9df4214`, with the title and description read against this head. The three findings of the previous review are repaired: the weight-one spaces and `E_1(1, η)` are now cited from OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14, and the reversed family `E(χ, 1)` (2.2) and the product of classical Hilbert forms (2.2b) are stated here, with routes that I recomputed against §2.14 and Dasgupta–Darmon–Pollack Proposition 3.2. No finding remains; one small correction and no format note, neither blocking, and nothing is left for a human to decide.

## C01 — The nebentypus `χ` of `E_1(1, χ_J)` comes from §2.14(b)–(c) of the supplier, and 2.2 and 2.2b cite §2.14(a) only

2.2b takes a weight-one form `g` "of parallel weight one, level dividing `𝔫_S` and character `χ`" and applies the statement to `g = E_1(1, χ_J)`, citing OrdinaryAutomorphicFormsAndModularityLifting §2.14(a) for it (line 377, and the *Needs:* lines of 2.2 and 2.2b). §2.14(a) places `E_1(1, φ₂)` in `M_1(𝔟)` and gives its coefficients and standard constants, but no character. The character is in the same section: §2.14(b) states `E_1(φ₁, 1) ∈ M_1(𝔞, φ₁)` with its `T_𝔮`- and `U_𝔮`-eigenvalues, and §2.14(c) states `E_1(φ₁, φ₂) = E_1(φ₂, φ₁)` for `φ₂` primitive and coprime moduli, which applies to `(χ_J, 1)`. A reader who follows the citation to (a) does not find the hypothesis "character `χ`" discharged. Writing "§2.14(a)–(c)" in the two *Needs:* lines (the Layer 2 Dependencies already cite §2.14 whole) would settle it.

## Previous findings

- R01 — repaired: no citation of §§F.7, F.8 or F.10 remains; 2.2 reads "OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13 (the operators and the `q`-expansion principle in weight one) and 2.14(a) (`E_1(1, χ_J)`)", and the contracts stand under that roadmap.
- R02 — repaired: 2.2 now defines it, "for every prime `p` including `2`, the reversed family `E(χ, 1)`: its coordinates are `c(𝔞, E(χ, 1)) = ∑_{𝔯 | 𝔞, (𝔯, p) = 1} χ(𝔞𝔯⁻¹) ε(𝔯)`", with constants, eigenvalues, specializations and *Needs:*; the §F.9 contract no longer mentions it.
- R03 — repaired: 2.2b states "The product of classical forms, used here and in 2.3 and 2.5a", with slash compatibility, `fg ∈ M_{k+k′}(lcm(𝔟, 𝔠), ηψ)` and multiplicative constants at every pair; 2.3 and 2.5a cite 2.2b.
- C01 — repaired: 4.1 reads "the product of the representations `ρ_H : G_F → GL_2(L_H)` of OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16".
- C02 — repaired: the description now says the product "is stated in IntegralIwasawaTheoryPartII §2.2b" and the reversed family "is stated in its §2.2 for every prime", which is what this head does.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2, `ν_k(E(χ, 1)) = E_k(χ, ω^{1−k})` for `k ≥ 2` | `ℚ`, `p = 5`, `χ₄`, `k = 5`, `n = 2, 3, 5` | coordinates `0 + 16`, `−1 + 81 = 80`, `χ₄(5) = 1` / §2.14(a) with `φ₂ = 1` mod 5: `16`, `80`, `1` | agree | none |
| 2.2, Check: `E(1, χ)` at `k = 5` and both at `k = 1` | same | `1 + χ₄(2)·16 = 1`, `1 − 81 = −80`, `1`; `k = 1`: `E(χ,1)`: `0+1`, `−1+1`, `1`; `E(1,χ)`: `1`, `0`, `1` / `E_1(1, χ_S)`: `1`, `0`, `1` | Check true | none |
| 2.2, hypotheses of §2.14 for `(χ, ω^{1−k})` | signs; modulus at odd `p` and `p = 2`; excluded case | `r(χ) + r(ω^{1−k}) = 1 + (1−k) ≡ k`; modulus `∏_{𝔮∣p}𝔮` (odd `p`), divides `4O_F` (`p = 2`, `ω∘N` trivial on `1 + 4O_F`); `χ` odd, so not excluded | covered; level divides `𝔫_S` | none |
| 2.2, eigenvalues against §2.14(b) | `𝔩 ∤ 𝔫p`; `𝔩 ∣ 𝔫`; `𝔮 ∣ p` | `χ(𝔩) + ε(𝔩)`; `ε(𝔩)`; `1` / `φ₁(𝔩) + φ₂(𝔩)N𝔩^{k−1} = χ(𝔩) + ⟨N𝔩⟩^{k−1}`; `0 + ⟨N𝔩⟩^{k−1}`; `χ(𝔮) + 0 = 1` | agree | none |
| 2.2, constants against §2.14(a) and DDP (83) | `𝔫 ≠ 1`; `𝔫 = 1` | `0`; `2^{−d}χ⁻¹(λ)f_{χ⁻¹}(1−k)` with `f_{χ⁻¹}(1−k) = L^*(χ⁻¹ω^{1−k}, 1−k)` / `0`; `2^{−d}χ(t_λ)⁻¹L(F, 1−k, χ⁻¹ω^{1−k})` mod `𝔟`; DDP: `2^{−n}η⁻¹(t_λ)L_p(η⁻¹ψω, 1−k)` | agree | none |
| 2.2, `ν_1(E(χ, 1)) = E_1(1, χ_S)` | `𝔞 = 𝔞_p𝔞′`, `χ(𝔮) = 1` at `𝔮 ∣ p` | `∑_{𝔯∣𝔞,(𝔯,p)=1} χ(𝔞𝔯⁻¹) = χ(𝔞_p)∑_{𝔰∣𝔞′}χ(𝔰) = ∑_{𝔰∣𝔞,(𝔰,𝔫p)=1}χ(𝔰)`; constants `f_{χ⁻¹}(0) = L(χ⁻¹,0)∏(1−χ⁻¹(𝔮)) = 0` / `2^{−d}L(χ,0)∏(1−χ(𝔮)) = 0` | agree | none |
| 2.2b, product of classical forms | `M ∈ GL₂⁺(F)`; `Γ_{1,λ}`; diamond; constants | multiplier `N(det M)^{(k+k′)/2}∏(γ_jz_j+δ_j)^{−k−k′}` = product; `γ ∈ t_λ𝔡·lcm ⊆ t_λ𝔡𝔟`, `δ ≡ 1` mod lcm; `α_μ` at level lcm is one at level `𝔟`; `N(t_λ)^{−k/2}N(𝔦_𝒜)^{−k}N(det A)^{k/2}` multiplicative, `𝔦_𝒜` level-free | holds | none |
| 2.2b, `g·ℋ^♭` with the cited spaces | character and level at weight `k ≥ 3`; `d_2` | `χ·ω^{−1}ω^{1−(k−1)} = χω^{1−k}`; `ν_k(d_2) = u^{k−1} − u`, zero only at `k = 2`, `ν_1(d_2) = 1 − u ≠ 0` (§F.9: `ν_k : T ↦ u^{k−1} − 1`) | agree | C01 (citation only) |
| 2.2b, constants of `E_1(1, χ_J)` against §2.14(a) | modulus shape; Euler factors | modulus `𝔫𝔣_p∏_{𝔮∈J, 𝔮∤𝔣_p}𝔮`: quotient squarefree, prime to conductor; `L(F,0,χ_J) = L(χ,0)∏_{𝔮∈J}(1−χ(𝔮))` (`χ(𝔮) = 0` at `𝔮 ∣ 𝔣_p`) | agree | none |
| 2.5a, weight-one constant via §2.14(c) | `φ₁ = 1`, `φ₂ = χ` primitive of conductor `𝔫 ≠ 1` | `𝔞 = 𝒪_F`, so `𝔞 + 𝔟 = 𝒪_F` and `φ₂` primitive: hypotheses of (c) hold | covered | none |
| Contracts for §2.13 and §2.14 | each clause against the supplier | slash `N(det M)^{k/2}∏(γ_jz_j+δ_j)^{−k}`; coefficients `∑ φ₁(𝔪𝔯⁻¹)φ₂(𝔯)N𝔯^{k−1}`; weight-one constants one-term (`𝔟 ≠ 𝒪_F`) and two-term (`𝔟 = 𝒪_F`) / identical in §§2.13, 2.14(a)–(c) | agree | none |

The rows for untouched statements stand as in the previous review, of `9df4214`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a), §2.13, §2.14(a) | yes | yes: weight-one `U_𝔮`, `q`-expansion principle; `E_1(1, χ_J)` with coefficients and constants | |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.5, §F.9; PadicFamilies §§5.9a–5.10 | yes | yes: families and `ℰ(1, χ)` for every `p` and `𝔣_p` | |
| 2.2 (`E(χ, 1)`) | OrdinaryAutomorphicFormsAndModularityLifting §2.14(a)–(b) | yes | yes: `E_k(φ₁, φ₂)` for the admissible moduli, constants, nebentypus, eigenvalues, `k ≥ 2` | |
| 2.2 (`E(χ, 1)`) | NoncommutativeAndEquivariantIwasawa §F.5 (§F.9 at `p = 2`); IntegralIwasawaTheory §6.3 | yes | yes: `M(𝔫, χ)` with classical members at every `k ≥ 2`; the Deligne–Ribet function | |
| 2.2b | OrdinaryAutomorphicFormsAndModularityLifting §2.13, §2.14(a) | yes | spaces, slash, expansions, diamond operators: yes; character of `E_1(1, χ_J)`: in (b)–(c), not (a) | C01 |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.5, §F.9; PadicFamilies §5.10 | yes | yes: character `ω⁻¹` at tame level 1, `p = 2` | |
| 2.2b (product) | OrdinaryAutomorphicFormsAndModularityLifting §2.13 | yes | yes: `M_k(𝔫, ψ)`, slash of `GL₂⁺(F)`, `Γ_{1,λ}(𝔫)`, `S(𝔯)`, `c_𝒜(0, ·)` for `k ≥ 1` | |
| 2.3 | 2.2b; NoncommutativeAndEquivariantIwasawa §F.5 through §F.9 | yes | yes | |
| 2.3 | IntegralIwasawaTheory §9.3 (`hilbertHasseLift`) | yes | yes: level one, every `F` and `p`, weights `w` divisible by `(p−1)p^{N₀}`, every cusp expansion `≡ 1` mod `p^m` | untouched citation |
| 2.3 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | yes: `a_i(E_n(1, ψ), 0) = 2^{−d}L(F, 1 − n, ψ)Nm(t_i)^{n/2}`, so one normalized constant on every component | untouched citation |
| 2.3 | PadicFamilies §§5.9a–5.10 | yes | yes: classical expansions with integral coefficients; `Λ`-adic forms and ordinary parts (odd `p`, `𝔣_p = 1`; else through §F.9) | untouched citation |
| 2.3 | Chebotarev Layer 10 | yes (`Completed/Chebotarev`) | yes: `hasDirichletDensity_frobeniusPrimeSet`, density `#C/#G > 0`, so a prime `λ_η ∤ p` with `η(λ_η) ≠ 1` exists | untouched citation |
| 2.5a | OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14(a), (c) | yes | yes: constant terms at every pair for `φ₂` primitive, weight one with coprime moduli | |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.5; LFunctions Layer 5; DirichletPadicLFunctions §0.6 | yes | unchanged items | |
| Layer 2 Dependencies | NoncommutativeAndEquivariantIwasawa §§F.5, F.9; PadicFamilies §§5.9a–5.11, 5.15; OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14; IntegralIwasawaTheory §§0.1, 6.3, 9.3 | yes | yes | |
| 4.1 | OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 | yes | yes (as in the previous review) | |
| 4.1 | PadicFamilies §§5.12–5.13 (§5.15) | yes | yes: `T_(𝔪)` reduced for `cond(χ) = 𝔫`; `Frac = ∏ L_{H_i}`, orders `Λ_{H_i}`, congruences mod `𝔪_{H_i}`; §5.15 extends to `p = 2`, `𝔣_p ≠ 1` | untouched citation |
| 4.1 | SchemeAndStackFoundations §0.21 | yes (on `main`) | yes: `excellent_examples` (complete Noetherian local rings, finite-type and localised algebras over them), `regular_map_completion` | untouched citation |
| 4.1 | IntegralHeckeAndGaloisDeterminants §4.1 | yes (on `main`) | yes: characteristic polynomials on a conjugacy-dense set determine a continuous determinant over a Hausdorff ring | untouched citation |
| 4.1 | Chebotarev Layer 10 | yes (`Completed/Chebotarev`) | yes: density of Frobenius conjugacy classes in `G_{F,S}` | untouched citation |
| Scope | HilbertModularForms §2.3 (said not to cover the product) | yes | yes: one group, `[F:ℚ] ≥ 2`, no character, no cusp expansions | |
| Scope, supplier contracts | OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14, 6.15, 6.16; NoncommutativeAndEquivariantIwasawa §§F.5, F.9; PadicFamilies §5.15 | yes | yes | |

- Source locators checked against the text: 2 new ones. DDP11 Proposition 3.2 with (82)–(83), pp. 471–472 (lines 1407–1433), read with `(η, ψ) = (χ, 1)`; DKV16 (30), p. 849 (line 620). Both exact.
- Seeded sample: 2.2 and 2.2b fall in changed passages and were checked in full; 2.4, 4.1 and the others lie in text whose statements did not change (4.1: one citation, checked).
- Library declarations opened at the pin: Mathlib `ModularForm.mul` (`Mathlib/NumberTheory/ModularForms/Basic.lean`, for a common group `Γ`, weights `k_1`, `k_2`); Tau Ceti `TauCeti.HilbertModularForm.IsHolomorphic.mul` (`TauCeti/NumberTheory/ModularForms/Hilbert/Holomorphy.lean`).
- Supplier text read at this head: OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14 (also present on `main`), headings of §§6.15–6.16; NoncommutativeAndEquivariantIwasawa §F.9 and the list of its §F units (no §F.7, §F.8, §F.10; none cited); IntegralIwasawaTheory §6.3 heading. 23 citation rows resolved, none missing.
- Record: no layer, heading or item removed, retitled or added against the merge base; `Suggested.lean` unchanged. The other files changed since `9df4214` lie in ModpRepresentationsOfGL2OverLocalFields, a folder of this pull request with its own review.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: only `declaration uses sorry` at 66:8; the elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis.
- Pull request text: the bullet on this roadmap's eight declarations agrees with this head (§2.14(a) cited, product in 2.2b, reversed family in 2.2); no sentence contradicted.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, IntegralIwasawaTheory and PadicFamilies (the closest on `main`; the closest open entries are revisions of the first two, none dropping an id cited here, and the one other open pull request changing this roadmap merges cleanly), with NoncommutativeAndEquivariantIwasawa §§F.5, F.9 and HilbertModularForms §2.3. Owners: Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §§F.5, F.9; weight-one spaces and `E_k(φ₁, φ₂)`, `k ≥ 1`: OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14; Hida localization: PadicFamilies §§5.10–5.13, 5.15; eigenfamily representations: OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16; the reversed family `E(χ, 1)` and the product of classical forms with level, character and cusp expansions: this roadmap (2.2, 2.2b), stated nowhere else; HilbertModularForms §2.3 keeps the product on one group. The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one; it concerns another folder of the pull request (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 4 passages (the definition of `E(χ, 1)`, its route, its Check, and the product of classical forms) compared with 2 sources (DDP11 §3.2, DKV16 §3.2), none shared beyond formulas and standard names; largest share DKV16, 60 of about 135 author citations; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans the proof of the Gross–Stark conjecture by Dasgupta–Kakde–Ventullo (2018) for every prime; the changed citations concern the ingredients of the semi-cusp family of their (28)–(30): weight-one forms, products with Ventullo's (2013) family, and the reversed family `E(χ, 1)`. Rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified, cited by locator; none lies in changed or affected text.

## Source issues

- **Misprint** in DKV16 at §3.1, footnote 6, p. 847: the source writes the modulus-one weight-one constant with `χ` although the series is for a general `η`; it should be `2^{−[F:ℚ]}(L(η, 0) + η⁻¹(λ)L(η⁻¹, 0))`; affects nothing.

## For the human reviewers

- none
