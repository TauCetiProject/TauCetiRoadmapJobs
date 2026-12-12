# Review of AlgebraicTopology (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 110 lines of `TauCetiRoadmap/AlgebraicTopology/README.md` changed since `26cc846`. Both small corrections of the previous review are repaired: §§5.5 and 8.8 and the supplier contracts now name declarations the pinned Tau Ceti has, with the hypotheses those declarations carry, and the description says which declarations its count of 33 covers. The remaining changed lines (the new §4.11 and the needs lines that cite it or §8.8) are `main`'s own text, brought in by the merge of `main`; they agree with `main` line for line and are consistent with the sections they cite. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (of `26cc846`) had no finding (no R01).
- Its C01 (the description did not say what its 33 requests are) — repaired: the description now says "The 33 are the requests this pull request takes up, not every declaration against these roadmaps", and names the six further declarations against AlgebraicTopology.
- Its C02 (three Tau Ceti names absent at the pin) — repaired: §5.5 names `TauCeti.chainFiltration` and `TauCeti.chainFiltrationAbutmentIso`, §8.8 `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex`; the supplier contracts give their files.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.8, pointed classification as now attributed to `fundamentalGroupFunctor_map_bijective_of_cwComplex` | X = Y = S¹; X a point; hypotheses read at the pin | `[S¹,S¹]_*` = ℤ = Hom(ℤ,ℤ); point: 1 class, Hom(1,π) has 1 element; declaration: X Hausdorff, CW on `univ`, path-connected, X and Y in one universe, π_(n+2)(Y) trivial | README's "every such X and every based target in X's universe" is what the declaration states | none |
| 8.8, conjugation-orbit form attributed to `homotopicQuotientEquivMonoidHomConjQuotientOfCWComplex` | X = S¹, Y = K(S₃,1); X a point, Y two discrete points | free classes 3 = conjugacy classes of S₃ = Hom(ℤ,S₃)/conj; two-point Y: 2 free classes against 1 orbit, so path-connectedness is needed | README says "for a path-connected target", as the declaration's `[PathConnectedSpace Y]` | none |
| 5.5, abutment attributed to `chainFiltrationAbutmentIso` | constant filtration X_q = Y; declaration read | abutment in degree −n ≅ H_n(F Y) for monotone X; constant filtration gives H_n(Y) on both sides | agrees with "whose abutment is `H_*(E;R)`" | none |
| 4.11 Checks (text from `main`) | Σ of a point, S⁰, S¹; S⁰∧S¹, *∧S¹ | Σ* = *, ΣS⁰ = S¹, ΣS¹ = S²; reduced H₂ = 0, 0, ℤ; S⁰∧S¹ = S¹, *∧S¹ = * | Checks true; the unreduced suspension of a point is an interval, so the Check separates the two | none |

The rows for the untouched statements stand as in the previous review, of `26cc846`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.8 (changed passage) | ClassifyingSpaces Layer 1, items 1.1 and 1.2 | yes, `### 1.1 Existence of a pointed map realizing a homomorphism`, `### 1.2 Uniqueness relative to the base point`, on main | yes: existence and based uniqueness of maps from a path-connected Hausdorff CW complex into an aspherical space | citation line itself unchanged; ClassifyingSpaces not changed by this pull request |

- Which changes are the pull request's own: the diff of the folder against `main` removes 14 lines (11 README lines holding the three absent names and the old file path, 3 Lean lines of the earlier rename); §4.11, the rewritten §4.8 bullet and needs paragraph, and the needs lines of 8.8c, 8.8d, 8.11 and 8.15 are identical on `main`. Headings against `main`: 0 removed, 7 added (5.9, 5.10, 8.17–8.21); no layer removed or retitled.
- Library declarations opened at the pinned Tau Ceti, 8 of 8 found: `chainFiltration`, `chainFiltrationAbutmentIso` (`AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`); `filteredSpaceSpectralSequence`, `filteredSpaceSpectralSequenceFirstPageXIso`, `filteredSpaceSpectralSequence_first_page_d_eq`, `filteredSpaceSpectralSequencePageXIsoGradedOfFinite` (`.../FilteredSpace/Basic.lean`); `fundamentalGroupFunctor_map_bijective_of_cwComplex`, `homotopicQuotientEquivMonoidHomConjQuotientOfCWComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`); also `classifyingSpaceHomotopyFunctor` in `ClassifyingSpace/HomotopyFunctor.lean`, as the contracts now say. The three old names occur nowhere in the README (the remaining `exists_mem_range_singularChainFiltration_arrow` exists, `FilteredSpace/Exhaustive.lean`).
- Source locators checked in the changed passages, 1: Hatcher, Proposition 1B.9, printed p. 90 (hatcher line 3905): connected CW complex into a K(G,1), based uniqueness; supports §8.8's sentence. Sampled targets 4.8, 4.11 and 8.8d fall in changed passages: 4.11 has no locator; the changes to 4.8 and 8.8d are needs lines only.
- Internal references of the changed lines: §8.8 is one heading holding items 8.8a and 8.8b, so "§§8.1–8.8" and "8.8" in the needs lines of 8.8c, 8.8d and 8.15 resolve; §4.8 states the convenient smash, suspension and suspension–loop adjunction that §4.11 needs, and §4.4 the raw quotients; §4.8 no longer consumes §4.4, so the layer's order 4.8 → 4.4 → 4.11 has no loop.
- Description against the head: "four existing passages of AlgebraicTopology" = §5.5, §8.8 and two supplier-contract entries, correct; the note "Three Tau Ceti names in existing AlgebraicTopology text" matches the diff; the unit list and the rename in `Suggested.lean` are as before. No gap token and no "must provide" line in the README.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 `sorry` warnings and nothing else; the file is unchanged since `26cc846`. The automatic checks all passed.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the ten folders it names.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. No id cited is dropped by an open pull request, and none of this roadmap's ids is dropped.

Source independence: changed passages only; 3 passages compared with 1 source (hatcher, at Proposition 1B.9 and Appendix A), none shared; the previous comparison stands (largest share hatcher, 103 of about 139 numbered locators); arrangement not compared, since the pull request adds, removes or reorders no layer.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- The description's statement that the consumers keeping their tokens are edited by five other open pull requests: those heads were not read in this round.

## Source issues

- none

## For the human reviewers

- none
