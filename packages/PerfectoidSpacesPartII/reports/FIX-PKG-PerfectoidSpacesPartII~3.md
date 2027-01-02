# FIX-PKG-PerfectoidSpacesPartII~3: repair of REV-PKG-PerfectoidSpacesPartII~2

This report settles the thirteen findings of
`packages/PerfectoidSpacesPartII/reports/REV-PKG-PerfectoidSpacesPartII~2.md` on the mathematics and
clears the gate failure `statement-hygiene=12`. After the finding sections come the pattern repairs, the
checks, the gate repair, the adversarial pass and notes for the maintainer.

**Context.** `TauCetiRoadmap/PerfectoidSpacesPartII/` is already on the content repository's main branch
(`6ee8ff2c`, reordered by `8c5685f0`; unchanged since), in a later revision than this package. The package
is still the round-2 text that REV~2 reviewed. Where main had already repaired a passage, the repair reuses
main's wording, so the package moves toward main. The package and main have the same layer ids and the same
`### k.n` section ids. Whether the package should be synced to main or retired is a board decision.

Earlier runs of this round wrote these repairs, and the worker logged five of them as submitted. The job
nevertheless came back, and the package folder again held the round-2 text. The run after the fifth
submission was never submitted, because its process was released. That run had restored the repairs
(the last submitted commit, `b3c72f5d3` on the branch `chris-x24/FIX-PKG-PerfectoidSpacesPartII_r3`)
and added one citation repair (below). It also checked every repair again:

- the mathematics, against the cached sources (lines below are the worker's extractions);
- every Lean name, at the pins;
- every cross-roadmap citation, against main; this found one stale roadmap name, corrected below
  (Citation repair);
- every check, rerun on the final files.

The next run found the package reset, restored those files unchanged, rechecked them, and was logged as
the sixth submission (commit `9faa5c3d3` on the same branch). The run after that did the same and was
logged as the seventh submission (commit `06828a3f3`, 21:09Z on 2026-12-04). The next one did the same
again and was logged as the eighth submission (commit `4a02d7f4b`, 21:32Z), the run after that as the
ninth (commit `f1301e88f`, 22:10Z), the next as the tenth (commit `ef84b1400`, 22:30Z), and the next as
the eleventh (commit `4bce880c7`, 22:49Z). This run (dispatched 23:03Z) found the package reset once more,
to the round-2 text. It restored the files of commit `4bce880c7` unchanged (byte-identical to the job's
kept copy) and ran every check again on them, with the results below. Content main is at `b74d90d4`; the
one commit after `bca0053` adds the unrelated roadmap CyclicCoverDescent. The roadmap's folder is unchanged
since `8c5685f0`, and the Mathlib (`1b1ccf4b`) and Tau Ceti (`2fd255d9`) pins are unchanged. The disk
holding the content checkout had 23 GB free, so the elaboration was not refused for space.

This run re-read André A, Exemple 2.9.3(2) with formula (2.29), p. 33 (ANDRE18A lines 1314–1339), against
the Layer 2 Example of R03, and Proposition 4.4.4, proof (3), p. 63 (lines 2974–2992), against the R12
locator. Both still match. An earlier run of this round re-read, against the cached sources:

- Bhatt, Theorem 1.6 (p. 3; BHATT18 lines 107–112, where line 106 prints page 2) and Remark 4.4 (p. 7;
  BHATT18 lines 427–446, where line 446 prints page 7). R13's quantifier order (`c` before `a`, multiplier
  `g_k t_k`) matches the remark's almost-pro-isomorphism for `(tg)^{1/p^∞}`, whose kernel tower has
  inclusions as transitions.
- The pinned class `TauCeti.Perfectoid.IsPerfectoidTateRing` (`Perfectoid/Basic.lean:86`), against the
  README's Tau Ceti contract and its R06 Check: the fields are boundedness of `R°`, and a pseudouniformizer
  with `ϖ^p ∣ p` and Frobenius `R°/ϖ → R°/ϖ^p` bijective.
