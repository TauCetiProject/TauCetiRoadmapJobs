# FIX-PKG-LimitsColimitsAndKanExtensions~2

This round repairs the review REV-PKG-LimitsColimitsAndKanExtensions of the package. The review has one finding, F01
(its adversarial table calls it R01), four small corrections (C01–C04) and three format notes (N01–N03). All eight
are applied; none is disputed. Only `packages/LimitsColimitsAndKanExtensions/README.md` changes. `Suggested.lean`,
`sources.toml`, `metadata.toml`, `design/plan.json` and `additions.json` (`{"additions": []}`) are unchanged: no
declaration's statement, name or binder is affected.

## F01 (P2) — applied

§12.2.2: the last equivalence, stated of `F̄`, becomes its own sentence: given `β : F̄′ → F̄` (`C` with pullbacks),
`F̄′` is a weak colimit diagram iff restriction of morphism spaces into `G` is a homotopy equivalence for every
cartesian `G → F̄`. Route and *Needs:* extended (§12.1.1, InfinityCategoryFoundations §10.3.9); the review's instance
is a new Check; §12.2.3's route repointed.

## C01 (small correction) — applied

`CategoryTheory.MonoidalClosed.ihom` → `CategoryTheory.ihom` in all four places: the *Needs:* lines of §1.1.1, §4.1.1
and §13.1.2, and the first bullet of "From Mathlib". No other occurrence in the README or `Suggested.lean`.

## C02 (small correction) — applied

Route of §6.2.3: "(Part CartesianFibrations §3.2.11)" → "(Part CartesianFibrations §3.2.15, with §3.2.12)". The
*Needs:* line already cites §3.2 as a whole.

## C03 (small correction) — applied

Added to "Exact supplier contracts": Part InfinityCategoryFoundations §1.0.10, §8.3.3, §11.3.8; Part
CartesianFibrations §3.2.12, §3.2.15 (replacing the misdirected §3.2.11, per C02); Part Straightening §6.1.1;
AdjointFunctorsAndLocalizations §8.1.4. Each bullet uses the supplier's own title, in numerical order in its list.

## C04 (small correction) — applied

Overview, first headline bullet: "a map is final exactly when restriction along it carries colimit diagrams to
colimit diagrams" → "a map into an ∞-category is final exactly when …", matching §8.3.5 (`F : C′ → C`, `C` an
∞-category).

## N01 (format note) — applied

Contract line for AdjointFunctorsAndLocalizations §2.2.1: `Bicategory.IsLeftAdjoint` →
`CategoryTheory.Bicategory.IsLeftAdjoint`. `Suggested.lean` writes `Bicategory.IsLeftAdjoint` under
`open CategoryTheory`, which elaborates to the same constant; it is unchanged.

## N02 (format note) — applied

Route of §10.3.1 (b): "follows from §10.2.2 (2)" → "follows from the characterization in §10.2.2 of categorical
colimit diagrams by the categorical limit diagrams `C ↦ Fun(F̄(C), D)`".

## N03 (format note) — applied

Scope and ownership: "The index … and its Parts … refer to this roadmap as the planned fifth Part
LimitsAndKanExtensions; the roadmap of that name …" → "It is the InfinityCategoryTheory family's Part on limits and
Kan extensions; the roadmap LimitsAndKanExtensions of the HTT-based family, below, is a different text. The family
assigns to this Part …".

## Evidence and pattern sweep

- **F01, verified.** Kerodon, Cor. 7.7.2.30 (tag 05U8; Kerodon line 66961): fixed `β : F′ → F`, the condition over all
  cartesian `γ : G → F` characterizes `F′`. The review's instance refutes the old sentence: `C = N(Set)`, `K = ∅`,
  `F̄ = {∗}`, `F̄′ = ∅`: both morphism spaces are points, yet `id_{∗}` is final, not initial, in `Set_{/∗} ≅ Set`. The
  new route follows the proof (Kerodon lines 66968–66996): reduce to constant `F̄` and `G` (Var. 7.7.1.14, this README
  §12.1.1), pass to `C ×⃗_C {F̄(1)}` (Cor. 4.6.4.20, which is Part InfinityCategoryFoundations §10.3.9), and apply the
  morphism-space criterion (Cor. 7.1.6.20, this README §3.2.5) and Cor. 7.7.2.28 (the first statements of §12.2.2).
  *Needs:* of §12.2.2 gains §12.1.1 and Part InfinityCategoryFoundations §10.3.9: no new supplier, and no cycle
  (§12.1.1 needs only §11.2.2).
