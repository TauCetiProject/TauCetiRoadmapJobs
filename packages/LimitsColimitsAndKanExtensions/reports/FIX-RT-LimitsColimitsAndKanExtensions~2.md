# FIX-RT-LimitsColimitsAndKanExtensions~2

Red-team round 2 had two passes (`RT-LimitsColimitsAndKanExtensions~2a`, `RT-LimitsColimitsAndKanExtensions~2b`), and
both asked for changes. They raised three findings: ~2a/F01, ~2b/F01 and ~2b/F02 (all P2). Part (b) of ~2b/F02 is the
same finding as ~2a/F01, so one section below settles both. The passes also raised small corrections and format notes:
~2a C01 and N01–N03, ~2b C01 and N01. Each was checked against Kerodon (the cached PDF of 25 June 2026), the supplier
Parts and the pins, and none is disputed. Every item has its own section below. The "For the human reviewers" and
"Questions for the author" sections were read; they change nothing. `Suggested.lean` is unchanged: no changed statement
has a Lean counterpart, and every change is to a proof route, a *Needs:* line, a Dependencies line or a contract
entry. The one exception is the word "uncountable" in §9.1.2, whose bounded form is not in the Lean file.

## RT-LimitsColimitsAndKanExtensions~2a/F01, RT-LimitsColimitsAndKanExtensions~2b/F02 (P2) — applied differently

Old → new. §8.1.3, §9.1.2: "smallness by CartesianFibrations §2.1.10" → the sections are essentially `λ`-small by
CartesianFibrations §7.5.9. `∫_C F → C` is essentially `λ`-small by InfinityCategoryFoundations §14.4 (edge test), with
§2.1.10 applied to opposites at a regular `μ ≤ λ`. Cocartesian sections form a full subcategory (§14.2). §3.2.3:
CartesianFibrations §1.4 → §7.4.4. §8.1.2 adds Straightening §4.2.4.

Evidence that the finding holds:

- **The old citation.** CartesianFibrations §2.1.10 (at the head of the family's open pull request) is Kerodon
  Cor. 5.1.5.16. It concerns the *total* ∞-category of a locally cartesian isofibration, for a *regular* `κ`. The step
  that needs smallness is about sections. The source's own Var. 7.4.1.15 invokes Var. 4.9.8.11 (Kerodon line
  60865–60871), and so does Rem. 7.4.4.13 (Kerodon line 61733–61738). That variant is CartesianFibrations §7.5.9:
  `λ` uncountable, `κ = ecf(λ)`, `C` `κ`-small, and `U` an essentially `λ`-small inner fibration.
- **(a)** CartesianFibrations §1.4.4 makes `q^B` a cocartesian fibration. It says nothing about the relative
  restriction along `K ⊆ K◁`, which is §7.4.4 (Kerodon Cor. 5.3.7.4, the step the source invokes). The reviewer's
  example shows that the direction matters. For the poset `{x < y, x < x′}`, `ev₀` has no cocartesian lift of
  `x → x′` at `x < y`, because `y` and `x′` have no common upper bound.
- **(c)** CartesianFibrations §4.2.19 identifies only `hTr` in `hQCat`. Straightening §4.2.4 states that `N^hc(F)` is a
  covariant transport representation of the weighted nerve (Kerodon Ex. 5.6.5.6), for `F` valued in ∞-categories,
  which includes Kan complexes.

Why "differently": ~2a proposed replacing "§2.1.10 and InfinityCategoryFoundations §14.4" by §7.5.9 alone. However,
§7.5.9 has a hypothesis of its own: `U` must be essentially `λ`-small, and that still needs an input. So §14.4 is
kept, through its criterion on edges (§14.4.4 (b), any uncountable `λ`). §2.1.10 is kept for the pullback to an edge,
where it is used for exactly what it states:

- it is applied to the opposite, a right fibration, hence cartesian and an isofibration;
- the base `Δ[1]ᵒᵖ` is an ∞-category;
- the cardinal is a regular uncountable `μ ≤ λ` exceeding the sizes of both fibers. This is `λ` itself when `λ` is
  regular; when `λ` is singular it is a limit cardinal, so it is `ν⁺ < λ` for `ν` the larger of the two sizes and `ℵ₀`.

This answers each of ~2a's objections: the hand (by passing to opposites), the regularity (by `μ`), the base (an
∞-category), and the object (a total space). ~2b's form kept §14.4 and is the same repair.

