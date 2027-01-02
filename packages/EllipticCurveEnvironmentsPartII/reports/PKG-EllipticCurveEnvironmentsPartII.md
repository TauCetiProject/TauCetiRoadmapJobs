# PKG-EllipticCurveEnvironmentsPartII: report

The package expands the accepted design (`packages/EllipticCurveEnvironmentsPartII/design/`) into `README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`, writes the three planned statements of the plan's `gaps` (one section of this roadmap, two supplier units under `additions/`) and records them in `additions.json`. No mathematics was re-planned: the README is the design's text with the six notes of the accepting review applied, the Lean names of `Suggested.lean` written into 2.7a and the Conventions, and the supplier contracts rewritten to cite the two new supplier sections by their ids. `design/plan.json` is unchanged (no `gaps` entry turned out to be stated already).

Part I is EllipticCurveEnvironments at the head 597216f of its open pull request 9292 (in the merge order, line 93; this roadmap is line 173). The suppliers CanonicalModelsAndGonality and HeightsRationalPointsAndObstructions were read on content main (a09ffd8) and compared with main at 7ebdb26 through `roadmaps show`: both READMEs are identical there.

## Headline theorems

| Headline | Section | At the pins |
|---|---|---|
| Existence of the metric datum: every theta model underlies a metrized theta model (no hypothesis) | 3.13 | not statable: needs Part I's theta models, places of ℂ and metrized theta models, which only Part I's own target file declares; neither Mathlib nor Tau Ceti has theta data, their σ on ℝ², theta models or metrized theta models |
| Uniqueness of δ_w and N_w of a metric at a place and of a metrized theta model | 3.9(e), 4.14(g) | not statable: the same carriers |
| The addition law of σ with the sections X = σ²x, Y = σ³y and Y² = X³ + AXσ⁴ + Bσ⁶ | 1.1 | not statable: the theta function σ of theta data and the spaces S(d, z) |
| dim S(d, z) = d, the Weierstrass basis of S(d, 0), the pencil trick for theta sections | 1.4(c), 1.6(b), 1.5 | not statable: the spaces S(d, z) |
| The ultrametric disc law over a nonarchimedean valued field, and the subgroup property of its closed balls | 2.7a(i) | **stated**: `discFunction` (definition with a real body), `discFunction_add_le_max`, `exists_addSubgroup_carrier_discFunction_le` |

The one-sided doubling limit 2.8(b) was considered and left out of `Suggested.lean`: it is a theorem about an arbitrary abelian group and a free function f : G → ℝ, the tool of the finite-place construction, not a result the roadmap is named by; its general form is the HeightsRationalPointsAndObstructions section §0.36 that this package adds. The module docstring names each unstated headline and what it lacks.

## What the README could not support

Nothing of the design was dropped. Lean statements on Part I's carriers cannot be made in this roadmap's file (the gate refuses an import of another roadmap's module, and restating Part I's definitions would duplicate Part I), which is why `Suggested.lean` holds only 2.7a.

## Review notes applied (REV-DESIGN~2: three small corrections, three format notes)

