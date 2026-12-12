# Review of SporadicOrders (pull request #5319 at 54e27d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `9998ec0`, and a first reading of the title and description as they now stand. The three remarks of the previous review on §1.3 are repaired, and the two theorems of §1.3 now stated in `Suggested.lean` say what the README says: the order 10200960 and the table of fixed letters were recomputed and hold, and neither statement closes in one tactic. There are no findings. There are three small corrections (one on the description, two carried over on untouched text) and one format note; none blocks. One fact is left for the human reviewers.

## C01 — The description's list of changed files leaves out the `Suggested.lean` of QWittVectors

The paragraph beginning "Ten README files, and the `Suggested.lean` of SporadicOrders" goes on to name the `Suggested.lean` of BelyiMaps and of K3SurfacesAndSymplecticBoundedness, so it reads as the list of Lean files the pull request changes. The change against `main` has a fourth: `TauCetiRoadmap/QWittVectors/Suggested.lean` (84 changed lines), which only the note on QWittVectors describes. One sentence there would do: "The `Suggested.lean` of QWittVectors changes as well: it drops one restatement and states three more headlines (see the notes)."

What the description says of SporadicOrders is true at this head: §1.3 as the new unit, the two theorems `card_stabilizer_M24` and `card_fixedBy_stabilizer_M24` in `Suggested.lean`, the clauses in the overview and in Scope and ownership, the K3 contract's Tau Ceti names, and the scope of FiniteTwoTransitiveGroups' citation.

## C02 — Untouched text, §2.2 (lines 472–474): the route omits the two lemmas that carry the closure through the homomorphism

Carried over from the previous review. The route says the range is the closure of the `τᵢ` "by `PresentedGroup.toGroup.of` and `PresentedGroup.closure_range_of`". That step also needs `MonoidHom.range_eq_map` and `MonoidHom.map_closure`, both in Mathlib at the pin. Name them in the route, on its *Needs:* line and in the Layer 2 Dependencies, in a separate pull request.

## C03 — Untouched text, §§1.1, 1.2, 2.2: Tau Ceti at the pin proves the twenty order and surjection theorems, and the roadmap does not say so

Carried over from the previous review. `TauCeti.Sporadic.card_<Name>` and `TauCeti.Sporadic.exists_surjective_<Name>` exist for all ten names at the pinned Tau Ceti, but the items carry no *In Tau Ceti:* line and `Suggested.lean` restates all twenty with `sorry`. In a separate pull request: name them on *In Tau Ceti:* lines under 1.1, 1.2 and 2.2, and either drop the twenty restatements or keep them as the transfer from Tau Ceti's carriers to the file's. The two new theorems of §1.3 are not affected: the pinned Tau Ceti has no statement about a letter stabilizer of `M24`.

## N01 — §1.3 still does not list all of its inputs

The *Needs:* line (lines 387–392) gained `TauCeti.Sporadic.M24_def` but still omits four Mathlib lemmas the route uses: `orderOf_dvd_natCard`, `orderOf_pow_orderOf_div`, `MulAction.stabilizer_smul_eq_stabilizer_map_conj` and `Subgroup.orderOf_coe`. The Layer 1 Dependencies (line 426) and "From Tau Ceti" (line 594) name neither `TauCeti.Sporadic.M24_def` nor `TauCeti.Sporadic.M24.isPretransitive`.

## Previous findings

The previous review, of `9998ec0`, had no findings; its small corrections and its format note are accounted for here.

- C01 — repaired: step 1 now reads "The carrier `M24` of 1.1 is Tau Ceti's `TauCeti.Sporadic.M24`: both are the closure of the same two permutations (`TauCeti.Sporadic.M24_def`)", and the *Needs:* line names `M24_def`.
- C02 — repaired: `Suggested.lean` declares `card_stabilizer_M24` and `card_fixedBy_stabilizer_M24`, §1.3 names them, the module docstring and the overview's guide to Layer 1 each have a clause on §1.3.
- C03 — repaired: "The stabilizer is not compared here with the 23-point carrier `M23` of 1.1; its consumer does not need that comparison."
- C04 — not repaired (untouched text, offered for a separate pull request): C02 above.
- C05 — not repaired (untouched text, offered for a separate pull request): C03 above.
- N01 — not repaired: N01 above.

## Verified sound

