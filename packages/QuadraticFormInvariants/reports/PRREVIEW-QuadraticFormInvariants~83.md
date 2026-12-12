# Review of QuadraticFormInvariants (pull request #4396 at 22ad5d2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 158 changed lines since `2c00ae5`. I compared the README at the merge base with the head layer by layer and found no layer or item removed, renumbered or retitled. I resolved every rewritten *Needs:* reference and every citation of another roadmap in the changed sections, checked the sampled locators in Elman–Karpenko–Merkurjev, Kahn and Serre, and checked the description against this head. There is no finding, so the folder is accepted. There are three small corrections: §4B's generation of `Iⁿ` uses Pfister classes that only §4C defines; two rewritten Dependencies paragraphs misattribute which sections use what; the description is out of date. There are also two format notes on untouched text, carried over from the last review. One point is left for the human reviewers: Lam, the most-cited source, cannot be read legally.

## C01 — §4B states the generation of `Iⁿ` with the `n`-fold Pfister classes that §4C defines, but its *Needs:* line omits §4C, while §4C needs §4B

Under the new section graph a consumer of §4B is told it needs only §4A and §3A. But the statement cannot be written without §4C's definition. 4B (line 884) says "`Iⁿ` is generated as an additive group by the `n`-fold Pfister classes for every `n ≥ 1`", and its `n = 0` warning also speaks of "the only `0`-fold Pfister form". Its *Needs:* line (line 903) cites only §4A and §3A. The `n`-fold class `TauCeti.pfisterClass` is introduced in 4C (line 914), and 4C's *Needs:* line (line 937) cites §4B. At the pin, `TauCeti.fundamentalIdeal_pow_eq_addClosure` (`Witt/Pfister/Basic.lean`) is stated as `(fundamentalIdeal K ^ n).toAddSubgroup = AddSubgroup.closure (Set.range pfisterClass)`, with `pfisterClass` defined earlier in the same file. Listing §4C in §4B's needs would make the two sections need each other. Both are completed in Tau Ceti, so no stated result changes and no work is blocked. Only the recorded order is wrong.

Either of two repairs would work. One is to state the generation in 4B in terms of products of `n` one-fold classes `⟨⟨a₁⟩⟩ ⋯ ⟨⟨aₙ⟩⟩`, which 4B itself defines; §4C already identifies them with `TauCeti.pfisterClass` through `TauCeti.pfisterClass_eq_prod`. The other is to move that bullet, with its `n = 0` warning, to the end of 4C and cite §4C for it in 5F's *Needs:* line.

## C02 — Two rewritten Dependencies paragraphs misattribute which sections use what

Layer 9's paragraph (line 2720) divides the layer into "§9A, the transfer half" and "§§9B–9D, the relative-formula half", and does not mention §9E. §9E uses Layers 1 and 4 and §9A (its *Needs:* line, lines 2688–2690), so it belongs to the transfer half. Layer 5's paragraph (line 1186) says "Layer 1 only for the Witt cancellation of §5D". But §5G also states `s = c = 1` on the hyperbolic class, which is Layer 1's object (line 1159). Possible repairs: "§§9A and 9E, the transfer half, use Layers 1 to 4…"; and "Layer 1 for the Witt cancellation of §5D and the hyperbolic class in §5G", or drop "only".

## C03 — The description was written before #4355 and Layer 9's fifth heading were on `main`

The description opens "Stacked on #4355, whose commits are included; the rest is new." #4355 is now an ancestor of the merge base `2c00ae5`, so this pull request carries no commits of it. The description also says "Layer 9's four existing headings become `9A`–`9D`". At this head, five existing headings are renamed `9A`–`9E`; the fifth is the exact sequence of a quadratic extension. So the total "99 in all" is 100 at this head. Text that would be right: "Based on `main` after #4355." and "Layer 9's five existing headings become `9A`–`9E`", with the total corrected to 100.

## N01 — Untouched text: §9E (Layer 9, lines 2666–2667) cites only Lam, which cannot be read here, while a readable source in the References states the same result

