# FIX-PKG-LimitsColimitsAndKanExtensions~3

This round repairs the review REV-PKG-LimitsColimitsAndKanExtensions~2 of the package. The review has one finding,
F01 (its adversarial table calls it R01), two small corrections (C01, C02) and one format note (N01). All four are
applied; none is disputed. `packages/LimitsColimitsAndKanExtensions/README.md` and `sources.toml` change.
`Suggested.lean`, `metadata.toml`, `design/plan.json` (its `gaps` list stays `[]`) and `additions.json`
(`{"additions": []}`) are unchanged. No declaration's statement, name or binder is affected.

## F01 (P2) — applied

§12.2.1: "…, and depends only on `F̄|K`" → effective descent is invariant under isomorphism (Kerodon, Rem. 7.7.2.6),
colimit diagrams extending `F` are isomorphic (§3.2.4, dually), "so for colimit diagrams `F̄` the condition depends
only on `F̄|K`". The terms "the colimit of `F` is strongly universal" and "`K`-indexed colimits are strongly universal"
are now defined. The review's instance is a new Check. The route of the criterion and *Needs:* lines are completed
(see below).

## C01 (small correction) — applied

§8.2.2: "Its refinement to an equivalence of ∞-categories is §13.2.3" → "…, for a small ∞-category `C`, is §13.3.1".
§13.2 has no §13.2.3. §13.3.1 states `Fun(A, 𝒮) ≃ LFib(𝒜)` and identifies it on homotopy categories with §8.2.2.
I added the qualifier because Layer 13 works throughout with small ∞-categories `A`, while §8.2.2 is stated for a
simplicial set.

## C02 (small correction) — applied

`sources.toml`: "§4.3.2", "§9.2.5" and "§13.4.2" are removed from the `cited_for` list of HTT, and "§13.4.2" from that
of Kerodon.

## N01 (format note) — applied

Route of §10.1.4: "the core criteria by Part Straightening §3.1.2 and §8.1.5" → "the core criteria by §8.1.5 and Part
Straightening §3.1.2".

## Evidence and pattern sweep

- **F01, verified.** Kerodon, Def. 7.7.2.13 (tag 05TR; Kerodon line 66780) defines a strongly universal colimit
  diagram for an arbitrary `F̄ : K▷ → C` as an effective descent diagram for `ev₁`. Def. 7.7.2.15 (tag 05TT; line
  66789) chooses a *colimit* diagram extending `F : K → C`, and only then says that the condition does not depend on
  the choice, by Rem. 7.7.2.6 (tag 05TG; line 66718, isomorphism invariance). The review's instance refutes the old
  clause. Take `C = 𝒮` and `K = ∅`. Then `K▷ = Δ[0]`, and every transformation over `K▷` is cartesian, so restriction
  is `𝒮_{/X} → Fun(∅, 𝒮) = Δ[0]`. This is an equivalence for `X = ∅`, since `𝒮_{/∅} ≃ Δ[0]` (the only object over
  `∅` is `∅`, with a contractible space of maps). It is not an equivalence for `X = Δ[0]`, since `𝒮_{/Δ[0]} ≃ 𝒮`. Both
  `X` have the same restriction to `K`. This agrees with Kerodon Ex. 7.7.2.16 (line 66797): an initial object is
  strongly universal exactly when `C_{/C} → Δ[0]` is an equivalence.
- **F01, the repair beyond the clause.** The reviewer's repair ("for colimit diagrams `F̄`") is applied as suggested.
  Two consequences of the fixed sentence were also repaired:
  - **A justification.** The independence needs two colimit diagrams that extend the same `F` to be isomorphic in
    `Fun(K▷, C)`. The README already has the input: by §3.2.4 (dually), `Fun′(K▷, C) → Fun(K, C)` is a trivial Kan
    fibration when `C` admits `K`-indexed colimits, which §12.2.1 assumes. Its fiber over `F` is a contractible Kan
    complex, and an edge of that fiber is an isomorphism of `Fun(K▷, C)` that restricts to `id_F`.
  - **Definitions.** The README uses "`K`-indexed colimits are strongly universal" and "an `I`-indexed coproduct is
    strongly universal" (§12.3.2, §12.3.3, §12.4.4, the Check of §12.4.3). These terms were defined only through the
    false clause. They are now defined as Kerodon Def. 7.7.2.15 defines them.
