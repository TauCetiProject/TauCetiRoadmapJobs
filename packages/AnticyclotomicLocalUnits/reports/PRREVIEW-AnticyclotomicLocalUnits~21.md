# Review of AnticyclotomicLocalUnits (pull request #5277 at d686040)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `21ea728`, so this round reads the pull request's title and description against this head. What they say of this folder holds: against `main` it changes only by §4.6 and one sentence under Downstream consumers, no layer, item or Lean declaration is removed, InertAnticyclotomicCMMainConjecture §2.2 cites §4.6, and the sentence on #4628 and #4629 that the previous review asked for is now in the description. Accepted with no finding; one small correction (a supplier target named in the contracts that exists nowhere, in untouched text) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The contract with PadicMeasuresIwasawaAlgebras names a target `TauCeti.Iwasawa.exists_completedCoordinate` that neither the supplier nor the pinned Tau Ceti has

Under “From TauCetiRoadmap.PadicMeasuresIwasawaAlgebras” (line 1121) the README cites “§4.5 (its target `TauCeti.Iwasawa.exists_completedCoordinate` and continuous-coordinate API)”. A reader who searches for that name finds nothing: PadicMeasuresIwasawaAlgebras §4.5 (“The Iwasawa coordinate and the initial Fitting ideal”) at this head names the coordinate as `completedCoordinate`, and the pinned Tau Ceti declares `TauCeti.Iwasawa.completedCoordinate` and `TauCeti.Iwasawa.completedCoordinateEquiv` in `TauCeti/RingTheory/Iwasawa/CompletedCoordinate.lean`, with `isHomeomorph_completedCoordinateEquiv` in `TauCeti/RingTheory/Iwasawa/CoordinateTopology.lean`; no declaration `exists_completedCoordinate` occurs in either. The section cited and what is used of it (the coefficient-preserving coordinate, inverse continuity, the generator comparison) are right; only the name is stale. This is untouched text, so it does not block.

Text that would be right: “§4.5 (the coordinate `TauCeti.Iwasawa.completedCoordinate`, its equivalence `TauCeti.Iwasawa.completedCoordinateEquiv` and the continuous-coordinate API)”.

## N01 — README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 adds none.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 (the description's sentence on #4628 and #4629) — repaired: the description now reads “#4628 and #4629 merge with this head without conflict in AnticyclotomicLocalUnits; #4628 conflicts with it in EllipticCurveModularityPartII, and #4629 in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII”, as the heads show.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 level formula against §1.4 (the unit the description names for this folder) | p=5, π=−5 and p=7, π=−7; n=0, χ=1 | p=5: π⁻¹(π−1)=(−1/5)(−6)=6/5=1+1/5. p=7: (−1/7)(−8)=8/7=1+1/7. Wrong models at p=5: π⁰ gives −6; p⁻¹ gives −6/5 | both sides (1−π⁻¹)δ(x)ω_F; the Check separates both wrong normalisations | none |
| §4.6 character formula on (σ−1)y | χ(σ)=1; χ(σ)=ζ≠1 | (χ(σ)⁻¹−1)δ_χ(y): 0, resp. (ζ⁻¹−1)δ_χ(y) | agrees with the descent of §1.4; stated on U∞*⊗R | none |
| `exists_auxiliaryQuadraticField` (§4.1; the one Lean declaration) | p=3; p=2 | d=−7: −7≡2 mod 3, a nonsquare, so 3 inert; −7≡1 mod 8, so 2 splits; h=1, 3∤1; p=2 excluded by hypothesis | elaborates; type as in the README | none |

No statement changed; the rows of the previous reports for untouched statements stand as in the previous review, of `21ea728`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes, on main (“1.4 Kato's dual exponential”) | yes: the dual exponential over a complete discretely valued field | unchanged since `21ea728` |
| §4.6 | ClassFieldTheory Layer 7 | yes, on main (“Layer 7: the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisations | unchanged since `21ea728` |
| Downstream consumers | InertAnticyclotomicCMMainConjecture §2.2 | yes, at this head (§2.2 “Special values of the primitive class” cites AnticyclotomicLocalUnits §4.6) | yes | the description's table row for this folder |

- Folder against `21ea728`: 0 lines changed. Against the merge base `d2ef351`: 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched.
- Pull request text against this head (the whole description as it stands, including the part after the Notes on §4.8): the row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds; the table sums to 31 units in 15 suppliers; 8 consumer folders; 24+3+1+6=34 declarations; nine corrected sentences are the nine the Notes list (6+1+2); 23 README files and four Lean files are changed, as stated; nothing changes outside the 23 folders; #4811 is an ancestor of this head; the sentences on #4628, #4629 and #5417 for this folder agree with the heads (no conflict in this folder).
- Source locators checked: none new; the folder is unchanged and the seeded sample falls in no changed passage.
- Library declarations opened at the pin: `TauCeti.Iwasawa.completedCoordinate` and `completedCoordinateEquiv` (`TauCeti/RingTheory/Iwasawa/CompletedCoordinate.lean`), `isHomeomorph_completedCoordinateEquiv` (`TauCeti/RingTheory/Iwasawa/CoordinateTopology.lean`), for C01.
- Cross-roadmap citations resolved: 3 (table above) and PadicMeasuresIwasawaAlgebras §4.5 (C01); no gap token or “must provide” contract in the README.
- Dependency check, run as prescribed: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Trial merge of this head with `main` (`ca7a810`): no conflict; `main` has not changed this folder since the merge base.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the Lubin–Tate dual-exponential law for local units is owned here and consumed by InertAnticyclotomicCMMainConjecture; the supersingular trace classes and the class-number bound are owned by EllipticCurves and ImaginaryQuadraticClassNumber and cited here. No cited id is dropped by an open pull request; no other open pull request conflicts with this one in this folder.

Source independence: changed passages only; the folder is unchanged since `21ea728`, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