Carried over from the last review and not repaired, because the change renames only the heading. Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, states the same exact triangle under the same hypotheses: characteristic not 2, `K = F(√a)`, and a nonzero functional with `s(1) = 0`. Adding that locator would let a reader check the statement. "cited by locator only" is bookkeeping and could go.

## N02 — Untouched text: `Suggested.lean` does not state §9E's exact sequence, which can be stated at the pins

Carried over from the last review and not repaired. A statement of the three exactness clauses, written against `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer` and `TauCeti.oneFoldPfisterClass`, elaborates with `sorry` the only warning. The README does not call the theorem a headline, so stating it is the author's choice.

## Previous review

The previous review (of pull request #4811 at `340fcd3`) had no findings.

- C01 (previous) concerned the description of that other pull request. It does not apply here.
- N01 (previous) is not repaired: "(Lam VII Theorem 3.5, cited by locator only)" is unchanged in §9E. It is restated as N01.
- N02 (previous) is not repaired: `Suggested.lean` is unchanged. It is restated as N02.

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| S1 | 5A: `ℍ[K,a,b]` central simple, dim 4, `2` invertible | `ℍ[ℚ,−1,−1]`; `a = 1`; char 2 | Hamilton algebra division; `ℍ[K,1,b] ≅ M₂(K)`; over `𝔽₂`, `i, j` commute and `(i+1)² = 0`, not simple | holds; hypothesis needed |
| S2 | 5B: bilinearity, Steinberg, binary invariance | `ℝ`; `ℚ`, `a = 2` | `[(−1,1)] = 1 = [ℍ]²`; `−1 = 1² − 2·1²` splits `(2,−1)`; `⟨2,−1⟩ ≅ ⟨1,−2⟩` (both represent 1, det `−2`), both classes `1` | holds |
| S3 | 5C: `s(q⊥r)` and scaling formulas | `q = ⟨a⟩, r = ⟨b⟩`; `n = 2` | `[(a,b)] = 1·1·[(a,b)]`; `[(λa,λb)] = [(λ,−1)][(λ,ab)][(a,b)]` = RHS with exponents `1, 1` | holds |
| S4 | 5D: classification for dim ≤ 3 | `ℝ`, dims 2 and 4 | `⟨1,1⟩` vs `⟨−1,−1⟩`: `s = 1` vs `[ℍ]`; `⟨1⁴⟩` vs `⟨(−1)⁴⟩`: `d = 1`, `s = [ℍ]⁶ = 1` both, signatures `±4` | holds; bound needed |
| S5 | 5E: `c` vs `s` (Lam V.3.20) | `⟨−1,−1,−1⟩`, `⟨1⁴⟩` over `ℝ` | exponents `1,1`: `[ℍ]³ = [ℍ] = [C₀]`; `C(5,4) = 5`: `[ℍ]` = class of `M₂(ℍ)` | holds |
| S6 | 5F: additivity against `I²`, value on `⟨⟨a,b⟩⟩` | `ℝ` | `c(⟨1⁴⟩⊥⟨1³⟩) = c(⟨1⁷⟩) = 1 = [ℍ]²`; `c(⟨1,1⟩)c(⟨1⟩) = 1 ≠ [ℍ] = c(⟨1³⟩)`; `c(⟨⟨−1,−1⟩⟩) = [ℍ]` | holds; EKM 14.1–14.3 match |
| S7 | 5G: base change; hyperbolic class (C02) | `ℝ → ℂ`; `⟨1,−1⟩` | `[ℍ] ↦ [M₂(ℂ)] = 1 = s_ℂ⟨−1,−1⟩`; `s⟨1,−1⟩ = [(1,−1)] = 1`, `c = [M₂(K)] = 1` | holds |
| S8 | 9C / headline: value of the Evens norm | `ℚ₂`, `d = −1`, `a = 1+2i`; `a = i` | `Tr = 2, N = 5`: `(2)∪(5) + (2)∪(−1)`, `(2,−1) = +1`, `(2,5) = −1`: nonzero; `Tr i = 0`: `(2)∪(−1) = 0` | matches Kahn Lemme II.2.1 |
| S9 | Headline 9D: relative SW formula | same data | `Tr_*⟨a⟩ ≅ ⟨2, −2/5⟩`: `w₁ = (−5) = (d)+(N a)`; `w₂ = (2)∪(−2)+(2)∪(5) = (2)∪(5)`; RHS `(2)∪(5)` since `(2,−1) = (−1,5) = +1` | holds |
| S10 | Headline Layer 2: four-fold criterion | `ℚ₂`, `(2,5)`, `(5,5)` | `(2,5) = −1`, no solution; `5 = 5² − 5·2²` | holds |
| S11 | Headline 6D: local classification; real counterexample | `ℝ`, `⟨1⁴⟩`, `⟨(−1)⁴⟩` | `d = 1`, `s = (−1,−1)⁶ = +1` both; signatures `4, −4` | local hypothesis needed |
| S12 | Headline 7C: cup-norm theorem | `ℝ`, `a = b = −1` | `−1 = x² + y²` unsolvable; `(−1)∪(−1) ≠ 0` in `H²(ℝ) = ℤ/2` | holds |
| S13 | 4B: `Iⁿ` additively generated by `n`-fold classes, `n ≥ 1`; false at `0` (C01) | `ℚ`; `n = 1` | `⟨2⟩` has real signature `1`, so `⟨2⟩ = k⟨1⟩` forces `⟨2⟩ ≅ ⟨1⟩`, false; `⟨a,b⟩ = ⟨⟨−a⟩⟩ − ⟨⟨b⟩⟩` in `W` | holds; uses 4C's `pfisterClass` |
| S14 | 9E: exact sequence (C02, N01, N02) | `K = 𝔽₅`, `a = 2`, `L = 𝔽₂₅` | `W(𝔽₅) = {0,⟨1⟩,⟨2⟩,⟨1,2⟩}`; `ker r = {0,⟨1,2⟩} = ⟨1,2⟩W`; `|W(L)/r W(K)| = 4/2 = 2 = |ann⟨1,2⟩|` | holds |
| S15 | 6E Milestone 1 and cup compatibility (sampled, untouched) | locators | EKM Fact 98.13(3),(4) on p. 391; Example 99.5 on p. 395 (`a ∪ [F_b] = (a,b)`) | locators correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5B | RepresentationTheory.SemisimpleAlgebras Layer 4 | yes (4.1 tensor products and scalar extension; 4.3 opposite algebra) | yes | the group law itself is Tau Ceti's `TauCeti.BrauerGroup.instCommGroup`, named in Layer 5's opening |
| 5G | RepresentationTheory.SemisimpleAlgebras Layer 6 | yes (6.2 `TauCeti.BrauerGroup.baseChange` with identity and tower laws) | yes | |
| Layer 5 Dependencies | SemisimpleAlgebras Layer 4 (§5B), Layer 6 (§5G) | yes | yes | agrees with the sections' needs |
| 9B | ProfiniteCohomology Layers 9, 10, 12, 13 | yes (9 Kummer theory; 10.5 corestriction in every degree; 12 graded cup; 13 Evens norm) | yes | |
| 9C (both needs lines) | ProfiniteCohomology Layer 13 | yes (13.1 index-two form, `evensNormIndexTwo_eq_ind_pullback`, the `D₁₆` factor set) | yes | |
| Layer 9 Dependencies | ProfiniteCohomology Layers 9, 10, 12, 13 | yes | yes | |

- Record: the README at `2c00ae5` and at the head both have Layers 0–9 with the same titles. The deleted lines are the five old Layer 9 headings (renamed with ids 9A–9E), 17 *Needs:* lines rewritten with section ids (and 8 new section-level *Needs:* paragraphs added), the roundness warning moved verbatim from after Layer 4's API into 4C, and four Dependencies paragraphs rewritten with their old content kept. The diff touches no target, Check or locator. No other roadmap or open pull request links to the five renamed headings. The three anchors linked into this README (Layers 1 and 2, 6C) are unchanged, and the new lettered ids collide with no existing citation.
- Section references in the added lines resolved: 49 occurrences of 26 ids and ranges (`§0B` to `§§9B–9D`). Each names a section that holds what is cited; the one gap is the missing §4C in §4B's line (C01).
- Source locators checked against the text: 11 (ekm2008 §98.C p. 388, line 20352; §98.E p. 389 and Example 98.10 p. 390, lines 20422 and 20446; Fact 98.13(1)–(4) pp. 390–391, line 20478; Example 14.1, Lemma 14.2, Theorem 14.3 pp. 63–64, lines 3432–3447; Example 99.5 p. 395, line 20851; Corollary 34.12 p. 141, line 7657; kahn1984 Lemme II.2.1, line 763; serre1984cmh Théorème 1′, line 560).
- Library declarations opened at the pin: TauCeti `fundamentalIdeal_pow_eq_addClosure` and `pfisterClass` (`LinearAlgebra/QuadraticForm/Witt/Pfister/Basic.lean`, lines 359 and 269), `oneFoldPfisterClass` (`Witt/FundamentalIdeal.lean`, line 112), `WittRing.scharlauTransfer` (`Transfer/Witt/Basic.lean`, line 147), `WittRing.baseChange` (`Witt/BaseChange.lean`, line 251). Mathlib: `QuadraticForm.discr'`, `QuadraticForm.discr`, `QuadraticMap.basisRepr` (`LinearAlgebra/QuadraticForm/Basic.lean`, lines 1243, 1271, 1389), `traceForm_nondegenerate`, `Algebra.IsQuadraticExtension`, `DihedralGroup`, `IsSepClosed`. All eight Tau Ceti paths named in the new *Needs:* lines exist.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`. Automatic checks: all passed at this head. No line outside the five folders of this pull request changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0). The file is unchanged by the pull request, and its four declarations keep every binder (elaborated types compared). A statement of §9E written against the pinned Witt-ring maps elaborates, with `sorry` the only warning.
- Downstream use: not run separately (incremental review; the change alters no statement). The statements the roadmap exists for, the five headlines, are rows S8–S12.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared. The change adds no object. QuadraticFormInvariantsPartII owns roundness in every fold, which 4C's moved warning excludes here.

Source independence: changed passages only; the 28 new headings, 8 new and 17 rewritten *Needs:* lines and 5 Dependencies paragraphs carry no source prose. The 11 locators verified above were compared with ekm2008, kahn1984 and serre1984cmh: none shared beyond forced formulas. Largest share: Lam, about 33 of the README's roughly 100 locators, not readable. Contents not compared: no layer was added, removed or reordered, and the new sections are titled by the existing items, not by any source's chapters.

Research link: Layer 9 is Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2), proved through Serre's computation of `w₂` of trace forms (Serre 1984, Théorème 1′). Layer 5's map `I²/I³ → Br₂` is EKM 2008 Theorem 14.3, whose injectivity (Merkurjev) the README excludes. Rests on the README and on kahn1984, serre1984cmh and ekm2008 as read.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005): settled as uncertified, no legal copy. No changed passage cites it newly.
- The sampled targets in 5C, 5D and 5E cite Lam V.3.16–V.3.21 only. Their statements were checked by computation (rows S3–S5), not against the text.

Automatic checks set aside as false positives: the citation lookup reported `ProfiniteCohomology.f2Pairing` and `LocalFieldsRamification.map_norm_unitFiltration_zero` as found nowhere. Both are declared in the `Suggested.lean` of those roadmaps on `main` (the second under `Completed/`). The lookup searched only the pinned libraries for names that other roadmaps' files declare.

## Source issues

- none

## For the human reviewers

- Not tested: Lam (2005), with the largest share of the README's locators (about a third), is settled as uncertified, so wording and arrangement were not compared with it. The change adds no source prose.
