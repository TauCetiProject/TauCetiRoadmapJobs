# Repair report: ArithmeticGaussianGeometries, package round 2

One review (REV-PKG-ArithmeticGaussianGeometries): one finding (F01), three small corrections (C01–C03) and one format note (N01). All five are applied. The evidence for each is in the sections after them.

## F01 (P2) — applied

`Suggested.lean` adds `IsSystemHom`, `IsRankPreservingAction` (supplier bodies, verbatim) and `Alphabet.IsLocalData.act_apply_eq_apply_action`: `act g ι (r ι S) = r ι (φ g ι S)` for every rank-preserving action `φ` with `φ_g((F x)_b) = (F(g·x))_b`. README 5.1(b): "with φ the action (8.5)" → "for every such action φ, such as 8.5's". Lean line, route, Needs line and contracts match.

## C01 (small correction) — applied

Suggested.lean docstring and README Conventions "Lean" bullet: "restated with the same bodies as those roadmaps' companion files" → companion bodies are kept where a supplier's companion file declares the definition. The seven prose-only notions (`LatticeWord`, `LatticeWord.wordValue`, `IsDenselyGenerating`, `oneCoordScale`, `IsClosedSystemHom`, `IsClosedSystemIso`, `Alphabet.IsColumnRealisation`) are named, as formalised here from supplier prose.

## C02 (small correction) — applied

Source line of 6.2: "(AAC26, SRI/IntervalIntegralHanti.lean.)" → "(…, for systems over a field.) The statement over a commutative ring R is this roadmap's, by the same route…". Same pattern, sources over ℤ: 1.2 (LSD/SubCarrier.lean) and 1.3 (SRI/AlgebraMapIff.lean) gain "in closed systems over ℤ"; 6.1 (SRI/Low.lean) gains that clause plus the ring sentence.

## C03 (small correction) — applied

Source line of 4.2: CLM/AevalEqRange.lean is removed. That file assumes the two-column identity (its `hp : ValuationBoundCondition …`) rather than proving it. Its citations at 4.3 and 4.4, for results the file does prove, stay.

## N01 (format note) — applied

Layer 1 Dependencies: 1.3 now also lists LatticeSystemsWithRealScalingAndPlaces §5.3 and ContinuousRankLatticesAndFiltrations §1.3. 1.2, which had the same gap, adds ContinuousRankLatticesAndFiltrations §§1.1 and 10.1. Layers 2–6 had the same omission and are repaired too. Everything is in §/§§ form; a script confirms that each of the 23 sections' Dependencies cite exactly their Needs ids.

## Evidence

**F01.**
- *The new definitions.* The bodies of `IsSystemHom` and `IsRankPreservingAction` match the companion files of ContinuousRankLatticesAndFiltrations (`IsSystemHom`, its 9.3) and EntropyProfilesAndGaussianModelsPartII (both) character for character. This was checked by an awk comparison of declaration blocks.
- *The theorem's name.* The review's `act_apply_eq` was not used. It is too close to the structure field `Alphabet.IsLocalData.act_apply`, which is the `a_g(U x) = U(g·x)` axiom.
- *Why "every such action" is the faithful reading.* EntropyProfilesAndGaussianModelsPartII 8.5 (`Alphabet.IsRepresentation.exists_action`) gives existence only. Any such φ is unique, though:
  - two such actions agree on the steps, hence on their generated family (each is a system morphism on distinguished subspaces);
  - both are rank-distance isometries;
  - so they agree on its closure, which is all of M (`IsRankDense` in `Alphabet.IsRepresentedModel`).
- *Route.* The route of (b) now cites the hypothesis on φ where it cited 8.5.
- *Needs and contracts.* 5.1's Needs line adds ContinuousRankLatticesAndFiltrations §12.1, because the statement names rank-preserving morphisms. The supplier contracts for ContinuousRankLatticesAndFiltrations 9.3 and 12.1 now say they are used in 5.1(b).
- *The docstring* lists the new theorem among the headlines.

