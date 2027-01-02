# FIX-PKG-PerfectoidSpacesPartII~3

Repair of the 13 findings of `reports/REV-PKG-PerfectoidSpacesPartII~2.md` (R01–R13) and of the three
gate failures (statement-hygiene, section-needs, missing `additions.json`). Files changed:
`README.md`, `Suggested.lean`, `metadata.toml` (added `core = true`), and the new `additions.json`
(`{"additions": []}`). `sources.toml` and `design/plan.json` are unchanged. Nothing is committed.

## R01 (P2) — applied

Old: `{algebraMap K R (t 0) ^ n, g 0}` elaborated as `Set R` for `completedPlusSubring` (which takes a
`Finset`) and the `AdicCompletion` module instance timed out. New: every presentation is written
`({…} : Finset R)` (coerced to `Set` for `HasDenominatorPower` and `rationalSubset`), and
`kummer_almost_faithfullyFlat` names its completion module explicitly,
`AdicCompletion.instModuleOfIsScalarTower (I := …) (M := …)`.
Evidence: the file now elaborates with exit 0 and seven `sorry` warnings, no errors (see *Checks*).

## R02 (P2) — applied

Old: local `IsPerfectoidTateRing`, `IsAlmostZero`, `IsPureHom`; README:79 "No perfectoid, almost or
uniform Banach notion is in either library"; duplicate §3.0. New: Tau Ceti's
`TauCeti.Perfectoid.IsPerfectoidTateRing`, Mathlib's `Module.IsTorsionBySet`, Tau Ceti's
`RingHom.IsPure`; §3.0 deleted; Scope (README:86) and supplier contracts (README:243–287) list the
native perfectoid, almost, tower, purity and trace APIs; the trace headline is stated.
Evidence: `TauCeti/RingTheory/Perfectoid/Basic.lean:100` has the same two fields and binders as the
deleted class; `TauCeti/RingTheory/Almost/BasicSetup.lean:280` defines almost zero as
`Module.IsTorsionBySet`; `TauCeti/RingTheory/Almost/Module.lean:89` is the almost-module category;
`TauCeti/LinearAlgebra/Trace/Projective.lean:72` is the finite-projective trace. Pattern extension:
`TauCeti/RingTheory/RingHom/Pure.lean:65` defines `RingHom.IsPure` with exactly the body of the deleted
`IsPureHom` (`letI := f.toAlgebra; (Algebra.linearMap R S).IsPure`, which unfolds to injectivity of
`lTensor P` for every `P` in the universe of `R`), so `IsPureHom` was removed too and §5.1 gained an
`*In Tau Ceti:*` line (README:2079). Tau Ceti's almost-pro-zero towers realise the module parts of
§0.1–§0.3; these items stay and name their declarations in `*In Tau Ceti:*` lines (README:458, 503,
542). The module docstring now names the real missing carriers: almost perfectoid and almost finite
étale algebras (§4.5, §4.7(1)–(2)), not the almost-module category or the trace. The new headline
`abhyankar_trace_almost_surjective` (Suggested.lean:346; README §4.7, line 1934) states §4.7(3) with
`LinearMap.projectiveTrace`.

## R03 (P1) — applied

Old (Layer 2 Examples): "the root algebra `A⟨T^{1/p^∞}⟩` is `A` again". New (README:1264): the root
algebra freely adjoins a second root system; §2.8's universal property gives the evaluation
retraction `S_i ↦ T^{1/p^i}`; in characteristic `0` other branches remain (over `ℂ₂`, `S_1 ↦ ±T^{1/2}`
are distinct; specialising to `1` gives `ℂ₂ × ℂ₂`); in characteristic `p` it is `A`.
Evidence: `(S−U)(S+U) = S² − U²`; `ℂ₂[S]/(S² − 1)` has four idempotents; `(S_i − T^{1/p^i})^{p^i} = 0`
in characteristic `p`. ANDRE18A line 1331 defines the free construction.

## R04 (P1) — applied

