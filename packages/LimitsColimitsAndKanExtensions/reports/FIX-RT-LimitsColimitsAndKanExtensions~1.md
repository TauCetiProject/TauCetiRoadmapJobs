# FIX-RT-LimitsColimitsAndKanExtensions~1

Both red-team passes of round 1 (`RT-LimitsColimitsAndKanExtensions~1a`, `RT-LimitsColimitsAndKanExtensions~1b`)
accepted the roadmap and raised no finding (no F or R item). They raised small corrections and format notes: ~1a
C01–C03 and N01–N04, ~1b C01–C03 and N01–N03. Each was verified against the sources, the supplier Parts and the pins,
and each was applied; every item has its own section below. The two "For the human reviewers" sections and the two
"Source issues" lists were read and change nothing. No item of the two reviews overlaps another.

## RT-LimitsColimitsAndKanExtensions~1a/C01 (small correction) — applied

Old → new (Scope and ownership, first paragraph): "It is the InfinityCategoryTheory family's Part on limits and Kan
extensions; the roadmap LimitsAndKanExtensions of the HTT-based family …" → "… Part on limits and Kan extensions, which
the family index and Parts InfinityCategoryFoundations, CartesianFibrations, Straightening and
AdjointFunctorsAndLocalizations call Part LimitsAndKanExtensions; the roadmap LimitsAndKanExtensions of the HTT-based
family …".

Evidence: the Kerodon-based family index (InfinityCategoryTheory, at the head of its open pull request) lists
"**LimitsAndKanExtensions** (planned; Kerodon, chapter 7)"; InfinityCategoryFoundations §9.3.1 and its Scope ("planned
for Part LimitsAndKanExtensions of the family"), CartesianFibrations (Scope: Kerodon §7.5 "to Part
LimitsAndKanExtensions"), Straightening (downstream consumers and Scope) and AdjointFunctorsAndLocalizations (overview,
§12, downstream consumers, boundary) use that name; none contains `LimitsColimitsAndKanExtensions`.

## RT-LimitsColimitsAndKanExtensions~1a/C02 (small correction) — applied

Old → new (§13.3.2): "`Cart(𝒞)` the subcategory of `H_𝒞` on the cartesian fibrations …" → defined as §13.1.1
defines `coCart(𝒜)`: objects the pairs isomorphic in `H_𝒞` to a cartesian fibration, morphisms preserving cartesian
edges after such replacements (well defined by Part CartesianFibrations §6.3.5 on opposites), hence replete. *Needs:*
gains §13.1.1, CartesianFibrations §6.3.5.

Evidence: the reviewer's witness holds. For `C = J`, `(Δ[0], {0} → J)` is an object of `coCart(𝒥ᵒᵖ)` (§13.1.1, third
Check); its opposite `(Δ[0], {0} → J)` is not a cartesian fibration (the edge `1 → 0` has no lift ending at the vertex
over `0`), so the old `Cart(𝒥)` did not contain it and "the restriction of `σ` on slices" did not map `coCart(𝒞ᵒᵖ)`
into `Cart(𝒞)`. Under the new definition it is an object, being isomorphic to `(J, id)`. The equivalences
`Fun(Cᵒᵖ, 𝒬) ≃ Cart(𝒞)`, `Fun(Cᵒᵖ, 𝒬_Kan) ≃ RFib(𝒞)` and the Check of §13.3.2 are unchanged: the route's functor
`f ↦ (Φ_{Cᵒᵖ}(σ ∘ f))ᵒᵖ` takes values in honest cartesian (right) fibrations, which are objects under either reading.

Pattern: `LFib(𝒜) ⊆ coCart(𝒜)` (§13.1.1 API) and `RFib(𝒞) ⊆ Cart(𝒞)` are full subcategories on the honest left and
right fibrations; nothing maps into them by a construction defined only up to isomorphism (`Φ_A` of a diagram of Kan
complexes and its opposite form are honest left and right fibrations, and `σ` carries the one to the other), and an
equivalence onto them needs essential surjectivity only up to isomorphism, so they are left as written and stay
parallel to each other. §13.2.1 ("takes values in `coCart(𝒜)`, which is replete") is now matched by `Cart(𝒞)` for the
naturality "as in §13.2.1" of §13.3.2.

## RT-LimitsColimitsAndKanExtensions~1a/C03 (small correction) — applied

