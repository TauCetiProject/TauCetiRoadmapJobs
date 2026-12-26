# FIX-PKG-LieHighestWeightPartII~3: repair of REV-PKG-LieHighestWeightPartII~2

**Context.** This roadmap is already on content main as `TauCetiRoadmap/LieHighestWeightPartII`. It was ported in November and revised there three times: opening overviews and section order, the Tau Ceti pin bump, and citation ids. The board package was the pre-port copy, and its failures (missing imports, `letI` in a statement, citations of LieHighestWeight Layers 1, 2 and 4, which that roadmap no longer has) were already fixed on main. Main's text (content commit `ef656da`) also already carries every repair REV~2 asks for.

Repairing the stale copy in parallel would have reverted main's later work, so the package now *is* main's text, with the corrections listed under "Other changes". Every finding below is answered by pointing at that text. The README line numbers are those of the new `packages/LieHighestWeightPartII/README.md`.

## R01 (P2) — applied

Old: `Suggested.lean` imported `TauCeti.Algebra.AlgebraicGroup.Representation.PointsAction` and `…SemisimplePoint`, both absent at the pin, and the README cited stale paths. New: the imports are `…PointsAction.Basic` and `…SemisimplePoint.Basic`. README line 619 cites `…/PointsAction/Basic.lean`, `…/SemisimplePoint/Basic.lean` and `TauCeti/Algebra/AlgebraicGroup/Symplectic/Reductive/Basic.lean`. The `module`/`public import` header is kept as on main; it elaborates (exit 0).

## R02 (P2) — applied

Old: the package defined its own closure-of-exponentials group `innerAutGroup`. New: `innerAutGroup` is gone from both files. Every inner-conjugacy headline concludes `∃ φ ∈ TauCeti.intLieAlgebra K L, φ • h = h' ∧ φ • e = e' ∧ φ • f = f'`, with `[LieAlgebra ℚ L]` as an instance argument. The Conventions (line 25) cite `TauCeti.intLieAlgebra` and `TauCeti.ratLieAlgebra`.

## R03 (P2) — applied

Old: the README proved surjectivity of `ad e` onto `L_2`, the label bound, Cartan existence and invariant-form proportionality itself. New, all consumed from Tau Ceti:
- §0.3 cites `IsSl2Triple.map_ad_e_eigenspace_zero` (line 101).
- §3.1 cites `TauCeti.exists_isCartanSubalgebra_mem_of_isSemisimple_ad` and `IsSl2Triple.root_apply_eq_zero_or_eq_one_or_eq_two` (line 308).
- §2.1 cites `TauCeti.LieModule.exists_eq_smul_of_lieInvariant` (line 230).

The zero triple stays a direct case split.

## R04 (P1) — applied

Old: "Let `r ≥ 1`" made all four families Killing, `so(2)` included. New (§2.0, line 207): `sl(r+1)`, `sp(2r)`, `so(2r+1)` for `r ≥ 1`; `so(2r)` for `r ≥ 2`, simple for `r ≥ 3`; `D_r` recognition from `r ≥ 4` (KIR Theorem 6.33, `n > 2`). Check (line 217): `so(2)` has Killing matrix `[0]`; `so(4)`, dimension 6, comes first.

## R05 (P2) — applied

Old: an `O`-class splits "exactly when the partition is very even". New (§2.2, line 243): "exactly when `dim V > 0` and the partition is very even"; for `V = 0` the zero triple is one class. A Check (line 253) covers the empty partition (one class) and `(2, 2)` in dimension 4 (two); `V = 0` stays allowed.

## R06 (P1) — applied

Old: in characteristic two, `(0, e, f)` with arbitrary `e, f` was a triple. New (§0.1 Check, line 60): the remaining relation asks exactly `[e, f] = 0`. In `sl(2, 𝔽₂)`, `(0, E₁₂, 0)` is the nonzero solution, and `(0, E₁₂, E₂₁)` is the negative control, since `[E₁₂, E₂₁] = diag(1, 1) ≠ 0`.

## R07 (P1) — applied

Old: `u` and `1` were said to have equal patterns. New (§5.5 Check, line 521): `s = s' = u = [[1,1],[0,1]]`, `r = u`, `r' = 1`. Both predicates hold, yet `u` and `1` are not conjugate. The Check also records `weightPattern q u 0 = 1 ≠ 2 = weightPattern q 1 0`. The eigenspace definition is unchanged.

## R08 (P2) — applied