Old: the `n = 0`, `g = p` tower is a perfectoid field and `S = Â°_∞∞` (§§5.6, 5.8, 5.10, 5.11,
Layer 5 Examples, Worked examples). New: a §5.4 Check with the idempotent `e = (1 + X/u)/2`,
`u = ζ₈ + ζ₈⁻¹`, at `p = 2`; a field only for odd `p`; faithful flatness via `1 ∉ K°°_∞Â°_∞∞`;
`S ⊊ Â°_∞∞` at `p = 2`, equality for odd `p`.
Evidence: README:2278 (§5.4), 2335 (§5.6), 2423 (§5.8), 2481 (§5.10), 2526 (§5.11), 2575, 2665.
Computed `u² = 2`, `e(u) = 1`, `e(−u) = 0`, `e² − e = 0`; for odd `p`, `(p − 1) ∤ p` rules out
`p^{1/p} ∈ K_∞`. ANDRE18B line 327 keeps all roots.

## R05 (P2) — applied

Old (§4.6 API): "Its integral model is `B̃°`". New (README:1894): the envelope's integral model is
`(B̃^♮)°`, and `(B̃^♮)° → B̃°` is an almost isomorphism in `(K°[T^{1/p^∞}], T^{1/p^∞}K°°[T^{1/p^∞}])`;
`B̃°` is the integral model of `B̃`.
Evidence: ANDRE18A lines 56–68 (Théorème 0.3.1(1): contained in and almost isomorphic to the
integral closure) and lines 3171–3200 (Proposition 5.3.1: `B̃` almost perfectoid, envelope `B̃^♮`).

## R06 (P3) — applied differently

Old: §3.0 Check "A predicate that only asked Frobenius to be surjective on `R°/p` would still reject
`ℚ_p`". New: the Check is deleted with §3.0 (R02); its subject is Tau Ceti's class, whose fields the
supplier contract (README:243) records. The reviewer offered deletion with §3.0 as an exact repair.
Evidence: `ℤ_p/p = 𝔽_p` and `x^p = x` on `𝔽_p`, so the erroneous sentence was false.

## R07 (P3) — applied

Old (§3.4 Check): `(ϖʲ/T)^{1/p}` lies outside `K°⟨T^{1/p^∞}, ϖʲ/T⟩` for every `j`. New (README:1433): for
`j ≥ 1`, `(ϖʲ/T)^{1/p} = ϖ^{j/p − j}T^{1 − 1/p}·(ϖʲ/T)` has spectral norm `1` and quotient norm
`|ϖ|^{−j(1−1/p)} > 1`; at `j = 0`, `T^{−1/p} = T^{1 − 1/p}U` lies in the unit ball, both norms `1`.
Evidence: exponents `0, −1/2, −1` (p = 2) and `0, −2/3, −4/3` (p = 3) for `j = 0, 1, 2`.

## R08 (P3) — applied

Old (§5.4 Check): `ζ_p − 1 ∉ pK°_∞`. New (README:2272): `ζ_{p²} − 1 ∉ pK°_∞`, valuation `1/(p(p − 1))`;
`ζ₂ − 1 = −2 ∈ 2K°_∞`.
Evidence: computed `1/2` (p = 2), `1/6` (p = 3), `1/20` (p = 5); `v(ζ₂ − 1) = 1`.

## R09 (P3) — applied

Old (§3.9 Check): `K°/ϖ` with transitions multiplication by `ϖ^{1/p}` (not unital). New
(README:1607): `R_i = (K°/ϖ)[X]`, `T` acting by `1`, transitions `X ↦ 0`; `R_i[j] = R_i`; image the
constants, cokernel contains `[X]` with `ϖ^{1/p}[X] ≠ 0`, so not nested; images stabilise, so
Mittag-Leffler gives `lim¹ = 0`. Needs now cite `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`.
Evidence: `v(ϖ^{1/p}) = 1/p < 1 = v(ϖ)`, so `ϖ^{1/p} ∉ ϖK°`.

## R10 (P3) — applied

Old: "Without [coordinate roots] Frobenius on the reduction is not surjective for `n ≥ 1`" (§5.6
Check, Corrections). New (README:2341, 2626): coordinate roots cannot be omitted in general; negative
control `g = 1`, `n ≥ 1`; for `n = 1`, `g = T₁` the `g`-roots are the coordinate roots.
Evidence: modulo `p`, `(Σ c_e T^e)^p = Σ c_e^p T^{pe}`, so `T₁` (exponent 1) is not a `p`-th power.

## R11 (P2) — applied