**C01.** The declaration blocks of the final `Suggested.lean` were compared with those of the six supplier companion files, each read at its open head with `roadmaps show --file Suggested.lean`:
- 75 blocks are identical to a supplier block (73 before, plus the two new definitions);
- 7 are the prose-only notions above;
- 14 are this roadmap's own (6 definitions and 8 theorems).

RealisationOfMatrixRankFunctionalsPartII is a board design with no Lean file. EntropyProfilesAndGaussianModelsPartII's file has no closed-realisation declaration. Its only word type is `SubspaceWord`, a different object.

**C02.** The source's settings:
- AAC26 SRI/IntervalIntegralHanti.lean line 43 is `variable {K : Type} [Field K]`, and the theorem is at line 59.
- The closed systems of the source are over ℤ: `ClosedSubmoduleSystem extends LatticeSystem.{0} ℤ`. The variables of SubCarrier.lean (line 19), AlgebraMapIff.lean (line 17) and Low.lean (line 20) range over this type.

The routes of 6.1 and 6.2 use only:
- the modular law and purity;
- that scale_φ preserves rel;
- the axioms of ContinuousRankLatticesAndFiltrations 10.1;
- monotonicity of rank;
- one real integral inequality.

All of these hold over any commutative ring.

**C03.** AAC26 CLM/AevalEqRange.lean line 17 takes `hp : ValuationBoundCondition PartitionPath.IsFinitelySupportedFiltration (Z.Δ ℓ)` as a standing variable. `ValuationBoundCondition` (SRI/SubUZero.lean lines 41–43) is the identity f(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ) on common chains, which is the conclusion of 4.2.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticGaussianGeometries/Suggested.lean`, run from the content checkout, gives exit 0. There are eight warnings "declaration uses `sorry`", at lines 965, 1017, 1067, 1118, 1170, 1200, 1232 and 1268, and nothing else. The eighth is the new theorem.

**Signatures.** A scratch file holds the final `Suggested.lean` plus `#check @name` for all 95 declarations, and it elaborates.
- The new theorem's elaborated type carries every binder of its README statement: the model `hP`, `hf`, `hloc`, `φ`, `hφ`, `hstep`, `g`, `hg`, `ι`, `[Finite ι]` and `S ∈ DM ι`.
- The file has no `variable` block, so no binder can be lost.
- The other 92 declarations are unchanged.

