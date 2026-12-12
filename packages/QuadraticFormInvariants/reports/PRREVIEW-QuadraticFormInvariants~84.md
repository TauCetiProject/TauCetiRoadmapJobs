# Review of QuadraticFormInvariants (pull request #4396 at 22ad5d2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 158 changed lines since `2c00ae5`. I compared the README at the merge base with the head line by line (no layer, item, Check or locator is removed or altered), resolved every section reference in the new and rewritten *Needs:* lines and every citation of another roadmap in the changed sections, checked the locators of Layers 5 and 9C in Elman–Karpenko–Merkurjev, Kahn and Serre, and read the description against this head. There is no finding, so the folder is accepted. There are three small corrections: two *Needs:* lines of Layer 4 omit a section whose objects their statements use; two rewritten Dependencies paragraphs misattribute which sections use what; the description counts four renamed headings in Layer 9 where the head has five. Two format notes concern untouched text. One point is left for the human reviewers: Lam, the most-cited source, cannot be read legally.

## C01 — In Layer 4 the new section graph omits two uses: §4B states the generation of `Iⁿ` with §4C's `n`-fold Pfister classes, and §4A names facts about §3A's rank map and §4B's ideal

The change makes each section a unit with its own needs, so a reader who takes §4B's line at its word expects to state it from §4A and §3A alone. That cannot be done. The second generation bullet of 4B (line 884) says "`Iⁿ` is generated as an additive group by the `n`-fold Pfister classes for every `n ≥ 1`", and its `n = 0` warning speaks of the only `0`-fold Pfister form; the `n`-fold class `TauCeti.pfisterClass` is introduced in 4C (line 914), and 4C's line (line 937) needs §4B. At the pin, `TauCeti.fundamentalIdeal_pow_eq_addClosure` (`TauCeti/LinearAlgebra/QuadraticForm/Witt/Pfister/Basic.lean`) is stated as `(fundamentalIdeal K ^ n).toAddSubgroup = AddSubgroup.closure (Set.range pfisterClass)`, with `pfisterClass` defined earlier in the same file. Adding §4C to §4B's line would make the two sections need each other. Either of two repairs would work: state the generation in 4B through products of `n` one-fold classes `⟨⟨a₁⟩⟩ ⋯ ⟨⟨aₙ⟩⟩`, which 4B defines and which §4C identifies with `TauCeti.pfisterClass` by `TauCeti.pfisterClass_eq_prod`; or move that bullet, with its warning, to the end of 4C, where 5F's line already looks for the Pfister classes.

The same holds, more mildly, for 4A, whose line (line 870) lists only Layer 1 and Mathlib. 4A names `TauCeti.WittRing.dimMod2` (line 846), the rank of §3A read mod 2, and `TauCeti.WittRing.map_fundamentalIdeal_pow_le` (line 853), a statement about the ideal that §4B defines (`TauCeti/LinearAlgebra/QuadraticForm/Witt/BaseChange.lean` at the pin states it for `fundamentalIdeal K ^ n`). Adding "§3A's rank map" to 4A's line settles the first. For the second, §4E's functoriality bullet already lists the declaration, so 4A could leave the name to §4E or say that it uses §4B's ideal. Everything in the layer is completed in Tau Ceti, so no stated result changes; only the recorded order is off.

## C02 — Two rewritten Dependencies paragraphs misattribute which sections use what

Layer 9's paragraph (line 2720) divides the layer into "§9A, the transfer half" and "§§9B–9D, the relative-formula half" and does not mention §9E, which by its own line (lines 2688–2690) uses Layers 1 and 4 and §9A and so belongs with the transfer half. Layer 5's paragraph (line 1186) says "Layer 1 only for the Witt cancellation of §5D", but §5G also states `s = c = 1` on the hyperbolic class (line 1158), which is Layer 1's object. Text that would be right: "§§9A and 9E, the transfer half, use Layers 1 to 4 …", and "Layer 1 for the Witt cancellation of §5D and the hyperbolic class of §5G".

## C03 — The description counts four renamed headings in Layer 9; this head renames five

The description says "Layer 9's four existing headings become `9A`–`9D`". The README at the merge base has five headings in Layer 9, and this head gives all five an id: the fifth, the exact sequence of a quadratic extension, is `9E`. The totals "99 in all" and "replaced by 99 section items" add up from the listed ranges only with four sections for Layer 9 (19 + 27 + 29 + 20 + 4), so with the fifth they are 100. Text that would be right: "Layer 9's five existing headings become `9A`–`9E`", with both totals corrected.

## N01 — Untouched text: §9E (Layer 9, lines 2666–2667) cites only Lam, which cannot be read here, while a source in the References states the same result

The change renames only this section's heading. Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, gives the same exact triangle under the same hypotheses (characteristic not 2, `K = F(√a)`, a nonzero functional vanishing at 1). Adding that locator would let a reader check the statement; "cited by locator only" is bookkeeping and could go.