- **F01, the route of the criterion (found in the adversarial pass of the changed sentence).** The criterion in the
  same sentence ("this holds if and only if `γ` is cartesian exactly when `γ|K` is cartesian and `G` is a colimit
  diagram") is Kerodon Cor. 7.7.2.19. Kerodon proves it (lines 66822–66848) through Rem. 7.7.2.14 and Thm 7.7.2.8.
  Those are the first statement of this README's §12.2.3, which needs §12.2.1. The old route ("slice diagonal …,
  §12.1.1 and §11.2.3") did not cover the direction "effective descent ⇒ every cartesian `G → F̄` has `G` a colimit
  diagram". With `γ = id`, that direction already says that `F̄` is a colimit diagram.

  The route now names the inputs Thm 7.7.2.8 itself rests on (Kerodon lines 67002–67016: Cor. 7.7.2.30, Cor. 7.7.2.31,
  Prop. 7.7.2.26), which are this README's §12.2.2:
  - Suppose restriction is fully faithful. A cartesian `γ : G → F̄` then satisfies the morphism-space criterion of
    §12.2.2 with `β = γ`, so `G` is a weak colimit diagram. Since `C` has `K`-indexed colimits, `G` is a colimit
    diagram.
  - Conversely, if every such `G` is a colimit diagram, then §12.2.2 gives full faithfulness.
  - The remaining steps compare colimit diagrams by §3.2.5 (dually) and §1.1.5 (a), as in Kerodon's proof.

  *Needs:* of §12.2.1 gains §1.1.5, §3.2.4, §3.2.5 and §12.2.2. To keep the order acyclic, §12.2.1 is dropped from the
  *Needs:* of §12.2.2. Neither §12.2.2's statements nor its route use anything of §12.2.1: its route cites §2.2.3,
  §3.2.5, §12.1.1 and InfinityCategoryFoundations §10.3.9. Kerodon's proof of Cor. 7.7.2.30 (lines 66968–66996) uses
  Var. 7.7.1.14, Cor. 4.6.4.20, Cor. 7.1.6.20 and Cor. 7.7.2.28, and no descent notion. The order is now
  §12.1.1 → §12.2.2 → §12.2.1 → §12.2.3. §12.2.2's inputs (§2.2.3, §3.2.5, §12.1.1 → §11.2.2) do not reach §12.2.1.
- **F01, pattern.** I searched the README for "depends only", "depend only", "does not depend" and "independent of the
  choice". The other occurrences are:
  - §1.1.1, §1.3.1 and §6.1.1: the conditions depend only on homotopy classes of morphisms.
  - §2.1.1: preserving a limit does not depend on the chosen *limit* diagram `q̄`.
  - §13.1.1: independence of replacements by isomorphic pairs.

  Each already quantifies over the right class. Every other mention of "strongly universal" (§12.3.2, §12.3.3,
  §12.4.3, §12.4.4, the overview, the layer introduction, the `Suggested.lean` docstring of
  `isColimitDiagram_iff_isCartesianTransformation_spaces`) is about colimit diagrams or uses the newly defined terms.
  None repeats the error.
- **C01.** §13.2 holds §13.2.1 and §13.2.2 only. §13.3.1 says "hence `Fun(A, 𝒮) ≃ LFib(𝒜)` … on homotopy categories
  it is the equivalence `hFun(A, 𝒮) ≃ hLFib(A)` of §8.2.2". No other pointer to a missing label was found: every
  `§1x.y.z` in the README resolves to a label (`roadmaps resolve` and the gate's readme-ids check, below).
- **C02.** A scratch script compared, for each of the four works, the `cited_for` labels with the labels whose text
  names the work (148 labels). Before the edit it reported Kerodon {§13.4.2} and HTT {§4.3.2, §9.2.5, §13.4.2} listed
  but not citing. After the edit it reports none for Kerodon, HTT and Cisinski–Nguyen. The one remaining hit,
  "Cisinski: §13.1.1 citing but not listed", is a false match on "Cisinski and Nguyen". §4.3.2 cites Kerodon
  Cor. 7.1.10.2–7.1.10.7 only. §9.2.5 cites Kerodon Prop. 7.4.5.20, Cor. 7.4.5.22 and 7.4.5.23 only. §13.4.2 says "no
  locator". The HTT `locator` field (Def. 4.3.2.2, …) names HTT's own numbers, all cited elsewhere in the README, so
  it is unchanged.
- **N01.** A pure reordering of the two citations, with no change of content.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.2.1 | Part CartesianFibrations §1.3.1 | yes | yes | defines cartesian fibrations (the `U` of descent diagrams); citation unchanged |
| §12.2.1 | Part CartesianFibrations §1.3.13 | yes | yes | stability of cartesian fibrations and cartesian edges under slices; citation unchanged |
| §12.2.1 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | the oriented fiber product; citation unchanged |
| §12.2.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | `δ_{/F} : C_{/F} → C ×⃗_{Fun(K, C)} {F}` is an equivalence; citation unchanged |
| §12.2.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | same statement for `X` an object; *Needs:* lost only the internal §12.2.1 |
| §10.1.4 | Part Straightening §3.1.2 | yes | yes | `Fun(C, D)^≃ → Hom_QC(C, D)` a homotopy equivalence; reordered only |
| §8.2.2 | Part Straightening §4.1.1 | yes | yes | the simplicial set of elements `∫_C F`; citation unchanged |
| §8.2.2 | Part Straightening §4.3.12 | yes | yes | every left fibration is the covariant transport construction of some functor up to equivalence (essential surjectivity); citation unchanged |

The suppliers were read at the head of the open pull request that carries the Kerodon-based family
(InfinityCategoryFoundations, CartesianFibrations, Straightening). The same-named folders of the HTT-based family are
not the ones cited. No new supplier roadmap and no new supplier section is cited.

## Checks run

- **Elaboration** (`lake env lean packages/LimitsColimitsAndKanExtensions/Suggested.lean` from the content checkout,
  1.5 s): 13 warnings `declaration uses 'sorry'` (lines 113, 124, 131, 154, 161, 169, 184, 236, 249, 254, 261, 266,
  292). No errors and no other messages. The file is unchanged.
- **`#check` pass.** A scratch copy of `Suggested.lean` with `#check @name` for all 23 declarations, inside the
  namespace, was elaborated once. The types are those of the worker's signature list: no binder is lost. Examples:
  - `isLeftAdjoint_restriction` carries `[C.Quasicategory] [D.Quasicategory]`.
  - `exists_trivialFibration_relRightKanExtendedFunctors` carries the three quasicategory instances and
    `[CategoricalFibration U]`.
  - `isColimitDiagram_iff_isCartesianTransformation_spaces` keeps both hypotheses (`IsColimitDiagram (atVertex 1 ≫ γ)`
    and the cartesian restriction to `K`).

  Nothing changed in the Lean file.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 35 roadmaps, 148 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Citations** (`roadmaps resolve`): "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None."
- **Scratch gate** (`gate <scratch tree> LimitsColimitsAndKanExtensions`, no build, on the final README,
  `Suggested.lean` and `metadata.toml`). Every check is 0 (latex, tex, statement-hygiene, readme-ids-missing,
  layer-ids, target-ids, depcheck, imports, residue, private-paths, stray-files and the rest) except `git=1`. That
  failure comes from the scratch copy: the tree is not a git repository.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12.2.1, old clause "depends only on `F̄|K`" | `C = 𝒮`, `K = ∅`, `F̄ = ∅`, `F̄ = Δ[0]` | restriction `𝒮_{/∅} ≃ Δ[0] → Δ[0]` (equivalence); `𝒮_{/Δ[0]} ≃ 𝒮 → Δ[0]` (not); same `F̄|K = ∅` | false | restricted to colimit diagrams |
| §12.2.1, repaired clause | same; colimit diagrams of the empty diagram | only initial objects, all `≅ ∅`; `∅` strongly universal, and `Δ[0]` is excluded (not initial) | true | new Check |
| §12.2.1, repaired clause, `K = Δ[0]` | `F̄ = (f : X → Y)` | colimit diagram iff `f` invertible; two such extensions of `X` are both `≅ id_X` in `Fun(Δ[1], C)`; the fiber over `X` of `Fun^≅(Δ[1], C) → C` is contractible | true | none |
| §12.2.1, criterion (unchanged statement, new route) | `N(Set)`, `K = ∅`, `F̄ = ∅`, `F̄ = {∗}` | `∅`: `Set_{/∅} = {∅} → pt` equivalence; `γ : G → ∅` forces `G = ∅`, initial, so the criterion holds. `{∗}`: `Set_{/∗} ≅ Set → pt` not an equivalence; `id_{∗}` cartesian, `{∗}` not initial, so the criterion fails | both sides agree | route completed |
| §12.2.1, criterion, `K = Δ[0]` | `F̄ = (f : X → Y)`, any `C` with pullbacks | cartesian transformations into `f` ≃ `C_{/Y}`, restriction ≃ `f^* : C_{/Y} → C_{/X}`; criterion with `G = F̄`: `f` must be invertible; if `f^*` is an equivalence its inverse is `f_!`, and `f_! f^*(id_Y) = (X → Y) ≅ id_Y` gives `f` invertible | both sides "`f` invertible" | none |
| §12.2.1 route via §12.2.2 | `C = 𝒮`, `K = ∅`, `F̄ = Δ[0]`, `γ = id` | §12.2.2 criterion for `β = id_{Δ[0]}` over cartesian `G → Δ[0]`: `Hom_{𝒮_{/pt}}(pt, G)` vs `pt`; fails for `G = ∂Δ[1]` (two points against one), consistent with restriction not fully faithful | consistent | none |
| §12.2.2 *Needs:* without §12.2.1 | the route items | §2.2.3, §3.2.5, §12.1.1, ICF §10.3.9; §12.1.1 needs only §11.2.2; no item mentions descent diagrams | no cycle, no lost input | *Needs:* edited |
| §12.2.1 Check | `𝒮`, `K = ∅` | `|𝒮_{/∅}| = pt`, `𝒮_{/Δ[0]} ≃ 𝒮` has more than one isomorphism class of objects (`∅`, `Δ[0]`); `Hom(Δ[0], ∅) = ∅`, so `Δ[0]` is not initial | Check true and separating | added |
| §8.2.2 pointer (C01) | `C = Δ[0]` | `hFun(Δ[0], 𝒮) = h𝒮`, `hLFib(Δ[0]) = hKan`; §13.3.1 at `A = Δ[0]`: `𝒮 ≃ LFib(Δ[0])` (Kan complexes) | pointer correct | §13.2.3 → §13.3.1 |
| §10.1.4 route (N01) | no mathematical change | — (two citations reordered; same items in *Needs:*) | — | reordered |
| `sources.toml` (C02) | 148 labels against the four works | listed-not-citing before: Kerodon 1, HTT 3; after: 0, 0 | consistent | 4 entries removed |

## For the maintainer

- **Names other roadmaps cite.** No section id, heading, Lean name or section tag changed. §12.2.1 keeps its id and
  subject, gains a Checks list, and now defines "the colimit of `F` is strongly universal" and "`K`-indexed colimits
  are strongly universal".
- **Internal order.** §12.2.1 now lists §12.2.2 in its *Needs:*, a forward reference inside Layer 12, and §12.2.2 no
  longer lists §12.2.1. Layer 12's `### Dependencies` ("Layers 1–11; …") needs no change.
- **Ownership.** No construction or target was added, so no ownership question arises. Ownership against open pull
  requests was checked for the supplier sections cited by the changed text (Kerodon-based family at its head). The
  boundaries with EnhancedDerivedSheaves and the HTT-based LimitsAndKanExtensions are untouched.
- **Design copy.** `design/README.md` still has the old §12.2.1 wording, and `design/plan.json` still has the old
  needs of §12.2.1 and §12.2.2. Both are outside this job's editable set (only the `gaps` list of `plan.json` may
  change), and neither is the roadmap.
- **Suspicious text.** None found in the review or in the supplier READMEs read.