Old (§5.4 statement and API): "`A°_{j0} → A°_{j′0}` are finite free" with infinite indices admitted.
New (README:2186, 2249): finite free for `0 ≤ j ≤ j′ < ∞`; the union is faithfully flat, not finite,
over each finite stage; `Â°_{∞0}` is faithfully flat over each `A°_{j0}` and over `A°_{∞0}`; added Check
(README:2275) with ranks `1, 2, 4`.
Evidence: ANDRE18B lines 346–351 (printed p. 78); computed `φ(2^r) = 1, 2, 4, 8` for `r = 1..4`.

## R12 (P3) — applied

Old: "Theorem 1.6, p. 2" (§1.2); "Theorem 1.6, Remarks 1.7–1.8, pp. 2–3" (References); "Proposition
4.4.4, proof (2), p. 63" (Corrections). New: "p. 3" (README:690, 2679) and "proof (3)" (README:2636).
Evidence: BHATT18 line 107 starts page 3, line 111 Theorem 1.6, lines 119 and 125 Remarks 1.7–1.8;
ANDRE18A line 2989 starts proof part (3), line 2991 the uniform-limit embedding.

## R13 (P2) — applied

Old: the no-regularity form listed as not statable. New: `bhatt_kernel_without_regularity`
(Suggested.lean:228) with the reviewer's quantifier order (`∀ m k n, ∃ c, ∀ a, …`), named in §1.4
(README:776) with a Check that the factor `g^{1/p^k}` cannot be dropped; the docstring lists it as
stated.
Evidence: BHATT18 lines 427–445 (Remark 4.4, p. 7); kernel transitions are inclusions, so the
almost-pro-zero condition is the displayed one; `#check` output below.

## Checks

- Elaboration, from the content checkout: `lake env lean packages/PerfectoidSpacesPartII/Suggested.lean`
  (absolute path in the run) — exit 0; output exactly seven lines
  ``Suggested.lean:{109,157,228,316,346,468,520}:8: warning: declaration uses `sorry` ``; no errors.
  Two missing oleans were built first with `lake build TauCeti.RingTheory.Perfectoid.Basic
  TauCeti.RingTheory.RingHom.Pure` ("Build completed successfully (6142 jobs)").
- Dependency check (`gate --depcheck … --movable`): exit 0, `depcheck: 63 roadmaps, 226 edges, 0 problem(s)`.
- Section check (`gate --sections …`): exit 0,
  `sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD block)`.
- Self-checks on `Suggested.lean`: 0 matches of `(?<![\w'.])(?:letI|haveI)(?![\w'])`, no `set_option`,
  no `lemma` keyword, a docstring on every declaration, no `sorry` in any definition (the new
  `rootSaturation` is proved; `#print axioms` gives `propext`, `Classical.choice`, `Quot.sound`). Every Lean declaration name occurs in the README, and the README's own backticked
  names `IsPerfectoidTateRing`, `IsPureHom`, `IsAlmostZero` (unqualified) no longer occur.

## Gate failures

- statement-hygiene=12: the twelve `letI` in the signatures of
  `bhatt_riemann_extension_ker_almostZero` (3), `bhatt_quantitative_riemann_extension` (8) and
  `kummer_almost_faithfullyFlat` (1) became named `let _inst… := …` bindings (as on main); the new
  `bhatt_kernel_without_regularity` uses the same form. The regex finds 0 matches.
- section-needs=3 (`DerivedModuleAlgebra §1.T.1` at README:351, 445, 1509): §1.T.1 is not a section of
  DerivedModuleAlgebra; its towers are Tau Ceti's. Every occurrence (Scope, supplier contracts, §0.1,
  §0.3, Layer 0 Dependencies, §3.9, Layer 3 Dependencies) now cites `TauCeti.ModuleTower`,
  `TauCeti.ModuleTower.lim`, `TauCeti.ModuleTower.limOne`, `TauCeti.ModuleTower.connecting`,
  `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`,
  `TauCeti.ComplexTower.exact_limOneToHomology_homologyToLim` and related declarations, listed with
  files under *From Tau Ceti*. The section check reports 0 findings.
