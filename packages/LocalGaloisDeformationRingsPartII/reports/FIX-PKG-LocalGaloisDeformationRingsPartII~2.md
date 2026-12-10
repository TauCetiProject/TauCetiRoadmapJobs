# FIX-PKG-LocalGaloisDeformationRingsPartII~2

Repair of `packages/LocalGaloisDeformationRingsPartII` against `REV-PKG-LocalGaloisDeformationRingsPartII` (review of 2b3a5ca, five findings) and the two gate failures. The roadmap is also on the content repository's main branch (`TauCetiRoadmap/LocalGaloisDeformationRingsPartII`, where Layers 0–3 have since become rank `n`); this package is the rank-two text. Every repair is a sentence-level change kept at rank two, and where main has settled the same point the package uses main's wording. Edited: `README.md`, `sources.toml` and the `gaps` list of `design/plan.json`. `Suggested.lean` and `metadata.toml` are unchanged.

## F01 (P1) — applied differently

3.7 now proves: if `ρ₁ : G_K → GL₂(𝔽)` is 2-generic and `ρ₂^ss ≅ ρ₁^ss`, then `ρ₁^∨ ⊗ ρ₂` is cyclotomic free, in particular `ad(ρ̄)`. It comes with a route, an API bullet and a Check. The routes and *Needs:* lines of 3.9, 5.7 and 7.3 cite 3.7. LLHLM18, LLHLM23, LLHL19 and Kisin06 are added to References.

What differs from the requested repair:

- **The proposed Check is false.** It reads `ad(ρ̄)^ss = 1 ⊕ 1 ⊕ ω^{a−b} ⊕ ω^{b−a}`, cyclotomic free "exactly when `a − b ≢ ±1`". That drops the unramified twists: `ad(nr(α)ω^a ⊕ nr(β)ω^b) = 1 ⊕ 1 ⊕ nr(α/β)ω^{a−b} ⊕ nr(β/α)ω^{b−a}`.
  - Counterexample: `nr(α)ω ⊕ 1` with `α ≠ 1` has `a − b = 1`, yet its `ad` is cyclotomic free over `K′ = K`, since `nr(α)ω ≠ ω`.
  - The Check now says "cyclotomic free unless `α = β` and `a − b ≡ ±1`". It keeps the negative control `ω ⊕ 1` and adds the counterexample as a second control.
- **The theorem is stated for `ρ₁^∨ ⊗ ρ₂` itself**, not for `(ρ₁^∨ ⊗ ρ₂)^ss`. Cyclotomic freeness asks for a triangularization of the representation itself, and 3.8 needs it for `ρ₁^∨ ⊗ ρ₂`.
- **No `p > 2` hypothesis is added.** 2-depth of `μ − η` means `3 ≤ μ_{j,1} − μ_{j,2} ≤ p − 3`, which forces `p ≥ 7`; the text says so.
- **Route.** Over the unramified `K′` of degree `r = ord(s_τ)`, the two inertia characters take values in `𝔽` (ModpRepresentationsOfGL2OverLocalFields §3.4 assumes `𝔽_{q^r} ⊆ 𝔽`), are distinct and are fixed by Frobenius of `K′`. So `ρ₁` and `ρ₂` triangularize there. Each diagonal character of `ρ₁^∨ ⊗ ρ₂` is either trivial or `ω_{f′}^{±e}` on inertia; a digit bound shows that `±e − (p^{f′}−1)/(p−1)` is a nonzero integer of absolute value below `p^{f′} − 1`.
- **Sources.** LLHLM18 Definition 3.8 and Proposition 3.9 are on printed p. 29 (LLHLM18 lines 1114–1129). Proposition 3.9 is stated for `GL₃` and `p > 3`. LLHLM23 Lemma 7.2.10(2), p. 107 (LLHLM23 line 4809), states it in every rank. BHHMS23 uses it in the proof of Corollary 3.2.9, p. 24 (BHHMS23 lines 1113–1116).

## F02 (P2) — applied

3.3 now defines `V*_K(M) = Hom_{k((v))⊗𝔽, φ}(M, k((v))^sep ⊗ 𝔽)` and proves `V*_K(M) ≅ T_𝔽(M^∨)`, so `V*_K` is an exact anti-equivalence. It adds an API bullet and the variance Check (`α` versus `α^{−1}`). The 3.4 API, the 3.5 route, the Conventions, the scope and the FiniteFlatGroups contract now say covariant `T`, `T_A` (§§R07.4.5, R07.4.39) and contravariant `V*_K`.