- The André locators of R03, R05 and R12: Exemple 2.9.3, p. 33 (ANDRE18A lines 1314–1316); Proposition
  4.4.4, proof (3), p. 63 (lines 2974–2991); Proposition 5.3.1(1)–(3) (lines 3183–3186).
- The R11 locator: André B, formula (8) and §2.3, p. 78 (ANDRE18B lines 326–351). The source adds that
  `A°_{∞0}` is in fact free over each `A°_{j0}` (line 350); the README asserts only faithful flatness of
  the union and no finite rank, which is true and is what R11 asked for.

It recomputed the witnesses of R04, R06, R07, R08 and R11:

- R04: `u² = i + 2 − i = 2`; `e² = e`; `e ↦ (1, 0)`.
- R06: `0 < v_p(ϖ) ≤ 1/p` has no solution in `ℤ_p`.
- R07: the quotient norm is `|ϖ|^{−j(1−1/p)}`, which is `1` at `j = 0`.
- R08: `1/(p(p−1))` is `1/2` at `p = 2` and `1/6` at `p = 3`.
- R11: the degrees are `φ(2^{j′}) = 1, 2, 4`.

It found no change to make.

## R01 (P2) — applied differently

Every `{tⁿ, g}` in `hden` and `hsub` is now `({…} : Finset R)`. I did not add the review's `letI` for the
completion module, because the gate forbids `letI` in a signature. The stage algebra and completion module
are now the named instances `kummerIntegralStageAlgebra` and `kummerIntegralStageCompletionModule`
(Mathlib's `AdicCompletion.instModuleOfIsScalarTower`). The Bhatt clauses are stated on
`TauCeti.Huber.ratLoc`. Elaboration: exit 0.

## R02 (P2) — applied

- Local `IsPerfectoidTateRing` → Tau Ceti `TauCeti.Perfectoid.IsPerfectoidTateRing`: same fields, same
  complete Hausdorff Tate binders (`TauCeti/RingTheory/Perfectoid/Basic.lean:86`).
- Local `IsAlmostZero` → Mathlib `Module.IsTorsionBySet V N m`.
- §3.0 deleted; main has no §3.0 either.
- "No perfectoid, almost or uniform Banach notion…" → what the pins have.
- New Tau Ceti contracts: perfectoid class, basic setups, almost modules, spectral seminorm,
  `LinearMap.projectiveTrace`.

## R03 (P1) — applied

Layer 2 Examples: "the root algebra `A⟨T^{1/p^∞}⟩` is `A` again" → "the free root algebra has an
evaluation retraction to `A` using the chosen roots, but retains other branches". Over `ℂ₂` a new square
root maps to `±T^{1/2}`; at level one `ℂ₂[S]/(S² − 1) ≅ ℂ₂ × ℂ₂` has four idempotents. André A,
Exemple 2.9.3(2), formula (2.29), p. 33.

## R04 (P1) — applied

Field, valuation-ring and `S = Â°_∞∞` claims for `n = 0`, `g = p` (§§5.6, 5.8, 5.10, 5.11, Layer 5
Examples, Worked examples) → the full free-root algebra. §5.4 gains `u = ζ₈ + ζ₈⁻¹`, `u² = 2`,
`A_{31} ≅ K₃ × K₃`, `e = (1 + X/u)/2`. §5.11: strict inclusion `e ∉ S`.

## R05 (P2) — applied

§4.6 API: "Its integral model is `B̃°`" → "its integral model is `(B̃^♮)°`, the inclusion
`(B̃^♮)° → B̃°` is an almost isomorphism, and `B̃°` is the integral model of `B̃`". Locators: André A,
Théorème 0.3.1(1), p. 2; Proposition 5.3.1, pp. 67–68 (ANDRE18A lines 61–64, 3181–3186). §4.7 and §5.12
already said "almost".

## R06 (P3) — applied

The corrected Check moves with the deleted §3.0 to the Tau Ceti contract "Perfectoid Tate rings".
"Would still reject `ℚ_p`" → "the Frobenius condition accepts `ℚ_p`" (on `ℤ_p/p = 𝔽_p` Frobenius is the
identity). `ϖ^p ∣ p` with `ϖ` topologically nilpotent forces `0 < v_p(ϖ) ≤ 1/p`, impossible in `ℤ_p`.
Boundedness excludes `ℂ_p[ε]/(ε²)`.

## R07 (P3) — applied

§3.4 Check: the strict inclusion is claimed only for `j ≥ 1`, where the quotient norm is
`|ϖ|^{−j(1−1/p)} > 1` and the spectral norm is `1`. New boundary case: at `j = 0`,
`T^{−1/p} = T^{1−1/p}U` lies in the quotient-norm unit ball, with both norms `1`. The theorem keeps every `j`.

## R08 (P3) — applied

§5.4 Check: the witness `ζ_p − 1` → `ζ_{p²} − 1`, of normalised valuation `1/(p(p−1))`: `1/2` at `p = 2`,
`1/6` at `p = 3`. The Check also records that `ζ₂ − 1 = −2` lies in `2K°_∞`.

## R09 (P3) — applied

§3.9 Check: the non-unital scalar tower → the algebra system `R_i = (K°/ϖ)[X]`, with every root of `T`
acting as `1` and transitions `X ↦ 0`. Then `R_i[j] = R_i`, and the cokernel contains `[X]` with
`ϖ^{1/p}[X] ≠ 0`, so the system is not nested. The images are the constants from one step on, so
Mittag-Leffler gives `lim¹ = 0`.

## R10 (P3) — applied

§5.6 Check and the correction to André B §0.6: "Without them Frobenius on the reduction is not surjective
for `n ≥ 1`" → "coordinate roots cannot be omitted in general". Negative control: `g = 1`, `n ≥ 1`, where
`p`-th powers modulo `p` have `T₁`-exponents in `pℕ`. For `n = 1`, `g = T₁`, the `g`-roots supply every
`T₁^{1/p^l}`.

## R11 (P2) — applied

§5.4 statement and API: finite freeness is asserted only for `0 ≤ j ≤ j′ < ∞`. `A°_{∞0}` is the filtered
union, faithfully flat over every finite `A°_{j0}`, with no finite-rank claim (André B, §2.3, p. 78;
ANDRE18B lines 345–351). New Check: the cyclotomic degrees over `ℚ₂` at `j′ = 1, 2, 3` are `1, 2, 4`.

## R12 (P3) — applied

- "Theorem 1.6, p. 2" → "p. 3". BHATT18 line 106 prints page 2, line 107 begins page 3, and the theorem is at
  line 111.
- "Proposition 4.4.4, proof (2)" → "proof (3)". The running head is p. 63 (line 2975); proof part (3) begins
  at line 2989; the uniform-limit embedding is at line 2991.

## R13 (P2) — applied

Added `bhatt_kernel_without_regularity`: for all `m, k, n` some `c` makes every `a ∈ R°` with
`f_{n+c}(a) ∈ tᵐA⟨t^{n+c}/g⟩` satisfy `g^{1/p^k}t^{1/p^k}a ∈ tᵐR°`; `c` precedes `a`. Stated on `ratLoc`,
without `letI` or regularity (Bhatt, Remark 4.4, p. 7; BHATT18 lines 427–445). §1.4 names it; §1.2(3) is
a kernel clause plus the cokernel clause.

## Pattern repairs

**R13's pattern: a headline listed as not statable although it is.** It occurred four more times; each is
now stated as main states it:

- **§1.5**, `bhatt_riemann_extension_limit`. The old docstring claimed "no functor on the rational subsets",
  but the pin has `TauCeti.ValuationSpectrum.presentationLimitPlusPresheaf`, a functor on all opens. The
  statement is on `annularOpen`, `annularTower` and `coeffToSections` (Bhatt, Remark 1.7, p. 3; BHATT18
  line 119).
- **§3.6(3)**, `rootSaturation_completelyIntegrallyClosed`, on the new `rootSaturation`. André A, Lemme
  4.2.3, p. 56, assumes no regularity (ANDRE18A lines 2619–2623).
- **§4.7(3)**, `abhyankar_trace_almost_surjective`. It is stated on `B̃°` as in André A, Proposition 5.3.1(3),
  p. 68 (ANDRE18A line 3186), with Tau Ceti's `LinearMap.projectiveTrace`. Clauses (1)–(2) stay in the
  docstring as not statable, with the true reason.
- **§5.12**, `kummer_ramified_almost_faithfullyFlat`, with `kummerRoot`, `KummerCompletion`,
  `KummerCompletionAway` and `kummerRamifiedIdeal`. Source: André B, §3.1–§3.2 and Théorème 3.2.1, p. 83
  (ANDRE18B lines 589–607).

**R12's pattern: page locators.**

- References: Bhatt "Remarks 1.7–1.8, pp. 2–3" → "p. 3".
- `KummerAlgebra` docstring: "formula (7)" → "formula (8), p. 78". In ANDRE18B, (7) is `A` (line 314) and
  (8) is `A_jk` (line 328).
- `kummerIntegralStage` docstring: now cites "§2.3, p. 78".

**R03 and R04's pattern.** I searched every Layer 2, 3 and 5 passage for a selected branch, a field or a
valuation-ring claim. I kept the one remaining claim, "`A°_{0l} = W(k)[p^{1/p^l}]` is a discrete valuation
ring": it is true, because at `j = 0` the polynomial `X^{p^l} − p` is Eisenstein over `W(k)`.

## Citation repair

Scope and ownership gave the rigid-analytic Riemann extension theorem for normal rigid spaces to
"AdicSpacesPartIIPartII". No roadmap of that name is on main or in an open pull request. On main the theorem
is AdicSpacesPartV §1.7, "Riemann extension theorem for normal rigid spaces", which main's version of this
roadmap also cites. The sentence now names AdicSpacesPartV §1.7. It is a scope comparison, not a supplier,
so the dependency check is unaffected. `roadmaps resolve` had not flagged it.

## Checks

- **Elaboration.** From the content checkout, `lake env lean` on `packages/PerfectoidSpacesPartII/Suggested.lean`
  exits 0 in 19 s. It prints exactly 10 warnings, all `declaration uses 'sorry'`, at lines 119, 161, 213,
  283, 360, 388, 418, 546, 617 and 667. There are no errors and no `set_option`. All ten imported `TauCeti.*`
  modules have their object files at the pinned Tau Ceti (`2fd255d9`), so nothing was built.
- **Signatures.** I put `#check @name` for all 37 declarations in one scratch file (the file's text followed
  by the checks) and elaborated it once: exit 0, the same 10 `sorry` warnings. I compared each elaborated
  type with its README statement (the scratch file is the restored text followed by the previous run's
  37 checks; it elaborated in 23 s):
  - every perfectoid statement keeps the complete/T2/Tate binders and `TauCeti.Perfectoid.IsPerfectoidTateRing p R`;
  - `riemann_extension_completeIntegralClosure` and `abhyankar_trace_almost_surjective` keep `hreg`, and
    the latter keeps `Module.Finite`, `Module.Projective`, `Algebra.Etale` and the injectivity hypothesis;
  - the three Kummer headlines keep `[CharP k p] [PerfectRing k p]` and `g ≠ 0`, or `g ∉ Ideal.span {p}`;
  - `coeffToSections` keeps `[CompleteSpace R] [T0Space R]`.

  No binder was lost, and nothing changed as a result. The 37 elaborated types are identical, line for
  line, to those of the previous run.
- **Gate text scanners.** I ran the worker's `scan_folder` on the README and Lean file against the pinned
  Tau Ceti sources. All 22 counters are 0, including statement-hygiene, imports, readme-ids-missing,
  residue, latex, sorry-data and set_option. The worker's `gap_reference_problems` check on the README and
  `design/plan.json` (`gaps: []`) returns no problem.
- **Library names.** All 45 `TauCeti.*` and `LinearMap.projectiveTrace*` names in the README and the Lean
  file are declarations at the pin. They are the 43 names backticked in the README, plus two that only the
  Lean file uses: `TauCeti.CompleteSeparatedTopCommRingCat.of_obj` and
  `TauCeti.TopCommRingCat.isCompleteSeparated`. `TauCeti.Huber` and `TauCeti.ValuationSpectrum` also
  appear in the Lean file, as namespaces it opens. I resolved each fully qualified name against the namespaces
  of the pinned sources, and opened the files of the ambiguous ones (for example
  `IsPerfectoidTateRing.isReduced` at `Perfectoid/Basic.lean:108`, `Uniformization.lift` at
  `Spectral/Uniformization.lean:116`, `Almost.Module` at `Almost/Module.lean:75`). The Mathlib names the
  repairs rely on are at the pin too, for example `Module.IsTorsionBySet` (an `abbrev`,
  `Mathlib/Algebra/Module/Torsion/Basic.lean:214`).
- **Sources.** `sources check` on `sources.toml` reports 0 problems. There is no reference request.
- **Citations.** `roadmaps resolve` (its main `bca0053`, open heads indexed 2026-12-04T22:54:59Z) reports no
  cross-roadmap citation and no Lean name found nowhere. It adds that it did not check Lean names outside
  TauCetiRoadmap, because it found no pinned Lake packages; the Library names check above covers those. The
  worker's earlier lead `Algebra.galoisTensorMap` (README §§ Scope, From AdicEtaleGeometry, 4.1) is a valid
  citation. AdicEtaleGeometry A4.2 on main defines it as its own README alias for
  `TauCeti.MulSemiringAction.tensorToPi A B G`, so it is a cross-roadmap name, not a library name. The
  aliased declaration is at the pin (`TauCeti/RingTheory/Invariant/Free.lean:111`). Every
  roadmap the README names is on main (`AdicSpaces` under `Completed/`); the one stale name is the
  Citation repair above.
- **Dependency check**, output verbatim:

```text
depcheck: 22 roadmaps, 98 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line. One earlier run printed "6 roadmaps, 57 edges", also with
0 problems; the README's supplier citations are unchanged, so only the tool's counting differs. No supplier was added, and `design/plan.json` keeps `gaps: []`.

- **Ownership.** I grepped main and every open head (`roadmaps grep`) for Hebbarkeitssatz, Riemann
  extension, root saturation, Abhyankar and Kummer tower:
  - The open-head hits are about other objects. The Riemann extension hits are complex-analytic
    (ComplexKahlerGeometry and its consumers). The Kummer tower hits are the pro-étale Kummer tower over a
    torus (AdicEtaleGeometry) or `ℚ_p(p^{1/p^∞})` (LocalAnabelianGeometryPartII), not André's normalized
    tower over `W(k)⟦T₁, …, Tₙ⟧`.
  - On main, PerfectoidShimuraVarieties §1.3 owns the characteristic-`p` Hebbarkeitssatz for arbitrary
    ideals, which this README's Scope already leaves there. The principal mixed-characteristic case is
    this roadmap's §1.5.

  None of the 14 listed open pull requests states these objects. No declaration takes another roadmap's
  qualified name.

  This run grepped again, against the current index of open heads (2026-12-04T22:54:59Z), for
  Hebbarkeitssatz, the quantitative Riemann extension, root saturation, the perfectoid Abhyankar lemma,
  the direct summand conjecture and the Kummer tower. It found the same objects as the previous run, and no
  open head states any of these objects. The AdicEtaleGeometry hits now come from the head of the
  multi-roadmap revision #2772. They are still the pro-étale Kummer tower over a torus, and that revision
  drops no id this README cites (`roadmaps resolve` above). The other hits:
  - #1330 and #3027 cite Bhatt's paper only in their bibliographies;
  - AutomorphicBundles uses the Kummer form of the classical Abhyankar lemma;
  - ComplexComparisonPartII uses `AddSubmonoid.NSMulSaturated`, saturation in a monoid;
  - the Kummer tower hits that the previous run's index added are the Breuil–Kisin tower `K′(π^{1/p^∞})`
    (CrystallineRepresentationsAndKisinModules, #3533) and a remark in BelyiMaps (#1791), not André's
    tower.

  On main, DirectSummandsAndBigCohenMacaulay consumes this roadmap's quantitative Riemann extension and
  does not restate it.

## Gate failure `statement-hygiene=12` — cleared (0 hits)

- `bhatt_riemann_extension_ker_almostZero` (3 hits, lines 130–134) and
  `bhatt_quantitative_riemann_extension` (8 hits, lines 176–190) are restated on Tau Ceti's carrier
  `TauCeti.Huber.ratLoc P T s hden`, whose uniform, ring and Huber structures are global instances.
  - `f_n` is `algebraMap R (ratLoc …)`, which is `toCompletionLoc` by `TauCeti.Huber.algebraMap_ratLoc`.
  - `completedPlusSubring` is a subring of `ratLoc`, so `∃ y ∈ completedPlusSubring …` becomes
    `∃ y : ratLoc …, y ∈ completedPlusSubring … ∧ …`.

  The meaning is unchanged.
- `kummer_almost_faithfullyFlat` (1 hit, line 399) uses the named instances `kummerIntegralStageAlgebra`
  and `kummerIntegralStageCompletionModule`.
- No added statement contains `letI` or `haveI`. The rerun scanner reports statement-hygiene 0.

## Adversarial pass (statements added or changed)

`q = |ϖ|`, `0 < q < 1`; `S = g^{-1/p^∞}R°`; valuations normalised by `v(p) = 1`.

| Statement | Instances | Values computed | Result; change |
| --- | --- | --- | --- |
| `bhatt_kernel_without_regularity` | `g = (T,0)` on disc × `K°`; `g = 0`; `g = 1`; `m = 0` | `(t_kT_k,0)(0,1) = (0,0)`, while `t_k(0,1) ≠ 0` mod `tᵐ`. For `g = 0`, `ratLoc = 0` and `0·a = tᵐ·0`. For `g = 1` the kernel is 0. For `m = 0`, `t⁰ = 1`. | true. Bhatt's almost conclusion at level `k+1` gives the honest one at `k`: `t_kg_k = t_{k+1}^{p−2}g_{k+1}^{p−1}·(t_{k+1}²g_{k+1})`. |
| §1.2 restated on `ratLoc` | `g = 0`; `m = 0`; `n = 0` | `R[1/0] = 0`, so both sides are `0`. `m = 0` gives the trivial statement. `n = 0` gives the locus `{|g| = 1}`; Bhatt (2) has `n ≥ 0` (BHATT18 line 364). | unchanged meaning (`algebraMap_ratLoc`) |
| `bhatt_riemann_extension_limit` | `g = 0`; `g` a unit; `(T,0)` | `g = 0`: every annulus is empty, the limit is `0`, the kernel `A` is killed by `0`, and `a = 0` works. Unit `g`: both sides are `A`. Product: kernel `0 × K°` is killed by `(tT,0)`, not by `t`. | true. Exact kernel since `⋂ tᵐA = 0`: `A` is bounded in Hausdorff `R` and `tᵐ → 0`. |
| Monotone annuli `hmono` | `n ≤ n′` | `|t^{n′}| ≤ |tⁿ| ≤ |g|` on `Spa(R, R°)` | the hypothesis always holds |
| `rootSaturation` (closure) | `p = 2, 3`; `g = 1` | `g_m = g_{m+1}·g_{m+1}^{p−2}·g_{m+1}`, with exponent `0` at `p = 2` and `1` at `p = 3`. `g = 1` gives `R°`. | the proofs elaborate |
| `rootSaturation_completelyIntegrallyClosed` | `b ∈ S`; `b = 1/T` on the disc; `g = 0` | For `b ∈ S`, `M = S·1` works. `T^{−n}` lies in no f.g. module, with annular norms `q^{−jn}` unbounded. `R[1/0] = 0`. | true without regularity (Lemme 4.2.3) |
| `riemann_extension_completeIntegralClosure` (kept `hreg`) | `g` a unit; disc with `g = T` | Unit: both sides are `R°`. Disc: `S = R°`, and `T^{1/p^m}/T` is nonintegral. | André's Théorème 4.2.2 has `hreg` (ANDRE18A line 2580). Kept. |
| `abhyankar_trace_almost_surjective`, clause (1) | `B′ = R[1/g]`; `B′ = R[1/g]²`; `g = 1` | Rank 1: `B̃° = S`, `tr = id`, image `S`. Rank 2: `tr(x,y) = x + y` and `tr(a,0) = a`. `g = 1` gives almost purity. | true; `S` is integrally closed by §3.6(3) |
| `abhyankar_trace_almost_surjective`, clause (2) | `c = 0`; non-faithful `B′ = eR[1/g]` with `R = R₁×R₂`, `e = (1,0)` | `c = 0`: take `b = 0`. Non-faithful: the image is `eS`, and `cg_l·1 ∈ eS` would need `(0, cg_{2,l}) = 0`, false for `c ≠ 0`. | faithfulness is needed, and is a hypothesis |
| Trace choice | `R[1/g] = R₁×R₂`, `B′ = R₁ × R₂²` | `projectiveTrace(id) = (1,2)`; `LinearMap.trace(id) = 0`, since there is no finite basis | Mathlib's trace would refute (2); Tau Ceti's is used |
| Setup ideal | `c·g^{1/p^l}` | `= (c′g_{l+1})·(c″g_{l+1}^{p−1})` with `|c′|, |c″| < 1`, using the dense value group | idempotent; the `B°` and `B̃°` forms are equivalent |
| `kummer_ramified_almost_faithfullyFlat` | `B = A`; `B = A×A`; `m = 0` | `B = A`: `B°` is almost `Â°_∞∞`. `A×A`: the diagonal is retracted by the first projection. `m = 0`: `Â°/p⁰ = 0`. | hypotheses match André B §3.1 (B reduced, `p`-torsion-free, `g ∉ pA`) |
| `kummerRamifiedIdeal` idempotent | `j ≥ 1` | `v(ζ_{p^j} − 1) = 1/(p^{j−1}(p−1)) = v((ζ_{p^{j+1}} − 1)^p)` | unit ratio, as stated |
| Native `IsPerfectoidTateRing` | `ℂ_p`; `ℚ_p`; `ℂ_p[ε]` | `v(p^{1/p}) = 1/p`. No `v ∈ ℤ ∩ (0, 1/p]`. `p^{−r}ε` is power-bounded for every `r`. | fields equal the deleted copy's |
| `Module.IsTorsionBySet` as almost zero | `m = 0`; `m = V` | `0•x = 0` always; `1•x = 0` forces `x = 0` | same as the deleted `IsAlmostZero` |
| `projectiveTrace` Check | `R = k×k`, `M = (1,0)R` | the trace of `id` is `(1,0)`; `dim_k M = 1 ≠ 2r`, so `LinearMap.trace = 0` | separates the two traces |
| R04 witness | `p = 2`, `j = 3`, `l = 1` | `ζ₈² = i`, so `u² = i + 2 − i = 2`. `e² = (1 + 2X/u + X²/u²)/4 = e`. `X ↦ (u, −u)` sends `e ↦ (1,0)`. | `A_{31} ≅ K₃×K₃` |
| R04 at odd `p` | `p ≥ 3`, `l = 1` | If `w^p = p` with `w ∈ K_∞` (abelian), then `ℚ_p(w)` is Galois of degree `p` and contains `ζ_p` (degree `p−1 ∤ p`): impossible | a field only for odd `p`; the Checks are stated for the full algebra, not restricted |
| §5.8 almost faithfulness | evaluation into `ℂ_p°` | `ℂ_p°` is torsion-free and `m_{K_∞}ℂ_p° ≠ ℂ_p°` | the Check is sound |
| §5.11 strict inclusion | `X ↦ ±u` into `ℂ₂` | `e` has residues `(1,0)`; `S = K°_∞ + K°°_∞Â°` has residues `(a,a)` | `e ∉ S` |
| R07 | `j = 0, 1`; `p = 2` | `j = 0`: both norms are 1. `j = 1`: quotient norm `q^{−1/2}`, spectral norm 1 (`(ϖ/T)^{1/2} = ϖ^{−1/2}T^{1/2}U`). | the strict inclusion holds for `j ≥ 1` only |
| R08 | `p = 2, 3` | `v(ζ_{p²} − 1) = 1/2, 1/6`; `v(ζ₂ − 1) = v(−2) = 1` | the witness is valid for every `p` |
| R09 | `R_i = (K°/ϖ)[X]` | `f(1) = 1`; `ϖ^{1/p}[X] ≠ 0` because `ϖ^{1/p} ∉ ϖK°`; images are constant from one step on | unital, not nested, `lim¹ = 0` |
| R10 | `g = T₁` vs `g = 1`, `n = 1` | `X_{l+1}^p = X_l` supplies the roots. For `g = 1`, `(Σ a_αT^α)^p ≡ Σ a_α^pT^{pα}` mod `p`. | universal claim removed |
| R11 | `ℚ₂`, `j′ = 1, 2, 3, ∞` | degrees 1, 2, 4, ∞ | finite freeness only for `j′ < ∞` |
| R03 | `ℂ₂`, old roots specialised to 1 | `S² = 1` splits as `S = ±1`; the idempotents `(1 ± S)/2` | 4 idempotents against 2 |
| §4.7(3) containment sketch | extension of `b` by `0` on a complement | `φ·f(φ) = 0` on `B′ ⊕ Q`; modulo each prime, eigenvalues are roots of `Xf(X)`, so `αf(α)` is nilpotent and `α` is integral over `S` | the trace is integral over `S` and in `A[1/g]`, hence in `S` |

## For the maintainer

- **Repeated rounds.** The worker log shows this job logged as submitted eleven times, most recently at
  22:49Z on 2026-12-04 (commit `4bce880c7`). Each time it started again with the package reset to the
  round-2 text, although the last submission's commit is on the fork branch. One run in between was
  released unsubmitted. This run, dispatched at 23:03Z, 14 minutes after the eleventh submission, again
  found the round-2 text and restored that commit's files unchanged. The
  job's recorded problem (written at 10:16Z) says Suggested.lean was not elaborated for lack of disk
  space (17 GB free, 20 GB wanted). Every submission logged after it elaborated, so that refusal does not
  explain the resets. The
  submission seems not to be recorded: a worker or board problem, not one in the package. Meanwhile the
  package folder has gained later reviews (up to round 8) and pull-request reviews of the roadmap on main.
  Whether this round-3 repair is still wanted, or the package should be synced to main or retired, is a
  board decision.
- **Package against main.** The roadmap is on main in a later revision. These repairs reuse main's
  statements. Main's README puts Scope and the supplier contracts after the layers; this package keeps
  them near the top.
  `Suggested.lean` differs from main's in two points:
  - main's `Suggested.lean` builds instances in its Bhatt signatures with `let _inst := …`, the same
    construction the hygiene rule forbids, though the gate's pattern misses it. This package uses
    `ratLoc` and named instances, which main could adopt at its next revision;
  - `riemann_extension_completeIntegralClosure` keeps `hreg`, as André's Théorème 4.2.2 does. Main drops it
    by deriving the general case from Lemme 4.2.3. Both statements are true.
- **New names**, the same qualified names as main's declarations except the two instances:
  - Layer 1: `bhatt_kernel_without_regularity`, `annularOpen`, `annularTower`, `coeffToSections`,
    `bhatt_riemann_extension_limit`;
  - Layers 2–3: `rootSaturation`, `rootSaturation_completelyIntegrallyClosed`;
  - Layer 4: `abhyankar_trace_almost_surjective`;
  - Layer 5: `kummerRoot`, `KummerCompletion`, `KummerCompletionAway`, `kummerRamifiedIdeal`,
    `kummer_ramified_almost_faithfullyFlat`, and the instances `kummerIntegralStageAlgebra` and
    `kummerIntegralStageCompletionModule`.
- **Deleted names.** The local `IsPerfectoidTateRing` and `IsAlmostZero`. No roadmap cites them, and no
  roadmap cites §3.0.
- **Sources.** No new source and no reference request. In `sources.toml`, ANDRE18A's `cited_for` gains
  "Exact supplier contracts", because the §3.0 citation (André A, §3.2, p. 36) moved there. Every locator
  touched here was checked against the cached texts.
- **Ownership against open pull requests** was checked against the 14 listed open roadmap pull requests
  and every open head the tools index.
