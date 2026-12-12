# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at d686040)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `21ea728`, so this round reads the pull request's title and description against the head. No finding. There are two small corrections, one of them new (the description's paragraph on this roadmap counts and lists its closed declarations wrongly), and one format note carried over; none blocks. One question for the author is carried over, and nothing is left for a human to decide.

## C01 — The description says "the other eight declarations" of this roadmap; they are ten, and two of the sections that close them are not named

A reader who takes the paragraph as the account of this roadmap's change misses three of its new supplier citations and counts one declaration twice. The description says the pull request "closes every declaration of CompletedCohomologyAndLocalGlobalCompatibilityPartII, thirteen in all", and that three are stated in the consumer (`berthelot-points-components`, `principal-series-types`, `minimal-stratum-types`); the README at the merge base has exactly thirteen slugs, so ten remain. The paragraph "The other eight declarations … become citations of CompletedCohomologyAndLocalGlobalCompatibility §§5.14–5.15, DeformationAndDerivedPatchingAlgebra §§4.8–4.9, LocalGaloisDeformationRings §1.26, ModularityAndLanglandsExtensions §2.54, SmoothRepresentationsOfLocalGroups §SR.5.4 and AdicSpacesPartIII §R2.14" names seven new units and §R2.14; §R2.14 serves `berthelot-points-components`, already among the three. It leaves out `capture-formalism` and `projective-products`, now citations of CompletedCohomologyAndLocalGlobalCompatibility §5.13 (README §§3.1, 3.3, 3.5), and `torsion-free-iwasawa-domain`, now a citation of NoncommutativeAndEquivariantIwasawa §0.18 (README §3.3). The description's own table of new units has all three.

The text that would be right: "The other ten declarations of CompletedCohomologyAndLocalGlobalCompatibilityPartII become citations of CompletedCohomologyAndLocalGlobalCompatibility §§5.13–5.15 (§5.13 for two), DeformationAndDerivedPatchingAlgebra §§4.8–4.9, LocalGaloisDeformationRings §1.26, ModularityAndLanglandsExtensions §2.54, NoncommutativeAndEquivariantIwasawa §0.18 and SmoothRepresentationsOfLocalGroups §SR.5.4. The points of `(Spf A)^rig` in `berthelot-points-components` are cited from AdicSpacesPartIII §R2.14, which is on `main`." The rest of the paragraph stands.

## C02 — Another open pull request also adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups

The pull request that adds "SR.5.4 Unitary principal series of GL_k" to SmoothRepresentationsOfLocalGroups takes the id that this one gives to "Inertial types and their K-types". The second to merge renumbers its addition and its citations; the citations here (§§6.2, 6.3, the Layer 6 Dependencies, Scope and the supplier contract) carry the label *inertial-k-types*, which survives a renumbering.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The contracts "From Mathlib" and "From Tau Ceti" (lines 526–534) give line numbers after declaration names, for example "`Mathlib/RingTheory/Smooth/Basic.lean`, line 290". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Previous findings

- The previous report had no finding (no R item).
- C01 (two adders of §SR.5.4) — not repaired, and not repairable in this folder: the other pull request is still open with the same id. Written again as C02.
- N01 (line numbers of library files) — not repaired: "`Algebra.FormallySmooth.iff_split_injection` in `Mathlib/RingTheory/Smooth/Basic.lean`, line 290" stands. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: "closes every declaration …, thirteen in all" | slugs in the README at the merge base and at the head | merge base: 13 distinct slugs; head: 0 tokens, 0 "must provide" lines | True | none |
| Description: "The other eight declarations" | 13 minus the 3 stated in the consumer; sections the paragraph names | 13−3=10; paragraph names 7 new units + §R2.14 (already counted); omits §5.13 (2 slugs) and §0.18 (1): 7+3=10 | Miscount | C01 |
| AdicSpacesPartIII §R2.14 as the description and §5.2 use it (points = maximal ideals of `A[1/π]`) | `A=O[[x]]`; `A=O[[x]]/(x²−ϖ²)` | maximal ideals of `A[1/ϖ]` = irreducible distinguished polynomials = Galois orbits in the open disc = points of the fibre; second: (x∓ϖ), 2 = 2 points ±ϖ | Holds; hypotheses (noetherian adic, `A/I` finite type) cover complete local A with finite residue extension | none |
| Description: §2.3 cites AdicSpacesPartV §§1.1, 1.3–1.4; §5.2 cites §2.3 with §R2.14; test families are §3.6 | headings and `*Needs:*` lines at the head | §2.3 (line 125) cites §§1.1, 1.3, 1.4; the §5.2 needs line has "AdicSpacesPartIII §R2.14; §2.3"; §3.6 at line 260 | True | none |

The rows for untouched statements stand as in the previous review, of `21ea728`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, at this head | yes: formal properties of capture and the decomposition of projectives | reopened for C01; folder unchanged |
| §3.3 | NoncommutativeAndEquivariantIwasawa §0.18 | yes, at this head | yes: `O[[H]]`, `k[[H]]` domains for torsion-free H | reopened for C01 |
| §5.2 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: points of `(Spf A)^rig` | statement opened again |

No section of the folder changed; the other rows of this table stand as in the previous review, of `21ea728`.

- Folder diff since `21ea728`: 0 lines; against the merge base: no heading, layer or Lean declaration removed; headings added §2.3, §3.6, "From TauCetiRoadmap.AdicSpacesPartV".
- Supplier sections named by the description opened at this head or on `main`: 11 (§§5.13, 5.14, 5.15; §§4.8, 4.9; §1.26; §2.54; §0.18; §SR.5.4; §R2.14; AdicSpacesPartV §§1.1, 1.3, 1.4), all present.
- Source locators read this round: 0 (no passage changed; the seeded sample stands as in the earlier full review).
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (no declaration; the docstring names the seven headlines as not statable): exit 0, no messages.
- Changes outside the roadmap folders the pull request names as its own: none.
- Title against the head: consistent; this folder's thirteen declarations are among the 34.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; nothing shared beyond what the previous review records (the component comparison of `(Spf A)^rig` is stated only here, §2.3). The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; largest share EP, roughly 55 of 140 locators, as in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The description is cut in the copy read here, in the middle of the note on DeformationAndDerivedPatchingAlgebra §4.9; what follows the cut was not checked.
- The description's statements about other roadmap folders were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