## N02 — Untouched text: `Suggested.lean` states nothing with `sorry`, and §9E's exact sequence, the one target the README still asks to be proved, can be stated at the pins

The three exactness clauses, written against `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer` and `TauCeti.oneFoldPfisterClass` with `[FiniteDimensional K L]`, a nonzero `s` with `s 1 = 0` and `letI : Invertible (2 : L) := invertibleTwoOfBaseField K L`, elaborate with `sorry` the only warning; the pinned Tau Ceti has no such theorem. The README does not name it among its headline theorems, so stating it is the author's choice.

## Previous review

The previous review read this same head and had no findings.

- C01 (previous: §4B's generation uses §4C's classes) is not repaired; line 884 and line 903 are unchanged. Restated as C01, with 4A's two omissions added.
- C02 (previous: the Dependencies paragraphs of Layers 5 and 9) is not repaired; lines 1186 and 2720 are unchanged. Restated as C02.
- C03 (previous: the description) is partly repaired: the description no longer says it is stacked on another pull request, but still says "Layer 9's four existing headings become `9A`–`9D`" and "99 in all". Restated as C03.
- N01 and N02 (previous) concern untouched text and are unchanged; restated.

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| S1 | 5A: `ℍ[K,a,b]` central simple of dimension 4 | `ℍ[ℝ,−1,−1]`; `a = 1` | Hamilton algebra: division, centre `ℝ`; `a = 1`: `(1+i)/2` idempotent, algebra `M₂(K)`, still central simple | holds |
| S2 | 5B: Steinberg and binary invariance | `ℚ`, `(2,−1)` | `−1 = 1² − 2·1²`, so `[(2,−1)] = 1`; `⟨2,−1⟩`, `⟨1,−2⟩` both represent 1, determinant `−2`: isometric, both classes `1` | holds |
| S3 | 5C: scaling formula | `n = 2`, `n = 3` | `(λa,λb) = (λ,−1)(λ,ab)(a,b)`, exponents `1,1`; `n = 3`: `(λ,−1)³(λ,(abc)²) = (λ,−1)³`, formula `(λ,−1)³(λ,d)²` | holds |
| S4 | 5D: classification, dimension ≤ 3 | `ℝ`, dimensions 2 and 4 | `⟨1,1⟩`, `⟨−1,−1⟩`: `s = 1` vs `[ℍ]`; `⟨1⁴⟩`, `⟨(−1)⁴⟩`: `d = 1`, `s = [ℍ]⁶ = 1` both, not isometric | holds; bound needed |
| S5 | 5E: `c` against `s`, and its form on `I²` | `⟨−1,−1,−1⟩`; `m = 1..4` | exponents `1,1`: `[ℍ]³ = [ℍ]`; `C(2m+1,4) = 0,5,35,126` against `m(m−1)/2 = 0,1,3,6`: same parity | holds |
| S6 | 5F step 1: additivity against `I²` | `ℝ` | `c⟨1⁷⟩`: `C(8,4) = 70`, `1 = [ℍ]·[ℍ]`; `c⟨1³⟩ = [ℍ] ≠ 1 = c⟨1,1⟩·c⟨1⟩` | holds; hypothesis needed; EKM 14.2 has both forms even |
| S7 | 4B: `Iⁿ` additively generated by `n`-fold classes, `n ≥ 1` (C01) | `ℚ`, `n = 0`; `n = 1` | `⟨2⟩ = k⟨1⟩` forces signature `k = 1` and `⟨2⟩ ≅ ⟨1⟩`, false; `⟨a,b⟩ = ⟨⟨−a⟩⟩ − ⟨⟨b⟩⟩` | holds; stated with 4C's `pfisterClass` |
| S8 | 4C: roundness, with the moved warning | one-fold, `c` represented | `c⟨1,−a⟩ = ⟨c,−ac⟩ ≅ ⟨1,−a⟩` by 0C's normal form | holds; warning unchanged in wording |
| S9 | 9C: value of the Evens norm | `ℚ₂`, `d = −1`, `a = 1+2i`; `a = 1+t√d`; `a = √d` | `Tr = 2`, `N = 5`: `(2)∪(5) + (2)∪(−1)`, `(2,5) = −1`, `(2,−1) = +1`: nonzero; `(2)∪(−d(1−dt²)) + (2)∪(d) = (2)∪(1−dt²)`; `(2)∪(d)` | matches Kahn Lemme II.2.1 |
| S10 | 9D: relative formula, degrees 1 and 2 | same data | `Tr_*⟨a⟩ ≅ ⟨2,−2/5⟩`: `w₁ = (−5) = (d)+(N a)`; `w₂ = (2)∪(−10) = (2)∪(5)`; right side `0 + (2)∪(5) + (−1)∪(5)`, `(−1,5) = +1` | holds |
| S11 | 9E: exact sequence (C02, N01, N02) | `ℝ ⊂ ℂ`; `𝔽₅`, `a = 2` | `ker r = 2ℤ`, `s_* = 0`, `ann(2) = 0`; `ker r = {0,⟨1,2⟩} = ⟨1,2⟩·W(𝔽₅)`, cokernel order `4/2 = 2 = |ann⟨1,2⟩|` | holds |
| S12 | 5G: hyperbolic class has `s = c = 1` (C02) | `⟨1,−1⟩` | `s = [(1,−1)] = 1`; Clifford algebra `M₂(K)` | holds; uses Layer 1's class |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5B | RepresentationTheory.SemisimpleAlgebras Layer 4 | yes (4.1 tensor products and scalar extension, 4.3 opposite algebra) | yes | |
| 5G | RepresentationTheory.SemisimpleAlgebras Layer 6 | yes (6.2 `TauCeti.BrauerGroup.baseChange`, identity and tower laws) | yes | |
| Layer 5 Dependencies | SemisimpleAlgebras Layer 4 (§5B), Layer 6 (§5G) | yes | yes | agrees with the two sections' lines |
| 9B | ProfiniteCohomology Layers 9, 10, 12, 13 | yes (9 Kummer theory; 10.5 corestriction in every degree; 12 graded cup; 13 Evens norm) | yes | |
| 9C (both lines) | ProfiniteCohomology Layer 13 | yes (13.1 index-two form and the `D₁₆` pullback) | yes | |
| Layer 9 Dependencies | ProfiniteCohomology Layers 9, 10, 12, 13 | yes | yes | |