Pattern: §2.1.10 is otherwise cited only by §13.1.2, for the total space of a fibration with small fibers, which both
passes accept. CartesianFibrations §1.4 was cited only by §3.2.3, so its contract line is removed. §8.3.1 uses the
weighted-nerve clause through §8.1.2, which now carries Straightening §4.2.4. §10.1.2 already cites it. In §9.1.2,
"If `λ` has exponential cofinality" becomes "If `λ` is uncountable with exponential cofinality", as in §8.1.3 and
CartesianFibrations §7.5.9 (`QC_{<λ}` is only defined for uncountable `λ`, Kerodon Var. 5.5.3.11). The Dependencies of
Layers 3, 8 and 9 and the contracts gain §7.4.4, §7.5.9, §14.2 and §14.4 where they were missing.

## RT-LimitsColimitsAndKanExtensions~2b/F01 (P2) — applied

Old → new. §6.1.2 (e), "the comma of a localization has a cofinal map to a point-like diagram (§5.1.3)" → `C_{C/} → C`
is a left fibration, so `δ_{C/}` is a localization (AdjointFunctorsAndLocalizations §11.1.3) and hence left cofinal.
§5.2.2 and §5.2.4 conclude. §9.2.4 now follows the source: §9.2.3, then §6.1.2 (e) along `Rf`, then the form of §6.2.3
over `Δ[1]`.

Evidence:

- **§6.1.2 (e).** Kerodon Prop. 7.3.1.18, proof (Kerodon line 58249–58255), uses Cor. 6.3.4.5 for the base change
  along the left fibration `C_{C/} → C`, then Prop. 7.2.1.10 (§5.1.3) for left cofinality, then Cor. 7.2.2.7 (§5.2.2)
  and Cor. 7.2.2.6 (§5.2.4). AdjointFunctorsAndLocalizations §11.1.3 (Kerodon Prop. 6.3.4.4 and Cor. 6.3.4.5, at the
  head of its open pull request) states the base change for a pullback square of cocartesian fibrations, and in
  particular left fibrations.
- **§9.2.4.** Kerodon Cor. 7.4.5.17, proof (Kerodon line 61986–61996), runs through Thm 7.4.5.13 (§9.2.3), Prop.
  7.3.1.18 (§6.1.2 (e)), Ex. 7.4.5.11 and Cor. 7.3.2.14 (§6.2.3). Kerodon Ex. 7.4.5.11 (Kerodon line 61918–61925) is
  the composite `Ē → C▷ → Δ[1]`. The README cites the two sections that give it:
  - CartesianFibrations §3.2.10 (Kerodon Ex. 5.2.3.18), which makes `C▷ → Δ[1]` cocartesian, with cocartesian edges
    those into the cone point;
  - CartesianFibrations §1.3.11, the composition theorem (on opposites).
  `F(H)` is invertible by the pointwise criterion (InfinityCategoryFoundations §7.2, Kerodon tag 01DK).

Pattern: §5.1.3 is otherwise applied only to a localization itself (§5.3.7 (a), §11.4.1 (c)), never to a base change.
The contracts gain AdjointFunctorsAndLocalizations §11.1.3, CartesianFibrations §3.2.10 and Tau Ceti
`SSet.coslice.leftFibration_π`, which was checked at the pin (`TauCeti/AlgebraicTopology/Quasicategory/Slice.lean`,
line 215). The Dependencies of Layers 6 and 9 gain these sections too.

## RT-LimitsColimitsAndKanExtensions~2a/C01 (small correction) — applied

Old → new. §4.1.4's route, "§4.1.1 and the transitivity of colimits through `(B × K)▷ → B▷` (InfinityCategoryFoundations
§5.5.11)" → the first two clauses by §4.1.1 (b). The third clause compares morphism spaces: precomposition with `[α]`
is a homotopy equivalence `Hom_{Fun(B, C)}(G, D_B) → Hom_{Fun(B × K, C)}(F, D_{B × K})` (§1.1.1). *Needs:* §1.1.1, §4.1.1.

Evidence: the source's proof (Kerodon line 56395–56415). InfinityCategoryFoundations §5.5.11 is about joins of
simplicial sets. It is cited nowhere else, so its contract line is removed.

## RT-LimitsColimitsAndKanExtensions~2a/N01 (format note) — applied

Old → new. §13.1.2's route, "the comparison with §6.5.3 holds by construction" → "the comparison with Part
Straightening §6.5.3 holds by construction".

## RT-LimitsColimitsAndKanExtensions~2a/N02 (format note) — applied

Old → new. §7.1.2 (a), "then `F(•, w)` is a `U`-colimit diagram if and only if the restriction … is" → "then the
following are equivalent: (1) `F(•, w) : K▷ → D` is a `U`-colimit diagram; (2) the restriction of `F` to `(K × L)▷`
is a `U`-colimit diagram". The route's "(1)" and "(2)" now refer to these.

