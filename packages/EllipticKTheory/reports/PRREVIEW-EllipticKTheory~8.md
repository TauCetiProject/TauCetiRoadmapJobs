# Review of EllipticKTheory (pull request #7211 at 1580e81)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `f50dae0`. I checked the seven changed passages (the étale-comparison parenthesis and `*Needs:*` line of §5.7, the `*Needs:*` line of §5.9, the Layer 5 Dependencies, the ownership bullet, and the SchemeKTheoryOperations and KTheoryFiniteLocalFields contracts) against KTheoryFiniteLocalFields §§3.0a–3.0b and NormResidueIsomorphism §§7.3–7.4 at this head, and against K-book VI.4.1 and VI.6.1–6.7. The one finding of the previous review is repaired and no finding remains: accepted, with one small correction (the three supplier gaps inherited from main) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The three supplier gaps inherited from main remain, several on lines this change rewrites

`gap:field-motivic-comparisons` (MotivesAndAlgebraicCycles §§4.4, 4.7–4.8), `gap:motivic-k-comparisons` (SchemeKTheoryOperations §§4.5, 6.9) and `gap:general-scheme-adams-pullback` (SchemeKTheoryOperations §6.8) still stand, among other places, in §§5.7 and 5.9 (lines 1266, 1275, 1335), the Layer 5 Dependencies (line 1433), the ownership bullet (line 2473) and the "What SchemeKTheoryOperations must provide" paragraphs (lines 2627–2644). A reader of those lines is pointed to supplier sections that do not yet state what is used. The change introduces none of them, so this does not block. The repair, when the roadmap is next revised, is to state each requirement in its supplier as a new section at the end of the layer whose subject it is (or here, if it is special to this roadmap), and cite that section.

## N01 — Untouched text: five names in code font in the KTheoryFiniteLocalFields contract and in §5.6 are declared nowhere

`blochGabberKato`, `motivicCycles`, `motivicToK`, `geisserLevine_motivicConcentration` and `geisserLevine_fieldComparison` (README, Exact supplier contracts, lines 2686–2698, and §5.6, lines 1195–1219) occur in neither the README nor the `Suggested.lean` of KTheoryFiniteLocalFields, at this head or on main, so a reader who searches for them finds nothing. Cite the sections by number, or write the names in prose.

## Verified sound

**Previous findings (review at 30b2650).**

- R01 (§§5.7, 5.9 and the Layer 5 Dependencies cited only §3.0a for the étale comparison): repaired. Line 1266 now reads "comparison (KTheoryFiniteLocalFields §§3.0a and 3.0b; …", and the `*Needs:*` lines of §5.7 (line 1275) and §5.9 (line 1335) and the Dependencies (line 1433) each read "KTheoryFiniteLocalFields §§3.0a and 3.0b".
- C01 (contract said NormResidueIsomorphism states the comparison "on these complexes"): repaired. Lines 2694–2697 now read "derived there from NormResidueIsomorphism §7.3 and identified over perfect fields with the form NormResidueIsomorphism §7.4 states on the Suslin–Tate complexes of MotivesAndAlgebraicCycles §4.4", which is what KTheoryFiniteLocalFields §3.0b (second and third paragraphs) and NormResidueIsomorphism §7.4 ("The complexes here are those of MotivesAndAlgebraicCycles §4.4") say.
- C02 (inherited gaps): not repaired, not blocking; C01 above.
- N01 (undeclared code-font names): not repaired, untouched text; N01 above.