Old → new: the *Needs:* lines of §8.1.3, §8.3.5, §9.1.2 and §12.3.4, which state hypotheses through the exponential
cofinality of a cardinal, now cite Part InfinityCategoryFoundations §14.0.3; "From TauCetiRoadmap.InfinityCategoryFoundations"
gains "§14.0.3: The exponential cofinality `ecf(λ)` of an infinite cardinal."

Evidence: InfinityCategoryFoundations §14.0.3 (at the head of its open pull request) defines `ecf(λ)` for an infinite
cardinal (Kerodon, Def. 4.9.3.16; HTT, Def. A.2.6.3), and its introduction to §14.0 says the notion is not in Mathlib;
the four sections above are the only uses here (search for "exponential cofinality" and `ecf`).

Pattern: the Dependencies of Layer 9 and Layer 12 now name §14.0.3 too (Layer 8's already lists "§14 (sizes)").

## RT-LimitsColimitsAndKanExtensions~1a/N01 (format note) — applied

Old → new: route of §5.1.1 "by §9.3.2 and Part InfinityCategoryFoundations §11.3.14" → "by Part
InfinityCategoryFoundations §9.3.2 and §11.3.14"; §5.1.2 (e) "by §9.3.6 (b)" → "by Part InfinityCategoryFoundations
§9.3.6 (b)"; §5.3.5 "(§5.1.1, §9.5.5)" → "(§5.1.1; Part InfinityCategoryFoundations §9.5.5)"; §13.3.2 "along §6.9.3" →
"along Part Straightening §6.9.3"; §13.4.2 "of §3.0.1" → "of Part Straightening §3.0.1".

Pattern: a script listed every `§` token that is not a label of this roadmap and has no Part, roadmap or source name
before it in its clause. Besides the five above it found the opening of Layer 3, "cocartesian fibrations (§3.3, §7.4)":
this roadmap has no §7.4 (Layer 7 is §7.1–§7.3, unchanged since the design), and the section meant is §7.3 "Relative
colimits for cocartesian fibrations"; corrected to "(§3.3, §7.3)". The list inside the statement of §5.1.1, which
announces "those of Part InfinityCategoryFoundations", stays, as the reviewer allows. The remaining hits are
continuations of lists opened by a Part's name and the Cisinski–Nguyen numbering in the References.

## RT-LimitsColimitsAndKanExtensions~1a/N02 (format note) — applied

Old → new (Scope and ownership, boundary with GeneralizedCohomology §2.11, first item): "now Tau Ceti library facts,
cited by both" → "Tau Ceti library facts, cited by both". No other "now" narrates a change (search).

## RT-LimitsColimitsAndKanExtensions~1a/N03 (format note) — applied

Old → new (§1.3.4), reworded: "… (1) `C ≃ N(P)` for some partially ordered set `P`; (2) every object `X` is a power
of itself by every nonempty simplicial set `K`, through the constant map `K → Hom_C(X, X)` at `id_X`; (3) each object
has a power by the discrete simplicial set on `S`"; the hypotheses reworded likewise.

Evidence: the old (2) ran beside Kerodon, Prop. 7.1.2.15 (Kerodon line 54966–54968) clause for clause. The mathematics
is unchanged ("locally `κ⁺`-small" is kept as the defined term of Part InfinityCategoryFoundations §14.3, already in
the *Needs:* line); the Check of §1.3.4 is recomputed in the table below.

## RT-LimitsColimitsAndKanExtensions~1a/N04 (format note) — applied

Old → new (§8.2.2): "*Needs:* §8.2.1; Part Straightening §4.1.1, §4.3.12." → "*Needs:* §8.1.3, §8.2.1; Part Straightening
§4.1.1, §4.3.12.", since its route identifies `π₀` of the morphism spaces "by precomposition with `α` and §8.1.3".

## RT-LimitsColimitsAndKanExtensions~1b/C01 (small correction) — applied

Old → new: `hasColimitsOfSize_ihom` is deleted from `Suggested.lean`; README §4.1.1 now says the file states (b) as
`isColimit_iff_forall_isColimit_evalAt` and the existence of limits in (c) as `hasLimitsOfSize_ihom`, "the existence
of colimits in (c) follows from (b) in one step and is not restated there"; the module docstring's list says the same.
Statement (c) stays in the README.

Evidence: checked in Lean, not only on paper. A scratch copy of `Suggested.lean` with
`example (B C : SSet.{max w u}) [Quasicategory C] [C.HasColimitsOfSize.{w, u}] : ((ihom B).obj C).HasColimitsOfSize.{w, u} := ⟨fun _ p ↦ (isColimit_iff_forall_isColimit_evalAt p fun _ ↦ HasColimitsOfSize.exists_isColimit _).1⟩`
elaborated with no error (`lake env lean`, exit 0). The class at the pin (`SSet.HasColimitsOfSize`,
`TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`, one field `exists_isColimit` over `K : SSet.{w}` and
`uliftFunctor.obj K ⟶ C`) is what makes the instantiation at `max w u` work. The limit form stays: no limit form of the
levelwise criterion is stated, so `hasLimitsOfSize_ihom` is not a corollary of the file. No roadmap on main or at an
open head names `hasColimitsOfSize_ihom` (`roadmaps grep`: no match).

## RT-LimitsColimitsAndKanExtensions~1b/C02 (small correction) — applied

Old → new: §12.4.3 "HTT, Lemma 6.1.3.14, p. 550" → "HTT, Thm 6.1.3.9 (4), p. 548, with Lemma 6.1.3.14, p. 550"; the
docstring of `isColimitDiagram_iff_isCartesianTransformation_spaces` likewise; the HTT `locator` in `sources.toml`
gains "Thm 6.1.3.9 (p. 548)".

Evidence: HTT line 25563–25582: Theorem 6.1.3.9, condition (4), is the statement made (a transformation into a colimit
diagram, cartesian on `K`, has a colimit diagram as source exactly when it is cartesian), for a presentable
∞-category; it stands under the page whose running head is 548 (the next page marker's running head is 549, HTT line
25593). HTT line 25671–25682: Lemma 6.1.3.14 proves conditions of the form (1) for `𝒮` (universality and stability of
cartesian transformations under pushouts), printed p. 550 (running head 551 at HTT line 25685 is the next page). The
reviewer's reading is right; HTT Lemma 6.1.3.14 is cited nowhere else.

## RT-LimitsColimitsAndKanExtensions~1b/C03 (small correction) — applied

Old → new (module docstring; README §5.2.2, §5.3.1): "their own form is about the final maps of §9.3.1 …, which the
pins lack" → only the §9.3.1 form lacks a carrier; through Kerodon's right cofinal maps (`SSet.ihomOver`,
`SSet.RightFibration`) and `SSet.IsFinal` they are statable and, into ∞-categories, coincide with EnhancedDerivedSheaves
§E0.4 (Theorem A, colimit characterization), not restated.

