# PKG-LimitsColimitsAndKanExtensions: package report

The package expands the accepted design (thirteen layers, 148 labels, no gaps) into
`packages/LimitsColimitsAndKanExtensions/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CT"`),
`additions.json` (`{"additions": []}`: the plan has no `gaps` entry and the package found no missing supplier
statement) and `sources.toml` (unchanged entries; `Suggested.lean` added to the `cited_for` of Kerodon and HTT, whose
locators its docstrings use). `design/plan.json` is unchanged.

The README keeps the design's text, order and labels. Every target, Check and worked example of the design stays. The
changes are: the cross-references to `Suggested.lean` at each headline, the review's five non-blocking notes, a
shorter last paragraph of the overview, the predicate form used by `Suggested.lean` for relative limit diagrams
(§3.2.1), three supplier-contract titles that had been cut off, and the new library and supplier names these need.

## Headline theorems

The design names nineteen headline theorems. Each is listed with what `Suggested.lean` does with it.

| § | headline | in `Suggested.lean` |
|---|---|---|
| 1.1.2 | Kerodon's morphism-space limits are the library's limit cones | stated in form (c): `exists_exhibitsLimit_iff_exists_isLimit`, with `ExhibitsLimit` (Kerodon Def. 7.1.1.1 through Tau Ceti's `SSet.mappingSpace.map` and `SSet.mappingSpace.comp`) and `constDiagram`. Forms (a), (b) not statable: the oriented fiber product `C ×⃗_{Fun(K, C)} {u}` and the collapse map `Δ[1] × K → K◁` are not at the pins |
| 2.2.1 | left adjoints preserve colimits, right adjoints limits | stated: `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction` (adjunctions in Mathlib's `SSet.QCat.bicategory`, every indexing universe `w`) |
| 4.1.1 | colimits in `Fun(B, C)` are levelwise | stated: `hasColimitsOfSize_ihom`, `hasLimitsOfSize_ihom` ((c)), `isColimit_iff_forall_isColimit_evalAt` ((b)), with `evalAt` |
| 5.2.2 | final maps preserve and detect colimits | not stated: its own form is about the final maps of InfinityCategoryFoundations §9.3.1 (contravariant model structure), absent at the pins; its form with Tau Ceti's `SSet.IsFinal` is EnhancedDerivedSheaves §E0.4's colimit characterization, on main, which the file does not restate |
| 5.3.1 | Theorem A | not stated, for the same two reasons (the `SSet.IsFinal` form is EnhancedDerivedSheaves §E0.4's Theorem A) |
| 6.6.3 | Kan extension is adjoint to restriction | stated in the right Kan extension form: `isLeftAdjoint_restriction` (restriction along any `δ` has a right adjoint when `D` has the limits indexed by Tau Ceti's `SSet.comma δ b = K_{b/}`). Not statable: the clause that the adjoint's values are Kan extensions along an arbitrary `δ` (Kerodon Def. 7.3.1.2 uses a transformation `F ∘ δ → F₀` composed with the coslice diagonal; the pins have only Tau Ceti's strict pointwise cones); along a full subcategory the description is §6.6.5 |
| 6.6.5 | universal property of the ∞-category of Kan extended functors | stated in full relative generality, right form (Kerodon Thm 7.3.6.14 dually): `exists_trivialFibration_relRightKanExtendedFunctors`, with `IsRelLimitDiagram`, `relRightKanExtendedFunctors`, `relRightKanExtendable`, `restrictionToPullback`; `U` an isofibration (`SSet.CategoricalFibration`), `C₀` any full subcategory (`SSet.fullEnhancedSubcategory`) |
| 8.1.3 | limits of spaces are section spaces | stated: existence, `hasLimitsOfSize_spaces`; the description through left fibrations is not statable (no covariant transport representations, Straightening §4.2) |
| 8.3.1 | colimits of spaces are Kan replacements of total spaces | stated: existence, `hasColimitsOfSize_spaces`; description not statable, as for 8.1.3 |
| 9.1.2 | limits in `QC` are cocartesian sections | stated: existence, `hasLimitsOfSize_catInfty`; description not statable, as for 8.1.3 |
| 9.2.1 | colimits in `QC` are localizations at cocartesian edges | stated: existence, `hasColimitsOfSize_catInfty`; description not statable, as for 8.1.3 |
| 10.1.2 | homotopy limits compute limits in `𝒮` and `QC` | not statable: no weighted nerve (CartesianFibrations §4.2.11) at the pins |
| 10.1.4 | homotopy limit diagrams are limit diagrams | not statable: no homotopy limits of strict diagrams |
| 10.2.1 | homotopy colimits compute colimits in `𝒮` | not statable: no `holim→` (CartesianFibrations §4.2.1) |
| 10.2.2 | localizations of `holim→` compute colimits in `QC` | not statable, as 10.2.1 |
| 11.2.1 | homotopy pullback squares of Kan complexes are pullback squares of `𝒮` | not statable: no homotopy pullback or pushout squares of Kan complexes (InfinityCategoryFoundations §2.1, §2.2) |
| 12.4.3 | colimits of spaces are strongly universal | stated for `SSet.spaces`: `isColimitDiagram_iff_isCartesianTransformation_spaces`, with `IsColimitDiagram`, `IsCartesianTransformation`, `atVertex`; the `𝒮_{<λ}` form not statable (no bounded ∞-categories of spaces) |
| 13.1.3 | functorial straightening `Fun(A, 𝒬) ≃ coCart(𝒜)` | not statable: no universal cocartesian fibration `𝒬` (Straightening Layer 6) |
| 13.4.1 | `𝒬` has small limits and colimits | not statable, as 13.1.3 |

`Suggested.lean` has 23 declarations: 13 theorems with `sorry` and 10 definitions with real bodies
(`constDiagram`, `ExhibitsLimit`, `IsRelLimitDiagram`, `evalAt`, `relRightKanExtendedFunctors`,
`restrictionToPullback`, `relRightKanExtendable`, `IsColimitDiagram`, `IsCartesianTransformation`, `atVertex`). No
`set_option`, no sorried data, no `variable` block (every binder is in its declaration's signature), first line
`module`, imports of nine individual modules (the list `#min_imports` normalized to).

Carrier choices worth recording. Adjunctions are Mathlib's `Bicategory.Adjunction` and `Bicategory.IsLeftAdjoint` in
`SSet.QCat.bicategory`, which AdjointFunctorsAndLocalizations §2.2.1 identifies with its adjunctions (its own
`Suggested.lean` states that comparison), so no adjunction notion is redefined. A relative limit diagram is the
trivial-fibration form of Kerodon's definition for inner fibrations: `SSet.slice.restrictionMap (join.inr Δ[0] K) U σ`
is a right fibration (`SSet.slice.rightFibration_restrictionMap`), so it is an equivalence exactly when it is a
trivial Kan fibration; the README's §3.2.1 says so and names the predicate. The pointwise cone of a relative right Kan
extension is Tau Ceti's tautological cone `SSet.comma.coneMap` followed by the functor. The trivial Kan fibration of
§6.6.5 is stated as the existence of a map `h` with `h ≫ B.ι = Fun′.ι ≫ restriction` and the right lifting property
against monomorphisms, so no proof obligation sits inside a definition.

## What the README could not support

Nothing. The README's statements are unchanged in generality except §11.4.1 (c), widened to arbitrary sequences (C01
below), and the Lean statements cover their README statements at the README's generality, except where the table above
says what is not statable.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

No removals. The sweep, by object:

- Pinned Tau Ceti: no declaration states preservation of limits by adjoints of quasicategories, colimits in
  `(ihom B).obj C`, completeness or cocompleteness of `SSet.spaces` or `SSet.catInfty` (the size classes are used only
  in `TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`), Kan extension adjunctions, relative limit diagrams or
  strong universality. `SSet.IsFinal` (Final.lean) says in its docstring that neither comparison with HTT's cofinal
  maps is proved. The library items the README already cites (limit cones, size classes, `SSet.comma`, pointwise cones,
  `SSet.IsPullbackSquare`, cocartesian sections, `SSet.IsLocalization`) stay cited in Scope and ownership.
- Pinned Mathlib: no limits of quasicategories; the bicategory `SSet.QCat.bicategory` and its adjunctions are used as
  carriers.
- Roadmaps on main: EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11 coincide with §5.2.2,
  §5.3.1, §9.1.2, §6.6.5 and parts of Layers 6, 9, 10 and 13, as the accepted design records (kept variants, each with
  its clause, in Scope and ownership). `Suggested.lean` keeps to that: it does not state the `SSet.IsFinal` forms of
  §5.2.2 and §5.3.1, which are §E0.4's, and states §6.6.5 in the design's variant (an isofibration `U`, over the whole
  fiber product `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)`), not §E3.1's form over one fixed functor `C → B`. A search on
  main (index at 63c92d6) for Kan extension adjoint to restriction, strong universality, Mather's cube theorems and
  functorial straightening finds nothing else on this subject (the matches are induction and restriction of
  representations).
- Open roadmap pull requests: the 40 sibling heads listed for this job contain AdjointFunctorsAndLocalizations (a
  supplier) and PresentableNCategories, StefanichRings, QuasicoherentSheavesOnPrestacks (consumers or neighbours, none
  owning these statements). Ownership against open pull requests was checked for the family pull request carrying
  InfinityCategoryFoundations, CartesianFibrations and Straightening (head `753287a`, unchanged since the design) and
  for AdjointFunctorsAndLocalizations (head `bd0b9dc`, unchanged), whose scopes assign this subject to this Part. The
  HTT-based family's LimitsAndKanExtensions (another author's open pull request, not in the merge order, not a supplier)
  states the same results in its own `Suggested.lean`: its `exists_isLimit_spaces`, `exists_isColimit_spaces`,
  `exists_isLimit_catInfty`, `exists_isColimit_catInfty` (with §8.1.3, §8.3.1, §9.1.2, §9.2.1 here),
  `exists_rlp_monomorphisms_leftKanExtensions_restrict` (the absolute left form of §6.6.5), `exists_isColimit_ihom` and
  `isColimit_iff_forall_isColimit_evalAt` (§4.1.1 here; the short name coincides, the fully qualified names differ:
  `TauCetiRoadmap.LimitsAndKanExtensions.*` there, `TauCetiRoadmap.LimitsColimitsAndKanExtensions.*` here), and
  `isCofinal_iff_isWeaklyContractible` (Theorem A, not stated here). This is the open question the accepted design put
  to the human reviewers (which family merges); the README's Scope paragraph on that family is unchanged. The small
  copresheaves pull request (SmallCopresheafKanExtensions) is about Kan extensions of set-valued copresheaves of
  ordinary categories and owns nothing here.

## The review's non-blocking notes

- C01 (§11.4.1 (c) for arbitrary sequences): applied. Statement now for a sequence `K(0) → K(1) → ⋯` with colimit
  `K`; the route reduces to an increasing union by factoring through monomorphisms followed by trivial Kan fibrations
  (InfinityCategoryFoundations §7.6.3 (d), (b)), filtered colimits of categorical equivalences
  (InfinityCategoryFoundations §13.3.7) and §5.1.1 with §5.2.3 (b). The parenthesis saying that Kerodon states it more
  generally is gone; the misprint note on Cor. 7.6.5.14 stays. *Needs:* gains §5.1.1, §5.2.3, InfinityCategoryFoundations
  §7.6.3, §13.3.7 (and loses §5.2.2, no longer used); both supplier sections were added to the supplier contracts and
  to Layer 11's Dependencies.
- C02 (§11.4.1 route cites §5.2.2 for an existence transfer): applied; the step is §5.2.3 (b), stated for `gᵒᵖ` and
  `gᵒᵖ ∘ θ`, with the comparison map named `θ`.
- C03 (`coCart(𝒜)` not replete): applied in §13.1.1 by the first of the two repairs offered (objects isomorphic in
  `H_𝒜` to a pair whose functor is a cocartesian fibration, morphisms tested after replacement, independent of the
  replacement by Part CartesianFibrations §6.3.5, which was added to the *Needs:* line). New Check with the review's
  instance `A = J`, `(Δ[0], {0} → J) ≅ (J, id)`. §13.2.1 now says that the restricted right adjoint takes values in
  `coCart(𝒜)` because it is replete and base change preserves cocartesian edges (Part CartesianFibrations §1.3.3, added
  to *Needs:*), and that the slices are read on `H_𝒜`, `H_ℬ` through §13.1.1.
- N01 (`u_!` for two functors in §13.2): applied; postcomposition on slices is `Σ_u`, and `u_!` is left Kan extension
  only.
- N02 (sharper Check for §2.1.4): applied; the Check adds `K = ∂Δ[1]` (`0`-connective, not `1`-connective) for the
  discrete `X = {a, b}`: `X ×_X X` has two points, `X × X` four.

## Other README corrections

- Overview: the last paragraph listed the library's carriers (an inventory the overview should not carry); it now
  names them in one clause. The overview is about 500 words; the sentence on universes it repeated from Conventions is dropped there.
- Every "This is a headline of `Suggested.lean`" now says what `Suggested.lean` does with it (the Lean names, or not
  stated and what the pins lack). The sentence of §8.3.5 calling it "part of the headline on cofinality" is gone:
  §8.3.5 is not among the nineteen headlines.
- §6.6.3 now states the right Kan extension form in words (the design said only "Dually right Kan extension is right
  adjoint to restriction"), with its hypothesis on `K_{C/}`-indexed limits, since `Suggested.lean` states that form.
- §6.6.5 states the right form in words, for the same reason.
- §3.2.1 gains an API bullet: for an inner fibration `U` the map of slices is Tau Ceti's `SSet.slice.restrictionMap`,
  a right fibration, so a `U`-limit diagram is one for which it is a trivial Kan fibration (the predicate
  `IsRelLimitDiagram`).
- §1.1.1, §12.1.1, §12.4.3 name the definitions `Suggested.lean` uses for them.
- Conventions: adjunctions are those of AdjointFunctorsAndLocalizations §2.1.2, equivalently of `SSet.QCat.bicategory`
  (its §2.2.1).
- Supplier contracts: the titles of InfinityCategoryFoundations §8.2.4 and §8.2.24 and CartesianFibrations §1.3.18
  were cut off mid-sentence; they are written out. New entries: InfinityCategoryFoundations §7.6.3, §13.3.7;
  AdjointFunctorsAndLocalizations §2.2.1; Mathlib's bicategory adjunctions and the internal-hom maps; Tau Ceti's
  morphism-space maps and the carriers of `Suggested.lean`.

## Supplier citations of the changed sections

Read at the heads named above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1, §6.6.3, Conventions | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes: adjunctions are adjunctions of `SSet.QCat.bicategory`, and `F` has a right adjoint iff `Bicategory.IsLeftAdjoint F` | |
| §3.2.1 | InfinityCategoryFoundations §5.6.4 | yes | yes: the maps from a slice of an inner fibration to the slice of its base are right fibrations | with Tau Ceti `SSet.slice.rightFibration_restrictionMap` (`[InnerFibration p] [Mono i]`) |
| §3.2.1 | InfinityCategoryFoundations §7.3 | yes | yes: an isofibration that is an equivalence is a trivial Kan fibration | as already used by §1.1.4 |
| §11.4.1 | InfinityCategoryFoundations §7.6.3 | yes | yes: (d) factorization as a monomorphism followed by a trivial Kan fibration; (b) trivial Kan fibrations are categorical equivalences | |
| §11.4.1 | InfinityCategoryFoundations §13.3.7 | yes | yes: categorical equivalences are closed under filtered colimits | |
| §13.1.1 | CartesianFibrations §6.3.5 | yes | yes: an equivalence of cocartesian fibrations over `C` carries cocartesian edges to cocartesian edges | |
| §13.2.1 | CartesianFibrations §1.3.3 | yes | yes: cocartesian fibrations are stable under base change, with their cocartesian edges | |

## Adversarial pass

One row per statement written or changed; the README's unchanged statements rest on the five design reviews.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `ExhibitsLimit` (§1.1.1) | `K = ∅`; `K = Δ[0]`, `u = Z`; `C = Δ[1]`, `Y = 0`, `u = 1` | `Fun(∅, C)` is a point, so the condition is `Hom_C(X, Y) → ∗` a weak equivalence for all `X`, that is `Y` final; for `K = Δ[0]` postcomposition `Hom(X, Y) → Hom(X, Z)` with `α`, an equivalence for all `X` iff `α` invertible; in `Δ[1]`, `X = 1`: `Hom(1, 0) = ∅ → Hom(1, 1) = ∗` not an equivalence | agrees with Kerodon Ex. 7.1.1.5–7.1.1.6; precomposition (the wrong variance) would test `Hom(Y, X)` and accept `0 → 1` at `X = 0` | none |
| `exists_exhibitsLimit_iff_exists_isLimit` (§1.1.2 (c)) | `K = ∅` in `Δ[1]`, `Y = 1` and `Y = 0` | `slice ∅ ≅ C` (`SSet.slice.isIso_π`); `1` terminal, `0` not (no edge `1 → 0`); left side true for `1`, false for `0` | both sides agree | none |
| `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction` (§2.2.1) | ceiling `ℝ → ℤ` left adjoint to `ℤ ⊆ ℝ`; `C = ∅` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉` (colimit preserved); `inf ⌈1/n⌉ = 1 ≠ 0` (limit not preserved, as the left-adjoint statement allows); `F : ∅ → D` with a right adjoint forces `D = ∅` | holds; the README Check pins the direction | none |
| N02 Check (§2.1.4) | `𝒮`, `X = {a, b}`, `K = ∂Δ[1]` | product of `id_X` with itself in `𝒮_{/X}`: `X ×_X X = X`, 2 points; product of images in `𝒮`: `X × X`, 4 points | the forgetful functor fails to preserve it, as (b) allows (K not connected) | Check added |
| `IsRelLimitDiagram` (§3.2.1) | `U : D → Δ[0]`; `K = ∅`; `U = id` | slices of `Δ[0]` are points, so the map is `D_{/σ} → D_{/σ|K}`, trivial iff `σ` is a limit diagram (§1.1.4 (2)); for `K = ∅`, `D_{/Y} → D ×_E E_{/UY}` trivial iff `Y` is `U`-final (§3.1.4 (b)); for `U = id` the map is `D_{/σ} → D_{/σ}`, an isomorphism, so every diagram is a `U`-limit diagram | agrees with §3.2.1's API (fully faithful `U`); for non-inner `U` the predicate is stronger than Kerodon's, and the docstring restricts the comparison to inner `U` | API bullet added |
| `evalAt` | `B = Δ[0]` | `lift (const ∗) 𝟙 ≫ ev` is `Fun(Δ[0], C) ≅ C` | holds | none |
| `hasColimitsOfSize_ihom`, `hasLimitsOfSize_ihom` (§4.1.1 (c)) | `B = ∅`; `B = Δ[0]` | `Fun(∅, C)` terminal, every cocone a colimit; `Fun(Δ[0], C) ≅ C` | holds | none |
| `isColimit_iff_forall_isColimit_evalAt` (§4.1.1 (b)) | `B = ∅`; `B = Δ[0]` | `B = ∅`: hypothesis vacuous, every cocone in the terminal `Fun(∅, C)` is a colimit and the right side is an empty conjunction; `B = Δ[0]`: both sides say the same through `Fun(Δ[0], C) ≅ C` | holds; without the hypothesis a colimit need not be levelwise (Kerodon Warning 7.1.8.16), which is why it is a hypothesis | none |
| `isLeftAdjoint_restriction` (§6.6.3) | `δ : {0} → Δ[1]`; `K = ∅`; `D = Δ[0] ⊔ Δ[0]` | `K_{0/}` a point, `K_{1/} = ∅`: hypothesis = `D` has a final object, adjoint `X ↦ (X → ∗)`; `K = ∅`: hypothesis = final object, adjoint picks the constant functor at it; for `D = Δ[0] ⊔ Δ[0]` the hypothesis fails while `ev₀` is an isomorphism with a right adjoint | holds; hypothesis sufficient, not necessary, as the README Check says | none |
| `exists_trivialFibration_relRightKanExtendedFunctors` (§6.6.5) | `P` always true; `P` always false | `C₀ = C`: every `F` is in `Fun′` (the cone at `b` has the initial object `(b, id)` and `σ = coneMap ≫ F` solves every problem), the pullback is `Fun(C, D)` and the map an isomorphism; `C₀ = ∅`: the comma objects are empty, `Fun′` = functors with `U`-final values, `B` = functors `C → E` with values lifting to `U`-final objects, and the map is `F ↦ U ∘ F` | both trivial Kan fibrations, as Kerodon's `C₀ = ∅` case of §6.5.1 dually says | none |
| `hasLimitsOfSize_spaces`, `hasColimitsOfSize_spaces` (§8.1.3, §8.3.1) | `K = ∅`; `K = ∂Δ[1]` | final object `Δ[0]`, initial the empty Kan complex; product `X × Y`, coproduct `X ⊔ Y` | holds | none |
| `hasLimitsOfSize_catInfty`, `hasColimitsOfSize_catInfty` (§9.1.2, §9.2.1) | `K = ∅`; pushout `Δ[1] ← Δ[0] → Δ[1]` end to start | final `Δ[0]`, initial `∅`; pushout `Δ[2]` (`Λ[2, 1] ⊆ Δ[2]` inner anodyne), not the simplicial-set pushout | holds | none |
| `IsCartesianTransformation`, `atVertex` (§12.1.1) | orientation for `γ : Δ[1] × K → C`, `e : x → y` | square `(s, t) ↦ γ(s, e(t))`: cone point `σ(0, 0) = G(x)`, cospan `σ(1, 0) = F(x) → σ(1, 1) = F(y) ← σ(0, 1) = G(y)` | Kerodon's square (7.83), with `G = γ|{0}` the source | none |
| `isColimitDiagram_iff_isCartesianTransformation_spaces` (§12.4.3) | `K = ∅`; `K = ∂Δ[1]`; `B(ℤ/2)` | `K = ∅`: `F̄` initial (`∅`), `γ : G(∗) → ∅` forces `G(∗) = ∅`, both sides true; `∂Δ[1]`: cartesian iff `G(a) = G(∗) ×_X F(a)` with `X = F(a) ⊔ F(b)`, and `(G(a) ⊔ G(b)) ×_X F(a) = G(a)` since insertions are monomorphisms and disjoint; free action of `ℤ/2` on `{a, b}` over the trivial one: colimits `Δ[0]` and `B(ℤ/2)`, square a pullback (homotopy fiber `ℤ/2`) | holds; in `N(Set)` the same square fails (README Check), which the `𝒮`-only statement allows | none |
| §11.4.1 (c), general sequences (C01) | constant `Δ[1] → Δ[0] → Δ[0] → ⋯`, `g = Y`; all `K(n) = ∅`; `K(n) = sk_n Δ[2]` | `X(0) = Y`, `X(n) = Y`, limit `Y` = limit of the one-point diagram; tower of final objects; `X(n) = g(0)` for `n ≥ 2` | holds | statement widened |
| §11.4.1 route (C01, C02) | `K(n) → K(n + 1)` not monomorphisms | `K′(0) = K(0)`, `K′(n) → K′(n + 1) → K(n + 1)` factorization exists (§7.6.3 (d)); `⋃ K′(n) → K` a sequential colimit of categorical equivalences, hence one (§13.3.7), hence left cofinal (§5.1.1), so §5.2.3 (b) transfers existence and values | route sound | route rewritten |
| §13.1.1, `coCart(𝒜)` replete (C03) | `A = J`, `(Δ[0], {0} → J)` and `(J, id)` | `{0} → J` an equivalence over `J`, so isomorphic in `H_𝒥`; `0 → 1` has no lift to `Δ[0]`, so `{0} → J` is not a cocartesian fibration; the pair is in `coCart(𝒥)` | the non-replete reading would exclude it | definition and Check |
| §13.1.1 Check, `A = Δ[0]` and non-full | `A = Δ[0]`; diagonal `Δ[1] → Δ[1] × Δ[1]` | every functor to a point is a cocartesian fibration; `(0, 0) → (1, 1)` is not cocartesian for the second projection | unchanged by C03 | none |
| §13.2.1 (C03, N01) | `u = id_A`; `u : Δ[0] → BG` | `Σ_{id}` the identity, right adjoint the identity, base change the identity; base change along `Δ[0] → BG` forgets the action, values cocartesian fibrations over `Δ[0]` | holds; `Σ_u` and `u_!` now distinct | wording |
| supplier titles §8.2.4, §8.2.24, §1.3.18 | read at the head | the sections say: homotopy cartesian in `(SSet, J)`; `Fun(−, C)` gives a categorical pullback; lifting against categorical anodyne extensions | paraphrases agree | completed |

## Elaboration

`lake env lean packages/LimitsColimitsAndKanExtensions/Suggested.lean`, run from the content repository, after building
the Tau Ceti module `TauCeti.AlgebraicTopology.Quasicategory.Stable` (its object file was missing; built with
`lake build` of that module): no errors, exactly 13 warnings, each `declaration uses 'sorry'` (lines 113, 124, 131,
154, 161, 169, 184, 236, 249, 254, 261, 266, 292; one per theorem), and no other message.

Mechanical binder check: a scratch copy of the file with `#check @name` for all 23 declarations was elaborated (and
once with universe printing). Each elaborated type matches its README statement: `ExhibitsLimit` carries
`[C.Quasicategory]`; the theorems carry `[Quasicategory C]`, `[Quasicategory D]`, `[Quasicategory E]` and
`[CategoricalFibration U]` in their own signatures; `hasLimitsOfSize_spaces` is `SSet.HasLimitsOfSize.{u, u + 1}
SSet.spaces.{u}` (diagrams indexed by `u`-small simplicial sets); the adjunction theorems are universe-polymorphic in
the indexing universe `w` over `QCat.{max w u}`; the §12.4.3 diagram is indexed by `SSet.uliftFunctor.{u + 1}.obj K`
for `K : SSet.{u}`. Nothing changed after the check. A separate scratch file checked by `#check` every library name
the README adds (`SSet.QCat.bicategory`, `CategoryTheory.Bicategory.IsLeftAdjoint`, `CategoryTheory.ihom.ev`,
`SSet.slice.restrictionMap`, `SSet.slice.rightFibration_restrictionMap`, `SSet.CategoricalFibration`,
`SSet.fullEnhancedSubcategory`, `SSet.comma.coneMap`, `SSet.mappingSpace.map`, `SSet.mappingSpace.comp`,
`SSet.mappingSpace.obj₀Equiv`, `SSet.ihomObj₀Equiv`, `SSet.coslice.objEquiv`, `SSet.IsWeakHomotopyEquivalence` and the
rest): all exist at the pins.

## Checks run

Dependency check (the command of the brief):

    depcheck: 38 roadmaps, 167 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line; the merge order lists this roadmap (line 471 of the board's order file).

Full gate on a scratch copy of the three folder files:

    gate LimitsColimitsAndKanExtensions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The one failure is the scratch copy's missing git repository. The worker's supplier-additions check on the package
reports no problem. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## Sources

No new work is cited. All four works in `sources.toml` are certified and were used through the worker's extractions;
the Kerodon statements behind the new Lean docstrings were read at their numbers (Def. 7.1.6.1 at Kerodon line 55865,
Prop. 7.1.5.16 at 55736, Def. 7.3.2.1 at 58267, Cor. 7.3.6.3–7.3.6.4 at 59271–59283, Thm 7.3.6.14 at 59508,
Cor. 7.3.6.15 at 59554, Prop. 7.1.8.2–7.1.8.3 at 56362–56380, Cor. 7.1.4.28 at 55498, Def. 7.7.1.1 at 66419,
Thm 7.7.0.4 at 66320, Thm 7.7.6.1 at 67709, Ex. 3.5.1.7–3.5.1.8 at 20268–20269 for the connectivity conventions of
N02). No `needs-references.toml` was written.

## Untrusted text

Nothing in the reviews, the supplier READMEs or the sources asked for anything outside this job.