**Supplier citations of the changed and affected sections**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7, l. 1266, 1275 | KTheoryFiniteLocalFields §§3.0a and 3.0b | yes, at head (3.0b added by this pull request) | yes: §3.0a tower `E₂^(a,b)=H^(a−b)(X,ℤ/m(−b))` over every field; §3.0b iso for p ≤ i, injective p = i+1, smooth X | X̄ smooth over F̄_q |
| §5.7, l. 1266, 1275 | SchemeKTheoryOperations §§2.7, 4.5, 6.9 | yes, head (headings 2.7, 4.5, 6.9) | §2.7 continuity yes; §§4.5, 6.9 through the inherited gap | C01 |
| §5.7, l. 1266, 1275 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes, main | through the inherited gap | C01 |
| §5.7, l. 1275 | KTheoryFiniteLocalFields §1.6; EtaleDualityAndPerverseSheaves §0.3; StableHomotopyKTheory §§7.4, 7.8 | yes, main/head | yes (curve traces; mod-m and `ℚ_p/ℤ_p` universal coefficients) | unchanged items |
| §5.7, l. 1237 | GeneralAlgebraicKTheory §3.2 | yes, main (heading 3.2, the functorial connective K-theory of unital rings) | yes: filtered continuity of `K_n` of rings in every connective degree, transition maps not assumed injective; covers the constant fields `F̄_q = colim F_{q^r}` and the function fields | unchanged item |
| §5.9, l. 1335 | KTheoryFiniteLocalFields §§3.0a and 3.0b | yes | yes (same) | — |
| §5.9, l. 1335 | SchemeKTheoryOperations §§4.5, 6.9; MotivesAndAlgebraicCycles §§4.4, 4.7–4.8; StableHomotopyKTheory §§7.4, 7.8 | yes | as above | C01 |
| Layer 5 Dependencies, l. 1433 | KTheoryFiniteLocalFields §§1.6, 3.0, 3.4, 5.17, 3.0a and 3.0b | yes | yes | every item carries the roadmap's name and a sign |
| Scope bullet, l. 2473 | KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b, 5.17; NormResidueIsomorphism §§7.3–7.4 | yes, head | yes: §7.3 Galois symbol bijective, every field, m invertible; §7.4 Beilinson–Lichtenbaum | — |
| SchemeKTheoryOperations contract, l. 2643–2644 | KTheoryFiniteLocalFields §§3.0a, 3.0b | yes | yes: complexes and towers §3.0a, comparison §3.0b | — |
| KTheoryFiniteLocalFields contract, l. 2694–2697 | KTheoryFiniteLocalFields §3.0b; NormResidueIsomorphism §§7.3, 7.4; MotivesAndAlgebraicCycles §4.4 | yes | yes: §3.0b derives from §7.3 by Geisser–Levine, identifies with §7.4 over perfect fields | — |