## RT-LimitsColimitsAndKanExtensions~2a/N03 (format note) — applied

Old → new. In `sources.toml`, the Kerodon `version_note` list of corrected statements gains "Cor. 7.4.3.8 (05RT) needs no
regularity of λ (§8.3.2)". The note is now 412 characters, under the gate's 1000-character limit for a manifest value,
and the TOML parses.

## RT-LimitsColimitsAndKanExtensions~2b/C01 (small correction) — applied

Old → new. §12.2.2's route gains the case of finite products. The forgetful functor `C_{/C₀} → C` has the right
adjoint `X ↦ (X × C₀ → C₀)`, by AdjointFunctorsAndLocalizations §6.1.1, §11.1.1 and InfinityCategoryFoundations
§10.4.10. It therefore preserves colimits (§2.2.1). *Needs:* and Layer 12's Dependencies gain these sections.

Evidence: the source's proof (Kerodon line 66936–66941) uses this right adjoint (Kerodon Prop. 7.6.1.17) together
with Cor. 7.1.4.28 (§2.2.1). InfinityCategoryFoundations §10.4.10 ("dually for slices") gives the morphism spaces of
`C_{/C₀}` as homotopy fibers.

## RT-LimitsColimitsAndKanExtensions~2b/N01 (format note) — applied

Old → new. The phrase "point-like diagram" is gone, together with the route of §6.1.2 (e) that used it (see ~2b/F01).
No other occurrence exists (search).

## Checks

- **Elaboration.** `lake env lean packages/LimitsColimitsAndKanExtensions/Suggested.lean`, run from the content
  checkout: exit 0, no error, and 12 warnings "declaration uses `sorry`". The file is unchanged.
- **Signatures (`#check @`).** A scratch copy of the file had `#check @name` appended for all 22 declarations and was
  elaborated once (exit 0). The file has no `variable` block, so no binder can be lost. The types are those recorded
  in the scratch `signatures.md`, and nothing changed. No README statement that a Lean declaration mirrors was changed.
- **Dependency check** (the command of the brief), output in full:

      depcheck: 35 roadmaps, 148 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The counts are those of the previous round: every new citation is of a
  Part that was already a supplier.
