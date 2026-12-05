# FIX-PKG-LocalGaloisDeformationRingsPartII~2

## Starting point

The review (`reports/REV-PKG-LocalGaloisDeformationRingsPartII.md`, of package head `2b3a5ca`; there is no `review.json`) reads the text the package job wrote. Since then the roadmap has been ported, revised through its pull-request reviews and merged: `TauCetiRoadmap/LocalGaloisDeformationRingsPartII` is on main (content `a26bbf0`; its folder last changed in the merge of the roadmap, `7e135b8`). Since `0428a53` the only cited roadmap whose README changed is ClassFieldTheory (`956ad0c`), and only from its Layer 13 on, so its Layer 7, the part cited here, is unchanged. Since `8eb5955` main has changed only progress reports (`PROGRESS.md`, `STATUS.md`), its README list and its issue templates; since `9059fb0`, only progress reports and three workflow files under `.github/`.

The board's `README.md` and `Suggested.lean` were never brought up to date, so before this round they were the 755-line pre-port draft. That draft:

- carries all five findings;
- names the two retired gap slugs of the gate failures (the board's `design/plan.json` had already been brought in line with main's README for `descent-kisin-modules`);
- lacks main's §3.10 (framed deformation rings of `G_{K∞}`) and the rank-`n` statements of Layers 0–3.

A roadmap on main is existing work: it is built on, not re-planned, and its README on main is the record. Patching the draft line by line would produce a second, diverging plan of a roadmap on main: it would drop §3.10 and the rank-`n` statements and keep layer texts that main has since corrected. The package files are therefore main's text plus the one repair this round found necessary:

- `README.md` is main's except for one line, the 3.7 Check corrected under F01. A `diff` against main's README shows exactly that line.
- `Suggested.lean` is byte-identical to main's; `metadata.toml` already was.
- `design/plan.json` changes only in its top-level `gaps` list, synced to the README's supplier contracts (a script confirmed every other key unchanged).
- `sources.toml`: only `locator` and `cited_for` changed, synced to what the README cites.

Every finding was re-derived against main's text, the cached sources, the suppliers on main and the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`).

## F01 (P1) — applied differently

Change: 3.7 states and proves, in every rank, that `ρ₁^∨ ⊗ ρ₂` is cyclotomic free for `p > 2`, 2-generic `ρ₁` and `ρ₂^ss ≅ ρ₁^ss`. 3.9, 5.7 and 7.3 list 3.7 under *Needs:*, and LLHLM18 is in References. The reducible Check keeps the unramified twists: "exactly when `α ≠ β` or `a − b ≢ ±1`", not "exactly when `a − b ≢ ±1`".

Evidence for the theorem:

- LLHLM23 Lemma 7.2.10(2), p. 107 (LLHLM23 line 4809), proves it in every rank, and its proof says that LLHLM18's `GL₃` argument works in general (line 4817).
- LLHLM18 Proposition 3.9, p. 29 (LLHLM18 line 1118), is stated for `GL₃` and `p > 3` only.
- BHHMS23 proves Corollary 3.2.9 by "the analog of" that proposition (BHHMS23 line 1114).

The route of 3.7, re-checked:

- 2-depth of `μ − η` gives `3 ≤ |δ_j| ≤ p − 3`, hence `2 ≤ |δ_j − 1| ≤ p − 2`.
- So `Σ_{j<f′} p^j(δ_j − 1)` is nonzero modulo `p`, and its absolute value is at most `(p − 2)(p^{f′} − 1)/(p − 1) < p^{f′} − 1`. So no off-diagonal ratio `χ_a^{−1}χ_b` equals `ω`, and the diagonal ones are trivial, which is not `ω` for `p > 2`.
- `r = ord(s_τ)` divides `lcm(1, …, n)`, which is prime to `p` since `p ≥ 3n` (for `n ≥ 2`, the highest coroot pairs to at least `3(n − 1)` and less than `p − 2`).

Why applied differently. The review's Check computes `ad(nr(α)ω^a ⊕ nr(β)ω^b)^ss = 1 ⊕ 1 ⊕ ω^{a−b} ⊕ ω^{b−a}` and says it is cyclotomic free exactly when `a − b ≢ ±1`. Main adopted that Check, and it is false:

- The adjoint is `1 ⊕ 1 ⊕ nr(α/β)ω^{a−b} ⊕ nr(β/α)ω^{b−a}`.
- Over `K′` of degree `d`, `nr(γ)ω^c` restricts to `nr(γ^d)ω^c`. That equals `ω` exactly when `c ≡ 1` modulo `p − 1` (then `ω^{c−1}` is trivial on `G_K`) and `γ^d = 1`.
- The definition is existential in `K′`, so `K′ = K` works whenever `α ≠ β`.
- Counterexample: `nr(2)ω ⊕ 1` at `p = 7` is cyclotomic free, although `a − b = 1`.

The new Check keeps the negative control `ω ⊕ 1` (`α = β`) and adds the `p = 7` witness. A brute force against the definition, rerun this round, agrees with the new wording and refutes the old one (table below). `ω ⊕ 1` is not 2-generic:

- with `s = 1` it would need `2 < μ₁ − μ₂ < p − 2` and `μ₁ − μ₂ ≡ ±1`, which is impossible;
- with `s = w`, `μ₁ + pμ₂ ≡ p + 1` forces `μ₂ + pμ₁ ≡ p + 1 ≢ 0` modulo `p² − 1`.

Pattern search: the only other computation of this kind is the Layer 3 Example ("cyclotomic free since `r + 1 ≢ ±1`"). It is a true sufficient condition and is unchanged. `roadmaps grep` finds cyclotomic freeness in no other roadmap on main or at the open heads, so 3.7 is its owner.

## F02 (P2) — applied

Change: 3.3 defines `V*_K(M) = Hom_{k((v)) ⊗ 𝔽, φ}(M, k((v))^sep ⊗ 𝔽)` and proves `V*_K(M) ≅ T_𝔽(M^∨)`. 3.4 and 3.5 list 3.3 under *Needs:*. 3.3 has the rank-one variance Check (`α` against `α^{−1}`). Previously 3.3/3.4 named the covariant realization of §R07.4.39 for a contravariant statement.

Evidence: on main, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.5 defines `T(M) = (𝒪̂_{ℰ^ur} ⊗_{𝒪_ℰ} M)^{φ=1}` (preserving ranks, `⊗` and duals), and §R07.4.39 its coefficient version `T_A`. Both are covariant, as the review says.

Recomputed for `M = (k((v)) ⊗ 𝔽)e` with `φ(e) = αe`, and an arithmetic Frobenius lift, which acts on `k̄ ⊗ 𝔽` as `φ` when `f = 1`:

- in `V*_K(M)`, `e ↦ c` forces `φ(c) = αc`, and the lift acts by `α`;
- in `T_𝔽(M)`, `b ⊗ e` with `αφ(b) = b` gives `α^{−1}`;
- `M^∨` has `φ = α^{−1}` on the dual basis, so `T_𝔽(M^∨)` gives `α`.

So 3.4's third Check and 3.5's `nr(∏_j λ_j)` agree with BHHMS23 Lemma 3.2.6, p. 23.

Pattern search: the Conventions, 4.2, 7.1, the `descent-kisin-modules` and `relative-monodromy-criterion` contracts and the scope all use the contravariant `V*_K` or `T*_dd`. The §R07.4.39 contract calls `T_A` covariant, which is correct.

## F03 (P3) — applied

Change: the backticked supplier names `DeformationSupport.pstRing`, `DeformationSupport.crystallineRing`, `DeformationSupport.framed`, `HenniartType.sigma`, `HenniartType.reductionSS` and `fundamentalCharacter` are gone. The objects are cited by section and description: PadicLocalLanglandsForGL2Qp §0.3 (fundamental characters), §0.4 (framed rings, potentially crystalline quotients) and §4.4 (`σ(τ)`, `σ^cr(τ)`, `σ̄(τ)`).

Evidence:

- `grep -c` over the README finds none of the six names.
- `roadmaps resolve` (run this round) lists no Lean name found nowhere.
- The remaining supplier declaration names exist where they are attributed: `seriesPresentation_surjective` and `flatCompletion_finiteComparison` in DeformationAndDerivedPatchingAlgebra on main (README and `Suggested.lean`), and `isRegularLocalRing_uniqueFactorizationMonoid` in PurityForFlatCohomology §7.4.

## F04 (P3) — applied

Change: "From Mathlib (pinned at `6b7abb3`)" and "From Tau Ceti (pinned at `a91d3aa`)" → "From Mathlib" and "From Tau Ceti", with no hash, so the headings stay true when the pins move.

Evidence: the content checkout's `lake-manifest.json` pins Mathlib `1b1ccf4` and Tau Ceti `2fd255d`, so the review's own hashes (`f6090c7`, `358314d`) are already out of date. Every library name in the contracts resolves at these pins (Checks run, below).