**Dependency check** (the brief's command):

```
depcheck: 49 roadmaps, 177 edges, 0 problem(s)
```

The unedited README gives the same line. The review's "42 roadmaps, 142 edges" differs because the content checkout has moved since then.

**Scratch package gate** (unedited package as the base, final files as the head): `gate ArithmeticGaussianGeometries: set_option=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 … OK`, with all counts 0.

**Supplier-list signs.** `depgraph.sign_problems` against the unedited README finds 0 problems in the changed lines. The 33 bare-form lists that remain are in Needs lines this round did not touch. The Dependencies paragraphs now carry each of those edges in § form.

**Citations.** `roadmaps resolve` on the final README finds one lead: "385: RealisationOfMatrixRankFunctionalsPartII §6.4: no roadmap … on main or in an open pull request". This is a false positive. That roadmap is an accepted board design, already cited at 3.3's Needs line and in the merge order. The lead appears now because the Dependencies paragraph writes the citation with §.

**Other files.** `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. No supplier addition changed, and no gate failure was listed for this round.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.1(b) / `act_apply_eq_apply_action` | g = 1 | `act_one`, `map_one`: r(S) = r(S) | holds | none |
| same | ι = ∅ | W^∅ = 0, both sides the unique submodule | holds | none |
| same | S = W^ι | φ_g(⊤) = ⊤ (`map_top`); r(W^ι) pure of lr card ι, so r(W^ι) = o^ι; a_g(o^ι) = o^ι (`apply_coordPower`): o^ι = o^ι | holds | none |
| same | S = 0 | φ_g(0) = 0 (`map_bot`); r(0) pure of lr 0, so r(0) = 0; a_g(0) is a closed X with rel(X, a_g S′) = 0 for all closed S′, so X = 0: 0 = 0 | holds | none |
| same | g a renaming on a set disjoint from the support of x | g·x = x, so both sides are A_b(x) | holds | none |
| same | wrong convention a_g∘r = r∘φ_(g⁻¹) | 3-cycle 0→1→2 at a coordinate with 3 letters, Y = {{0},{1,2}}: g·Y has classes {{1},{0,2}}, g⁻¹·Y has {{2},{0,1}}; `hstep` and `act_apply` both transport by g·x = x.comap g⁻¹ | the variant is excluded | none |
| same, vacuity | hypotheses satisfiable? | φ from EntropyProfilesAndGaussianModelsPartII 8.5 (rank-dense steps from `hP`); local data exist by 5.1(a) | not vacuous | none |
| 5.1(b) route via 2.3 | hypotheses of 2.3 | M rank-preserving action (`hφ`); action on T (`isClosedSystemIso_act`, `act_one`, `act_mul`); 𝒰 = steps, dense (`hP`, over ℤ by 2.2(c)); on 𝒰: a_g(A_b(x)) = A_b(g·x) = r((F(g·x))_b) = r(φ_g((F x)_b)), using `apply_step` at g·x, which is finitely supported (a renaming on J sends a filtration on I to one on I ∪ J) | complete | route cites the hypothesis on φ |
| 6.2 over R (C02) | one-column Check; R = ℤ/6ℤ (non-domain) | icr(β′) = ∫(1_(a≤β′) − 1_(a<0)) = β′, so sh = 1 = g(β − δ); the route uses only monotonicity of rank, which holds in any finite-mass system | holds | source clause |
| 6.1 over R (C02 pattern) | the ℚ-system Check; n = 0 | left 0 + rel(o, scale_ϑ o) = ϑ, L = scale_(3ϑ)(o), rel(scale_(2ϑ)o, L) = ϑ; n = 0: 0 ≤ rel(B, L) | holds | source clause |
| 4.2 sources (C03) | AevalEqRange.lean | hypothesis `hp` = 4.2's conclusion (SubUZero.lean lines 41–43) | citation wrong | dropped |
| Dependencies = Needs (N01) | all 23 sections | sets of (roadmap, id) equal in all 23 (script) | consistent | 6 paragraphs |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1(b) | EntropyProfilesAndGaussianModelsPartII 8.5 | yes, open head | yes: an action of 𝒢 by rank-preserving morphisms with φ_g((F x)_b) = (F(g·x))_b | example of the hypothesis |
| 5.1 | ContinuousRankLatticesAndFiltrations 12.1 | yes, open head ("Rank-preserving morphisms and actions") | yes | new on the Needs line |
| Lean `IsSystemHom` | ContinuousRankLatticesAndFiltrations 9.3 | yes ("Morphisms, actions and congruence preorders") | yes | body identical to its companion file |
| Dependencies, Layers 1–6 | the Needs-line ids | as on the Needs lines | unchanged citations | rewritten only |

## Ownership

- The 5.1(b) equivariance was already this roadmap's own statement in the README. `roadmaps grep` for `IsLocalData.` and for the commuting of local data with the renaming group finds no other roadmap stating it, on main or at the open heads.
- `IsSystemHom` and `IsRankPreservingAction` are restated supplier definitions. Their owners are ContinuousRankLatticesAndFiltrations 9.3 and 12.1, and they are listed under the supplier contracts.

## For the maintainer

- New Lean name: `TauCetiRoadmap.ArithmeticGaussianGeometries.Alphabet.IsLocalData.act_apply_eq_apply_action`. No Lean name is renamed or removed. ArithmeticGaussianGeometriesPartII, the consumer at its open head, cites no Lean name of this file.
- README 5.1(b) is now stated for every rank-preserving action of 𝒢 that moves the steps. Any consumer that used "the action of 8.5" is covered, since that action is one of them.
- The bare-form supplier lists that remain in untouched Needs lines (33) predate this round. The rewritten Dependencies paragraphs carry each edge in § form.