Head `54e27d9`, merge base `d39b787`. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`. Products are Mathlib's, `(σ * τ) x = σ (τ x)`; letters are `0, …, 23`. All values were computed in this review.

| Statement | Instances tried | Values computed (README / Lean / computed) | Result |
| --- | --- | --- | --- |
| `card_stabilizer_M24` | `x = 0, 7, 23`; stabilizer chain of `⟨a, b⟩` from each letter | README and Lean 10200960; basic orbits 24·23·22·21·20·16·3 = 244823040; /24 = 10200960 = 2⁷·3²·5·7·11·23 for all three | holds |
| `card_fixedBy_stabilizer_M24` | 300000 random elements of each of the stabilizers of 0, 7, 23 | pairs (order, fixed letters) seen: (2,8),(3,6),(4,4),(5,4),(6,2),(7,3),(8,2),(11,2),(14,1),(15,1),(23,1); none off the table | holds |
| same, README against Lean | the twelve columns of the table, the twelve pairs of the finset | 1→24, 2→8, 3→6, 4→4, 5→4, 6→2, 7→3, 8→2, 11→2, 14→1, 15→1, 23→1 on both sides | agree |
| same, identity element | `g = 1` in the stabilizer of 0 | `orderOf 1 = 1`, 24 fixed letters: the pair (1, 24) of the finset; elaborated | holds |
| same, order of `g` | `g` in the stabilizer, as an element of the subgroup and as a permutation | `orderOf g = orderOf ((g : M24) : Equiv.Perm (Fin 24))` closes by `simp`: the Lean order is the README's | agree |
| same, wrong variant: no stabilizer hypothesis | `a` | `a`: order 2, 0 fixed letters; the table gives 8 at order 2, so the binder `g : MulAction.stabilizer M24 x` is needed | pinned |
| Step 1, carrier identity | `Suggested.lean`'s two generators against `TauCeti.Sporadic.M24.a`, `.b` | both equalities by `decide +kernel`; closure = `TauCeti.Sporadic.M24` by `M24_def`; elaborates | holds |
| Check `a * b` (cited by step 1's convention) | direct | order 23, fixes {0} | holds |

The rows of the previous review, of `9998ec0`, for the untouched statements (steps 2–4, the other Checks, the class counts, the twenty headline theorems) stand as in that review.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 step 1 and *Needs:* | Tau Ceti `TauCeti.Sporadic.M24_def` | yes, `TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean` | yes: `M24 = Subgroup.closure {M24.a, M24.b}` | a library declaration, not a roadmap |
| §1.3 step 1 and *Needs:* | Tau Ceti `TauCeti.Sporadic.M24.isPretransitive` | yes, same file | yes, for Tau Ceti's carrier, equal to 1.1's | as above |
| Downstream consumers | K3SurfacesAndSymplecticBoundedness §§6.10, 6.11 | yes, at this head (README lines 923, 937, contract line 1434) | yes: both *Needs:* lines cite §1.3 | a consumer, not a supplier; the changed passages cite no other roadmap |

- The change since `9998ec0`: README 13 insertions and 9 deletions in the overview and §1.3; `Suggested.lean` two theorems and three docstring lines. No heading, layer or declaration removed; the sentence citing CFSGBasicProperties P1 is gone, so §1.3 cites no other roadmap.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, 22 `sorry` warnings and nothing else. `#check @card_stabilizer_M24` and `#check @card_fixedBy_stabilizer_M24` print the types written in the file; both take `x` and `g` as explicit binders and use no section variable.
- One-tactic probe on a copy: `simp`, `decide` and `rfl` do not close `card_stabilizer_M24`; `simp` leaves `card_fixedBy_stabilizer_M24` as a twelve-way disjunction. Neither is padding.
- Library declarations opened at the pins: `TauCeti.Sporadic.M24`, `M24.a`, `M24.b`, `M24_def`, `M24.isPretransitive` (`PermutationModel.lean`), `card_M24` (`…/TwentyFour/Order.lean`). The number 10200960 occurs in the pinned Tau Ceti only for the 23-point `M23`.
- Cross-roadmap citations resolved: K3SurfacesAndSymplecticBoundedness §§6.10, 6.11 and its SporadicOrders contract at this head; FiniteTwoTransitiveGroups on main cites "SporadicOrders Layers 0 and 1" in its *Needs:* lines (README lines 1173, 1205, 1249, 1268), as the description says.
- Automatic checks: all pass on this head. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changed outside the pull request's own ten folders.
- Seeded sample: 1.3 falls in the change and was recomputed (it cites no source); 0.1–0.3, 1.1, 1.2, 2.1, 2.2 are untouched.
- Pull request text: title and description read against the change of this folder and against the diffstat of the pull request; one omission (C01). Overlaps: #5417 also changes this folder and merges cleanly with this head.

Overlap check: read CFSGBasicProperties, FiniteTwoTransitiveGroups, CFSGStatement; nothing shared. The letter stabilizer of `M24` and its table are stated nowhere else on main, at the open heads or in the pinned Tau Ceti.

Source independence: changed passages only; 5 passages (the overview clause, the two named bullets of §1.3, the comparison sentence, step 1, the two docstrings) compared with 2 sources (the Tau Ceti `M24` module docstrings and the consumer's contract), none shared; §1.3 cites no source; largest share [atlas]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–2 check that the sporadic presentations used for the classification of finite simple groups do not collapse (CFSGBasicProperties). §1.3 is the permutation character of M₂₃ on 24 letters that Mukai (1988) uses to bound symplectic automorphism groups of K3 surfaces. Basis: the README's overview and consumers, and the consumer's README.

## Not verifiable

- Mukai, Invent. Math. 94 (1988), (0.2), the consumer's source for the same table: not read; §1.3 cites no source and its table was verified by computation.
- Seress §4.1 and Dixon–Mortimer Theorem 1.4A (untouched passages): paywalled, not read.

Automatic checks set aside as false positives: a run of the checks from this folder reports the other folders of this pull request (BelyiMaps, DGAInfinity, DeformationAndDerivedPatchingAlgebraPartII, DerivedModuleAlgebra, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors) as changes outside the folder that are not supplier additions. They are this pull request's own folders, each with its own review, so nothing is wrong in SporadicOrders.

## Source issues

- none

## For the human reviewers

- The generated `TauCetiRoadmap/SporadicOrders/STATUS.md` records Layers 0–2 as done, with all twenty end theorems in `TauCeti.Sporadic`. §1.3 adds the roadmap's only open target, inside Layer 1, now with two `sorry` statements in `Suggested.lean`.