## F05 (P3) — applied differently

Change: 0.4 cited only BHHMS23 Remark 2.3.5. It now cites "LLHL19, Proposition 2.2.15, p. 14" and keeps the remark as a second locator; LLHL19 is in References. The manifest locator is corrected from the review's 2.2.16 to 2.2.15.

Evidence that 2.2.16 is the wrong item (LLHL19 arXiv v4, re-read this round):

- Proposition 2.2.15 (LLHL19 line 491, running head "… CONJECTURES 14" at line 490) is exactly 0.4, in every rank: if `τ` is `d`-generic with `d ≥ 1`, every lowest-alcove presentation is `(d − 1)`-deep.
- Proposition 2.2.16 (line 508) starts from `λ` `d`-deep in an arbitrary `p`-restricted alcove with `d ≥ n` and concludes `d − n + 1`. That agrees with 0.4 only for `n = 2`. 0.4 is stated for `GL_n`, and at `n = 3`, `d = 5` it gives 3 where 0.4 asserts 4.
- BHHMS23 Remark 2.3.5 (line 665) cites "[LLHL19, Prop. 2.2.16]" (see the source issue below).

## Gate failures

- **`gap:kummer-tower-tame-quotient` undeclared.** The README no longer names this gap. Main states the result itself as the first assertion of 3.4: restriction identifies `G_{K∞}/(G_{K∞} ∩ P_K)` with `G_K/P_K`, inertia included, and commutes with semisimplification. 3.4 gives a route (Eisenstein, LocalFieldsRamification Layers 3–4) and a negative-control Check (the cyclotomic tower contains the tame `K(μ_p)`). This roadmap owns the statement: no roadmap on main or at the open heads states it for the `p`-adic Kummer tower of a local field, and LocalFieldsRamification (completed) does not.
- **`gap:rank-two-descent-kisin-modules` undeclared.** The README names `gap:descent-kisin-modules` instead, which `design/plan.json` already declares (LocalGaloisDeformationRings §6.9, every rank `n`).

To keep the plan's `gaps` equal to the README's "Exact supplier contracts", only that list changed:

- Dropped `regular-local-factorial`: 5.3 cites PurityForFlatCohomology §7.4 on main ("Regular local rings are factorial"), and the README names no such gap.
- Corrected the section of `deligne-lusztig-reduction` from the design label "MP.3, translation-map" to `§3.2` ("The extension-graph coordinate map" of ModpRepresentationsOfGL2OverLocalFields on main).
- Copied the README contract text into the `needs` of `tame-types-unramified`, `relative-monodromy-criterion`, `kummer-restriction-invariants`, `ghls-existence`, `deligne-lusztig-reduction` and `power-invariance`. Two of these copies correct mathematics, as the table below shows: `R_s(μ)` becomes `R_s(μ+η)`, and `p ∤ n` becomes `p ≠ n`.

The worker's own `gap_reference_problems` and `scan_folder`, run on the written files, report no hit. The README names 8 slugs, all declared with `needs`, `supplier` and `section`, each under "Exact supplier contracts", and the plan declares no other gap.

## Checks run

- **Elaboration.** From the content checkout, `lake env lean packages/LocalGaloisDeformationRingsPartII/Suggested.lean` printed exactly ``Suggested.lean:49:8: warning: declaration uses `sorry` `` and exited 0. There is no `TauCeti.*` import, so nothing was built.
- **Binder check.** One scratch file held the declaration, `#check @TauCetiRoadmap.LocalGaloisDeformationRingsPartII.crossing_prime`, a `#check @` of 14 Mathlib names the README uses, and an instance probe; it was elaborated once.
  - `crossing_prime` elaborates to `∀ {O} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [IsAdicComplete (IsLocalRing.maximalIdeal O) O] {ϖ : O}, Irreducible ϖ → ∀ (n : ℕ) {d : ℕ}, 0 < d → ∀ (u : (MvPowerSeries (Fin (n + 2)) O)ˣ), Prime (X 0 * X 1 + C (ϖ ^ d) * ↑u)`.
  - That is README 5.3's first assertion at its generality: complete DVR, uniformiser, at least two variables, `d > 0`, unit `u`. The file has no section variables; nothing changed.
  - All names resolve, and `IsRegularLocalRing O` is found by instance for a DVR. `MvPowerSeries.finSuccEquiv` (`MvPowerSeries/Equiv.lean:169`) and `IsRegularLocalRing.of_ringEquiv` (`RegularLocalRing/Defs.lean:69`) exist at the pin.