- Record: the 40 deleted lines are 5 Layer 9 headings (kept, with ids `9A`–`9E`), rewritten *Needs:* lines, the roundness warning (moved word for word into 4C) and 4 Dependencies paragraphs (old content kept). Layers 0–9 keep ids and titles. No other README links to the five renamed headings.
- Section references in the added lines: every id from `§0B` to `§§9B–9D` names a section that holds what is cited; the omissions are those of C01.
- Source locators checked against the text: 10 (ekm2008 §98.C p. 388, line 20352; §98.E p. 389, line 20422; Example 98.10 p. 390, line 20446; Fact 98.13 p. 390, line 20478; Example 14.1, Lemma 14.2, Theorem 14.3 pp. 63–64, lines 3432–3447; Corollary 34.12, line 7657; kahn1984 Lemme II.2.1, line 763; serre1984cmh Théorème 1′, line 560).
- Library declarations opened at the pin (Tau Ceti, under `LinearAlgebra/QuadraticForm/`): `fundamentalIdeal_pow_eq_addClosure` and `pfisterClass` (`Witt/Pfister/Basic.lean`), `WittRing.map_fundamentalIdeal_pow_le` and `WittRing.baseChange` (`Witt/BaseChange.lean`), `oneFoldPfisterClass` (`Witt/FundamentalIdeal.lean`), `WittRing.scharlauTransfer` (`Transfer/Witt/Basic.lean`), `instCommSemiringRegularFormClass` (`RegularFormClass/Semiring.lean`). The eight Tau Ceti paths named in the new *Needs:* lines exist.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`. Automatic checks: all passed. No file outside the five folders of the pull request changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output. The file is unchanged; its four declarations have no `sorry` and keep every binder. A trial statement of §9E elaborates with `sorry` the only warning.
- Downstream use: not run separately (a review of a change that alters no statement); the headline statements of Layers 9C and 9D are rows S9 and S10.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared. The change adds no object; the other open pull requests that change this folder do not conflict in it.

Source independence: changed passages only; the 28 headings, the new and rewritten *Needs:* lines and the Dependencies paragraphs carry no source prose; the 10 locators above were compared with ekm2008, kahn1984 and serre1984cmh, none shared beyond forced formulas. Largest share: Lam, about 31 of the README's locators, not readable. Contents not compared: no layer is added, removed or reordered.

Research link: Layer 9 is Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2, with Lemme II.2.1), through Serre's `w₂` of trace forms (Serre 1984, Théorème 1′). Layer 5's map `I²/I³ → Br₂` is EKM 2008, Theorem 14.3; its injectivity (Merkurjev) is excluded. Rests on the README and on those three texts as read.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005): settled as uncertified, no legal copy. The changed passages cite it nowhere newly; the statements of 5C, 5D and 5E that cite only Lam were checked by computation (rows S3–S5), not against the text.
- The sampled targets of Layers 6 and 7 lie in text the change neither alters nor affects and were not re-read.

Automatic checks set aside as false positives: the citation lookup reported two names of other roadmaps' own Lean files (a pairing of ProfiniteCohomology and a norm lemma of LocalFieldsRamification) as found nowhere; it searched only the pinned libraries for names that those roadmaps declare themselves.

## Source issues

- none

## For the human reviewers

- Not tested: Lam (2005), the source with the largest share of the README's locators (about 31), is settled as uncertified, so wording and arrangement were not compared with it. The change adds no source prose.