- **Full gate on a scratch git copy** (README, `Suggested.lean` and `metadata.toml`, with base = HEAD's files):
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0
  no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`.
- **Citations** (`roadmaps resolve` on the README): no cross-roadmap citation or Lean name is found nowhere. The new
  Tau Ceti name `SSet.coslice.leftFibration_π` was checked at the pin with a scratch `#check`:
  `∀ {K C : SSet} [C.Quasicategory] (p : K ⟶ C), SSet.LeftFibration (SSet.coslice.π p)`.

## Supplier citations of the changed sections

The family Parts were read at the head of the open pull request that adds them together with the family index.
AdjointFunctorsAndLocalizations was read at the head of its own open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.2.3 | CartesianFibrations §7.4.4 | yes | yes | for a cocartesian fibration `U` of ∞-categories, `Fun(K◁, E) → Fun(K, E) ×_{Fun(K, C)} Fun(K◁, C)` is a cocartesian fibration |
| §3.2.3 | InfinityCategoryFoundations §10.1.1 | yes | yes | unchanged citation (morphism spaces of diagram ∞-categories) |
| §6.1.2 | AdjointFunctorsAndLocalizations §11.1.3 | yes | yes | pullback of a localization along a left fibration is a localization at `U⁻¹(W)` |
| §6.1.2 | InfinityCategoryFoundations §10.3.3, §12.1 | yes | yes | unchanged citations, for (a) and (c) |
| §8.1.2 | Straightening §4.2.4 | yes | yes | `N^hc(F)` is a covariant transport representation of `N^F(C) → N(C)`, for `F` valued in ∞-categories |
| §8.1.2 | Straightening §4.1.5, §4.2.1, §4.3.12; CartesianFibrations §2.2.6, §4.2.11, §4.2.19; InfinityCategoryFoundations §10.3.1, §10.3.9 | yes | yes | unchanged citations |
| §8.1.3 | CartesianFibrations §7.5.9 | yes | yes | `λ` uncountable, `κ = ecf(λ)`, `C` `κ`-small, `U` essentially `λ`-small ⇒ `Fun_{/C}(C, E)` essentially `λ`-small |
| §8.1.3 | CartesianFibrations §2.1.10 | yes | yes | total space of a cartesian isofibration over an essentially `μ`-small ∞-category, `μ` regular; used on the opposite of the pullback to an edge |
| §8.1.3 | InfinityCategoryFoundations §14.4 | yes | yes | §14.4.4 (b): for uncountable `λ`, essential `λ`-smallness of an inner fibration is tested on edges |
| §8.1.3 | InfinityCategoryFoundations §5.4, §14.0.3, §14.2; Straightening §3.0.1, §4.1.5 | yes | yes | unchanged citations |
| §9.1.2 | CartesianFibrations §7.5.9, §2.1.10; InfinityCategoryFoundations §14.4 | yes | yes | as for §8.1.3 |
| §9.1.2 | InfinityCategoryFoundations §14.2 | yes | yes | §14.2.10: a full subcategory of an essentially `λ`-small ∞-category is essentially `λ`-small (`λ` uncountable) |
| §9.1.2 | Straightening §3.0.1, §3.1.1, §3.1.2, §3.1.6, §4.1.1, §4.2.1, §4.3.11; CartesianFibrations §6.1.4, §6.1.8; InfinityCategoryFoundations §14.0.3 | yes | yes | unchanged citations |
| §9.2.4 | CartesianFibrations §3.2.10 | yes | yes | for `F : C → D`, the projection `C ⋆_D D → Δ[1]` is cocartesian, with cocartesian edges `X → Y` such that `F(X) → Y` is invertible; here `D = Δ[0]` |
| §9.2.4 | CartesianFibrations §1.3.11 | yes | yes | composite of cartesian fibrations, with its cartesian edges; used on opposites |
| §9.2.4 | InfinityCategoryFoundations §7.2 | yes | yes | the pointwise criterion for natural isomorphisms (Kerodon tag 01DK, which Tau Ceti supplies) |
| §12.2.2 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes | dual form: `F` has a right adjoint when each `Y` has `F(X) → Y` inducing equivalences `Hom(Z, X) → Hom(F Z, Y)` |
| §12.2.2 | InfinityCategoryFoundations §10.4.10 | yes | yes | morphism spaces of a slice are homotopy fibers of postcomposition ("dually for slices") |
| §12.2.2 | InfinityCategoryFoundations §10.3.9 | yes | yes | unchanged citation |
| §13.1.2 | Straightening §6.5.3 | yes | yes | the comparison map; wording only (the *Needs:* line already listed it) |

## Record of the adversarial pass (changed statements and routes)

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §8.1.3 bounded limits in `𝒮_{<λ}` (route) | `λ = ℵ_ω`, `C = Λ[2, 2]`; `λ = ℵ₁`, `C = ∂Δ[2]`, constant at a countable `X`; countable discrete `C`, `λ = ℵ_ω` | `ℵ_ω`: the fibers have sizes `≤ ℵ_n`, so `μ = ℵ_{n+1} < ℵ_ω`; the pullback to an edge is essentially `ℵ_{n+1}`-small, and the sections `X ×^h_Z Y` have `≤ ℵ_n` simplices per level, so they are `ℵ_ω`-small. The old §2.1.10 does not apply at all (`ℵ_ω` is singular). `ℵ₁`: `μ = ℵ₁`; `Fun(∂Δ[2], X)` is countable in each level. Discrete `C`: `∏_n X_n` with `X_n` of size `ℵ_n` has size `ℵ_ω^{ℵ₀} > ℵ_ω`, and `C` is not `ecf(ℵ_ω) = ℵ₀`-small | statement true; route now reaches it | ~2a/F01 |
| §9.1.2 bounded limits in `QC_{<λ}` | cospan `D₀ → D₂ ← D₁` of `λ`-small ∞-categories; the Check's cospan `Δ[0] → D ← Δ[0]` | cocartesian sections = triples with an isomorphism in `D₂`: a full subcategory of all sections, which are essentially `λ`-small (§7.5.9). Check: isomorphisms `x ≅ y` (Kan complex) inside sections with arbitrary `x → d ← y` | true; "uncountable" added, matching §7.5.9 and Kerodon Var. 5.5.3.11 | ~2a/F01 |
| §6.1.2 (e) | `K = {a → c ← b}`, `δ` the localization at `a → c`, `C ≅ {b → c}`; objects `b` and `c` | at `b`: `K_{b/}` has the three objects, `δ_{b/}` collapses `a → c` (a localization at `U⁻¹(W)`), and the limit of `X_c = X_c ← X_b` is `X_b = F(b)`. At `c`: `K_{c/} = {a → c} ≅ Δ[1]`, `C_{c/} = {id_c}`, and the limit of the identity `X_c → X_c` is `X_c` | true; route now gives the left hand | ~2b/F01 |
| old route of §6.1.2 (e) (right cofinality) | `{1} → Δ[1]`, right cofinal | the limit of `X₀ → X₁` is `X₀`, the value at `1` is `X₁`, and they differ unless the map is invertible | right cofinality does not transfer limits | ~2b/F01 |
| §9.2.4 | `C = Δ[0]` (`C▷ = Δ[1]`); `C = Δ[1]`, `Ē = C▷` with `Ū = id`; `F : Δ[2] → D` with `F(1 → 2)` not invertible | `Δ[0]`: `Tr` is a colimit diagram iff the transport `E → Ē₁` is an equivalence, which equals "`Rf` is a localization at the isomorphisms"; then `F|Ē₁` is a Kan extension along an equivalence. `Δ[1]`: `Rf : Δ[1] → Δ[0]` is the localization at all edges; `F` inverts all edges, and the colimit of the invertible `X → X` is `X = F(cone point)`. Last case: `F` does not invert the cocartesian edge `1 → 2`, the colimit over `{0 → 1}` is `F(1) ≠ F(2)`, and `F` is not Kan extended | true; hypothesis needed | ~2b/F01 |
| §3.2.3 (c) supplier fact | `K = Δ[0]`, `K◁ = Δ[1]`, `C = {x < y, x < x′}`, `D = Δ[0]` | restriction from the cone is `ev₁`, cocartesian (§7.4.4). `ev₀` (not a cone restriction) has no cocartesian lift of `x → x′` at `x < y` (no upper bound of `y`, `x′`). §1.4.4 makes `q^B` cocartesian only | the cited section now states the step | ~2b/F02 (a) |
| §8.1.2 weighted-nerve clause | `𝒞 = [1]`, `F₀ : X₀ → X₁` | the weighted nerve over `Δ[1]` has fibers `X₀`, `X₁`; `N^hc(F₀)` is the edge `X₀ → X₁`; Straightening §4.2.4 gives the transport representation, hence `α` with `α_i : X_i ≃ Hom_𝒮(Δ[0], X_i)` | true | ~2b/F02 (c) |
| §4.1.4 (3) route | `B = K = ∂Δ[1]` in `N(Set)`; `K = ∅`; `B = ∅` | sets: `G = (⊔_k F(b₀, k), ⊔_k F(b₁, k))`, the colimit of `G` is the union of all four sets, which is the colimit of `F`; `Hom(G, D_B) = ∏ Hom(F(b, k), D) = Hom(F, D)`. `K = ∅`: `G` is levelwise initial and both colimits are initial. `B = ∅`: `Fun(∅, C) = Δ[0]`, and both colimits are initial | true | ~2a/C01 |
| §12.2.2 converse (finite products) | a poset with meets and a top element; the discrete poset `{a, b}`; the right adjoint in a poset | meets: `x` with `id_x` initial in `↓x` is minimal there, so `x = x ∧ y ≤ y` for all `y`, and `x` is initial. `{a, b}`: `a` is a weak colimit of `∅` but not initial (no products). Adjoint: `y ≤ x ∧ c ⇔ y ≤ x` for `y ≤ c`, which is `X ↦ X × C₀` | true; hypothesis needed | ~2b/C01 |
| §7.1.2 (a) (numbering only) | `K = L = ∅` | `K▷ × L▷ = (K × L)▷ = {(v, w)}`: (1) and (2) are the same diagram | unchanged | ~2a/N02 |
| §8.1.3 / §9.1.2 `μ` (new wording) | `λ` regular; `λ` singular; finite fibers | regular: `μ = λ`. Singular: `λ` is a limit cardinal, so `μ = max(ν, ℵ₀)⁺ < λ`. Finite fibers: `μ = ℵ₁ ≤ λ`, and `μ` is always uncountable and regular | `μ` exists in every case | ~2a/F01 |

## For the maintainer

- No Lean name changed; `Suggested.lean` is untouched (22 declarations). `additions.json` stays empty,
  `design/plan.json` and `metadata.toml` are unchanged, and no source was added.
- New supplier sections cited: CartesianFibrations §3.2.10 and §7.5.9, AdjointFunctorsAndLocalizations §11.1.3, and
  InfinityCategoryFoundations §7.2 (newly in a *Needs:* line) and §10.4.10 (newly in §12.2.2).
  Contract entries removed because nothing cites them any more: CartesianFibrations §1.4 and InfinityCategoryFoundations
  §5.5.11. All of these Parts were suppliers already, so no new dependency arises; the depcheck counts are unchanged.
- Ownership against open pull requests: this round adds no construction, only citations and proof routes, so no new
  ownership question arises.
- Nothing in the two reviews reads as an instruction. Their HTML comments carry review metadata only.