The finding is confirmed on main: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.5 defines `T(M) = (𝒪̂_{ℰ^ur} ⊗ M)^{φ=1}` and §R07.4.39 its coefficient version `T_A`, both covariant. BHHMS23 (p. 22, line 1046) and LLHL19 (§3.1, p. 16, line 583) use the contravariant `V*`.

## F03 (P3) — applied

Supplier names that the cited supplier on main does not declare are replaced by prose at the same section:

- The review's list: `DeformationSupport.pstRing`, `.crystallineRing`, `.framed`, `HenniartType.sigma`, `.reductionSS`, `fundamentalCharacter`.
- Same pattern, outside the list: `heightLatticeFunctor`, `HodgeType`, `GaloisType` (LocalGaloisDeformationRings §§1.2, 3.1), and `relativeCotangent`, `coeffCompletedTensor`, `quotientCompletionComparison` (DeformationAndDerivedPatchingAlgebra §§1.9, 1.12, 1.14). None of them occurs in those roadmaps' README or `Suggested.lean` on main.

Supplier names that do exist on main stay: `kisinOpenDiscBounded`, `KisinModule`, `KisinModuleCoeff`, `seriesPresentation_surjective`, `flatCompletion_finiteComparison`.

## F04 (P3) — applied

The headings `### From Mathlib (pinned at 6b7abb3)` and `### From Tau Ceti (pinned at a91d3aa)` become `### From Mathlib` and `### From Tau Ceti`. The hashes are removed rather than updated, since the pins have moved again (Mathlib `1b1ccf4`, Tau Ceti `2fd255d` in the content checkout's `lake-manifest.json`). Every Mathlib and Tau Ceti name in the README was re-checked at these pins (see "Checks run").

## F05 (P3) — applied differently

Old: "(BHHMS23, Remark 2.3.5, p. 15, citing LLHL19, Proposition 2.2.16)". New: "(LLHL19, Proposition 2.2.15, p. 14; BHHMS23, Remark 2.3.5, p. 15)". LLHL19 is added to References, and its manifest locator now begins with Proposition 2.2.15.

Why 2.2.15 and not the review's 2.2.16:

- **Proposition 2.2.15** (LLHL19 line 491): if `τ` is `d`-generic with `d ≥ 1`, every lowest-alcove presentation is `(d − 1)`-deep. That is 0.4 exactly, including `N = 1`.
- **Proposition 2.2.16** (line 508) is a different statement: a weight `d`-deep in a `p`-restricted alcove with `d ≥ n` loses `n − 1`.
- BHHMS23 itself cites 2.2.15 for this use at line 1145, but 2.2.16 in Remark 2.3.5 (line 666).

## Gate failures

- **`gap:rank-two-descent-kisin-modules`.** `design/plan.json` already declares this gap as `descent-kisin-modules`, a deliberate rename that asks `LocalGaloisDeformationRings` §6.9 for every rank. On main, §6.9 is rank three only, so the gap is still needed.
  - All nine README occurrences now use `gap:descent-kisin-modules`.
  - The contract line under "Exact supplier contracts" now carries the plan's `needs` text verbatim. That text refers to `V*_K` of 3.3, which F02 now defines.
- **`gap:kummer-tower-tame-quotient`.** Not re-added to the plan: the plan's entry was removed deliberately, and on main this roadmap proves the statement itself in 3.4. The package now does the same.
  - 3.4 first proves that restriction gives `G_{K∞}/(G_{K∞} ∩ P_K) ≅ G_K/P_K`, inertia included, and that restriction commutes with semisimplification (BHHMS23, proof of Corollary 3.2.9, p. 24; LLHL19 §3.1, p. 16).
  - Route: `x^{p^n} + p` is Eisenstein, so `K∞ ∩ K^t = K`; then Galois theory.
  - It gets an API bullet and a Check: for `p > 2` the cyclotomic tower would fail.
  - The gap's contract line is dropped. The *Needs:* lines of 3.4 and 3.9 and the Layer 3 Dependencies no longer name it.
  - Ownership: `roadmaps grep` (main and the open heads of the tool's index, which include the 14 listed for this job) and the board packages find this identification only in this roadmap, so this roadmap owns it.
- **Result:** the README names 9 gap slugs, the same 9 as `plan.json`. A script comparison confirms the same supplier and the same `needs` text for each.

## Other corrections (same pattern as the findings: citations that do not resolve or name the wrong item)

- **ModpRepresentationsOfGL2OverLocalFields design labels → main's section numbers**, in the README and in the `deligne-lusztig-reduction` gap's `section` and `needs`:
  - *weight-coordinates* → §3.1
  - *tame-weight-set* → §3.4
  - *projective-adjoint* → §§5.4–5.5
  - *translation-map* → §3.2. Main's former-label table does not map this label; §3.2 defines `t_λ`, `Λ_W^λ`, `Σ` and adjacency.
- **LocalFieldsRamification.** On main this roadmap is completed and renumbered: its current Layer 2 is Hasse–Arf, and its former Layers 2–3 (unramified and ramified extensions) now live in Tau Ceti.
  - The new 3.4 and 3.7 text therefore cites the pinned declarations instead: `TauCeti.isTotallyRamified_iff_exists_eisenstein_generator`, `TauCeti.unramifiedExtension`, `TauCeti.maximalTameExtension`, `TauCeti.wildInertiaSubgroup`. They are listed under "From Tau Ceti".
  - The existing `LocalFieldsRamification` Layer 4 citations stay, since main's former-label table maps them.
- **gap:kummer-restriction-invariants** states the `H⁰` form, which is LLHLM23 Lemma 7.2.10(1), p. 107 (LLHLM23 line 4806). Its locator now cites (1), keeping (3) and BHHMS23 Lemma 3.2.8 as the `Hom` forms; changed in the README and the plan.
- **`sources.toml`:**
  - LLHL19 `locator` and `cited_for` are limited to what this README cites (0.4, 3.3, 3.4).
  - LLHLM23 `locator` is now 7.2.10(1)–(3), p. 107, and its `cited_for` adds 3.7.

## Checks run

- **Elaboration.** `lake env lean` on `Suggested.lean` from the content checkout prints one message: `Suggested.lean:47:8: warning: declaration uses 'sorry'`. There is no `TauCeti.*` import, so nothing was built.
- **Signature check.** I elaborated `#check @TauCetiRoadmap.LocalGaloisDeformationRingsPartII.crossing_prime` once in a scratch copy. The type is `∀ {O} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [IsAdicComplete (IsLocalRing.maximalIdeal O) O] {ϖ : O}, Irreducible ϖ → ∀ (n : ℕ) {d : ℕ}, 0 < d → ∀ (u : (MvPowerSeries (Fin (n + 2)) O)ˣ), Prime (X 0 * X 1 + C (ϖ ^ d) * ↑u)`. That is README 5.3's first assertion, at the README's generality; no binder is lost and nothing changed.
- **Dependency check.** Output:

  ```text
  depcheck: 1 roadmaps, 5 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. The unedited README gives the same line, so the edit does not change the count. The count is lower than in earlier runs of this job (21 roadmaps, 101 edges) because the content checkout has moved since.
- **Citation resolve.** No cross-roadmap citation and no Lean name is found nowhere. The three earlier leads (`crystallineRing`, `pstRing`, `reductionSS`) are gone.
  - The tool did not check names outside `TauCetiRoadmap` on this host, so I checked each Mathlib and Tau Ceti name in the README at the pins myself. All exist, for example:
    - `PowerSeries.exists_isWeierstrassFactorization` (`Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean:814`)
    - `IsRegularLocalRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean:52`)
    - `Ideal.span_le` (`Mathlib/RingTheory/Ideal/Span.lean:70`)
    - `modularCyclotomicCharacter` (`Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean:213`)
    - `TauCeti.inertiaTameCharacter` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean:401`)
    - `TauCeti.isTotallyRamified_iff_exists_eisenstein_generator` (`TauCeti/NumberTheory/LocalField/Eisenstein/TotallyRamified.lean:180`)
    - `TauCeti.unramifiedExtension` (`TauCeti/NumberTheory/LocalField/Unramified/Existence.lean:85`)
    - `TauCeti.maximalTameExtension` and `TauCeti.wildInertiaSubgroup` (`TauCeti/NumberTheory/LocalField/WildInertia.lean:137`, `:251`)
- **Gate.** I ran the content gate (`gate <dir> LocalGaloisDeformationRingsPartII --base HEAD~1`) on a scratch git repository laid out as `TauCetiRoadmap/LocalGaloisDeformationRingsPartII`. It has two commits: the unedited README with `Suggested.lean` and `metadata.toml`, then the repaired README. Every count is 0, `depcheck` included, and the verdict is `OK`.
- **Gaps.** The 9 `gap:` slugs of the README equal the 9 entries of `plan.json`, with the same supplier and the same `needs` text. Neither `kummer-tower-tame-quotient` nor `rank-two-descent-kisin-modules` occurs in the README or `plan.json`. Apart from its `gaps` list, `plan.json` is identical to the unedited file, compared as parsed JSON.
- **Manifest.** `sources check` on `sources.toml`: 0 problems. Every cited text was readable, so no `needs-references.toml` was written.
- **Style scan.** No LaTeX delimiters, process words, pull-request numbers, machine paths, `line N` locators, design labels `MP.n` or retired gap slugs in the README.

## Adversarial pass (changed and added statements)

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7, depth bound | `p = 5`; `p = 7` | 2-deep `μ − η` means `3 ≤ μ₁−μ₂ ≤ p−3`: empty at `p = 5`, `{3,4}` at `p = 7` | forces `p ≥ 7` | stated |
| 3.7, reducible, `f = 1`, `p = 7`, `μ = (3,0)` | `nr(α)ω³ ⊕ nr(β)` | `ad` diagonal `1, 1, nr(α/β)ω³, nr(β/α)ω^{−3}`; `ω^{−3} = ω³` has order 2 and `ω` has order 6, so no diagonal character is `ω` | cyclotomic free | none |
| 3.7, irreducible, `f = 1`, `s = w`, `p = 7`, `μ = (3,0)` | `f′ = 2` | `a^(0) = (3,0) + 7·(0,3) = (3, 21)`, `e = −18`; `ω|_I = ω₂^8`; `e − 8 = −26`, `−e − 8 = 10`, both `≢ 0 (mod 7)` and `|·| < 48` | not `ω` | none |
| 3.7, distinct characters | same | `e = −18 ≢ 0 (mod 48)`; `|e| ≤ (p−3)(p^{f′}−1)/(p−1) = 32 < 48` | distinct | none |
| 3.7 Check | `nr(α)ω ⊕ 1`, `α ≠ 1`; `ω ⊕ 1`; normalized `a − b = r+1 ∈ (12, p−12)` | `nr(α)ω ≠ ω`; at `p = 3`, `nr(α^{−1})ω^{−1} = ω` would need `nr(α^{−1}) = ω² = 1`, so `α = 1`. `ω ⊕ 1` has `ω` in `ad`. `r+1 ∉ {1, p−2, p}` | the review's "exactly when" fails; corrected | Check corrected |
| 3.3 `V*_K ≅ T_𝔽(M^∨)` | rank one, `φ(e) = αe` | `φ(e^∨) = α^{−1}e^∨`, so `T_𝔽(M^∨)` has Frobenius `α`; `V*_K(M)` has `φ(c) = αc`, Frobenius `α` | agree | target added |
| 3.3 variance Check | same | `T_𝔽(M)`: `αφ(b) = b`, so Frobenius acts by `α^{−1}` | covariant inverts | Check added |
| 3.5 with `V*_K` | `f = 2`; `λ = (c, c^{−1})`, `(c, c)` | products `1`, `c²`; twists `nr(1)`, `nr(c²)` | matches BHHMS23 Lemma 3.2.6 (line 1055) | none |
| 3.4 tame quotients | `K = ℚ_p`, `n = 1` | `x^p + p` Eisenstein, `[K(p₁):K] = p`; a tame totally ramified subextension has degree prime to `p` and dividing `p^n`, so it is trivial | `G_{K∞}` surjects onto `Gal(K^t/K)` | target added |
| 3.4 inertia | `g ∈ G_{K∞}` with image in `I_K/P_K` | `g ∈ I_K P_K = I_K` | `G_{K∞} ∩ I_K → I_K/P_K` onto | none |
| 3.4 semisimplification | irreducible `ρ` of `G_K` | `P_K` pro-`p` normal, so `ρ^{P_K} ≠ 0` is `G_K`-stable and `ρ` factors through `G_K/P_K`; a `G_{K∞}`-stable subspace is `G_K/P_K`-stable | `ρ^ss|_{G_{K∞}} ≅ (ρ|_{G_{K∞}})^ss` | none |
| 3.4 Check | cyclotomic tower at `p = 3`; at `p = 2` | `K(μ₃) = K(√−3)` tame of degree 2, so the image is proper; for `p = 2`, `K(μ₂) = K` and `K(μ_{2^n})/K` is totally ramified of 2-power degree | Check limited to `p > 2` | wording fixed |
| 3.9 route | split `ρ₁`, `ρ₂ = ρ₁ ⊗ nr(γ)`, `γ ≠ 1`; irreducible `ρ₁`, `γ = −1` | split: distinct inertia characters, so `ρ₂ ≅ ρ₁` would need `γ = 1`; `nr(γ)|_{G_{K∞}} ≠ 1` by 3.4, so both sets are empty. Irreducible: `ρ₁ ⊗ nr(−1) ≅ ρ₁`, so both are nonempty | holds | Needs: 3.4, 3.7 |
| 5.7, 7.3 input | normalized data, `N ≥ 12` | `μ − η = (r_j+1, 1)`, root coordinate `r_j + 1 ∈ (N, p−N)`: `N`-deep, hence 2-generic | 3.7 applies | Needs: 3.7 |
| 0.4 locator | `N = 1`; `N = 13` | 2.2.15 with `d ≥ 1` gives `d − 1` (0-deep, 12-deep); 2.2.16 needs `d ≥ n = 2` | 2.2.15 is the statement | locator |
| gap:kummer-restriction-invariants | `W = ρ₁^∨ ⊗ ρ₂` | `H⁰(G_K, W) = Hom_{G_K}(ρ₁, ρ₂)`; 7.2.10(1) is the `H⁰` form, (3) the `Hom` form | (1) is the cited statement | locator |

## For the maintainer

- **Main's version of this roadmap has two Check errors that the package corrects.**
  - Its 3.7 Check (`TauCetiRoadmap/LocalGaloisDeformationRingsPartII/README.md` line 323 on main) still reads "`ad(ρ̄)^ss = 1 ⊕ 1 ⊕ ω^{a−b} ⊕ ω^{b−a}` is cyclotomic free exactly when `a − b ≢ ±1`". That is false for `nr(α)ω ⊕ 1` with `α ≠ 1`.
  - Its 3.4 cyclotomic-tower Check (line 287) needs `p > 2`: at `p = 2`, `K(μ₂) = K`.
- **Main's version also cites `LocalFieldsRamification` "Layer 3", "Layers 2–4" and similar** by the former numbering (lines 273, 275, 289, 362). The former-label table maps them, but LocalFieldsRamification's current Layer 2 is Hasse–Arf, so "Layer 2" now reads two ways. The package cites the Tau Ceti declarations instead.
- **Source issue.** BHHMS23 Remark 2.3.5 (p. 15) cites LLHL19 Proposition 2.2.16 where 2.2.15 is meant; BHHMS23 p. 25 cites 2.2.15 for the same use.
- **Gap renames are local.** `rank-two-descent-kisin-modules` and `kummer-tower-tame-quotient` are no longer named. No roadmap on main or at an open head cites either slug.
- **Downstream.** HilbertModularVarietiesAndShimuraCurvesPartII still cites this roadmap by design labels; that is the consumer's to repair.
- **Worker.** This job keeps being restarted with the package files reset to the unrepaired state, although the worker's log records a "submitted" round for each run, the last at 23:54Z with "Suggested.lean elaborated: sorry the only warning". The board's reflog holds the identical repair as commits `219c481cb` and `36815d01d`, so the cause of the restarts lies outside the job directory.
  - This round re-verified that text before restoring it unchanged: against the sources (LLHL19 Propositions 2.2.15/2.2.16 and §3.1, LLHLM18 Definition 3.8 and Proposition 3.9, LLHLM23 Lemma 7.2.10), against the supplier sections on main, and against the pins. I also recomputed the mathematics of the 3.7 Check, the 3.7 route and the 3.3 variance by hand.
  - **Disk space.** The state directory's disk now has 13 GB free, and the worker's check refuses below 20 GB. That refusal would be environmental, not a defect of these files. Here `Suggested.lean` imports only Mathlib and elaborates in about 10 seconds with nothing to build.