- **Tau Ceti names at `2fd255d`:**
  - `TauCeti.PowerSeries.isRegularLocalRing`: `RegularLocalRing/PowerSeries.lean:157`;
  - `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, assuming `ringKrullDim R ≤ 2`: `UniqueFactorization.lean:59`;
  - `TauCeti.inertiaTameCharacter` and `TauCeti.quotientWildInertiaSubgroupEquiv`: `Tame/Character.lean:401` and `:521`.
  - `TauCeti.MvPowerSeries.uniqueFactorizationMonoid` (`MvPowerSeries/TateAlgebra/UniqueFactorization.lean:94`) concerns Tate algebras over a complete nonarchimedean field, not power series over a discrete valuation ring. So the docstring of `crossing_prime` and 5.3 remain right that factoriality of `O⟦x₀,…,x_{n+1}⟧` is not at the pins.
- **Dependency check** (the brief's command):

  ```text
  depcheck: 1 roadmaps, 6 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. Earlier runs on the same files counted 2 roadmaps and 6 edges, or 21 or 22 roadmaps and 102 edges. The count depends on the tool's view of main, while `0 problem(s)` is the result. Every supplier is on main: PadicLocalLanglandsForGL2Qp, FiniteFlatGroupsAndIntegralPadicHodgeTheory, DeformationAndDerivedPatchingAlgebra, LocalGaloisDeformationRings, ModpRepresentationsOfGL2OverLocalFields, PurityForFlatCohomology and ClassFieldTheory under `TauCetiRoadmap/`, and LocalFieldsRamification under `Completed/`.
- **`roadmaps resolve`**: no cross-roadmap citation and no Lean name found nowhere. The three leads in the brief's citations file (`DeformationSupport.crystallineRing`, `DeformationSupport.pstRing`, `HenniartType.reductionSS`) were the draft's text and are gone (F03).
- **`sources check`** on the manifest: `sources.toml: 0 problem(s)`. No text is missing, so no `needs-references.toml` was written. Kisin06 stays `uncertified` and is cited by its locator.
- **Locators re-read in the cache, by printed running heads:**
  - LLHL19: Definition 2.2.1 p. 10; Propositions 2.2.15 and 2.2.16 p. 14; Corollary 2.3.5 p. 15; Definition 3.1.1 and Proposition 3.1.2 p. 16; (3.1) p. 18; proof of Proposition 3.2.9 and Definition 3.2.11 p. 21; Definition 3.2.23 p. 26.
  - LLHLM18: Definition 2.6 p. 12; Definition 2.11 and Proposition 2.13 p. 14; Definition 3.8 and Proposition 3.9 p. 29; Proposition 5.3 p. 47; Theorem 6.14 p. 63.
  - LLHLM23: Lemma 7.2.10 p. 107.
  - GHLS17: Theorem D p. 4; Theorem 3.1.5 p. 21.
  - Hamann75: Theorem 4 p. 155; Theorem 8 p. 158.
- **Citations resolved on main** (headings re-read this round):
  - LocalGaloisDeformationRings §§1.1, 1.2, 1.8, 3.1, 3.4, 3.5, 3.9, 3.10, 6.9, 6.28, 8.10;
  - PadicLocalLanglandsForGL2Qp §§0.3 (fundamental characters at every niveau), 0.4, 4.4;
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.24, R07.4.36, R07.4.39;
  - ModpRepresentationsOfGL2OverLocalFields §§3.1, 3.2, 3.4, 5.4, 5.5;
  - DeformationAndDerivedPatchingAlgebra §§1.8, 1.9, 1.11–1.14, 4.6, 4.7, 6.8;
  - PurityForFlatCohomology §7.4;
  - ClassFieldTheory Layer 7.

  LocalFieldsRamification on main maps its former Layers 2–4 in a "Former layer numbers" table, so the citations of those layers resolve unchanged.
- **Ownership against open pull requests.** The overlaps file and `roadmaps grep` were checked against the 14 open roadmap pull requests listed for this job. None changes this roadmap or drops an id it cites. The open revision of DeformationAndDerivedPatchingAlgebra drops none of the sections cited here. HilbertModularVarietiesAndShimuraCurvesPartII is a consumer only. This round adds no construction: its only new text is a Check.

