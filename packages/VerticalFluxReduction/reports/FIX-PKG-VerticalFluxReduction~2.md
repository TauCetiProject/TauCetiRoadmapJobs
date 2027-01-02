# FIX-PKG-VerticalFluxReduction~2

Repair of the package `VerticalFluxReduction` after the review `REV-PKG-VerticalFluxReduction` (round 2, board pull request #46581, head 20939f9). Files changed: `packages/VerticalFluxReduction/README.md` only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## F01 (P1) — not actionable in this package: GlobalAndLocalRegistersPartII has a filed target and a triage but no design and no line in the merge order; designing it and placing it before this roadmap, as its triage already plans, is a merge-order and scope decision outside this package

What was checked:
- **Where GlobalAndLocalRegistersPartII stands.** `packages/GlobalAndLocalRegistersPartII/` holds `filed.md`, `target.md` and a triage report, and nothing else. The only board pull request with that name is the merged target submission #42942. It is not in `merge-order/ORDER.txt` (the board's checkout or origin/main), not on content main, and not among the 535 open roadmap pull requests. So no README, design or package of it exists anywhere.
- **What its triage says about the order.** Its triage, Convention C4, places it "before Parts IV and V and VerticalFluxReduction", after HyperfiniteLengthCategories I–III, RestrictionSpacesOfStations and ValuationsOfOrderedFields. All of those are earlier than this roadmap's line 627. The same triage, under Boundaries, says "the strictification motor is VerticalFluxReduction Part I's" and that GlobalAndLocalRegistersPartII "proves what holds for every motor". Its C1 list of what VerticalFluxReduction cites matches the ids used here.
- **What the finding asks for.** It asks for the model M(H(p)) and the legal lifting rules. In the filed text that model is GlobalAndLocalRegistersPartII's first headline, §14 (Layer 5). Its fields are proved by its §§11–13, which rest on §§1–10: syntax, budgets, markets, knowledge at a precision, actions, boards and silence, cards, points and zones.

Why no edit of this package settles it:
- *Stating those units here* would move a sixteen-section roadmap, or nearly all of it, into this one. That plans again what another roadmap's filed text plans, against the principle that what another roadmap plans is imported by name and section. It would also invert ownership for GlobalAndLocalRegistersPartIV and PartV: their accepted or submitted designs cite GlobalAndLocalRegistersPartII §§1–6 and 14–16 for the same markets, motors and model.
- *A supplier addition* is not possible either. Additions go only to roadmaps on main, and the own-section rule covers suppliers that are completed or in a pull request. GlobalAndLocalRegistersPartII is neither. These statements are general theory of motors, not special to plates.
- *The repair that settles it* is the finding's second option: GlobalAndLocalRegistersPartII is designed and enters the merge order before line 627. This roadmap's citations follow its filed numbering, the numbering its triage C1 binds its design to. Neither the design nor the merge-order file can be edited from this package.
- Precedent: the same family's FIX-DESIGN-GlobalAndLocalRegistersPartV~2 answered its F02 ("Parts II–IV have no design") as not actionable.

Edits made for accuracy only:
- The opening's neighbour sentence and the Conventions now say that the markets, layouts, motors, tickets, cards and zones are those GlobalAndLocalRegistersPartII *plans*, instead of the present-tense "supplies" and "are GlobalAndLocalRegistersPartII's".
- The Conventions bullet on the family's suppliers says that GlobalAndLocalRegistersPartII is cited at the numbering of its filed text.
- The unconditional strictification theorem (3.7(c), 5.13(c)) and its status, proved in the collection's Lean development, are unchanged, as the finding asks.

## F02 (P2) — applied differently

The finding is right: the bare `Name 2.5` form on the *Needs:* lines and in the Dependencies hid 117 supplier citations from the section check. The suggested repair, `§` on the *Needs:* lines, cannot be submitted, because the section check refuses every signed citation of a roadmap that has no README on main or in an open pull request. I tested it on a scratch copy of the repaired README, with the signed lists restored to the *Needs:* lines: `sections: 117 finding(s)`, all `UNRESOLVED: … no roadmap has that name`. By roadmap: HyperfiniteLengthCategories 22, HyperfiniteLengthCategoriesPartII 20, HyperfiniteLengthCategoriesPartIII 51, HyperfiniteLengthCategoriesPartVI 1, ExtractionOfGaussianFlags 5, GlobalAndLocalRegistersPartII 18. The worker refuses a package with any such line.

So the edges are now exposed in signed form where the checks read them without refusal (old → new):
- **Needs lines.** The bare family items are gone from every *Needs:* line. Each such line now ends with a pointer that names the family roadmaps the section uses, for example "and the sections of HyperfiniteLengthCategoriesPartIII and ExtractionOfGaussianFlags that the Dependencies of this layer list for this section". Own ids, the signed suppliers (ContinuousRankLatticesAndFiltrationsPartIII §2.2, DimensionModulesAndDefinableSubspaces, and RestrictionSpacesOfStations §5.19, new, see F03) and Mathlib names stay on the *Needs:* lines.
- **Dependencies.** The `### Dependencies` paragraphs of Layers 1–5 now cite every family section signed, per section: "1.1 uses HyperfiniteLengthCategories §§2.5, 3.6, 3.7, 4.10 and 4.11, HyperfiniteLengthCategoriesPartII §§1.2, …", and so on.
- **Conventions.** The contrary convention of the "family's suppliers" bullet (ids "without a section sign") is replaced by a sentence saying where the signed lists are.

Evidence that nothing was lost or changed:
- A script parsed the original README's bare *Needs:* citations, its original Dependencies and the new signed Dependencies. For each of the 13 sections 1.1–5.13 the three sets of (roadmap, section) pairs are equal (16, 9, 9, 11, 10, 10, 14, 13, 7, 3, 5, 2 and 8 pairs). No bare family id remains on any line.
- The worker's `depgraph.supplier_edges` finds the same eight supplier roadmaps before and after (now read from the Dependencies lines), plus RestrictionSpacesOfStations. `depgraph.sign_problems` gives `[]`.
- The section check gives 0 findings and the dependency check 0 problems (outputs below).
- The finding's own table checks every family id against the board designs. GlobalAndLocalRegistersPartII's ids are the expectations of its filed numbering (F01).

When these six roadmaps reach content pull requests, the signed lists can be copied onto the *Needs:* lines.

## F03 (P2) — applied

Verified. RestrictionSpacesOfStations §5.19(d), read in `RestrictionSpacesOfStations/README.md` at #9131 head 6d21986, states the grading on pairs for every weight of a length category in the sense of HyperfiniteLengthCategoriesPartIII §4.17: w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V) for zones U of A, V of B and f : A → B, with submodularity at f = id. It proves this by the same shear. Its Scope claims the statement, and RestrictionSpacesOfStations precedes this roadmap in the merge order (line 624 against 627). It names this roadmap's later Parts, not this one, among its consumers, so citing it makes no cycle.

Old → new in 2.6(a):
- The two inequalities are now cited as RestrictionSpacesOfStations §5.19(d), not restated.
- 2.6(a) keeps, as targets with a new short route: w(ker(U, f)) ≤ w(U) (the weight axiom with w(f(U)) ≥ 0), w(where) ≤ w(U) + w(V), w(U ⊓ V), w(U ⊔ V) ≤ w(U) + w(V), and the closure of the zones of weight 0.
- RestrictionSpacesOfStations §5.19 is added to 2.6's *Needs:* line and the Layer 2 Dependencies. Scope ("leaves to other roadmaps") gains a line for it, and a `### From TauCetiRoadmap.RestrictionSpacesOfStations` contract is added.
- The Check (0 + 2 = 1 + 1) stays.

Pattern: no other statement of this roadmap restates RestrictionSpacesOfStations. Its §5.19(c) has zero-height closure only for the heights of a gauge, not for every weight, so 2.6(a) keeps its zero-weight claims.

## F04 (P2) — applied

Verified: for X = 0, act(A)∘act(B), act(AB) and act(BA) are all the zero map X² → X², so "not act(BA)" fails.

Old → new: the 1.1 Check now gives AB = [[1, 0], [0, 0]] and BA = [[0, 0], [0, 1]]. It asserts the inequality only when X has a nonzero element x: at (x, 0), act(A)∘act(B) gives (x, 0) and act(BA) gives (0, 0). It notes that for X = 0 all three maps are 0.

Pattern: the 4.9 Check "The support hypothesis of (c)" made the same kind of claim. It concluded that the scan identity fails from a difference of matrix columns, which proves nothing on X = 0, or when scalar(X, x(k)_i) = 0. It now compares the matrices, and asserts the difference of scans only when scalar(X, x(k)_i) ≠ 0, at the element with y at j and 0 elsewhere (scalar(X, x(k)_i)y against 0). It notes that both sides are 0 for X = 0.

The other negative Checks already carry their nonvanishing hypothesis or compare arrows (matrices) rather than maps. These are the scalar Check of 1.1 (id + id ≠ 0), the arrow Checks of 1.2 and 4.8, the subspace Checks over a field in 2.4–2.6 and 0.14–0.15, and the toll Check of 5.13 (ℓ(X^A) > 0). The Conventions witness asserts no inequality.

## C01 (small correction) — applied

Verified in `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`. The general quotient of a lattice by an isotone valuation modulo a convex subgroup is its §0.21 (N = 0 allowed), which says it belongs after ContinuousRankLatticesAndFiltrationsPartIII §3.3; 4.12 there is the case of cut arrays. The comparison in 3.7(d) now cites ExtractionOfGaussianFlagsPartIV §0.21 at N = 0 and says where that roadmap places it. It stays a comparison: on no *Needs:* line and in no Dependencies paragraph.

## Checks

**Elaboration.** `lake env lean packages/VerticalFluxReduction/Suggested.lean`, run from the content checkout, exits 0. The only output is the four `declaration uses 'sorry'` warnings, at lines 52, 61, 74 and 85. The file is unchanged in this round. Its four elaborated signatures are those of the worker's listing of elaborated signatures for this round, with no lost binder, so the `#check @name` comparison has nothing new to compare. The README's four Lean names (`meetMap_le_iff`, `meetMap_map_sup`, `meetMap_eq_iff`, `exists_latticeHom_ker_iff`) are unchanged.

**Dependency check.**

```text
depcheck: 156 roadmaps, 818 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); RestrictionSpacesOfStations (#9131 at 6d21986)
sections: 0 finding(s) against b045b6747995 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate on a scratch clone** of content at b045b67, with the package copied in (the package has no supplier unit to apply; its one additions record is an own section, 0.15):

```text
gate VerticalFluxReduction: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`git -C content status --short` stayed empty.

**Citation resolver.** `roadmaps resolve` lists the family citations of the Conventions (board designs, and GlobalAndLocalRegistersPartII's filed numbering) and ExtractionOfGaussianFlagsPartIV §0.21 (board design, C01) as found nowhere. Each was checked in the board text named above. RestrictionSpacesOfStations §5.19 resolves.

No gate failure was listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6 | RestrictionSpacesOfStations §5.19 | `RestrictionSpacesOfStations/README.md` at #9131 head 6d21986, §5.19(d) | yes | grading on pairs and submodularity for every weight of HyperfiniteLengthCategoriesPartIII §4.17; zones U of A, V of B, any arrow f |
| 1.1–5.13 | the family suppliers (HyperfiniteLengthCategories, its Parts II, III, VI; ExtractionOfGaussianFlags; GlobalAndLocalRegistersPartII) | the same sections as before, now signed in the Dependencies | unchanged | per-section sets equal to the original ones (F02); GlobalAndLocalRegistersPartII: F01 |
| 3.7 (comparison only) | ExtractionOfGaussianFlagsPartIV §0.21 | `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`, §0.21 | yes, as a comparison | not a need (C01) |

## Adversarial pass on the changed statements

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 2.6(a) grading on pairs (cited) | w = dim, f = id, distinct lines ℓ₁, ℓ₂ of K² | dim(ℓ₁ ⊓ ℓ₂) + dim(ℓ₁ ⊔ ℓ₂) = 0 + 2; dim ℓ₁ + dim ℓ₂ = 1 + 1 | equality, holds | cited to RestrictionSpacesOfStations §5.19(d) |
| 2.6(a) w(ker(U, f)) ≤ w(U) | w = dim, U = K², f the first projection K² → K; U = ⊥ | 1 ≤ 2; 0 ≤ 0 | holds | route now from the weight axiom w(ker) + w(f U) ≤ w(U) with w(f U) ≥ 0 |
| 2.6(a) w(where(U, f, V)) ≤ w(U) + w(V) | U = K², f first projection, V = 0: where = ker f | 1 ≤ 2 + 0 | holds | derived by dropping w(f(U) ⊔ V) ≥ 0 |
| 2.6(a) w(U ⊓ V), w(U ⊔ V) ≤ w(U) + w(V) | distinct lines of K² | 0 ≤ 2 and 2 ≤ 2 | holds | derived by dropping a term ≥ 0 |
| 2.6(a) negative control | w = dim², distinct lines (not a weight: dim²(U × V) = 4 > 2) | 0 + 4 against 1 + 1 | the grading fails, as it must for a non-weight | none (RestrictionSpacesOfStations §5.19 Check) |
| 2.6(a) zero-weight closure | U = V = ⊥; w(U) = w(V) = 0 | kernels ≤ 0, where ≤ 0 + 0, ⊓, ⊔ ≤ 0, × = 0 + 0, images ≤ 0, Π = Σ 0 = 0 | all 0 (w ≥ 0) | route lists each case |
| 1.1 Check, order of a product | X = K, x = 1; X = 0 | AB = diag(1, 0), BA = diag(0, 1); at (1, 0): act(AB) = (1, 0), act(BA) = (0, 0); on X = 0: 0 = 0 = 0 | inequality only with a nonzero element | hypothesis added |
| 4.9 Check, support hypothesis | x(k)_i = 1, X = K; X = 0; X an 𝔽₂-object with x(k)_i = 2 | at single_j(y): scan(m, x) gives y (component i), the composite gives 0; on X = 0 both 0; scalar(X, 2) = 0, so both 0 | the scan identity fails exactly when scalar(X, x(k)_i) ≠ 0 on some y | hypothesis added |
| 3.7 comparison, ExtractionOfGaussianFlagsPartIV §0.21 at N = 0 | the pentagon of 0.14 with ℓ = 0, 1, 1, 1, 2 | q(a) = q(c): val(a ⊔ c) − val(a ⊓ c) = 1 − 1 = 0 ∈ {0}; q(a) ≠ q(b): 2 − 0 = 2 ∉ {0} | agrees with 0.14(d) | citation updated |
| F02 citation move | all 13 sections 1.1–5.13 | (roadmap, section) pairs: original Needs = original Dependencies = new Dependencies, for each section | equal | form only |

## Ownership

- The grading on pairs is owned by RestrictionSpacesOfStations §5.19(d) and now cited (F03).
- The markets, motors and model of a motor stay with GlobalAndLocalRegistersPartII (F01).
- No new statement or Lean declaration was added. The ownership searches of this round: `roadmaps grep` for `where\(U, f, V\)`, and a read of RestrictionSpacesOfStations at its head for residue representatives, restricted graphs, envelopes, splices and the rank distance (none found there).

## For the maintainer

- **GlobalAndLocalRegistersPartII.** It needs a design and a line in the merge order before VerticalFluxReduction (line 627), as its triage C4 says. Until then the 18 citations of it here (4.8–4.12, 5.13) can be checked only against its filed text. If a later review raises F01 again, a human decides it.
- **The family citation form.** When HyperfiniteLengthCategories (Parts I, II, III, VI), ExtractionOfGaussianFlags or GlobalAndLocalRegistersPartII reach a content pull request, their signed lists can be copied from the Dependencies onto the *Needs:* lines, as done for RestrictionSpacesOfStations.
- **RestrictionSpacesOfStations.** This roadmap now cites RestrictionSpacesOfStations §5.19 (open pull request #9131), which is earlier in the merge order. If that pull request renumbers 5.19(d), the citation in 2.6 follows it.
- **Names other roadmaps cite.** None changed: no id, heading or Lean name of this roadmap was renamed or removed. VerticalFluxReductionPartII's citation of 2.6(a) still reaches the clause, which now cites the grading on pairs and keeps its other bounds.

## Beyond the filed text

- The citation of RestrictionSpacesOfStations §5.19(d) in 2.6(a), with its contract and Scope line. This is a citation of a filed statement, not an addition.
- The rewritten negative Checks of 1.1 and 4.9. The Checks were already additions of the package.

## Doubts about the filed text

None new.

## Filed text

| filed section | in the roadmap | disposition |
|---|---|---|
| §6(a) | 2.6(a) | cited: RestrictionSpacesOfStations §5.19(d), for w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V) and w(U ⊓ V) + w(U ⊔ V) ≤ w(U) + w(V). The cited statement is the filed one, for every weight of HyperfiniteLengthCategoriesPartIII §4.17, with the zones of two wires and an arrow between them. The other clauses of §6(a) are carried as before (reworded). |
| §7 | 3.7, Classification of (d) | reworded. The filed "addition after ContinuousRankLatticesAndFiltrationsPartIII §3.3 written in ExtractionOfGaussianFlagsPartIV §12" follows that text to the id the board design gives it, ExtractionOfGaussianFlagsPartIV §0.21; still a comparison. |
| §§1–5, 7–13 (Needs) | *Needs:* lines and Dependencies of 1.1–5.13 | same: every filed citation of the family suppliers is carried, signed and per section in the layer's Dependencies, with a named pointer on the *Needs:* line (F02). |
| §1, §9 | the Checks of 1.1 and 4.9 | not filed statements (package Checks); no filed statement touched. |