| Note | Change |
|---|---|
| C01 (setting of the Tau Ceti formal filtration) | 2.7a Compare now says that `WeierstrassCurve.formalPointFiltration` and `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` are stated for the completion F_u of the fraction field of a Dedekind domain at a height-one prime and an equation over its integers that is elliptic over F_u (checked at the pin, `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`); the same correction in "Already in the library" and in the Tau Ceti supplier contract. The identity {ρ ≤ |π|^k} = {0} ∪ {|x| ≥ |π|^(−2k)} itself is kept for every complete discretely valued K with an integral equation. |
| C02 (Part I 2.6 missing from 3.12) | "(Part I 2.6(c))" added where 3.12 uses that σ vanishes exactly on ℤ² (routes of (a), (c), (f)) and in the route of 3.10(d) (oddness, zero set); EllipticCurveEnvironments §2.6 added to the `*Needs:*` lines of 3.10 and 3.12 and to the Layer 3 Dependencies paragraph. The plan's prerequisites of 3.12 are not edited: the brief keeps `plan.json` as accepted except for removing stated gaps. |
| C03 (Summary's disc headline) | "on the nonzero points of the group of nonsingular points of y² = x³ + ax + b, with ρ(O) = 0", and "no condition on the discriminant, the characteristic or completeness". |
| N01 (Conventions pointers) | G_n now under Part I 1.1; θ and L under Part I 2.4; x, y, ζ under Part I 2.5, their laws under 3.8. Checked at Part I's head: 1.1(b) defines G_n, 2.5 defines x, y, ζ, ε, μ and lead. |
| N02 ("good primes (2.7)") | Scope now reads "the consequences of goodness for the discriminant (2.7(d)), good primes themselves being Part I's (4.11(b))". |
| N03 (unrecomputable count) | The Check of 2.7 now states its three samples with ranges: thirteen points nP, \|n\| ≤ 6, on y² = x³ − 2 from (3, 5); thirteen points n(1, 1) on y² = x³ − x + 1; 41 distinct points ±nP, ±nQ (n ≤ 6) and iP + jQ (\|i\|, \|j\| ≤ 2) on y² = x³ − 7x + 10 with P = (1, 2), Q = (2, 2); 14133 ordered pairs, 448 nonzero point–place pairs, places over 2, 3, 5, 7, 11, 13, 383. All recomputed (adversarial table). |
| Question (general Weierstrass equation in 2.7a) | Not acted on: 2.7a keeps the short equation of the design and the triage's target; the form with a₁, a₂, a₃ was not verified. |

## Supplier additions and the plan's `gaps`

`additions.json` has three records, one per `gaps` entry of the plan:

| Slug | Supplier | Where | Unit |
|---|---|---|---|
| `ece-integers-at-places` | EllipticCurveEnvironmentsPartII | Layer 0, §0.17 | a section of this roadmap (no unit file); its last paragraph says it belongs with the places of Part I 4.11(a). Part I, its home, is still a pull request; the filed LocalDifferentsThroughEmbeddings §10 is later in the merge order (line 638) |
| `cmg-base-point-free-pencil-trick` | CanonicalModelsAndGonality | Layer 3, `### 3.10 The base-point-free pencil trick` | `additions/cmg-base-point-free-pencil-trick.md` and `.lean` |
| `hrpo-tate-limit-upper-parallelogram` | HeightsRationalPointsAndObstructions | Layer 0, `### 0.36 Tate's limit under an approximate upper parallelogram inequality` | `additions/hrpo-tate-limit-upper-parallelogram.md` (no `.lean`) |

Ids. CanonicalModelsAndGonality's Layer 3 ends at `### 3.9` followed by `### Examples`; its README mentions "3.10" only inside "Hartshorne IV.3.10–3.11" (a source locator, no reason to skip), so the next free id is 3.10. HeightsRationalPointsAndObstructions' Layer 0 ends at `### 0.35` followed by `### Examples`; "0.36" occurs nowhere in its README, so the next free id is 0.36. Each unit is a `###` heading in the form of the layer's last unit.

Lean units. CanonicalModelsAndGonality's `Suggested.lean` carries signatures for most of its sections (Layer 3: 3.2–3.8), so §3.10 has two declarations, `pencilTrick_kernel_iff` (3.10(a), with the base divisor B given by its two defining properties) and `pencilTrick_surjective_of_genus_eq_one` (3.10(c)), named in the unit's text. They are appended at the end of the file, after its closing `end TauCetiRoadmap.CanonicalModelsAndGonality`, so each is self-contained: it is declared by its full name, `TauCetiRoadmap.CanonicalModelsAndGonality.pencilTrick_kernel_iff` and `TauCetiRoadmap.CanonicalModelsAndGonality.pencilTrick_surjective_of_genus_eq_one` (so it lands in the supplier's namespace), and carries its binders `{k F : Type*} [Field k] [Field F] [Algebra k F]` in its own signature, using only the file's existing imports and its file-level `open`s. HeightsRationalPointsAndObstructions' `Suggested.lean` is headline-only (Mordell–Weil, Mordell, Siegel, Manin–Mumford, Mordell–Lang, the genus-zero Hasse principle; no Layer 0 declaration), so §0.36 has no Lean unit.

Already stated? Checked before writing (step 1): `roadmaps grep -i --readme-only` over main and the open heads for "pencil trick" (only CanonicalModelsAndGonality §3.7 names it, and its `*Needs:*` line calls it a target of that section) and for "parallelogram inequality|upper parallelogram|one-sided doubling" (one unrelated hit, TensorProductCombinatorics, a representation-ring inequality). At the pins: Tau Ceti `TauCeti.mem_riemannRochSpace_add_poles_iff` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/Pencil.lean`) is only the pencil 1, z in degree at least 2g − 1; `TauCeti/NumberTheory/Height/TateLimit.lean` has the limit, its bound, `tateLimit_comp`, `tateLimit_unique` and uniform convergence, none saying the limit is quadratic; Mathlib has neither. No entry was removed from `gaps`.

End-to-end test on a `--shared` clone of content (a09ffd8): the package's three files in `TauCetiRoadmap/EllipticCurveEnvironmentsPartII/`, the two units inserted right before the `### Examples` of their layers, the Lean unit before `end TauCetiRoadmap.CanonicalModelsAndGonality`, committed:

```text
gate EllipticCurveEnvironmentsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
```

(`gate --base a09ffd8 --supplier-gaps add`.) Section check of the suppliers with the units inserted: CanonicalModelsAndGonality `sections: 0 finding(s)`; HeightsRationalPointsAndObstructions 3 findings (README lines 936, 1229, 1324: `§2d`, `LocalFieldsRamification Layer 4`, `§IG.2.5`), the same three that its README on main has (lines 922, 1215, 1310 there; the unit adds 14 lines above them): inherited, none from the unit.

The CanonicalModelsAndGonality `Suggested.lean` with the Lean unit appended as the worker appends it (after the file's final `end`, with the worker's own placement routine, whose Lean-addition rules report no problem) elaborates (`lake env lean`): exit 0, 0 errors, 53 `sorry` warnings, two of them the new declarations, and no other message; `#check` of both printed the intended signatures, with `hF`, `hex`, `hg` and the place-wise base-point condition in the type.

**Two adders of one id.** The board design of EllipticCurveTorsorPoints (merge order line 640, not yet a package) plans its own HeightsRationalPointsAndObstructions §0.36 (Cauchy–Schwarz for nonnegative quadratic functions). The second to merge renumbers its addition and its citations.

## Notions moved down from later roadmaps

- The absolute values of integers at the places of ℂ and the loss factor (filed as LocalDifferentsThroughEmbeddings §10, merge order line 638, later than this roadmap at 173): section 0.17 of this roadmap, as the design has it.

## Duplication sweep (by object)

No removal was needed in this package; the design had already deleted and cited what the libraries and other roadmaps own. Rechecked: the lattice sigma function and its laws (ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1, ThetaFunctionsAndUnitsOfCMLattices §6.1(c); Tau Ceti `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`, `PeriodPair.weierstrassSigma_two_mul`), theta dimensions (Tau Ceti `TauCeti.finrank_thetaSections`, cited in 1.4(c)), quadratic maps from the parallelogram law (Tau Ceti `TauCeti.QuadraticMap.*_of_parallelogram`, cited in 2.8(a)), Tate's limit (compared in 2.8), the formal filtration (compared in 2.7a), the Riemann–Roch spaces of multiples of the point at infinity (compared in 1.6), the Galois equivariance of the Weil pairing (compared in 3.11). Part I (pull request 9292) states no loss factor or integer bounds at places (its 4.11 defines places and metrized theta models only), so 0.17 stays. All 65 backticked names of the README other than this roadmap's three were found at the pins (grep of definitions in the pinned Mathlib and Tau Ceti; `addOrderOf_nsmul_eq_zero` is generated by `to_additive` from `pow_orderOf_eq_one`). `roadmaps resolve` lists only CanonicalModelsAndGonality §3.10 and HeightsRationalPointsAndObstructions §0.36, the two sections this package adds. Ownership against the open pull requests: checked with `roadmaps grep` and the overlaps report (no open pull request changes this roadmap or drops an id it cites); no declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I read (Part I's file declares `shortWeierstrass` and others in its own namespace; this file declares none of them).

## Elaboration

`lake env lean` on `packages/EllipticCurveEnvironmentsPartII/Suggested.lean` from the content checkout: no errors, exactly **2** warnings, both `declaration uses 'sorry'` (`discFunction_add_le_max`, `exists_addSubgroup_carrier_discFunction_le`), nothing else. Header: `module`, three `public import Mathlib.…` lines (`AlgebraicGeometry.EllipticCurve.Affine.Point`, `AlgebraicGeometry.EllipticCurve.NormalForms`, `Analysis.SpecialFunctions.Pow.Real`), `@[expose] public section`; `#min_imports` in a scratch copy reported the imports minimal. No `set_option`, no sorry'd data.

`#check @name` for the three declarations in one scratch file (with two `rfl` tests of the defining equations of `discFunction` and a test that `IsNonarchimedean v` unfolds to v(a + b) ≤ max(v a, v b)): the elaborated types carry `[Field K] [DecidableEq K]`, `IsNonarchimedean ⇑v`, `[W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1`, `0 ≤ r`, as the README's 2.7a states. Nothing changed. `[DecidableEq K]` is needed by Mathlib's group instance on `W.toAffine.Point` and restricts nothing.

## Dependency check

```text
depcheck: 168 roadmaps, 971 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against a09ffd867eb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial pass

Exact rational arithmetic unless marked numerical; numerical rows use τ = 0.3 + 1.1i, s = 1.3 − 0.4i, the trivial gauge, θ from its product formula with 60 factors, and (log θ)″, (log θ)‴ termwise (scripts in the job's scratch).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) (numerical) | u = (0.2, 0.15), v = (0.35, −0.1) | left 0.0399079899354 + 0.1442997694331i; right 0.0399079899354 + 0.1442997694331i; reversed difference gives the negative | agree to 13 digits | none |
| 1.1(e) (numerical) | u as above; lifts (1/2, 0), (0, 1/2), (1/2, 1/2) | σ(2u) = 0.4919272229158 + 0.0982407651253i = −2y([u])σ(u)⁴; −(3x² + A)σ⁴ = −1.0000000000000, −0.9999999999999993, −0.9999999999999996 vs ε(2u) = −1 | true; sign confirmed | none |
| 1.1(b), values at 0 (numerical) | z = (0.01, 0.007) | σ²x = 0.99936 − 0.00008i, σ³y = −0.99904 + 0.00012i | limits 1 and −1, as X(0) = 1, Y(0) = −1 | none |
| 1.1(g), α = −η(1) (numerical) | α from the Laurent expansion of −(log θ)″ | α = −π²/3 + 8π²Σ σ₁(n)Qⁿ = −(π²/3)E₂(τ) = −3.31437 + 0.07467i; with ℘ = −(log θ)″ + α, y² − (x³ + Ax + B) at u is 3·10⁻¹³, A, B from E₄, E₆ | the relation and its constant hold | none |
| Summary basis, 1.6 | d = 0, …, 8 | monomials with 2a + 3b ≤ d: 1, 1, 2, 3, 4, 5, 6, 7, 8; Weierstrass weights: the same; (a(i), b(i)) runs over exactly those pairs; a(1) = 0, b(1) = 1, a(5) = 1, a(7) = 2 | agree | none |
| Summary disc bullet, 2.7a(i) (C03) | cusp y² = x³ (Δ = 0); y² = x³ + 5⁻⁶ over ℚ₅ | on the cusp ρ = min(1, \|x/y\|) and x/y is additive, so the law is that of K; (2/25, 3/125) has ρ = 1/5, its double (0, 1/125) has ρ = 1 | true with \|a\|, \|b\| ≤ 1 and no condition on Δ; integrality needed | wording (C03) |
| 2.7(b) ultrametric law and identities; 2.7a (i)–(ii) over ℚ_p | the three samples of the corrected Check, places over 2, 3, 5, 7, 11, 13, 383 | 14133 ordered pairs, 0 failures; ρ²max(1, \|x\|) = 1 and ρ³max(1, \|y\|) = 1 at 448 point–place pairs | true | Check rewritten with ranges (N03) |
| 2.7(c); 2.7a(iii) | pairs with ρ(P) = ρ(Q) = 1 in the samples | 11484 pairs: slope identity, both distance bounds, \|Δ\| ≤ max(…)², √\|Δ\|ρ(P − Q) ≤ max(…): 0 failures | true | none |
| Archimedean failure (Check of 2.7) | y² = x³ − 2, P = (3, 5) over ℝ | max(1, \|x\|)^(−1/2) = 0.5774 at P and 0.8805 at 2P = (129/100, −383/1000) | the loss factor is needed | none |
| `discFunction_add_le_max` | char 2 short curve; P = Q; P + Q = 0; P = 0 | in char 2 every nonsingular point of y² = x³ + ax + b has 2P = 0 and the chord relations hold for P ≠ Q; tangent case is Mathlib's slope; ρ(0) = 0 makes the P + Q = 0 and P = 0 cases trivial | true in every case | new Lean statement |
| `exists_addSubgroup_carrier_discFunction_le` | r = 0; r ≥ 1; r < 0 excluded | {ρ ≤ 0} = {0}; {ρ ≤ 1} = all points; for r < 0 the set is empty and no subgroup, which is why 0 ≤ r is a hypothesis | true | new Lean statement |
| 2.7a Compare (C01) | Tau Ceti `mem_formalPointFiltration_iff_valuation_xCoord` | P ∈ E_k ⟺ P = 0 or exp(k)² ≤ v(x(P)), v(π) = exp(−1), i.e. \|x\| ≥ \|π\|^(−2k) | matches {ρ ≤ \|π\|^k} in the Tau Ceti setting | setting named (C01) |
| 2.8(b) and its Checks | f = x² + [x ≠ 0] on ℤ, \|x\|, \|y\| ≤ 30; f = \|x\| | upper inequality holds; 4f − 3 ≤ f(2x) holds, 4f − 2 ≤ f(2x) fails (6 > 5 at x = 1); iterates at 1: 2, 5/4, 17/16, 65/64, 257/256; for \|x\|, 4·6 − 10 ≤ 12 fails | true; lower bound needed | comparison sentence reworded |
| HeightsRationalPointsAndObstructions §0.36 (unit) | f = q + g on ℤ, q = x², g periodic mod N ∈ {3, 4, 5, 7, 8, 12}, 1800 random rational g | A, B computed as the maxima; every x: −A/2 ≤ g(x) ≤ B/3 (minimum slack 3/40 below, 0 above: the upper constant is attained), and −B ≤ g(2x) − 4g(x) ≤ 3A/2 | true; constants sharp | new unit |
| §0.36 Checks | f = x² + 1, A = −2, B = 3; A = −3; f = x² + [x ≠ 0], B = 2 | f(2x) − 4f(x) = −3 = 3A/2 = −B; q = x² = f − B/3 = f + A/2 (at x = 5: 25 = 25); A = −3 fails at x = y = 0 (2 > 1); B = 2 fails (6 > 5) | true | new unit |
| CanonicalModelsAndGonality §3.10(a) (unit and `pencilTrick_kernel_iff`) | t = 0; s = 0; s = t = 0; a function field with no places | t = 0 forces ord_P s = B(P) − D(P) at every P, so s ≠ 0, a = 0, c = −b/s; s = 0 gives B = D + (t), L(E + (t)) = {c : tc ∈ L(E)} and kernel L(E) × 0; s = t = 0 violates the base-point hypothesis; without `hF` (no places) the hypothesis is vacuous and the iff fails at s = t = 0, a ≠ 0, which is why `hF` is in the signature | true with `hF` | new unit |
| §3.10(b)–(c) (unit and `pencilTrick_surjective_of_genus_eq_one`) | genus one: deg E > deg D ≥ 1; deg E = deg D, E − D principal / not | ℓ(E) = deg E, ℓ(E − D) = deg E − deg D (degree ≥ 1, or degree 0 non-principal: 0), image 2 deg E − (deg E − deg D) = deg D + deg E = ℓ(D + E); E = D: ℓ(0) = 1, image 2 deg D − 1 < 2 deg D | onto exactly as stated; the principal case fails | new unit |
| §3.10 Check against Tau Ceti | s = 1, t = z, D = (z)_∞, deg(E − D) ≥ 2g − 1 | B = 0; ℓ(D + E) = deg D + deg E + 1 − g = 2ℓ(E) − ℓ(E − D); Tau Ceti's hypothesis 2g − 1 ≤ deg(A − (z)₀) with deg (z)₀ = deg (z)_∞ | agrees with `TauCeti.mem_riemannRochSpace_add_poles_iff` | new unit |
| 3.10(a)–(c) | the samples of 2.7, places over 2, …, 383 | (a) 11168 pairs with ρ(P) = ρ(Q), 0 failures; (b) 12320 pairs, 0; (c) 448 point–place pairs, 0; y² = x³ + 1, P = (2, 3), p = 3: c_w = 1/3 ≥ \|Δ\|₃ = 1/27, 2P = (0, 1), c_w ρ(2P) = 1/3 = \|2y\|ρ⁴ | true | none |
| 3.10 zero-slope Check | y² = x³ − 7x + 10, P = (1, 2), Q = (2, 2), p = 5 | m = 0, P + Q = (−3, −2), P − Q = (13, 46), all ρ = 1 | true | none |
| 3.10(d), 3.12(a), (c), (f) citations (C02) | P = 0; lattice points | σ(P̃) = 0 iff P = 0 is Part I 2.6(c) (read at its head: "σ(x) = 0 if and only if [x] = 0") | cited now | citations added |
| 3.13 Check | (a, b) = (0, 1) | Δ = −432, \|Δ\|² = 186624, C_geo ≥ 186627 | true | none |
| 4.14(e) Check | s = 1, 2, 3 | s³ + 2s⁴ = 3, 40, 189; 3s⁴ ≤ s¹⁰ false, true, true; 3s ≤ s⁴ false, true, true; thresholds 3^(1/6) = 1.2009, 3^(1/3) = 1.4422 | slack 2 suffices, 1 does not | none |
| 0.17 Checks | 12 at 2, 3, 5; 8 at 2 | 1/4, 1/3, 1; 1/8 = 1/\|8\| | true | none |

## Sources

No source was added or fetched; `sources.toml` is unchanged and `sources check` reports 0 problems. No `needs-references.toml` was written. The text written here adds no classical fact that needs a new citation: the comparison of 2.7a with the formal filtration is cited to Tau Ceti; the two supplier units carry no source line and derive their statements in their routes from the sections and library declarations on their `*Needs:*` lines (CanonicalModelsAndGonality §3.7 names ACGH III §2 and Saint-Donat 1973 §2 for the pencil trick; I did not read them, so the unit does not cite them). References holds four works, so the "only entry" rule does not apply; the statements new with the collection are those of its own objects (disc function, metrics at a place, raw metric, transport ratio, slack, weights), while the addition and duplication laws of σ, Hermite's decomposition, Riemann–Roch dimensions, Tate's limit and the formal group are classical and are compared or cited to Tau Ceti, the roadmaps above and DLMF.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope; statuses; notation and conventions; owned elsewhere | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded; Part I's §§n cited by Part I's ids; the filed LocalDifferentsThroughEmbeddings §10 citation is refused as a supplier (merge order line 638, after this roadmap) and recorded as the plan's statement 0.17 of this roadmap; the end goal of "Why it matters" opens the Summary |
| §1 | 1.1(a)–(f) | reworded; clause (g) added beside them |
| §2 | 1.2(a)–(f) | reworded (the ζ-filling and residue section; t = 0 included in (a) as at the design repair, F07) |
| §3 | 1.3(a)–(d) | reworded |
| §4 | 1.4(a)–(d) | same; (c) cited: Tau Ceti `TauCeti.finrank_thetaSections` through Part I 2.7(d) |
| §5 | 1.5 | reworded; the filed addition "to CanonicalModelsAndGonality §3.7" is written as CanonicalModelsAndGonality §3.10, the next free id at the end of its Layer 3 (`additions/cmg-base-point-free-pencil-trick.md`), with the filed statement, corollary and route |
| §6 | 1.6(a)–(b) | reworded |
| §7 | 2.7(a)–(d) | reworded; LocalDifferentsThroughEmbeddings §10 → 0.17 (above) |
| §8 | 2.8(a)–(b) | same; the filed addition "to HeightsRationalPointsAndObstructions §0.18" is written as HeightsRationalPointsAndObstructions §0.36, the next free id at the end of its Layer 0 (`additions/hrpo-tate-limit-upper-parallelogram.md`), with the filed statement and route |
| §9 | 3.9(a)–(d) | reworded; (e) added |
| §10 | 3.10(a)–(e) | corrected: F04 (filed route step "ρ(P + Q) = min(s, 1/\|m\|)" now "1/ρ(P + Q) = max(1/s, \|m\|)"); corrected: F03 (filed route "R(2P) = 4R(P) (c(P) = 1 …)" for safe P now treats P = 0 by R(0) = 0); statements as filed; Part I 2.6 added to its `*Needs:*` (C02) |
| §11 | 3.11(a)–(d) | reworded |
| §12 | 3.12(a)–(g) | reworded; Part I 2.6 added to its `*Needs:*` (C02) |
| §13 | 3.13 | same (status T1, no hypothesis) |
| §14 | 4.14(a)–(f) | same; (g) added |
| §15 | 4.15(a)–(d) | same |
| §16 | Relation to the manuscripts, items 1–8 | moved (cited by printed number and page) |

## Beyond the filed text

- Section 0.17 (the filed citation of LocalDifferentsThroughEmbeddings §10, moved down), 1.1(g), 2.7a, 3.9(e), 4.14(g), the Checks and witnesses: as in the accepted design.
- `Suggested.lean`: `discFunction`, `discFunction_add_le_max`, `exists_addSubgroup_carrier_discFunction_le` (2.7a).
- The supplier units: CanonicalModelsAndGonality §3.10 (the filed statement with a third Check, s = 0, and the Lean declarations `pencilTrick_kernel_iff`, `pencilTrick_surjective_of_genus_eq_one`), HeightsRationalPointsAndObstructions §0.36 (the filed statement with three Checks).

## Doubts about the filed text

1. LocalDifferentsThroughEmbeddings §10 (filed in the conventions and in §7): not citable as a supplier (later in the merge order); carried as 0.17 of this roadmap. The filed status of the facts is unchanged.
2. Filed §4(c) cites "the Remark of Part I §7"; Part I has the comparison as clause 2.7(d) (argued there), no Remark: a slip, cited as Part I 2.7(d).
3. Filed §5 asks for the addition "as a statement before Max Noether's theorem", i.e. inside CanonicalModelsAndGonality §3.7's neighbourhood; an addition goes at the end of the supplier's layer, so it is §3.10, after §3.9. The statement is unchanged.
4. The statuses: the collection's Lean was read as text and not built; T1 stays as filed.
