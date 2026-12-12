# Review of MonoidalModelCategories (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review, the proof route added to §4.3.3, repairs the small correction of that review, is mathematically correct and is supported by Hovey 1998 at the locator it gives. The pull request's title and description were read against this head and say nothing the head contradicts or leaves out for this folder. No finding and no small correction; two format notes are carried over, neither blocking. The three facts for the human reviewers stand as before.

## N01 — The "From Tau Ceti" contract could also name `CategoryTheory.Mod.monoidalClosed`

The new route of §4.3.3 applies the route of §4.3.1 to `R`-modules under `⊗_R`; that route uses that the tensor product preserves colimits in each variable, which for `⊗_R` is the closedness of `R`-modules. The pinned Tau Ceti has it (`TauCeti/CategoryTheory/Monoidal/Mod/Closed.lean`, `Mod.monoidalClosed`); the contract and the *Needs:* line of §4.2.1 list only `Mod.monoidalCategory` and `Mod.symmetricCategory`.

## N02 — Schwede–Shipley II is "cited by locator only" although an open copy exists

The paper is arXiv:math/0209342, where Def. 3.6 is the weak monoidal Quillen pair as §2.1.3 states it. The reference entry could give the arXiv link.

## Previous findings

The previous report (of `c25c312`) had no finding; its one small correction and two format notes are accounted for here.

- C01 — repaired: "apply §4.3.1 to `R`-modules under `⊗_R` … §4.1.2 and the route of §4.3.1 use these two axioms but not the unit axiom, which §4.2.1 gives `R`-modules only when `R` or the unit of `V` is cofibrant."
- N01 — not repaired: the contract still lists only `Mod.monoidalCategory` and `Mod.symmetricCategory`; written again as N01.
- N02 — not repaired: "Algebr. Geom. Topol. 3 (2003), 287–334. Def. 3.6; cited by locator only."; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.3.3, new proof route (first assertion through §4.3.1 on `R`-modules) | hypotheses of §4.3.3: monoid axiom, neither `R` nor `𝟙` cofibrant; `R = 𝟙` | §4.2.1 then gives `R`-mod combinatorial, pushout-product and monoid axiom for `⊗_R`, no unit axiom; `R = 𝟙`: `R`-mod is `V`, route is §4.3.1 itself | route true; fibrations and weak equivalences created in `R`-mod, hence in `V` | none |
| §4.1.2 without the unit axiom (as the new route claims) | generators `f = X ⊗ j`, `g = Y ⊗ j'`, `j`, `j'` trivial cofibrations | `Z ⊗ (X ⊗ j) ≅ (Z ⊗ X) ⊗ j`; `f □ g ≅ (X ⊗ Y) ⊗ (j □ j')`, `j □ j'` a trivial cofibration by the pushout-product axiom | only colimit preservation, symmetry and the pushout-product axiom used | none |
| Route of §4.3.1 without the unit axiom | pushout of monoids along the free map on `i`, `n`-th step | pushout of `X ⊗ (i □ … □ i) ⊗ …`: in the class of §4.1.1 by §4.1.2; no cofibrant replacement of the unit occurs | claim of the new route true | none |
| Locator (Hovey 1998, proof of Thm 3.1) | Hovey1998 lines 544–554 | reduction to `A = S`; `A`-mod has the pushout-product half, smallness and the monoid axiom, and not the unit half | supports the route as written | none |

The rows for the untouched statements stand as in the previous review, of `c25c312`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3.3 | ModelCategories §2.2.1 | yes, main | yes | Quillen equivalences (second assertion; unchanged) |

- Source locators checked against the text this round: 1 (Hovey 1998, proof of Thm 3.1), with Thm 3.1's statement and the remark before Prop. 2.9 on the unit.
- Library declarations opened at the pin: Tau Ceti `Mod.monoidalCategory` (`CategoryTheory/Monoidal/Mod/Tensor.lean`), `Mod.symmetricCategory` (`Symmetric.lean`), `Mod.monoidalClosed` (`Closed.lean`).
- Cross-roadmap citations resolved: 1 (the row above); the internal citations of the new route (§4.1.2, §4.2.1, §4.3.1) read at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` as the only warning (12 theorems); the file is unchanged since `c25c312`.
- Automatic checks: all passed (the bare `import Mathlib` is a note, not a remark). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the pull request's own folders and the family index.
- Pull request text: the title and the four bullets on this Part were compared with the folder's change since the commit that combined the approved folders (six *Needs:* lines of Layer 4 and the two proof routes; the two added theorems and the Tau Ceti import; "accessible" in the overview; the route of §4.3.3). Each is at this head and no other statement of the folder changed. The index gains entries 4 to 9, the longer introduction and three scope bullets, as described.
- Overlap check: read ModelCategories, WeakFactorizationSystems, ModelCategoryTheory (index, main and its open revision), InfinityCategoryFoundations, Straightening, AdjunctionsAndLocalizations, CartesianFibrations (open) as in the previous review; the change adds no object, so ownership is as recorded there: left Quillen bifunctors and gluing lemmas owned by Part ModelCategories and cited; monoidal, enriched and simplicial model categories owned here; the Kan–Quillen monoidal axiom shared with GeneralizedCohomology §G2.11 as "Scope and ownership" explains.
- Source independence: changed passages only; 1 passage compared with 1 source (Hovey 1998, proof of Thm 3.1), none shared beyond the names of the axioms; no layer added, removed or reordered, so the arrangement was not compared again; largest share Hovey, *Model Categories*, about 25 of 87 locators, text not readable.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra (2017) §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017), Thm 2.2.3; §5.2.4 extends Riehl (2017), Cor. 9.3. Rests on the sources read and the README.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators were not checked against the text (none is in the changed passage).
- Higher Algebra, Lemma 4.1.8.11: not opened again this round; the claim that §4.1.2 does not use the unit axiom was checked by the computation in the table, not against the source's proof.

Automatic checks set aside as false positives: the lead that fifteen declarations lost a section binder (their elaborated types keep every instance); the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this `Suggested.lean` declares it); two phantom declarations read from the words "whose" and "holds," at the start of docstring lines.

## Source issues

- none

## For the human reviewers

- Not tested: Hovey, *Model Categories* (1999) carries the largest share of the locators (about 25 of 87) and could not be read legally; wording and arrangement were not compared with its text.
- InfinityCategoryTheory (#2270, open) still cites "ModelCategoryTheory, Part SimplicialCategories" §1.2–§1.3 for monoidal and simplicial model categories (CartesianFibrations README lines 228, 1043); that Part is neither on main nor open, and Layers 2, 3 and 5 here state those objects.
- GeneralizedCohomology §G2.11 (main) plans the monoidal model axiom and filtered-colimit stability for its Kan–Quillen structure; §5.1.1 states them for every model structure with those cofibrations and fibrations; "Scope and ownership" explains why both are kept.