Old: support bound `Σ_i a_i θ_i` for all `a ∈ ℤ^r`; "`H` is the zero-weight space". New (§3.2):
- Line 326: `B_T(a) = Σ_i |a_i| θ_i`; the signed sum only for nonnegative labels.
- Line 320: `H` "contributes `r`".
- Line 336: Check `G₂`, `a = (−1, 0)`: `D_0 = 4`, bound 3, not `−3`.

## R09 (P2) — applied

Old: Layer 5 and the Lean statements assumed `TauCeti.semisimpleCommHopfAlgProperty`. New: the Summary, Conventions, §§5.3–5.5 and both Lean theorems assume `TauCeti.reductiveCommHopfAlgProperty`, imported from `TauCeti.Algebra.AlgebraicGroup.Reductive.Basic`. `q > 1`, semisimplicity of the points and geometricity are kept. A `G_m` Check (line 522) uses `q = 4`, `s = 2i`, `s' = 2`: equal patterns and positive parts 2.

## R10 (P1) — applied

Old: "the adjoint group of `L` … ReductiveGroups Layer 6". New (§0.3, line 92): the split adjoint group of the adjoint root datum of `(L, H)`. ReductiveGroups §9B constructs it, §9A item 1 identifies its Lie algebra, and LieHighestWeight Layer 7 identifies that with `L`. The Needs (line 101) list these sections; Layer 6 is cited only for structure facts.

## R11 (P3) — applied

Old: §2.1 had no external locator. New (line 223): `β_n` is defined explicitly in the basis `w_j = ρ(f)^j w_0`, as the anti-diagonal with entries `(−1)^j`, citing "KIR Theorem 5.6, equation (5.4), p.61". The existing KIR entry of `sources.toml` now lists that locator and has `cited_for = ["2.0", "2.1", "2.4"]`; no key was added.

## R12 (P3) — applied

Old: "the identity map intertwines" `M` and `K^(dim M)`. New (§1.3 Check, line 174): "every linear isomorphism `M ≅ K^(dim M)`, for instance the coordinate map of a chosen basis, intertwines"; no identity map is meant. Worked instance: polynomials of degree at most one, with the coefficient map `a + bX ↦ (a, b)`.

## Checks

**Elaboration.** `lake env lean` on the absolute path of `packages/LieHighestWeightPartII/Suggested.lean`, from the content directory, exited 0. The output was exactly ten warnings and nothing else:

```text
Suggested.lean:71:8: warning: declaration uses `sorry`
Suggested.lean:84:8: warning: declaration uses `sorry`
Suggested.lean:98:8: warning: declaration uses `sorry`
Suggested.lean:115:8: warning: declaration uses `sorry`
Suggested.lean:138:8: warning: declaration uses `sorry`
Suggested.lean:165:8: warning: declaration uses `sorry`
Suggested.lean:185:8: warning: declaration uses `sorry`
Suggested.lean:204:8: warning: declaration uses `sorry`
Suggested.lean:256:8: warning: declaration uses `sorry`
Suggested.lean:268:8: warning: declaration uses `sorry`
```

The first attempt failed because the object file for the new import `TauCeti.Algebra.Lie.Sl2.TripleOrZero.WeightFiltration` was missing. `lake build TauCeti.Algebra.Lie.Sl2.TripleOrZero.WeightFiltration` exited 0 with "Build completed successfully (5538 jobs)". The second attempt is the run shown above.

**Dependency check** on the package README: exit 0.

```text
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or moved-section lines.

**Section check** on the package README: exit 0.

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)
```

**Full gate**, on a scratch checkout laid out as `TauCetiRoadmap/LieHighestWeightPartII`: exit 0.

```text
gate LieHighestWeightPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 source-material=0 OK
```

The gate printed two notes. One is the form note on `import Mathlib`, which is never a finding. The other says that the section check is unavailable in that checkout; it was run separately above.

**Other checks.** `sources check` reports 0 problems, and `signs` reports 0 problems.

## Gate failures

- **imports=2.** The two missing modules are replaced by their `.Basic` modules (R01). The added import `TauCeti.Algebra.Lie.Sl2.TripleOrZero.WeightFiltration` exists at the pin and was built. Result: imports=0.
- **statement-hygiene=4.** The `hspin` hypothesis of `exists_innerAut_of_finrank_weightFiltration_typeD` used four `letI` lines to build a module structure. It now takes `[Invertible (2 : K)]` as an instance binder and states `hspin` directly: for every `i`, the sums of the eigenspaces of `P.typeDSpinPlusLieRep b hline h` and of `… h'` at the integers `j ≤ i` have equal dimensions. There is no `letI` in the file. Result: statement-hygiene=0.
- **section-needs=9 UNRESOLVED.** The citations now point at sections that exist:
  - NilpotentOrbits §2.2, not §N2.2.
  - ReductiveGroupsPartIII §0.5, not Layer RG3.0.
  - LieHighestWeight Layers 7 and 8, the split Serre presentation and the exceptional algebras, not its former Layers 1, 2 and 4.

  Result: 0 findings, as shown above.
