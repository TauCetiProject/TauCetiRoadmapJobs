# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at f57e67f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `e299e1e` (0 lines), together with a check of the pull request's title and description against this head. What the title and description say about this roadmap agrees with the head: its four supplier gaps are closed by AnticyclotomicLocalUnits §4.6, IntegralIwasawaTheory §4.6, PadicMeasuresIwasawaAlgebras §4.8 and two theorems of the pinned Tau Ceti, and the counts they give for the whole pull request (35 declarations, 8 consumers, 23 README files and four Lean files) match the diff. There is no finding and no small correction; three format notes carried from the previous review, none blocking. For the human reviewers: Brumer's paper is cited by locator only.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, while the layers are arranged as neither paper is. "The results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It runs six separate arguments together. Paragraph breaks at those points would let an implementer find the step a later section cites.

## N03 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856

This roadmap does not cite that section; for the record of the pull request: the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review (at `e299e1e`) had no finding and no small correction.
- N01, N02 (format notes on untouched text) — not repaired, carried above; the folder is unchanged.
- N03 (two adders of SmoothRepresentationsOfLocalGroups §SR.5.4) — still so at this head, carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Description: the multiplicity of the prime of a finite character in a characteristic divisor is the order of vanishing of the characteristic polynomial (§5.5, line 652) | X = Λ/(T(T−ϖ)), ρ trivial | P_ρ=(T); X localised at (T) has length 1 (T−ϖ a unit there); F_X=T²−ϖT, root multiplicity at ζ−1=0 is 1 | agree |
| Same, double root | X = Λ/(T²), ρ trivial | length at (T) is 2; F_X=T², multiplicity 2 | agree |
| Description: a generator of the characteristic ideal is the polynomial times a power of the uniformiser and a unit | X = Λ/(ϖT) | char ideal (ϖT); μ=1, F_X=T, ϖ^μ·F_X=ϖT; at T=0 the factor ϖ is nonzero, so order of vanishing 1 = multiplicity of F_X | agree; the ϖ-power adds no vanishing |
| Title and description: "35" declarations in "8 consumer roadmaps" | distinct gap tokens per README, merge base → head | 12→10, 2→0, 13→0, 3→0, 3→2, 4→0 (this roadmap), 8→0, 7→5: 2+2+13+3+1+4+8+2 = 35 in 8 READMEs | agree |
| Description: "README files (23) and four Lean files" | files changed against the merge base | 27 files: 23 `README.md`, 4 `Suggested.lean` (EllipticCurveModularityPartII, IntegralIwasawaTheory, ModpRepresentationsOfGL2OverLocalFields, NoncommutativeAndEquivariantIwasawa) | agree |
| Description, New units table: three units "for" this roadmap | headings at this head | AnticyclotomicLocalUnits `### 4.6 Wiles reciprocity …`, IntegralIwasawaTheory `### 4.6 Leopoldt for abelian extensions of imaginary quadratic fields`, PadicMeasuresIwasawaAlgebras `### 4.8 Restriction of scalars …`; README has 0 `gap:` tokens (4 at the merge base) | agree: 3 units + 1 Tau Ceti closure = 4 |

The diff changes no statement; the rows of untouched statements stand as in the previous review, of `e299e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `e299e1e`) | AnticyclotomicLocalUnits §4.6; IntegralIwasawaTheory §4.6; PadicMeasuresIwasawaAlgebras §4.8 | yes, all three headings present at this head | yes, as verified at `e299e1e`; none of the three supplier READMEs changed since | re-resolved because the description names them |

- Changed lines since `e299e1e`: 0 in the folder. Outside it the pull request changed the READMEs of ArithmeticKTheoryPartII, DeformationAndDerivedPatchingAlgebra, IntegralIwasawaTheoryPartII and ModpRepresentationsOfGL2OverLocalFields and the latter's `Suggested.lean`; this README cites none of the four roadmaps (0 occurrences of their names).
- Source locators checked: none anew; no passage changed, so the seeded sample falls in no changed text.
- Library declarations opened at the pin: `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean) and `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean); both exist, as the description and README §5.5 name them.
- Cross-roadmap citations resolved at this head: 3 (table above).
- Supplier order: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring says which headlines are not statable and why), so there is nothing to probe. The automatic checks passed on this head; every change outside this folder lies in a folder the pull request owns.
- The pull request's text: title and description read in full (the live description, 30,107 characters). Each sentence about this folder agrees with the head; the folder's change against the base (44 lines of README, no heading or declaration removed or added) is the replacement of four gap declarations by citations, which the description states. The other open pull request that changes this roadmap, #5417, merges cleanly with this head (trial merge).
- Overlap check: read AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues; Wiles reciprocity in dual-exponential form is owned by AnticyclotomicLocalUnits (§§4.3, 4.6) and cited here; nothing shared.

Source independence: changed passages only: none changed since `e299e1e`, so 0 passages compared with 0 sources; BRU67 not read. No layer added, removed or reordered, so the arrangement was not compared again; the earlier full review counted BKO21 as the largest share, 33 of 96 locators, contents independent.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005, 2006), Rubin (1991) and Billot (1986); Brumer's 1967 theorem (Ax–Brumer) discharges Billot's Leopoldt hypothesis. Rests on the README's References and BIL86 p.353.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived, not read; untouched by this change.
- Kato93, Chapter II, Theorem 2.1.7, cited by AnticyclotomicLocalUnits §4.6: recorded there as uncertified, not read.

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields (README lines 503, 851) was checked against IntegralIwasawaTheory §4.6's argument, not Brumer's text.
- Licence, carried over from the earlier reviews: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page.