**Adversarial table**

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §5.7 geometricK_galoisModule (étale step now cites §3.0b) | Ē elliptic, weight j = 1, ℓ ≠ p | p=0: μ; p=1: E[ℓ^∞](0); p=2: Pic/ℓ^ν → H²(μ) injective, cokernel Br(Ē)[ℓ^ν] = 0 | comparison bijective for p ≤ 2; p = i+1 clause of §3.0b needed and supplied | none |
| same | weights feeding `K_{2i}(X̄;ℚ_ℓ/ℤ_ℓ)`, i ≥ 1 | H⁰ at j = i: `ℚ_ℓ/ℤ_ℓ(i)`; H² at j = i+1: `ℚ_ℓ/ℤ_ℓ(i)`; odd degree H¹ at j = i: `J[ℓ^∞](i−1)` | matches README and K-book VI.6.4 table (p. 503) | none |
| same | X = ℙ¹ over 𝔽_q | J = 0: `K_{2i}(X̄) = 0`; `K₁(X̄) = (F̄_q^×)² = D(1)²` | holds | none |
| §5.9 positiveK_descent | ℙ¹ over 𝔽₂, n = 1; over 𝔽₃, n = 1 | `(𝔽₂^×)² = 0 = D(1)^G ⊕ D(1)^G` (q−1 = 1); `(ℤ/2)²` both sides | holds | none |
| §5.9 / orders | `y²+y=x³+x+1` over 𝔽₂ (#E = 1, a = 2), n = 2 | `det(1 − 2π)` = 1 − 2·2 + 4·2 = 5 = #`J[1/p](1)^G` | consistent with VI.6.7 | none |
| §3.0b contract `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i`, m invertible | F = ℝ, m = 2, i = 1 | p = 0, 1: ℤ/2 both sides; p = 3: motivic 0, étale ℤ/2 | truncation needed; statement as written holds | none |
| same, negative control | F = 𝔽_p(t), m = p | μ_p trivial étale-locally, `F^×/p ≠ 0` | excluded by "invertible in the field" | none |
| §3.0a contract (line 2690, edited): `H^n(F,ℤ(n)) ≅ K^M_n(F)` | n = 0, 1; F = 𝔽_q, n = 2 | ℤ; `F^×`; both 0 | holds; the removed clause now sits in §3.0b | none |
| §5.6 Harder (sample, needed by §§5.7, 5.9) | ℙ¹ over 𝔽₄ | `K₁ = (𝔽₄^×)² = (ℤ/3)²`, order 9, prime to 2 | K-book VI.6.1, p. 502 | none |
| §5.8 descent (sample, needed by §5.9) | `y²=x³−x` over 𝔽₃, j = 2 | #E = 4, a = 0; eigenvalue product on H¹(j=2): 3⁴/3 = 27 ≠ 1-eigenvalue | K-book VI.6.5–6.6, p. 504; i ≥ 2 as stated | none |

- Source locators checked against the text: 7 in weibel (VI.4.1 at weibel line 29046, p. 480; VI.6.1 line 30619, p. 502; VI.6.3 line 30656, p. 503; VI.6.4 line 30690, p. 503, proof p. 504; VI.6.5 and VI.6.6 lines 30736, 30748, p. 504; VI.6.7 line 30778, p. 505). The proof of VI.6.4 uses VI.4.1 for the E₂ terms, which is the step the new §3.0b citation covers.
- Cross-roadmap citations resolved at this head or on main: the ten rows above; every cited heading exists (KTheoryFiniteLocalFields 3.0, 3.0a, 3.0b; NormResidueIsomorphism 7.3, 7.4; MotivesAndAlgebraicCycles 4.4, 4.7, 4.8, 4.17; SchemeKTheoryOperations 2.7, 4.5, 6.8, 6.9; StableHomotopyKTheory 7.4, 7.8; EtaleDualityAndPerverseSheaves 0.3).
- Record: no layer, heading or Lean declaration removed, retitled or added since `f50dae0`; the diff changes seven passages of the README only.
- Dependency check: `depcheck: 50 roadmaps, 189 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticKTheory/Suggested.lean` gives six warnings, all `declaration uses sorry` (lines 80, 147, 155, 165, 210, 222); the file is unchanged since the merge base, so the padding probe and signature comparison were not repeated.
- The pull request's text: its EllipticKTheory paragraph (ownership and contract sentences; §§5.7, 5.9 and the Layer 5 Dependencies cite §3.0b with §3.0a) agrees with the head. The diff outside the folders the pull request names as its own is empty.
- Overlaps: no other open pull request changes this roadmap, no cited id is dropped, no id is added twice, no second copy.

Overlap check: read KTheoryFiniteLocalFields (head and main), SchemeKTheoryOperations (head), K2SymbolsBrauer (main), ArithmeticKTheory (head) and NormResidueIsomorphism (head) at the sections this README cites. Shared objects, one owner each: the norm-residue comparison on Bloch's complexes, KTheoryFiniteLocalFields §3.0b; the Galois-symbol isomorphism and the Beilinson–Lichtenbaum theorem on the complexes of MotivesAndAlgebraicCycles §4.4, NormResidueIsomorphism §§7.3–7.4; field diagonal and motivic-to-K towers, KTheoryFiniteLocalFields §3.0a; weight decompositions, SchemeKTheoryOperations §6.9. This roadmap owns none of them and states none again.

Source independence: changed passages only. The 7 changed passages were compared with 1 source (weibel VI.4.1, p. 480, and the proof of VI.6.4, p. 504); only the formula `ℤ/m(i) ≃ τ_{≤i} Rε_* μ_m^{⊗i}` is shared, which the mathematics forces. Largest share: weibel, 64 of the README's source mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Harder's theorem (Invent. Math. 1977) and the finite-field K-groups of Weibel's K-book VI.6.4–6.7. Layers 6–7 build the integral K₂ classes of Bloch (ICM 1978) used in Dokchitser–de Jeu–Zagier's tests of Beilinson's conjecture (2006) and in Dummigan–Golyshev–de Jeu–Kerr on the 2-part of Bloch–Kato (2026). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Weibel's K-book (AMS GSM 145, 2013, as recorded), Harder, Invent. Math. 42 (1977), and Bass–Milnor–Serre, Publ. IHÉS 33 (1967); the last two were verified from their GDZ and Numdam records. No cited author is the pull request's author.

## Not verifiable

- The sampled targets 1.3, 2.1, 2.6, 3.2, 3.3, 3.8, 4.1, 4.3, 6.10, 7.1, 7.2, 7.5 and 8.2 lie in untouched text that the change does not affect, so they were not re-checked in this review of the change.
- **bloch** and **young** are settled as waived, and **geisser-levine** and **grayson** as uncertified; they are cited as recorded.

## Source issues

- **Error** in weibel at the paragraph before Example VI.6.5, p. 504: the source says `H*(X, ℚ_ℓ(i)) = H*(X̄, ℚ_ℓ(i))^G` for every i, because higher continuous G-cohomology is torsion; it should exclude i = 0, where `H¹(G, ℚ_ℓ) = ℚ_ℓ`; affects nothing.
- **Misprint** in weibel at the proof of Theorem VI.6.4, p. 504: the source says the edge maps are e-invariants on K-theory of the curve over `F_q`; it should say the curve over the algebraic closure `X̄`; affects nothing.

## For the human reviewers

- none
