# Review of PatternRacesAndPenneysGame (pull request #4378 at 8532e1b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 25 lines of the README changed since `5bb9ce7`: the nonempty-family convention, the rewritten measurability argument of 2.1 and the two Dependencies paragraphs are correct and agree with the statements and `*Needs:*` lines they describe; `Suggested.lean` is unchanged and elaborates. One small correction and one format note of the previous review were not taken up and are repeated; neither blocks. The questions left for a human are unchanged (Kang's notes could not be read from a legal place; the subject's standing as research mathematics).

## C01 — The last clause of the first Check of 2.1 describes its instances as "the other pattern is a suffix of `h`", and a third of them are not

Unchanged at this head (README lines 151–153). A reader who takes the parenthesis as the list of cases with the other pattern at the end of the history will misread what was tested: for `h = HHTT` neither `TH` nor `HH` is a suffix of `h` (it ends in `TT`; `HH` is an inner factor of it), and for `A = HHT`, `B = HH` the pattern `B` is a factor of `A`, a different relaxation again. Recomputed: `TH <:+ TH` and `HH <:+ HH` hold, `TH <:+ HHTT` and `HH <:+ HHTT` fail. The identity itself holds in all of these cases (8 448 instances recomputed here, families with one pattern a factor of another included, no failure).

Saying what the three histories are would do: for instance "the same holds for `j` alone when the other pattern is a suffix of `h` (`h = TH`, `HH`), is a factor of `A j` (`HH`, `HHT`), or when `h` contains a pattern inside (`h = HHTT`)".

## N01 — Two Lebesgue-integral lemmas are in `Lebesgue/Add.lean`

Unchanged at this head (supplier contracts, line 486): `MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone` and `MeasureTheory.lintegral_tsum` are both declared in `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean` at the pin; "`Lebesgue/Basic.lean` and its siblings" could name that file.

## Questions for the author

- 2.1, 2.2 and 3.1 take their locators (Lemma 2.4 and its steps, Theorem 3.1 and equation (3.1)) from D. H. Kang's course notes, which are hosted on the course page of the instructor and not on a page of their author, so I could not read them from a legal place; Li's article (Ann. Probab. 8 (1980), 1171–1176) is the primary source. Do Li's own theorem and equation numbers agree with the notes', so that 3.1 could carry the locator into the published article (with the notes as a secondary pointer)? The statements do not depend on the answer: their routes are written out in the README and were checked independently.

## Previous findings

The previous review (of `5bb9ce7`) had no finding (no R-numbered remark). Its other remarks:

- C01 — not repaired: "the same holds for `j` alone when the other pattern is a suffix of `h` (fair coin, `A ∈ {HT, HHT}`, `B ∈ {TH, HH}`, `h ∈ {TH, HH, HHTT}`)"; repeated above as C01.
- N01 — not repaired: "`Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean` and its siblings"; repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, new sentence on the empty index type; Summary "`n ≥ 1` patterns" (cites 3.1 `li_race_system`) | `ι` empty; one pattern `HH`, fair coin, empty history | empty family: infimum over the empty set is `⊤`, `Σ_i q_i = 0 ≠ 1`; `n = 1`: `q = 1`, `E τ = c(HH, HH) = 6` | sentence true; agrees with 3.1 "finite and nonempty" and `[Nonempty ι]` in Lean | none |
| 2.1 measurability passage: `{τ > m}` as the intersection over `1 ≤ m' ≤ m` and `i` of the complements of `{A i <:+ o(m')}` | all families of 1 or 2 words of length ≤ 2 over `H, T`, histories ≤ 3, strings ≤ 5, `m ≤ n`; `m = 0` | 346 680 (family, history, string, `m`) cases: both sides equal in all; `m = 0`: empty intersection, `τ ≥ 1 > 0` always | true; each event is a finite intersection of `{X k = a}` and a condition on `h` | none |
| 2.1 `integral_correlation_stopped` (statement untouched, its route's text changed) | same families (factor families included), coins `(1/2,1/2)`, `(1/3,2/3)`, `n ≤ 5`, every `j` with `A j` not a suffix of `h` | 8 448 instances, both sides equal in exact rationals | true | none |
| 2.1 uncountable-family remark | `ι = S ⊆ α` non-measurable, `A s = [s]`, `X` the coordinates of `α^ℕ` | `{τ = 1} = X 0 ⁻¹' S`, measurable iff `S` is | "can be non-measurable" true | none |
| Layer 2 Dependencies | `*Needs:*` of 2.1, 2.2 | 2.1: two independence lemmas and the definitions; 2.2: independence, `lintegral_tsum`, `tsum_geometric`; neither uses 1.1 | paragraph true | none |
| Layer 5 Dependencies | `*Needs:*` of 5.1, 5.2, 5.3 | "the definitions"; 4.2; 4.2 and 5.1 | paragraph true | none |

The rows for the untouched statements (1.1, 2.2, 3.1, 4.1, 4.2, 5.1–5.3, the definitions and the Layer 5 example) stand as in the previous review, of `5bb9ce7`.

- Change read: 25 lines of `README.md` (13 added, 12 removed) in five passages; `Suggested.lean` and `metadata.toml` unchanged; the pull request changes no file outside the folder against its merge base (the files listed as changed since `5bb9ce7` outside the folder come from merging main).
- Supplier citations: the changed passages cite no other roadmap, so there is no citation table; the roadmap has no roadmap supplier.
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (the note on `import Mathlib` is about form and is not raised). Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9 declarations).
- Library declarations opened at the pin: 2 (`MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone`, `MeasureTheory.lintegral_tsum`, both in `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`).
- Source locators: the changed passages add or change none; the sampled targets' locators stand as checked in the previous review (7 into miller2019 verified, 3 into Kang's notes not readable).
- Pull request text: title and description read against this head; no sentence is contradicted (the description's "finite families from Li's system on" is compatible with "finite and nonempty", which the Lean statement already had).
- Overlap check: read OddsTheoremAndSecretaryVariants, SequentialAnalysis, PortfolioTheory, PolyaUrnsAndExchangeableSequences, TransferMatrixMethod, CombinatoricsOfWords, OptimalStopping (as in the previous review; the change adds no object and the overlap report lists nothing new); nothing shared.
- Source independence: changed passages only: 5 passages compared with 1 source (miller2019), none shared; largest share miller2019, 5 of 8 in-layer locators; contents not compared again (no layer added, removed or reordered): independent as in the previous review. Kang's notes (3 of 8 locators) could not be read: wording not compared with them.
- Research link: Layer 3 is the theorem of Li (Ann. Probab. 1980), Layer 4 the odds formula attributed to Conway, as derived in Miller (arXiv:1904.09888v3, accepted in Theory and Decision), which also cites Guibas–Odlyzko 1981; rests on the README's references and miller2019 §1, §4.1. No later theory using the headlines was found.

## Not verifiable

- Kang's notes (2.1: Lemma 2.4, steps 2–3; 2.2: step 1; 3.1: Theorem 3.1, equation (3.1); References: Definition 2.2, (2.3), (3.2)): the only copy named is on another person's course page, which is not a legal place to read it.
- Li 1980, Ann. Probab. 8, 1171–1176 (the primary source behind those locators): not read; the previous review's attempt through the DOI gave no text, and it was not retried.

## Source issues

- **Misprint** in miller2019 at §2, printed p. 9: the source says Bob's winning payoff, at most 4, arises when A precedes B, and concludes that A precedes B with probability at least 3/5; it should be B precedes A in both places; affects nothing.
- **Misprint** in miller2019 at §4.1, printed p. 14 (text after Figure 2): the source says expressions (8) and (9) follow from the payoffs and from equation (5); it should be expressions (9) and (10); affects nothing.
- **Misprint** in miller2019 at §3, eq. (3), printed p. 11: the source runs the product over i from 0 to k−s+1, one factor past the end of A; it should be i from 0 to k−s; affects nothing.

## For the human reviewers

- **Scope.** The headline subject is Penney's coin game. Sources read by the author: an arXiv paper accepted in Theory and Decision and course notes (README References); Li 1980 (Ann. Probab.) is refereed but was not read. I found no later theory using the headlines.
- **Licence.** D. H. Kang's notes are cited by a URL on the instructor's course page (README line 502), not an author's page or an open repository; three locators rest on it.
- **Not tested.** Wording and arrangement were compared with miller2019 only; Kang's notes (3 of 8 in-layer locators) and Li 1980 could not be read.