Evidence: Kerodon Def. 7.2.1.1 (Kerodon line 57037–57041): `f` is right cofinal when precomposition gives a homotopy
equivalence `Fun_{/B}(B, B̃) → Fun_{/B}(A, B̃)` for every right fibration `q : B̃ → B`. At the pin, `SSet.ihomOver`
(`TauCeti/AlgebraicTopology/SimplicialSet/InternalHom/Basic.lean`, line 321), its restriction `SSet.ihomOver.pre`
(line 383), `SSet.RightFibration` (`…/AnodyneExtensions/LeftRight/Basic.lean`, line 149) and
`SSet.IsWeakHomotopyEquivalence` express it. EnhancedDerivedSheaves §E0.4 on main: "By the quasicategorical Theorem A
this agrees with Joyal's definition through right fibrations, and it holds exactly when … a cocone … is a colimit cocone
if and only if its restriction along `f ⋆ Δ[0]` is", with *isFinal_iff_colimit*. §5.2.2 is worded as "one direction of"
that characterization (the other direction is §8.3.5). `SSet.RightFibration` is added to the Tau Ceti contracts.

## RT-LimitsColimitsAndKanExtensions~1b/N01 (format note) — applied

Old → new: the docstring of `IsColimitDiagram` opened "12.1.2." → "12.4.3.", the README section that introduces the
name ("with `IsColimitDiagram` for colimit diagrams `K▷ → C`"); §12.1.2 defines universal colimit diagrams and does
not use the name.

## RT-LimitsColimitsAndKanExtensions~1b/N02 (format note) — applied

Old → new (`sources.toml`, Kerodon `version_note`): "at every label of the design" and "Corrections the design makes"
are gone; the shortened note (see the gate repair below) says "Statements the roadmap corrects". No other "design"
remains in the manifest.

## RT-LimitsColimitsAndKanExtensions~1b/N03 (format note) — applied

