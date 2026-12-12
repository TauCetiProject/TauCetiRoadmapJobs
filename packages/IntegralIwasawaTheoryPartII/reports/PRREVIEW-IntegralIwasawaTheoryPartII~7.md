# Review of IntegralIwasawaTheoryPartII (pull request #5277 at 9df4214)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 46 lines changed since `7dd32de`, with the title and description read against this head. The README cites NoncommutativeAndEquivariantIwasawa §§F.7, F.8 and F.10 in eleven lines, and this head has none of the three: a later commit of this pull request removed them from the supplier, so Layer 2 rests on sections that do not exist. Two of the objects they held are stated on `main` in OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14 and only need repointing; the reversed family `E(χ, 1)` and the product of classical Hilbert forms have no owner at all. Three findings, two small corrections, no format note; the description already says that these citations do not resolve, and nothing is left for a human to decide.

## R01 (P1) — The README cites NoncommutativeAndEquivariantIwasawa §§F.7, F.8 and F.10, which this head does not have

An implementer of 2.2, 2.2b, 2.3 or 2.5a who follows a *Needs:* line to the supplier finds no such section, and the dependency of Layer 2 on the weight-one theory is unreadable. In `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md` at this head the units after §F.5 are §F.9 and then Layer 6: there is no §F.7, §F.8 or §F.10 (they were present at `7dd32de`, and the supplier's commit "drop §§F.7, F.8, F.10 for OAFML §§2.13–2.14" removed them). The citations stand in 2.2 (lines 342 and 344), 2.2b (line 371), 2.3 (line 396), 2.5a (line 461), the Layer 2 Dependencies (line 482), the Scope bullet (line 834) and the four contract paragraphs "§F.7", "§F.8", "§F.9" and "§F.10" (lines 902–908). The citations of §F.10 are new in this change.

Two of the three have an owner that this roadmap may cite, since OrdinaryAutomorphicFormsAndModularityLifting is on `main` and earlier in the merge order:

- The parallel-weight-one spaces with their normalised coefficients, standard constants, `q`-expansion principle, Hecke and level-raising operators (the first half of the "§F.7" contract): OrdinaryAutomorphicFormsAndModularityLifting §2.13, which states them for every `k ≥ 1`.
- The series `E_1(1, η)` (the "§F.10" contract): OrdinaryAutomorphicFormsAndModularityLifting §2.14(a). With `φ₁ = 1` and `φ₂ = η` of modulus `𝔟` it gives the coefficients `Σ_{𝔯|𝔪} η(𝔯)` and the constants `2^{−d}L(F, 0, η)` for `𝔟 ≠ 1` and `2^{−d}(L(F, 0, η) + η(t_λ)⁻¹L(F, 0, η⁻¹))` for `𝔟 = 1`, which are the two formulas of line 908 (for `χ₄` over `ℚ`: `2⁻¹L(0, χ₄) = 1/4` on both sides). §2.14 asks that the part of the modulus outside the conductor be squarefree and prime to it; the moduli `𝔫·lcm(𝔣_p, ∏_{𝔮∈J}𝔮)` used here have that shape, so "possibly imprimitive" in the contract should say so.

The smallest change: in those lines replace "NoncommutativeAndEquivariantIwasawa §F.7" (for weight-one spaces and operators) by "OrdinaryAutomorphicFormsAndModularityLifting §2.13" and "NoncommutativeAndEquivariantIwasawa §F.10" by "OrdinaryAutomorphicFormsAndModularityLifting §2.14(a)", move the two contract paragraphs under "From TauCetiRoadmap.OrdinaryAutomorphicFormsAndModularityLifting", and drop §§F.7, F.8, F.10 from the Dependencies and Scope lists. The remaining uses of §F.7 and §F.8 are R02 and R03.

## R02 (P1) — The reversed family `E(χ, 1)` has no owner, and the contract for §F.9 says that section states it at `p = 2`

The family is used in 2.2, 2.4, 2.5, 2.5a, 2.6 and 3.7 whenever `R′ = ∅`, and it is the term `E(χ, 1)·W` of `F̃`; without a statement of it the semi-cusp family is not defined. Line 342 takes it from "NoncommutativeAndEquivariantIwasawa §F.8", which does not exist (R01), and line 906 ends "and the reversed family `E(χ, 1)` of §F.8 at `p = 2`, for `χ` of odd conductor with `χ(𝔮) = 1` at every `𝔮 | 2`". §F.9 at this head constructs `M`, `M′`, `S`, the operators, the ordinary projector, control, pairings, finite freeness and `ℰ(1, χ)` only; the word "reversed" does not occur in it. A search of every roadmap on `main` and at the open heads finds `E(χ, 1)` in this README alone.

What exists is the classical side. OrdinaryAutomorphicFormsAndModularityLifting §2.14(a)–(b) with `φ₁ = χ` of modulus `𝔫` and `φ₂ = ω^{1−k}` of modulus `𝔠_p` gives, for `k ≥ 2`, the form `E_k(χ, ω^{1−k})` with `T_𝔩`-eigenvalue `χ(𝔩) + ⟨N𝔩⟩^{k−1}`, `U_𝔩`-eigenvalue `⟨N𝔩⟩^{k−1}` for `𝔩 | 𝔫`, `U_𝔮`-eigenvalue `χ(𝔮) = 1` for `𝔮 | p`, and constants `0` for `𝔫 ≠ 1` and `2^{−d}χ(t_λ)⁻¹L(F, 1−k, χ⁻¹ω^{1−k})` for `𝔫 = 1`. These are the `ν_k`-values of the data in the "§F.8" paragraph (for `ℚ`, `p = 5`, `χ₄`, `k = 5`: `c(3) = −1 + 81 = 80`, `c(2) = 16`, `c(5) = 1` on both sides). The Λ-adic object is what nobody states: the element of `M(𝔫, χ) ⊗ Frac(Λ)` with coordinates `Σ_{𝔯|𝔞, (𝔯,p)=1} χ(𝔞𝔯⁻¹)ε(𝔯)`, its regularity at every `k ≥ 1`, its constants `2^{−d}χ⁻¹(λ)ℒ_{χ⁻¹}`, and `ν_1(E(χ, 1)) = E_1(1, χ_S)`.

The smallest change: state it in 2.2 as a target of this roadmap (it is special to this argument, and the supplier comes before the roadmap that owns the classical series, so it cannot state it). For every prime `p` and `R′ = ∅`: the coordinates above, the constants, the three eigenvalues, `ν_k(E(χ, 1)) = E_k(χ, ω^{1−k})` for `k ≥ 2` and `ν_1(E(χ, 1)) = E_1(1, χ_S)`, with *Needs:* OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14, IntegralIwasawaTheory §6.3 (for `ℒ_{χ⁻¹}`) and NoncommutativeAndEquivariantIwasawa §§F.5 and F.9 (for `M(𝔫, χ)`). Then delete the "§F.8" paragraph and the last clause of the "§F.9" paragraph, and let lines 342, 482 and 834 cite 2.2.

## R03 (P1) — The product of classical Hilbert forms, with expansions multiplying at every cusp, has no owner

2.2b (the product `g·ν_{k−1}(ℋ′)` of a weight-one form with a member of a family), 2.3 (the powers `f^j`) and 2.5a (the constants of `E_1(1, χ)·ν_{k−1}(𝒢)` at the cusp `A_λ`) each cite "the product of classical forms of NoncommutativeAndEquivariantIwasawa §F.7", and the "§F.7" contract (line 902) describes a multiplication `M_k(𝔟, η) × M_{k′}(𝔠, ψ) → M_{k+k′}(lcm(𝔟, 𝔠), ηψ)` compatible with the slash action, whose expansion at every cusp of every component is the product of the two. That section is gone (R01). OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14 state no product. HilbertModularForms §2.3, on `main`, has a multiplication `M_k(Γ) × M_{k′}(Γ) → M_{k+k′}(Γ)` on its spaces without cusp condition, under its standing hypothesis `[F:ℚ] ≥ 2`; it states neither the level and character of the product nor the expansions at the cusps, and it does not cover `F = ℚ`. The pinned Tau Ceti has only the pointwise fact `TauCeti.HilbertModularForm.IsHolomorphic.mul` (`TauCeti/NumberTheory/ModularForms/Hilbert/Holomorphy.lean`).

The three clauses used are elementary on the spaces of OrdinaryAutomorphicFormsAndModularityLifting §2.13: `(fg)|_{k+k′}M = (f|_kM)(g|_{k′}M)` for `M ∈ GL₂⁺(F)` (the factors `N(det M)^{k/2}` and `(γ_jz_j + δ_j)^{−k}` multiply), so `fg` is invariant under `Γ_{1,λ}(lcm(𝔟, 𝔠))`, has character `ηψ` and, at every pair `𝒜`, the expansion that is the product of the two expansions; in particular `c_λ(0, fg)·N(t_λ)^{(k+k′)/2} = a_{(1,λ)}(0, f)·a_{(1,λ)}(0, g)`, so the normalised standard constants multiply.

The smallest change: state this as a short unit of this roadmap in 2.2b (or as a new last unit of the layer of OrdinaryAutomorphicFormsAndModularityLifting holding §2.14, in this pull request), with *Needs:* OrdinaryAutomorphicFormsAndModularityLifting §2.13 and Tau Ceti `TauCeti.HilbertModularForm.IsHolomorphic.mul`, and cite it from 2.2b, 2.3 and 2.5a in place of §F.7.

## C01 — The statement of 4.1 still takes the representations "through the gap `hida-family-representations-all-degrees`"

Line 598 says the `ρ_H` are "supplied through the gap `hida-family-representations-all-degrees`", but the change removed that gap and its contract, and the *Needs:* line of the same unit now cites OrdinaryAutomorphicFormsAndModularityLifting §6.15 and §6.16. A reader looking for the gap finds nothing. "the representations `ρ_H : G_F → GL_2(L_H)` of OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16" would be right.

## C02 — The description's bullet on this roadmap names no owner for the products of classical forms

The description says, of the four declarations that "rest, wholly or in part, on sections this head does not have", that the citations "resolve once they name those sections of OrdinaryAutomorphicFormsAndModularityLifting, and the reversed family is stated in IntegralIwasawaTheoryPartII itself". That is accurate for this head, but §§2.13–2.14 state no product of forms, so one of the four (`weight-one-hilbert-forms-and-products`) does not resolve that way (R03). Once R01–R03 are repaired, the bullet should say what the head then does: the weight-one spaces and `E_1(1, η)` are cited from OrdinaryAutomorphicFormsAndModularityLifting §§2.13 and 2.14(a), and the reversed family and the product are stated in this roadmap (naming their sections).

## Previous findings

The previous review, of `7dd32de`, raised no finding. Its three other remarks:

- C01 — repaired in this folder, but see R02: line 906 now reads "the reversed family `E(χ, 1)` of §F.8 at `p = 2`, for `χ` of odd conductor with `χ(𝔮) = 1` at every `𝔮 | 2`"; neither §F.8 nor that clause of §F.9 exists at this head.
- C02 — partly repaired: no `gap:` token and no "must provide" contract remains. Five tokens became citations that resolve (§F.9, PadicFamilies §5.15, OrdinaryAutomorphicFormsAndModularityLifting §6.16); the weight-one series became §F.10, which does not exist (R01), and one mention of a gap remains in prose (C01).
- N01 — not repaired ("§F.5 (§F.9 where `p = 2` or `𝔣_p ≠ 1`, §F.8 for `E(χ, 1)` …)", line 342); the repairs of R01–R02 rewrite these parentheses, so it is not raised again.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2, weight-`k` member of `E(χ, 1)` against OAFML §2.14(a) | `ℚ`, `p = 5`, `χ₄`, `k = 5`; `φ₁ = χ₄`, `φ₂ = ω⁻⁴ = 1` mod 5 | README coordinates at `n = 2, 3, 5`: `16`, `−1 + 81 = 80`, `χ₄(5) = 1` / §2.14(a): `0 + 16`, `−1 + 81`, `1` | agree; the family itself unowned | R02 |
| 2.2, eigenvalues of `E(χ, 1)` against OAFML §2.14(b) | same; `𝔩 = 3` (`∤ 𝔫p`), `2` (`∣ 𝔫`), `5` (`∣ p`) | `χ(𝔩) + ν₅ε(𝔩) = 80`; `ν₅ε(2) = 16`; `1` / `φ₁(𝔩) + φ₂(𝔩)N𝔩⁴ = 80`; `φ₂(2)2⁴ = 16`; `φ₁(5) = 1` | agree | R02 |
| "§F.8" contract, constants for `𝔫 = 1` | symbolic, `φ₁ = χ`, `𝔞 = 1` | `2^{−d}χ⁻¹(λ)ν_k(ℒ_{χ⁻¹})` / §2.14(a): `2^{−d}χ(t_λ)⁻¹L(F, 1−k, χ⁻¹ω^{1−k})`; `𝔫 ≠ 1`: `0` / `0` | agree | R02 |
| "§F.10" contract (line 908) against OAFML §2.14(a) and DDP (50) | `χ₄` mod 4; `𝔟 = 1` symbolic; modulus 12 | `2⁻¹L(0, χ₄) = 1/4` / `1/4`; `𝔟 = 1`: two-term sum on both sides; modulus 12: `𝔟₁ = (3)` squarefree, prime to 4, `2⁻¹·(1/2)(1 − χ₄(3)) = 1/2` | agree; section cited does not exist | R01 |
| "§F.9" contract (line 906) against §F.9 | `ℚ`, `p = 2`, `χ₋₇`, `k = 2`, `𝔩 = 3` | level `7·lcm(1, 4) = 28`; `1 + χ(3)⟨3⟩ = 1 + (−1)(−3) = 4` / §F.9 Checks: level 28, eigenvalue 4 | agree, except the last clause (`E(χ, 1)` at `p = 2`): not in §F.9 | R02 |
| Contract for PadicFamilies §5.15 (line 914) | congruences of the eigenfamilies | `c(𝔩, H_i) ≡ 1 + χ(𝔩)` (`𝔩 ∤ 𝔫p`), `≡ 1` (`𝔩 ∣ 𝔫p`) / §5.15 fourth bullet: the same; `𝔮 ∣ 𝔣_p`: `χ(𝔮) = 0`, coefficient of `E₁(1, χ_S)` is `1` | agree | none |
| 4.1 and contract for OAFML §6.16 (line 920) | `p = 2`, `χ₋₇`, `𝔩 = 3`; odd `p`, `𝔣_p = 1` | `ν₂(χε(3)) = (−1)(−3) = 3 = χ₂₈(3)·3` / §6.16 Check: `3`; odd `p`, `𝔣_p = 1`: §6.16 reduces to §6.15 | agree | C01 (wording only) |
| 2.2b, 2.5a: product and slash (former §F.7) | `M ∈ GL₂⁺(F)`, weights `k`, `k′` | `N(det M)^{(k+k′)/2}∏(γ_jz_j+δ_j)^{−k−k′}` = product of the two multipliers; `A_λ` of determinant `y − xα = 1` | holds; no section states it | R03 |
| Line 321: level at `p = 2` | `𝔣_2 = 1`; `𝔣_2 = 8O_F` | `𝔫·lcm(1, 4O_F) = 4𝔫`; `lcm(8, 4) = 8`, level `8𝔫` / §F.9: `𝔫·lcm(𝔣_p, 𝔠_2)`, `𝔠_2 = 4O_F` | agree | none |

The rows for untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 opening (line 321) | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes: level `𝔫·lcm(𝔣_p, 𝔠_p)`, `𝔠_2 = 4O_F`, families for `p = 2` and `𝔣_p ≠ 1`, `χ = ω⁻¹` included | |
| Layer 2 opening (line 321) | PadicFamilies §5.15 | yes | yes: §§5.10–5.13 on the §F.9 families | |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.9 | yes | families and `ℰ(1, χ)`: yes; `E(χ, 1)` at `p = 2`: no | R02 |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.8 | no | — | R01, R02 |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.7 | no | weight-one operators are in OAFML §2.13 | R01 |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.10 | no | `E_1(1, χ_J)` is in OAFML §2.14(a) | R01 |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.5; PadicFamilies §§5.9a–5.10; OAFML §2.12(a) | yes | yes (unchanged items) | |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.7 | no | spaces: OAFML §2.13; product: nowhere | R01, R03 |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes: character `ω⁻¹` at tame level 1, and `p = 2` | |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.10 | no | OAFML §2.14(a) | R01 |
| 2.3 | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes: `M° ⊆ M′°` of character `ω⁻¹`, finite freeness, control at `k ≥ 2` | |
| 2.3 | NoncommutativeAndEquivariantIwasawa §F.7 | no | powers `f^j`: product stated nowhere | R01, R03 |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.7, §F.10 | no | weight one and `E_1(1, χ)`: OAFML §§2.13, 2.14(a); expansions of a product: nowhere | R01, R03 |
| 2.6, 3.7, Layer 3 Dependencies | PadicFamilies §5.15 | yes | yes: Fourier injectivity on `S°(𝔫, χ)_(1)` for these families | |
| 4.1, Layer 4 Dependencies | PadicFamilies §5.15 | yes | yes: reducedness and total quotient ring under the prime-to-`p` conductor condition | |
| 4.1, Layer 4 Dependencies | OAFML §6.15, §6.16 | yes | yes: `ρ_H`, characteristic polynomials, ordinary shape; §6.16 for every `p` and `𝔣_p ≠ 1` | |
| Layer 2 Dependencies | NoncommutativeAndEquivariantIwasawa §§F.5, F.7, F.8, F.9, F.10 | F.5, F.9 only | — | R01 |
| Scope (line 834) | NoncommutativeAndEquivariantIwasawa §§F.7, F.8, F.9, F.10; PadicFamilies §5.15 | F.9, §5.15 only | — | R01–R03 |
| Scope (line 835) | OAFML §§2.12(a), 6.15, 6.16 | yes | yes | |
| Supplier contracts | NoncommutativeAndEquivariantIwasawa §F.7, §F.8, §F.10 | no | — | R01–R03 |
| Supplier contracts | NoncommutativeAndEquivariantIwasawa §F.9; PadicFamilies §5.15; OAFML §§6.15, 6.16 | yes | yes, except the `E(χ, 1)` clause of §F.9 | R02 |

- Source locators checked against the text: 6, all in changed contract text. DKV16 (25)–(27), p. 846, with `u` a generator of `1 + 2pℤ_p` and `u = 5` at `p = 2` (lines 513–536); §3.1, p. 847, the families, `e`, `E_k(1, η)` for imprimitive `η`, and footnote 6 (lines 540–579); (30), p. 849 (line 620). DDP11 Proposition 2.1 with (48)–(50), p. 459 (lines 853–879); (51), pp. 459–460 (line 900). All exact.
- Seeded sample: 2.2, 2.2b, 2.3, 2.5 and 2.6 fall in changed passages (their *Needs:* lines and citations) and were checked; their source locators are unchanged. The other targets lie in untouched text.
- Supplier text read at this head: NoncommutativeAndEquivariantIwasawa §F.9 and its list of sections after §F.5; OrdinaryAutomorphicFormsAndModularityLifting §§2.13, 2.14, 6.15, 6.16; PadicFamilies §5.15; HilbertModularForms §2.3. Library declaration opened at the pin: `TauCeti.HilbertModularForm.IsHolomorphic.mul`.
- Cross-roadmap citations resolved: 21 rows above; 3 section ids missing at this head, in 11 lines of the README.
- Record: no layer, heading or item removed, retitled or added against the merge base; `Suggested.lean` unchanged. No file outside the roadmap folders is changed.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (they do not see that a cited section number is absent from a supplier changed in the same pull request). Elaboration of `Suggested.lean`: only `declaration uses sorry` at 66:8; the elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, PadicFamilies and IntegralIwasawaTheory (the closest on `main`; the closest open entries are revisions of the first two, none dropping an id this roadmap cites, and the one other open pull request changing this roadmap merges cleanly), with NoncommutativeAndEquivariantIwasawa §§F.5, F.9 and HilbertModularForms §2.3. Owners: Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §§F.5, F.9; weight-one spaces and `E_k(φ₁, φ₂)` for `k ≥ 1`: OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14; Hida localization: PadicFamilies §§5.10–5.13, 5.15; eigenfamily representations: OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16. The reversed family `E(χ, 1)` and the product of classical forms with its expansions: no owner (R02, R03).

Source independence: changed passages only; 5 passages (the Layer 2 opening and the contract paragraphs for §F.9, §F.10, PadicFamilies §5.15 and OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16) compared with 2 sources (DKV16 §3.1, DDP11 Proposition 2.1), none shared beyond formulas and standard names; largest share DKV16, 60 of about 135 author citations; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans the proof of the Gross–Stark conjecture by Dasgupta–Kakde–Ventullo (2018) for every prime; the changed citations concern the ingredients of the semi-cusp family of their (28)–(30): weight-one forms, products with Ventullo's (2013) family, and the reversed family `E(χ, 1)`. Rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified, cited by locator; none lies in changed or affected text.

## Source issues

- **Misprint** in DKV16 at §3.1, footnote 6, p. 847: the source writes the modulus-one weight-one constant with `χ` although the series is for a general `η`; it should be `2^{−[F:ℚ]}(L(η, 0) + η⁻¹(λ)L(η⁻¹, 0))`; affects nothing.

## For the human reviewers

- none
