# Review of GeneralizedCohomology (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `a493cbc`: eight lines of *Needs:* and *Dependencies* text in which a layer or section is now cited by the id its heading carries ("Layer 1" for G1, "§4.0" for G4.0a, "§§4.1–4.4", "§§5.1–5.3", "Layers 2–4"). The lines arrived with the merge of main and are main's own text; every id resolves to a heading of this README, no statement, hypothesis or supplier changes, and the pull request's own two sections (G2.12, G5.8) are untouched by the merge. Accepted with no finding and no small correction; one format note, not blocking, and one ownership fact left for the human reviewers, as before.

## N01 — Three citations of §4.0 no longer say that only its topological block is used

In the *Dependencies* of Layer 4 (line 3235, "G4.6 uses G2.9, §4.0 and …") and of Layer 5 (line 4730, "G5.0 uses G2.9, G3.10, §4.0, …") the earlier "G4.0a" became "§4.0", which also holds the smooth block G4.0b; §4.0 itself says that classifier consumers need only G4.0a (line 2576) and G5.0 that it uses no G4.0b diffeomorphism (line 3367). The two *Needs:* lines (3217, 3395) keep a parenthesis that narrows the citation; the *Dependencies* lines would read exactly with "§4.0 (its block G4.0a)". These lines are main's text, not this pull request's change, so this is an offer for whichever change next touches them.

## Previous findings

- The previous review (of `a493cbc`) had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §4.6 *Needs:* now cites "§4.0 (the Spin(3) and Spin(4) quaternion comparisons)" | where the comparisons stand; table rows k = 2, 3, 4, 5 | Spin(3)/Spin(4) continuity and sphere comparison at README lines 2604–2605, inside §4.0 (heading line 2572). π₁: ℤ → ℤ/2 onto (boundary π₂(S²) → π₁(SO(2)) is ×2); π₃: ℤ, ℤ⊕ℤ, ℤ. | Citation resolves and names what is used |
| §5.0 *Needs:* now cites "§4.0 (the quaternionic Hopf line and its sphere homeomorphism)" | where the Hopf line stands | Hopf line and rank-one Grassmannian homeomorphism at line 2587, in §4.0's topological block; `⟨c₂, [S⁴]⟩ = +1` unchanged. | Resolves |
| §§3.1, 3.3, 3.4, 4.1 *Needs:* "Layer 1" for "G1" | heading | `## Layer 1: Reduced, relative and multiplicative theories` (line 165), sections 1.1–1.7 tagged G1.1–G1.7; "G1" alone was no heading id. | Same object, resolvable id |
| Layer 4 *Dependencies*: "§§4.1–4.4 use Layers 1 and 3 … and Layer 2" | headings 4.1–4.4, Layers 1–3 | Lines 2867, 2903, 2932, 2973; Layers at 165, 419, 2008. §4.1's own *Needs:* "Layer 1; G3.3–3.5" agrees. | Consistent |
| Layer 5 *Dependencies*: "§§5.1–5.3 use Layers 2–4"; the sentence "G5.8 uses G2.4, G3.4, G3.7, G3.9 and G5.1" | headings | 5.1–5.3 at lines 3403, 3437, 3475; the G5.8 sentence this pull request added is intact at the end of line 4730. | Consistent; merge kept the pull request's addition |

The rows for untouched statements stand as in the previous review, of `a493cbc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.1 (G3.1) | AlgebraicTopology Stage 8.11a | yes | yes | "8.11a. Mapping-space and based-loop CW type", README line 4076 at this head |
| §4.6 (G4.6) | TopologicalKTheory T1.5 and T1.5a | yes | yes | T1 item 5 and "T1.5a. First Stiefel groups and normalized boundary" (line 567) |
| §5.0 (G5.0) | TopologicalKTheory T1.6, T7.0, T7.1 | yes | yes | T1 item 6 (T1.6a, line 686); "T7.0. Stable classifier inverses" (line 1976); T7 item 1 |
| §5.0 (G5.0) | CharacteristicClasses C1.1b | yes | yes | "1.1b Numerable joins and frame specialization (C1.1b)", line 326 |
| §5.0 (G5.0) | SpinGeometry G4.1 | yes | yes | "4.1 Topological and smooth frame adapters (G4.1)", line 1046 |
| §5.0 (G5.0) | AlgebraicTopology Stage 4.5 | yes | yes | "4.5 Cofibrations and CW transport", line 773 |
| §5.0 (G5.0) | GeometricTopology Layer 11.3 | yes | yes | "11.3 Smooth triangulations and combinatorial manifolds", line 10190 |
| Layer 4 Dependencies (§4.0) | RepresentationTheory SpinRepresentations Layer 7 | yes | yes | "Layer 7: real Clifford algebras, Bott periodicity, and `Spin(p, q)`", line 796 |
| Layer 5 Dependencies (G5.2) | GeometricTopology Layer 1.5 | yes | yes | "1.5 Tubular neighbourhoods", line 566 |

- Changed lines read: all 8 (README lines 2046, 2138, 2184, 2895, 3217, 3235, 3395, 4730); they are identical to main's text, and the folder's change against main is still 156 insertions and 4 deletions, with no heading, layer or item removed or retitled.
- Source locators: the changed lines carry none, and no sampled target's locator lies in them (§§4.1 and 4.6 of the sample change only in their *Needs:* line).
- Library declarations opened at the pin (3): Tau Ceti `TauCeti.PointedHomotopyCat` (`AlgebraicTopology/Homotopy/PointedHomotopyCat.lean`), `TauCeti.WedgeSum` (`Topology/WedgeSum.lean`), `TauCeti.ModuleTower` (`Algebra/Category/ModuleCat/Tower/Basic.lean`), named on the changed *Needs:* lines of §§3.1 and 3.4.
- Cross-roadmap citations resolved: 9 rows above, each at this head; none found missing.
- Automatic checks: all pass. Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the ten folders the pull request names (the three-dot diff against main is empty there).
- Elaboration of `Suggested.lean` (unchanged since `a493cbc`): seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204), nothing else.
- Pull request text against this head: the table row for this folder (§2.12, §5.8), the sentence on "How to read the build" closing with G2.12, and the sentence on G2.12's right properness all hold; the merge of main changes nothing they describe, and the folder's change against main is the same as at `a493cbc`. No sentence contradicted, no change of this folder left unstated.

Overlap check: read StableHomotopyKTheory, AlgebraicTopology and TangentialBordism; nothing shared beyond what the earlier reviews recorded (properness of §G2.1's Kan–Quillen model: owner GeneralizedCohomology G2.12; finite p-local spectra and p-local duality: owner GeneralizedCohomology G5.8). The overlap facts list no dropped, revision-only or doubly added id; the conflicting tree-wide pull requests are as before.

Source independence: changed passages only; 8 passages compared with 0 sources (the changed lines are lists of section ids and cite no text, so there is no source wording to set beside them); largest share LurieHTT, 28 of about 103 locators (count of the earlier review; the change adds no locator); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give Quillen's (1967) Kan–Quillen model and the stable homotopy category of Hovey, Shipley and Smith (2000); G5.8 is the input of ChromaticHomotopyTheory's Layer 0 and G2.12 that of EtaleHomotopyTypes' pro-simplicial model structure (Isaksen). Rests on the README's Summary, §§G2.1, G2.4 and Downstream consumers.

## Not verifiable

- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, README §§1.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure and, in §6.1.1, identifies it with §G2.1's; G2.12 states properness for §G2.1's.