- **additions.json missing.** I created `packages/LieHighestWeightPartII/additions.json` as `{"additions": []}`. No supplier addition is needed: every cited section exists on main.

## Adversarial pass

Exceptional values come from a scratch script over the Bourbaki Cartan matrices. Each one enumerates the positive roots, forms the label set `{0, 1, 2}^r` (quotiented by the opposition involution for `E₆`), filters it by §3.1, and tabulates `D_T(a)`.

| Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|
| §2.0 Killing range | `so(2)`, `so(4)` | `so(2)`: `ad J = 0`, Killing matrix `[0]`; `so(4)` has dim 6 `= 3 + 3` | holds as stated | none |
| §2.2 splitting | `V = 0`; `(2,2)` in `so(4)` | `O(0) = SO(0) = 1`: one class; `(2,2)`: two classes | holds | none |
| §0.1 char-2 Check | `sl(2, 𝔽₂)` | `(0,E₁₂,0)`: brackets 0; `[E₁₂,E₂₁] = diag(1,1) ≠ 0` | holds | none |
| §2.1 `β_n` | `n = 1, 2` | `β₁ = [[0,1],[−1,0]]`; `β₂` anti-diagonal `(1,−1,1)`; trace form `= −2β₂` (values `−2, 2, −2` on `w₀=E, w₁=−H, w₂=−2F`) | holds | none |
| §0.2 `Int(L)` | `sl₂`; abelian `L` | `exp(ad E)H = H − 2E`; abelian: `{1}` | holds | none |
| §0.3 `[L_0,e] = L_2` | standard and zero triple of `sl₂` | `[E, KH] = KE = L_2`; zero triple: image `0 = L_2` | holds | none |
| §1.3 intertwiner Check | `M` = polynomials of degree ≤ 1 | coefficient map intertwines zero actions; one jump of 2 at 0 | holds | none |
| §3.2 support bound | `G₂`, `a = (−1,0)` | profile `[2,1,2,4,2,1,2]` on `−3..3`; `D_0 = 4`; `B = 3` (signed sum `−3`) | holds | none |
| §3.2 profiles | `G₂` `(0,1)`, `(0,2)`, `(2,0)` | `[1,4,4,4,1]`; nonneg. half `4,0,4,0,1`; `4,0,2,0,1,0,2` (`d₄ = 1 < d₆ = 2`) | holds | none |
| §3.3 candidates, injectivity | `G₂, F₄, E₆, E₇, E₈` | roots `12, 48, 72, 126, 240`; candidates `7, 28, 34, 274, 245`, all profiles distinct; `E₆` without opposition: 212 vectors, 123 profiles | holds | none |
| §3.2 top degree | principal triples | `θ`-heights give tops `10, 22, 22, 34, 58`; `G₂` principal `D_0 = 2`; `F₄` principal `D_0 = D_2 = 4`, top 22 of size 1 | holds | none |
| §5.5 semisimplicity Check | `SL₂`, `u = [[1,1],[0,1]]` | `dim ker(u−1) = 1`, `dim ker(1−1) = 2`; `s = s' = r = u`, `r' = 1` | holds | none |
| §5.5 reductive Check | `G_m`, `q = 4`, `s = 2i`, `s' = 2` | patterns 1 at degree `k`; positive parts `2`, `2`; `2` vs `1/2`: patterns at `k` vs `−k` | holds | none |
| Layer 1 record | `TauCeti.IsSl2TripleOrZero`, `TauCeti.weightFiltration` | same three fields; same body over `CommRing K` (more general) | identical | own copies deleted (below) |

## `#check` signature comparison

I elaborated a scratch copy of `Suggested.lean` with a `#check @` line for each declaration. All 13 printed without errors. The elaborated types agree with the README: every binder is explicit and no section variable is captured. Nothing needed changing.