## Adversarial pass (values computed this round)

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7 Check, `ad(nr(α)ω^a ⊕ nr(β)ω^b)`, `f = 1` | brute force against the definition: `p = 3, 5, 7, 11, 13`; all `a, b` modulo `p − 1`; all `α, β ∈ 𝔽_p^×`; `K′` of every degree `d ≤ 24` prime to `p` | old wording wrong in 4/16, 96/256, 360/1296, 1800/10000, 3168/20736 cases; new wording ("`α ≠ β` or `a − b ≢ ±1`") wrong in 0 | old false, new true | Check corrected |
| same, witnesses | `p = 7`: `nr(2)ω ⊕ 1` and `ω ⊕ 1`; normalized `p = 29`, `r + 1 = 13` | free over `K` (`2 ≠ 1`; `ω^{−1} ≠ ω` since `ω` has order 6); not free (`ω` occurs over every `K′`); free (`13 ∉ {1, 27}` modulo 28) | as stated | — |
| `ω ⊕ 1` not 2-generic | `s = 1`; `s = w`, `f = 1` | `2 < μ₁ − μ₂ < p − 2` with `μ₁ − μ₂ ≡ ±1`: candidates `1`, `p − 2` excluded; `p(μ₁ + pμ₂) ≡ μ₂ + pμ₁`, so `μ₁ + pμ₂ ≡ p + 1` gives `μ₂ + pμ₁ ≡ p² + p ≡ p + 1 ≢ 0` modulo `p² − 1` | holds | — |
| 3.7 theorem | `n = 1, p = 2`; `n = 1, p = 3`; `n = 2, p = 7, s = 1`; `p = 7, s = w, μ = (4,0)` | `ad = 1 = ω`, not free (so `p > 2` is needed); `ad = 1 ≠ ω`, free; `μ₁ − μ₂ ∈ {3,4}`, ratio exponents `±3, ±4 ≡ 3, 3, 4, 2` modulo 6, none `≡ 1`; exponents `4, 28`, ratio `±24` modulo 48, `ω = ω₂^8`, `24 − 8 = 16`, nonzero modulo 7 and `< 48` | holds | none |
| 3.7 theorem, `n = 2`, brute force of the route | every `s ∈ {1,w}^f`, `μ_j = (m_j, 0)` with `μ − η` 2-deep (`3 ≤ m_j ≤ p − 3`), `p = 7, 11, 13`, `f = 1, 2`; the same at 1-depth (`2 ≤ m_j ≤ p − 2`) | 2-deep: 4, 16, 12, 144, 16, 256 cases, none with equal inertial characters or a ratio `ω_{f′}^{±(p^{f′}−1)/(p−1)}`; 1-deep: one failure in each of the six ranges, `s = 1`, `m_j = p − 2` throughout, i.e. `ω^{−1} ⊕ 1` up to twist, whose ratio is `ω^{±1}` | holds at 2-depth; 2-generic is sharp (`ω ⊕ 1` is 1-generic, not 2-generic, as the Check says) | none |
| 3.7 "`p ≥ 3n`" | `n = 2`; `n = 3` | `3 ≤ ⟨λ+η, α̃^∨⟩ < p − 2`, so `p ≥ 7 > 6`; `6 ≤ … < p − 2`, so `p ≥ 11 ≥ 9` | holds | none |
| 3.3 `V*_K ≅ T_𝔽(−^∨)` | rank one, `φ(e) = αe`, `f = 1` | `V*_K`: `α`; `T_𝔽(M)`: `α^{−1}`; `T_𝔽(M^∨)`: `α` | holds; the covariant use inverts | none |
| 3.5 twists | `λ = (c, …, c)`; `f = 2`, `λ = (c, c^{−1})` | `nr(c^f)`; `nr(1)` | holds | none |
| 3.4 Kummer against cyclotomic tower | `K/ℚ_p` unramified | `[K(μ_p):K] = p − 1`, tame; `[K(p₁):K] = p`, prime to `p − 1`; `x^{p^n} + p` Eisenstein | negative control holds | none |
| 0.4 | `N = 1`; `n = 2, N = 13`; `n = 3, d = 5` | 0-deep (the definition); 12-deep; 2.2.15 gives 4, 2.2.16 gives 3 | 2.2.15 is the right locator | F05 |
| `crossing_prime` / 5.3 | `n = 0` (`Fin 2`); `d = 0`; `x₁x₂ + ϖx₁`; `d = 2`, `u = 1` | two variables `X 0 ≠ X 1`; `x₁x₂ + u` is a unit, so `0 < d` is needed; `x₁(x₂ + ϖ)` is reducible, so `u` must be a unit; `x₁x₂ + ϖ²` lies in `𝔪²` (no "outside `𝔪²`" shortcut), but `𝒪⟦x₁,x₂⟧/(x₁x₂ + ϖ²)` is a 2-dimensional hypersurface, smooth at its height-one primes (`(ϖ, x₁)`: `x₂` is a unit and `ϖ` generates), hence normal, local, a domain | matches the README | none |
| gap `tame-types-unramified` | `f = 1, s = 1, μ = (0,0), p = 7` | `τ(1, μ+η) = ω̃ ⊕ 1` (regular), while `R_s(μ)` would belong to the scalar `τ(1, (0,0)) = 1 ⊕ 1` | `μ+η`, not `μ` | `needs` synced |
| gap `ghls-existence` | `n = 2`; `n = 4, p = 2` | `p ≠ 2 ⇔ p ∤ 2`; `p ≠ 4` holds while `p ∤ 4` fails, and the source's hypothesis is `≠` | `≠`, not `∤` | `needs` synced |