Old → new: the third bullet of "Downstream consumers" (GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §E0.4,
§E0.7, §E3.1 "may cite this roadmap") becomes a paragraph of "Scope and ownership" after the EnhancedDerivedSheaves
boundary, pointing to "the two boundaries above". The two consumer bullets for the planned later Parts are unchanged.

## Checks

- **Elaboration.** `lake env lean packages/LimitsColimitsAndKanExtensions/Suggested.lean` from the content checkout:
  exit 0, no error, 12 warnings "declaration uses `sorry`" (the 12 theorems; 10 definitions with real bodies).
- **Signatures (`#check @`).** A scratch copy of the file with `#check @name` for all 22 declarations, elaborated once:
  every type is the one recorded before this round (scratch `signatures.md`) except that `hasColimitsOfSize_ihom` is
  gone; the file has no `variable` block, so no binder can be lost; each type agrees with its README statement
  (§1.1.1, §1.1.2 (c), §2.2.1, §3.2.1, §4.1.1 (b) and (c) limits, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1,
  §12.1.1, §12.4.3). Only docstrings changed otherwise.
- **Dependency check** (command of the brief), output in full:

      depcheck: 35 roadmaps, 148 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy** of README, `Suggested.lean`, `metadata.toml`:
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0
  no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`;
  `git=1` only because the scratch copy is not a git repository.
- **Citations** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere.
  `SSet.RightFibration` and `SSet.ihomOver` checked at the pin by hand (lines above).
- **Gate repair: `sources.toml` Kerodon `version_note` was 1030 characters.** It is now 357 characters (TOML parses;
  the other notes run 81–392). It keeps the PDF version and numbering, plus one short pointer per corrected statement:
  Cor. 7.2.2.14 (§5.2.4), Prop. 7.3.3.21 (2) (§6.3.3 (b)), Cor. 7.6.1.25 and 7.6.5.14 (§11.1.1, §11.4.1 (c)). It
  drops the prose explaining each correction, which the README already states at those sections. It also drops the
  section map for Rem. 3.4.0.11, Prop. 3.3.3.17 and Props 8.6.8.13/16 and Rem. 8.6.8.7, all of which stay in the
  entry's `locator`. Nothing else changed.

## Supplier citations of the changed sections

The family Parts were read at the head of the open pull request that adds them with the family index,
AdjointFunctorsAndLocalizations at the head of its open pull request, EnhancedDerivedSheaves and GeneralizedCohomology
on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3.4 | InfinityCategoryFoundations §14.3 | yes | yes | defines locally κ-small ∞-categories (§14.3.1) |
| §1.3.4 | InfinityCategoryFoundations §11.3.20 | yes | yes | ∞-categories equivalent to posets ⇔ morphism spaces empty or contractible |
| §5.1.1 | InfinityCategoryFoundations §9.3.2 | yes | yes | final monomorphisms are the right anodyne maps |
| §5.1.1 | InfinityCategoryFoundations §11.3.14 | yes | yes | `X` final ⇔ `{X} ↪ C` right anodyne |
| §5.1.2 | InfinityCategoryFoundations §9.3.6 | yes | yes | (b) `f × 𝟙 K` final for final `f`, dually initial |
| §5.2.2 | EnhancedDerivedSheaves §E0.4 | yes | yes | colimit characterization of `SSet.IsFinal` (*isFinal_iff_colimit*); named, not consumed |
| §5.3.1 | EnhancedDerivedSheaves §E0.4 | yes | yes | Theorem A: agreement with Joyal's definition through right fibrations; named, not consumed |
| §5.3.5 | InfinityCategoryFoundations §9.5.5 | yes | yes | finality invariant under composition with categorical equivalences |
| §8.1.3 | InfinityCategoryFoundations §14.0.3 | yes | yes | definition of `ecf(λ)` |
| §8.3.5 | InfinityCategoryFoundations §14.0.3 | yes | yes | definition of `ecf(λ)` |
| §9.1.2 | InfinityCategoryFoundations §14.0.3 | yes | yes | definition of `ecf(λ)` |
| §12.3.4 | InfinityCategoryFoundations §14.0.3 | yes | yes | definition of `ecf(λ)` |
| §13.3.2 | CartesianFibrations §6.3.5 | yes | yes | an equivalence of cocartesian fibrations preserves cocartesian edges; applied to opposites |
| §13.3.2 | Straightening §6.9.3 | yes | yes | `Ψ : 𝒬 → QC`, `Φ` mutually inverse, matching the universal fibrations |
| §13.4.2 | Straightening §3.0.1 | yes | yes | `X ↦ Xᵒᵖ` isomorphism of simplicial categories, restricting to `QCat` |
| Scope and ownership | InfinityCategoryFoundations, CartesianFibrations, Straightening, AdjointFunctorsAndLocalizations (naming) | yes | yes | each calls this Part "LimitsAndKanExtensions" (C01) |
| Scope and ownership | GeneralizedCohomology §2.11; EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 | yes | yes | sentence moved from Downstream consumers; not consumed |

## Record of the adversarial pass (changed statements)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §13.3.2 `Cart(𝒞)` (new definition) | `C = Δ[0]`; `C = J` with `(Δ[0], {0} → J)`; `C = Δ[1]` with the diagonal over `pr₂` | `Δ[0]`: every functor to a point is a cartesian fibration, `Cart = H = coCart`. `J`: `{0} → J` not cartesian (edge `1 → 0` has no lift ending over `0`), pair isomorphic to `(J, id)`, so an object; `σ` image of the `coCart(𝒥ᵒᵖ)` object now lands in `Cart(𝒥)`. `Δ[1]`: cartesian edges of `pr₂` are `(i,0) → (i,1)`, the diagonal sends `0 → 1` to `(0,0) → (1,1)`, not a morphism: not full | replete, not full; equivalences of §13.3.2 unchanged | C02 |
| §13.3.2 `RFib(𝒞)` | `C = J`, `(Δ[0], {0} → J)` | not a right fibration, isomorphic to `(J, id)`, which is | essential image unchanged; parallel to `LFib(𝒜)` | none |
| §1.3.4 (reworded) | `N(Fin 2)`; `B(ℤ/2)`; `K = ∅` | `N(Fin 2)`: Hom spaces `pt` or `∅`, (1)–(3) hold. `B(ℤ/2)`: a power by `S` needs a Hom space with `2^κ > κ` components, excluded by local `κ⁺`-smallness: (3) and (1) fail, as the Check says. `K = ∅`: power by `∅` is a final object, false for `N(Fin 2)`: "nonempty" in (2) is needed | true as reworded | N03 |
| §4.1.1 (c) colimits, Lean removed | universes `w`, `u`; `B = ∅` | one-term proof elaborates; `Fun(∅, C) = Δ[0]` has all colimits | corollary of (b) | 1b/C01 |
| §5.2.2 / §5.3.1 (reason) | `{1} → Δ[1]`, `{0} → Δ[1]` | `{1}`: `SSet.IsFinal` (`SSet.stdSimplex.isFinal_const_last`), right cofinal (sections over a right fibration restrict to the fiber over the final vertex), colimit of a `Δ[1]`-diagram = its value at `1`. `{0}`: none of the three (`SSet.stdSimplex.not_isFinal_const_zero`) | the Kerodon form agrees with `SSet.IsFinal` on both; claim of statability checked at the pin | 1b/C03 |
| §12.4.3 locator | `K = ∅`; `K = B(ℤ/2)` free over trivial | as recorded by both reviews: both sides true in `𝒮`; in sets the square has `2 ≠ 1` points | HTT Thm 6.1.3.9 (4) is this statement for presentable `X ∋ 𝒮` | 1b/C02 |
| Exponential cofinality uses (§8.1.3, §9.1.2) | `λ = ℵ₁` | `ecf(ℵ₁) = ℵ₀` (InfinityCategoryFoundations §14.0.3 API), so `C` finite; finite limits of countable Kan complexes are countable | hypotheses unchanged, only the citation added | 1a/C03 |
| Layer 3 opening "(§3.3, §7.3)" | — | §7.3 is "Relative colimits for cocartesian fibrations" (§7.3.1, §7.3.2) | the section meant | 1a/N01 pattern |

## For the maintainer

- `Suggested.lean` now has 22 declarations (12 theorems, 10 definitions): `hasColimitsOfSize_ihom` is removed; no
  other roadmap names it. No other Lean name changed.
- No supplier addition (`additions.json` stays empty); `design/plan.json` and `metadata.toml` are unchanged. No new
  source; the HTT locator list gains Thm 6.1.3.9.
- New supplier citation: InfinityCategoryFoundations §14.0.3 (the family Part in its open pull request; the Part was
  already a supplier, so no new dependency). Ownership against open pull requests: this round adds no construction,
  only citations and wording, so no new ownership question arises.
- Nothing in the reviews read as an instruction; their HTML comments carry review metadata only.