| Declaration | README | Points checked |
|---|---|---|
| `exists_innerAut_iff_neutral_conjugate` | §0.3 | Killing, finite-dimensional `L`, `[LieAlgebra ℚ L]`, conclusion in `TauCeti.intLieAlgebra` |
| `exists_innerAut_of_finrank_weightFiltration_sl`, `_sp`, `_so` | §2.4 | standard-module filtrations only |
| `exists_innerAut_of_finrank_weightFiltration_typeD` | §2.4 | `[Invertible (2 : K)]`, `P`, `b`, `hline`, both `hdim` and `hspin` |
| `exists_innerAut_of_finrank_weightFiltration_adjoint_exceptional` | §3.4 | adjoint filtration; `E₆`, `E₇` included |
| `exists_innerAut_iff_finrank_weightFiltration` | §4.1 | module quantifier over `Type (max u_1 u_2)` |
| `forall_weight_halfIntegral_iff_highestWeight` | §5.2 | characteristic zero, split Cartan |
| `weightPattern`, `IsGeometricPoint`, `IsPositiveRealPart` | §§5.3–5.4 | `q : ℝ`, `FiniteTypeCommHopfAlgCat.{0,0} ℂ` |
| `existsUnique_positiveRealPart` | §5.4 | `TauCeti.reductiveCommHopfAlgProperty`, semisimple point |
| `exists_conj_positiveRealPart_of_weightPattern_eq` | §5.5 | `1 < q`, reductive, both points semisimple and geometric, both predicates |

One `#check` failed: the line for `TauCeti.IsSl2TripleOrZero.finrank_weightFiltration_eq_iff_exists_intertwiner` gave "unknown constant", because that module is not imported by the file. I compared its statement at the pin directly instead: `TauCeti/Algebra/Lie/Sl2/TripleOrZero/Intertwiner.lean`, with binders `[Field K] [CharZero K] [IsAlgClosed K]` and finite-dimensional `M`, `M'`. It is the theorem the package used to restate.

## Other changes

- **Source line numbers.** The README cited the line numbers of our own source extractions (45 of them, for example "CH line 288"). These are not part of the works, so I removed them all and kept theorem, section and page locators.
- **Tau Ceti records for Layer 1.** Tau Ceti now proves the zero-inclusive triples, the weight filtration and the Layer 1 recognition theorem. Following the record rule:
  - §§0.1, 1.1, 1.2 and 1.3 keep their text, now naming `TauCeti.IsSl2TripleOrZero` and `TauCeti.weightFiltration`, and gain `*In Tau Ceti:*` lines that name the pinned declarations.
  - `Suggested.lean` drops its own copies of `IsSl2TripleOrZero` and `weightFiltration`, and the restated theorem `finrank_weightFiltration_eq_iff_exists_intertwiner`. It uses the Tau Ceti names and says so in the module docstring.

  All 167 dotted names in the README have a declaration of that name in the pinned Mathlib or Tau Ceti sources. The names on the new record lines were also found in their files under `TauCeti/Algebra/Lie/Sl2/TripleOrZero/`, `TauCeti/Algebra/Lie/Sl2/Character.lean` and `TauCeti/Algebra/Lie/Faithful.lean`.
- **sources.toml.** Locators corrected as the GATE-LieHighestWeightPartII~1 report noted:
  - CH: §6 is on p.16, §8.1 on p.28, Tables 2–4 on pp.35–37.
  - DG: pp.7–15.
  - SOM: title "Notes on nilpotent orbits".
  - KIR: Theorem 5.6, equation (5.4), p.61 added; `cited_for` updated (R11).

  No keys were added. SOM was not requested again.
- **metadata.toml.** Main's `core = true` added.
- **design/plan.json.** Unchanged; `gaps` stays empty.

## Notes for the maintainer

- **Merge target.** These edits revise a roadmap already on main. I checked ownership against open PRs with `roadmaps grep` and `roadmaps overlaps`. Only one open PR touches `TauCetiRoadmap/LieHighestWeightPartII`, PR #2772 ("references cite the work, not a third party's copy of it").
- **PR #2772 and the SOM reference.** That PR changes the SOM reference line, which still links a third-party copy. I left the line as it is, so that this round does not restate PR #2772's change. Whichever of the two lands second should be rebased on the other. PR #2772's base also predates main's section renumbering: its copy still says "§N2.2", which main fixed.
- **Changed names cited elsewhere.** This round removes three names from the roadmap's own namespace: `TauCetiRoadmap.LieHighestWeightPartII.IsSl2TripleOrZero`, `.weightFiltration` and `.finrank_weightFiltration_eq_iff_exists_intertwiner`. `roadmaps grep` finds no other roadmap citing them, apart from this roadmap's copy in PR #2772. Other roadmaps should cite the Tau Ceti names.
- **Other suppliers.** Every supplier this round cites is on main, by name and section:
  - ReductiveGroups §§7C, 9A, 9B, 9D
  - ReductiveGroupsPartIII §0.5
  - NilpotentOrbits §2.2
  - LieHighestWeight Layers 7 and 8
  - MotivesAndAlgebraicCycles §§6.2–6.3
  - SpinRepresentations Layer 5
- **Untrusted text.** I found no instruction-like text in any issue, PR or source file read during this round.