## For the maintainer

- **Main has the same false Check.** In `TauCetiRoadmap/LocalGaloisDeformationRingsPartII/README.md`, line 323 (the 3.7 Check beginning "`f = 1`, `ρ̄ = nr(α)ω^a ⊕ nr(β)ω^b`") says `ad(ρ̄)^ss = 1 ⊕ 1 ⊕ ω^{a−b} ⊕ ω^{b−a}` and "cyclotomic free exactly when `a − b ≢ ±1`". This is false whenever `α ≠ β`. Main needs the one-line revision made here, which is the only difference between the package README and main's.
- **This job keeps being reset.** Runs 3 to 23 of this job each submitted a repair of this package; run 23's is the commit `52805ca41` on this job's branch of the fork (run 22's was `37fb7870b`, run 21's `1cb4440ef`, run 20's `f77c99c15`, run 19's `d17c95453`, run 18's `797654c25`, run 17's `6713e7180`, run 16's `51dd4e846`, run 15's `8d8851b67`, run 14's `c23eed72c`, run 13's `7712b61b7`, run 12's `901261c74`, run 11's `faa0e0e39`, run 10's `c3c0c1664`, run 9's `4a9aac2`, run 8's `5871976`, run 7's `720f7b6`). Each time, the job was dispatched again with the board package back at the pre-port draft and the local branch recreated from the board's main. This run (24) restored run 23's output, which is byte-identical to that commit. It re-verified the mathematics against main `a26bbf0`. Since `9059fb0`, run 16's main, main has changed only progress reports (`PROGRESS.md`, `STATUS.md` of 151 roadmaps, among them the suppliers LocalGaloisDeformationRings and FiniteFlatGroupsAndIntegralPadicHodgeTheory, whose READMEs are unchanged) and three workflow files under `.github/`; since `8eb5955`, also its README list and its issue templates. Since `f53fe07` it has changed ClassFieldTheory only from Layer 13 on, and added or revised roadmaps this one does not cite. So neither this roadmap nor any part of a supplier that it cites has changed, and the pins are still Mathlib `1b1ccf4` and Tau Ceti `2fd255d`. Every check was rerun with the same results. The `#check` output and the brute force of the 3.7 Check match run 23's exactly. Since `roadmaps resolve` now leaves out Lean names outside TauCetiRoadmap, the Mathlib and Tau Ceti names were re-grepped at the pins by hand. The package files are unchanged from runs 6 to 23. Only the starting point, this note and the disk bullet changed in this report. The reset is a worker or board problem, not a defect in the package. Only one submission should land.
- **Source issue.** BHHMS23 Remark 2.3.5 (p. 15) cites "[LLHL19, Prop. 2.2.16]" for the one-unit depth loss. In LLHL19 arXiv v4 that statement is Proposition 2.2.15; 2.2.16 is the alcove-general bound `d − n + 1`.
- **Locator precision.** 3.10 says that BHHMS23 uses `R□_{ρ̄|G_{K∞}}` in the proof of Proposition 4.3.1, Claim 1 "(p. 37)". Claim 1 is stated on p. 35 (BHHMS23 line 1712) and its proof runs to p. 37 (line 1824), so "pp. 35–37" would be more precise. Main's text is left as it is.
- **No names changed.** No name that another roadmap cites changed. The only Lean name, `crossing_prime`, is unchanged, and the layer and section ids are main's.
- **Disk.** The worker's disk had 13 GB free during this run, below the 20 GB the targeted build wants. `Suggested.lean` imports only `Mathlib`, so no targeted build is needed; elaboration took about 7 s.