- **F01, pattern.** Every other mention of weak colimit diagrams or §12.2.2 was read (§12.2.3, §12.3.1); none repeats
  the confusion. §12.2.3's route said "§12.2.1 and §12.2.2, with the morphism spaces of `Fun(K, C)^{Cart}_{/F}`", which
  the review says inherited it. It now spells out Kerodon's proof of Cor. 7.7.2.31 (lines 67002–67007): descent is
  full faithfulness on the morphism spaces between cartesian `F̄′ → F̄` and `G → F̄`, and for fixed `F̄′` that is the
  repaired criterion. `Suggested.lean` states nothing of §12.2.
- **C01.** Pinned Mathlib `Mathlib/CategoryTheory/Monoidal/Closed/Basic.lean`: `def ihom` at line 77 in
  `namespace CategoryTheory`; `namespace MonoidalClosed` opens only at line 144 (`curry`, `pre`). A scratch
  `#check @CategoryTheory.MonoidalClosed.ihom` reports "Unknown constant"; `#check @CategoryTheory.ihom` resolves.
- **C02.** At the supplier's head, Part CartesianFibrations §3.2.11 is the cartesian statement (`C ⋆_C D → Δ[1]` a
  cartesian fibration, contravariant transport); §3.2.15 gives, for a cocartesian `U : M → Δ[1]` with transport `F`,
  the zigzag of categorical equivalences `C ⋆_D D ← (C × Δ[1]) ⊔_{C × {1}} D → M` over `Δ[1]` "together with
  §3.2.12". That is what §6.2.3 uses.
- **C03.** A script compared every `§` citation of a supplier in the layers with the contract lists. After the edit
  the only cited numbers absent from the lists are whole sections already covered by their listed subsections (ICF
  §8.3, §9.3, §10.3; CF §1.2, §4.2; and so on). Two more are not supplier uses: the format example "Part
  CartesianFibrations §3.2.11" in Conventions, and ModelCategoryTheory, Part KanQuillen §3.5.2, §3.5.3, named in Scope
  as neighbours that consume nothing. The six sections were read at their heads: ICF §1.0.10 (nerve and functor
  categories), §8.3.3 (well-founded isofibrant diagrams and towers), §11.3.8 (final objects form an empty or
  contractible Kan complex); Straightening §6.1.1 (maps with small fibers); AdjointFunctorsAndLocalizations §8.1.4
  (localization at all edges ⇔ Kan target and weak homotopy equivalence).
- **C04.** §8.3.5 is stated for `F : C′ → C` with `C` an ∞-category (Kerodon, Prop. 7.4.3.11). The overview's other
  clauses already carry their hypotheses ("`D` an ∞-category" for Theorem A).
- **N01.** `#check @CategoryTheory.Bicategory.IsLeftAdjoint` resolves at the pin.
- **N02.** §10.2.2 numbers no clauses; its second equivalence is the one through `C ↦ Fun(F̄(C), D)`.
- **N03, pattern.** The other dated wording found is "The planned Part YonedaEmbedding/AccessibleAndPresentable of the
  family index would use …" (Downstream consumers) and "Boundaries with the planned later Parts of the family index"
  (Scope). These describe roadmaps that do not exist yet as index entries, which is accurate. They were left as they
  are, because rewording them would claim consumers that do not exist (see below).

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.2.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | `C_{/X} → C ×⃗_C {X}` is an equivalence (Kerodon Cor. 4.6.4.20 among its locators) |
| §6.2.3 | Part CartesianFibrations §3.2.15 | yes | yes | cocartesian fibration over `Δ[1]` linked to the relative join of its transport by categorical equivalences over `Δ[1]` |
| §6.2.3 | Part CartesianFibrations §3.2.12 | yes | yes | the relative join is a model of the mapping cylinder |

The suppliers were read at the heads of the open pull requests that carry them (InfinityCategoryFoundations,
CartesianFibrations, Straightening, AdjointFunctorsAndLocalizations). No new supplier roadmap is cited.

## Checks run

- **Elaboration** (`lake env lean packages/LimitsColimitsAndKanExtensions/Suggested.lean` from the content checkout,
  1.6 s): 13 warnings `declaration uses 'sorry'` (lines 113, 124, 131, 154, 161, 169, 184, 236, 249, 254, 261, 266,
  292). No errors and no other messages. The file is unchanged.
- **`#check` pass.** A scratch copy of `Suggested.lean` with `#check @name` for all 23 declarations, plus the library
  names of C01 and N01, was elaborated once. The 23 elaborated types are those the worker recorded before this round: no binder
  is lost, and each type agrees with its README statement. `isLeftAdjoint_restriction` carries
  `[Quasicategory C] [Quasicategory D]`; `exists_trivialFibration_relRightKanExtendedFunctors` carries
  `[Quasicategory C] [Quasicategory D] [Quasicategory E] [CategoricalFibration U]`. Library names: `CategoryTheory.ihom`,
  `CategoryTheory.ihom.ev`, `CategoryTheory.MonoidalClosed.curry`, `CategoryTheory.MonoidalClosed.pre` and
  `CategoryTheory.Bicategory.IsLeftAdjoint` resolve; `CategoryTheory.MonoidalClosed.ihom` is "Unknown constant". Nothing
  changed in the Lean file.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 35 roadmaps, 148 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The unedited README gives the same line. The review's count ("36
  roadmaps, 154 edges") comes from an earlier state of the content checkout, not from this edit.
- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. Mathlib and Tau Ceti
  names were checked by hand (the `#check` pass), since the resolver skips them on this host.
- **Scratch gate** (base: the unedited package; head: this edit): every count 0, `OK`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12.2.2, criterion on `F̄′` (new) | `C = N(Set)`, `K = ∅`, `β : ∅ → {∗}` | `Hom_{Set_{/∗}}(∅, G) = pt`, target `Fun(∅, C)`-morphism space `= pt`; `id_∅` initial in `Set_{/∅} = {∅}` | both sides true | new Check |
| same | `C = N(Set)`, `K = ∅`, `β = id_{∗}` | `Hom_{Set_{/∗}}({∗}, G) ≅ G` (sections), target `pt`; for `G` two points: 2 ≠ 1; `id_{∗}` final, not initial, in `Set` | both sides false | none |
| same | `K = Δ[0]`, `F̄ = F̄′ = (f : X → Y)`, `β = id` | cartesian `G → F̄` is `X ×_Y D → D` for `D → Y`; map is `Hom_{C_{/Y}}(Y, D) → Hom_{C_{/Y}}(X, D)`, precomposition with `f`; an equivalence for all `D` iff `f` invertible iff the lift `(X → Y) → id_Y` of `C_{/Y}` is a colimit of the one-point diagram | both sides "`f` invertible" | none |
| §12.2.2, old sentence (about `F̄`) | `F̄ = {∗}`, `F̄′ = ∅` (review) | condition true, `F̄` not a weak colimit diagram | false | replaced |
| §12.2.3 route and Check | `C = ∂Δ[1]`, `K = ∅`, `F̄ = 0` | only cartesian map to `0` is `id_0`; the slice `C_{/0}` is the point `id_0`, so `F̄′ = 0` is a weak colimit diagram and `F̄` a descent diagram; `0` not initial (`Hom(0, 1) = ∅`) | Check and route agree | none |
| §6.2.3 with CF §3.2.15 | `U = id : Δ[1] → Δ[1]` | `C₀ = {0}`, `C₁ = {1}`, `G : {0} → {1}`; `{0} ⋆_{{1}} {1} = Δ[1]` | the zigzag is the identity | none |
| overview, finality by colimits (C04) | `{1} → Δ[1]`; `{0} → Δ[1]` with `G = id_{Δ[1]}` | colimit of `G` is `1`; restricted to `{1}`: `1` (kept); to `{0}`: `0 ≠ 1` (lost) | final detects, non-final does not | none |
| §10.3.1 (b) pointer (N02) | `𝒞 = [1]`, `F` constant at `Δ[0]` | `F⁺(1) = Δ[1]`, not categorically equivalent to `Δ[0]`; `F′ = F` is projectively cofibrant (`F(0) → F(1)` the identity), and `Fun(colim F′, D) = D` is the categorical limit of the constant `D` over `[1]` | the cited characterization applies | none |
| contracts (C03) | AFL §8.1.4 against the Check of §9.2.1 | localization of `C` at all edges, a Kan complex weakly equivalent to `C`: the "if" direction of §8.1.4 | consistent | none |

## For the maintainer

- **Question for the author (§8.3.2).** The remark "whose statement assumes `λ` regular, which its proof does not use"
  is right, and it was left in place. Kerodon's proof of Cor. 7.4.3.8 (Kerodon lines 61297–61308) uses only
  Prop. 4.9.8.10 and Prop. 7.4.3.6. Prop. 4.9.8.10 holds for every uncountable `λ` with `κ = cf(λ)` (Kerodon line
  37470), and Prop. 7.4.3.6 for every uncountable `κ`. The statement itself sets `κ = cf(λ)`, which is idle for
  regular `λ`, so "regular" reads as a slip. The README's own route is independent of the remark.
- **Ownership.** No construction or target was added, so no new ownership question arises. The existing boundaries
  (EnhancedDerivedSheaves, GeneralizedCohomology, the HTT-based LimitsAndKanExtensions) are untouched.
- **Names other roadmaps cite.** No section id, heading or Lean name of this roadmap changed. §12.2.2 keeps its id and
  subject, and its statement now has two sentences.
- **Left as they are.** The wording "the planned Part YonedaEmbedding/AccessibleAndPresentable of the family index"
  under Downstream consumers and in Scope. Rewording it would assert consumers that do not exist yet. A later
  revision may replace it when those Parts are written.
- **Design copy.** `design/README.md` still has `CategoryTheory.MonoidalClosed.ihom` in four places. That file is
  outside this job's editable set and is not the roadmap.