- additions.json missing: created with `{"additions": []}`; the package makes no supplier additions.
- Citation form on supplier lines (worker's check, 7 lines): each bare list `PerfectoidSpaces P0.x, …`
  now reads `PerfectoidSpaces §§P0.x, …`, in the Dependencies of Layers 0, 1, 3 and 4 and on the
  *Needs:* lines of §3.9, §4.7 and §5.2;
  the ids themselves are unchanged. The two checks above were rerun after this edit and give the same output.

## `#check @name` comparison

Run on a scratch copy of `Suggested.lean` with `#check @…` appended (same elaboration command).

| Declaration | `#check` shape | README | Agree |
| --- | --- | --- | --- |
| `bhatt_riemann_extension_ker_almostZero` | `… (hgreg) (n a ha), have _instLoc…; (∃ y ∈ completedPlusSubring … ↑{tⁿ, g 0} …, toCompletionLoc a = toCompletionLoc tᵐ * y) → ∀ l, ∃ b ∈ R°, t_l a = tᵐ b` | §1.2(1) | yes |
| `bhatt_quantitative_riemann_extension` | `… (hsub) (m k n), ∀ x ∈ A⟨t^{n+pᵏm}/g⟩, ∀ l, ∃ a ∈ R°, ∃ y, g_k t_l · ρ(x) = f_n(a) + tᵐ y` | §1.2(2) | yes |
| `bhatt_kernel_without_regularity` | `… (hden) (m k n), ∃ c, have …; ∀ a ∈ R°, (∃ y, f_{n+c}(a) = tᵐ y) → ∃ b ∈ R°, g_k t_k a = tᵐ b`; no regularity binder | §1.4 | yes |
| `rootSaturation` | `(p) [Fact p.Prime] {R} [CommRing R] [TopologicalSpace R] [NonarchimedeanRing R] (g : ℕ → R°) (∀ m, g (m+1)^p = g m) → Subalgebra R° (Localization.Away ↑(g 0))` | §2.3 | yes |
| `riemann_extension_completeIntegralClosure` | `… ↑(g 0) ∈ R⁰ → ↑(rootSaturation p g hg) = {b \| ∃ M, M.FG ∧ ∀ n, bⁿ ∈ M}` | §3.6(2) | yes |
| `abhyankar_trace_almost_surjective` | `… (B') [Module.Finite] [Module.Projective] [Algebra.Etale], Injective algebraMap → (∀ b ∈ integralClosure S B', projectiveTrace (mulLeft b) ∈ S) ∧ ∀ a ∈ S, ∀ c, ‖c‖ < 1 → ∀ l, ∃ b ∈ integralClosure S B', projectiveTrace (mulLeft b) = c·g_l·a` | §4.7(3) | yes |
| `kummer_isPureHom` | `[CharP k p] [PerfectRing k p] (g), g ≠ 0 → ∀ j l : ℕ∞, (Subalgebra.inclusion ⋯).IsPure` | §5.9 | yes |
| `IsAlmostFlat`, `IsAlmostFaithfullyFlat` | `{V} [CommRing V] → Ideal V → (M : Type u) → … → Prop` | §5.2 | yes |
| `kummer_almost_faithfullyFlat` | `g ≠ 0 → let _instStageModule := …; have _instCompletionModule := AdicCompletion.instModuleOfIsScalarTower …; IsAlmostFaithfullyFlat (kummerAlmostIdeal p k n g) (AdicCompletion (span {↑p}) A°_∞∞)` | §5.8 | yes |
| Kummer encoding (`KummerVar` … `kummerAlmostIdeal`) | unchanged types, as before | §5.4 | yes |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.8 root algebra over `A = K⟨T^{1/p^∞}⟩` (R03) | `K = ℂ₂`, level 1; characteristic `p` | `S² − U² = (S−U)(S+U)`; idempotents of `ℂ₂[S]/(S²−1)`: 4; `(S−U)^{p^i} = 0` | not `A` in char 0, `A` in char p | Example rewritten |
| §5.4–§5.11, `n = 0`, `g = p` (R04) | `p = 2, (j,l) = (3,1)`; `p = 3, 5, 7` | `u = 1.41421…`, `u² = 2.0000`; `e(u) = 1`, `e(−u) = 0`, `e²−e = 0`; `(p−1) ∣ p` true only at `p = 2` | field for odd `p`; idempotent for `p = 2`; `e ∉ S` | Checks rewritten, strict-inclusion Check added |
| §4.6 envelope model (R05) | `g = 1` | both models equal the perfectoid unit ball | almost iso, equality not claimed | API corrected |
| §3.4 strict inclusion (R07) | `j = 0, 1, 2`; `p = 2, 3` | quotient-norm exponents `0, −1/2, −1` and `0, −2/3, −4/3` | fails at `j = 0` only | Check restricted to `j ≥ 1` |
| §5.4 witness (R08) | `p = 2, 3, 5` | `v(ζ_{p²}−1) = 1/2, 1/6, 1/20`; `v(ζ₂−1) = 1` | `ζ_p − 1` fails at `p = 2` | witness `ζ_{p²} − 1` |
| §3.9 sufficiency (R09) | `(K°/ϖ)[X]`, `X ↦ 0`, `p = 2, 3` | `v(ϖ^{1/p}) = 1/2, 1/3 < 1` | not nested, `lim¹ = 0` | Check replaced |
| §5.6 coordinate roots (R10) | `g = 1, n = 1`; `g = T₁, n = 1` | `T`-exponents of `p`-th powers mod `p` divisible by `p` | omission fails for `g = 1` only | Check and Correction qualified |
| §5.4 finite freeness (R11) | `n = 0, k = 𝔽₂` | ranks `φ(2^r) = 1, 2, 4, 8` | union not finite | quantifier `j′ < ∞` |
| §1.4 / `bhatt_kernel_without_regularity` (R13) | `g = (T, 0)` on `K°⟨T^{1/p^∞}⟩ × K°`; `g = 0` | `(0,1)·g_k t_k = 0`, `(0,1)·t_k = (0, t_k) ≠ 0` mod `tᵐ`; `g = 0` gives `0·a = tᵐ·0` | holds; `g^{1/p^k}` needed | Check added |
| `Module.IsTorsionBySet` for almost zero (R02) | `m = 0`, `m = V` | all modules; only `0` | matches deleted `IsAlmostZero` | definitions replaced |
| `riemann_extension_completeIntegralClosure`, `abhyankar_trace_almost_surjective` | `g` constant `1` | `rootSaturation = R°`; trace statement becomes the `g = 1` almost-purity trace | consistent with §3.6 and §4.7 Checks | none |
| `kummer_isPureHom` at `l = 0` | `j` arbitrary | inclusion is the identity of `A°_{j0}` | `RingHom.IsPure.id` | none |

## Maintainer notes

- This roadmap is already on content main (`TauCetiRoadmap/PerfectoidSpacesPartII/`, merged through
  #2286, with later review rounds REV~3–~8 and PRREVIEW~1–~6 in `reports/`). Main's copy already
  carries equivalent repairs of R01–R13; this repair follows its Lean forms (Finset annotations, named
  `let` instances, `rootSaturation`, `bhatt_kernel_without_regularity`,
  `abhyankar_trace_almost_surjective`) so the two copies agree. Porting this package as it stands
  would replace main's text with this older one; whether to reconcile or close the package is the
  author's and maintainers' decision. All Lean names coincide with main's same-roadmap names; this is
  the same roadmap, not a collision with another one.
- Ownership against open PRs: computed from main `c63af75` and the heads of 410 open roadmap pull
  requests, no other open pull request changes this roadmap, none drops an id this README cites, and
  no cited id is defined only by an open revision.
- Consequences for other roadmaps: DirectSummandsAndBigCohenMacaulay (on main and on the board) cites
  §1.1, §2.1, §5.1, §5.3, §5.4, §5.8, §5.11, §5.12; ArcTopologyAndDescent and the design of
  RelativeFarguesFontainePartII cite it too. None cites §3.0 or the removed Lean names. The
  statements of the cited sections are unchanged; §5.11's `n = 0`, `g = p` Check now says that
  `S ⊊ Â°_∞∞` at `p = 2`, which affects no consumer, since they use the formula for `S`, its faithful
  flatness and the almost isomorphism.
- Names that changed: removed `IsPerfectoidTateRing` (local class), `IsPureHom`, `IsAlmostZero`
  (replaced by `TauCeti.Perfectoid.IsPerfectoidTateRing`, `RingHom.IsPure`, `Module.IsTorsionBySet`);
  added `bhatt_kernel_without_regularity`, `rootSaturation`, `abhyankar_trace_almost_surjective`;
  README §3.0 removed (no other section number changed).
- `metadata.toml` gained `core = true` (algebraic geometry is core; main's copy has the line).
- The citation lead `Algebra.galoisTensorMap` (README Scope and AdicEtaleGeometry contract) resolves
  through AdicEtaleGeometry's own definition of it as an alias of
  `TauCeti.MulSemiringAction.tensorToPi`; left unchanged.
