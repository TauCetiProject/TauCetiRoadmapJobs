# FIX-PKG-LieHighestWeightPartII~3

This round repairs the twelve findings of `REV-PKG-LieHighestWeightPartII~2` (R01–R12) on `packages/LieHighestWeightPartII` and clears the two gate failures, `imports=2` and `statement-hygiene=4`.

- **Files changed:** `README.md`, `Suggested.lean`, `sources.toml`. `metadata.toml` and `design/plan.json` are unchanged: every prerequisite has an owner on main or at the pins, so no supplier gap is declared.
- **Checked against:** Mathlib `1b1ccf4b` and Tau Ceti `2fd255d9` (the pins of the content checkout's `lake-manifest.json`); content main at `b74d90d4`.
- **Verdict:** all twelve findings are right; all twelve are applied as asked.

**Read first:** this roadmap is already on main (note 1 at the end).

This round starts from the repaired text of the job's earlier attempts: the worker logged each as submitted and then restarted the job on a reset board branch (note 2). Nothing was taken on trust. The cited declarations were reopened at the pin with their variable blocks, the cited sections of main reread, the changed formulas recomputed, and the file elaborated, signature-checked and gated again. Since the last attempt main has one commit, a new roadmap CyclicCoverDescent, which touches no cited roadmap and not `lake-manifest.json`; no citation and no pin changed, and the package text is the last attempt's, unchanged.

## R01 (P2) — applied

Imports `…Representation.PointsAction` and `…Representation.SemisimplePoint` → `….PointsAction.Basic`, `….SemisimplePoint.Basic` (declarations at `PointsAction/Basic.lean:102`, `SemisimplePoint/Basic.lean:81`). README contract paths now end `PointsAction/Basic.lean`, `SemisimplePoint/Basic.lean`, `Symplectic/Reductive/Basic.lean`. Header `module`/`public import`/`@[expose] public section` → plain `import Mathlib` plus `import TauCeti.*`.

## R02 (P2) — applied

`innerAutGroup` (a second closure of exponentials) is deleted. The six conjugacy theorems take `[LieAlgebra ℚ _]` and conclude `∃ g ∈ TauCeti.intLieAlgebra K _, g • h = h' ∧ g • e = e' ∧ g • f = f'`. Scope, Conventions and the contract cite `TauCeti.intLieAlgebra` (`AdjointAction/InnerAutomorphismGroup.lean:70`); its `ℚ`-structure (`TauCeti.ratLieAlgebra`) is unique, so nothing is assumed.

## R03 (P2) — applied

§0.3, §2.1, §3.1, Scope and the contract cite the native results with their hypotheses: `map_ad_e_eigenspace_zero`, `map_toEnd_e_eigenspace`, `disjoint_ker_toEnd_e_eigenspace`, `root_apply_eq_zero_or_eq_one_or_eq_two`, `exists_mem_intLieAlgebra_smul_mem_dominantNeutralElements`, `exists_isCartanSubalgebra_mem_of_isSemisimple_ad`, `exists_eq_smul_of_lieInvariant`, Cartan conjugacy and Chevalley restriction. The duplicated proofs are gone; the zero-triple case split stays.

## R04 (P1) — applied

"Let `r ≥ 1`" for all four families → `sl(r+1)`, `sp(2r)`, `so(2r+1)` for `r ≥ 1` and `so(2r)` for `r ≥ 2`; `so(2)` is stated to be one-dimensional abelian with zero Killing form. New negative-control Check: `so(2)` has Killing matrix `[0]`; `so(4)` has dimension 6 and is Killing. Locator KIR Theorem 6.33, p.75 (dimension greater than two).

## R05 (P2) — applied

"splits exactly when very even" → "exactly when `dim V > 0` and very even"; `V = 0` stated separately (`O(0) = SO(0) = 1`); the index-two step assumes `dim V > 0`. New Check: empty partition, one class; `(2, 2)` in dimension 4, two. Same pattern in §2.4: "`r ≥ 2` even".

## R06 (P1) — applied

"`(0, e, f)` with arbitrary `e, f`" → when `2 = 0`, `(0, e, f)` satisfies the relations exactly when `[e, f] = 0`. In `sl(2, 𝔽₂)`, `(0, E, 0)` is a nonzero solution and `(0, E, F)` is the negative control (`[E, F] = diag(1, 1) ≠ 0`). Definition and theorem unchanged.

## R07 (P1) — applied

The old pair fails the hypothesis (`dim ker(u − 1) = 1`, `dim ker(1 − 1) = 2`). New §5.5 Check: `s = s' = u = [[1, 1], [0, 1]]`, `r = u`, `r' = 1`; both positive-part predicates hold, yet `u` and `1` are not conjugate. The Check says why the old pair tests nothing. Eigenspace definition kept.

## R08 (P2) — applied

Bound `Σ a_i θ_i` → `Σ |a_i| θ_i` (every root has `|c_i| ≤ θ_i`), with the sharper formula kept for nonnegative labels. "`H` is the zero-weight space" → "`H` contributes `r·[m = 0]`". New Checks: `G₂`, `a = (−1, 0)` gives `4, 2, 1, 2` with support radius 3; `D(0)_0 = 14` while `dim H = 2`.

## R09 (P2) — applied

"Semisimple" → "connected reductive" in Summary, How to read, Conventions, Scope, contract and §§5.3–5.5; the Lean theorem assumes `TauCeti.reductiveCommHopfAlgProperty` and imports `Reductive.Basic`. New Checks: `G_m` (§5.5), `GL₂` (§5.2). Same pattern: §5.2's group clause; §5.3's faithful-generation bullet (MotivesAndAlgebraicCycles §§6.2–6.3); §5.4's generation claim ("with antipode images").

## R10 (P1) — applied

"the adjoint group of `L` … ReductiveGroups Layer 6" → the split adjoint group of the root datum of `L`: the pinned Chevalley–Demazure group base-changed to `K` (ReductiveGroups §9B, Layer 9D), whose Lie algebra, the Chevalley algebra (§9A item 1), LieHighestWeight §7.1 identifies with `L` componentwise. §0.3 Needs, Layer 0 Dependencies and the contract updated.

## R11 (P3) — applied

§2.1 defines `β_n(v_k, v_(−k)) = (−1)^((n−k)/2)` in the basis `v_k = j!·u_j` of KIR Theorem 5.6, formulas (5.4), p.61, states invariance and parity, and cites native proportionality and LieHighestWeight §5.1. New Checks: matrices for `n = 1, 2`; trace form `= −2β_2`; the unsigned form fails invariance. KIR's existing manifest entry gains this locator and `cited_for` "2.1".

## R12 (P3) — applied

"the identity map intertwines" → "any linear isomorphism `M ≅ K^(dim M)`, such as the coordinate map of a chosen basis, intertwines, since both sides act by zero; no canonical identification of the two carriers is involved". The single jump is stated to have size `dim M`, at `0`.

## Gate failures

- **`imports=2`.** `Suggested.lean` now imports `TauCeti.Algebra.AlgebraicGroup.Representation.PointsAction.Basic` and `….SemisimplePoint.Basic`. With the findings, `Semisimple.Basic` became `Reductive.Basic` (R09) and `Lie.InnerAutomorphism` became `Lie.AdjointAction.InnerAutomorphismGroup` (R02). All five modules exist at the pin, their object files are present, and each supplies a carrier a headline uses. The header is plain `import Mathlib` (R01).
- **`statement-hygiene=4`.** The four `letI` in `exists_innerAut_of_finrank_weightFiltration_typeD` are gone. Invertibility of 2 is the instance binder `[Invertible (2 : K)]`, a subsingleton, so nothing is lost. The redundant `LieRing (Module.End …)` is dropped. `hspin` compares the dimensions of `⨆ (j : ℤ) (_ : j ≤ i), (P.typeDSpinPlusLieRep b hline h).eigenspace (j : K)`, which is the weight filtration on `S⁺` written out, as the docstring and README §2.4 say.
- **Package gate**, re-run this round on a scratch tree holding the package's `README.md`, `Suggested.lean` and `metadata.toml` (without `--build`), exit 0:

  ```
  gate LieHighestWeightPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
  ```

## Checks run

- **Elaboration.** `lake env lean` on `packages/LieHighestWeightPartII/Suggested.lean`, run from the content checkout, exits 0 in 12 s. It prints exactly eight `declaration uses 'sorry'` warnings (lines 75, 92, 107, 125, 149, 176, 196, 243) and nothing else. No object file was missing, so no build was needed.
- **Signatures.** One scratch file with `#check @name` for all 13 declarations, elaborated once: exit 0, no error. Its output is identical (up to universe names) to the previous attempt's. I compared each type with its README statement:
  - Every theorem carries `[IsAlgClosed K] [CharZero K]`.
  - The six conjugacy theorems carry `[LieAlgebra ℚ _]` and conclude in `TauCeti.intLieAlgebra K _` with `•`.
  - The `so` theorem keeps `hker`.
  - `typeD` carries `[Invertible 2]`, `P`, `b`, `hline`, `hdim` and the eigenspace form of `hspin`.
  - Layer 4 quantifies over `Type (max u_1 u_2)`.
  - Layer 5 carries `1 < q`, `reductiveCommHopfAlgProperty ℂ H`, both `IsSemisimplePoint`, both `IsGeometricPoint`, `hpat` and both `IsPositiveRealPart`.

  The file has no section `variable`s, so no binder can be lost. Compared with the file as checked out, what changed is these binders, the `intLieAlgebra` conclusions and the reductive hypothesis.
- **Dependency check** (the brief's command), output verbatim; no UPWARD, CYCLE or `moved:` line:

  ```
  depcheck: 2 roadmaps, 2 edges, 0 problem(s)
  ```

  Earlier attempts on the same README printed `21 roadmaps, 101 edges, 0 problem(s)`; the counts reflect the tool's run, not a change of text.

- **Resolver** (`roadmaps resolve`): cross-roadmap citations found nowhere: none; Lean names found nowhere: none. It did not check names outside TauCetiRoadmap on this host, so a script checked all 80 backticked dotted names of the README against the pinned Mathlib and Tau Ceti:
  - 76 matched by script.
  - `Suggested.lean` is a file name.
  - `IsSl2Triple.ofLinearEquiv_weylAut_mem_intLieAlgebra` (`Sl2/Weyl/Automorphism.lean:330`) and `LieSubalgebra.exists_map_intLieAlgebraLieEquiv_eq` (`AdjointAction/CartanConjugacy.lean:74`) are `_root_` declarations, found by hand.
  - `DynkinType.numRoots` (RootSystems' name, in unchanged text) is `TauCeti.DynkinType.numRoots` in `LinearAlgebra/RootSystem/NumberOfRoots.lean:45`.
- **Declarations opened at the pin.**
  - `TauCeti.intLieAlgebra` (`InnerAutomorphismGroup.lean:70`): variables `[CommRing K] [LieRing L] [LieAlgebra K L] [LieAlgebra ℚ L]`; it is the closure of the `ofLinearEquiv (expAd x hx)` in `LinearMap.GeneralLinearGroup K L`, with no finite dimension assumed.
  - `TauCeti.ratLieAlgebra` (`InnerAutomorphism.lean`): its docstring records that `LieAlgebra ℚ L` is a subsingleton, which is why the instance argument assumes nothing.
  - `typeDSpinPlusLieRep` (`TypeD/Representation.lean:96`): a Lie homomorphism `typeD ι K →ₗ⁅K⁆ Module.End K (spinPlus Q P)`.
  - `reductiveCommHopfAlgProperty` (`Reductive/Basic.lean:71`): an `ObjectProperty (FiniteTypeCommHopfAlgCat.{u, u} k)`, meaning smooth and geometrically connected, with no nontrivial connected normal smooth unipotent closed subgroup after extension to an algebraic closure.
  - The R03 inputs, with their variable blocks: `map_toEnd_e_eigenspace` (`EigenspaceMap.lean:188`, field of characteristic zero, `[FiniteDimensional K M]`, hypothesis `∀ n : ℕ, μ + 2 ≠ −n`), `disjoint_ker_toEnd_e_eigenspace` (`:90`, hypothesis `∀ n : ℕ, μ ≠ n`), `map_ad_e_eigenspace_zero` (`:209`, `[FiniteDimensional K L]`); `root_apply_eq_zero_or_eq_one_or_eq_two` (`WeightedDiagram/Basic.lean:124`, finite-dimensional Killing, split Cartan, natural simple-root values); `exists_mem_intLieAlgebra_smul_mem_dominantNeutralElements` (`WeightedDiagram/Dominant.lean:61`); `exists_isCartanSubalgebra_mem_of_isSemisimple_ad` (`CartanExists.lean:45`, `[Infinite K]`); `TauCeti.LieModule.exists_eq_smul_of_lieInvariant` (`InvariantForm/Basic.lean:141`, algebraically closed, finite-dimensional irreducible `M`); `LieSubalgebra.exists_map_intLieAlgebraLieEquiv_eq` (`CartanConjugacy.lean:74`); `TauCeti.SymmetricAlgebra.map_apply_of_mem_intLieAlgebra` (`SymmetricInvariants.lean:104`); `LieSubalgebra.lieChevalleyRestrictionIso` (`ChevalleyRestriction.lean:151`); `TauCeti.exists_mem_intLieAlgebra_forall_smul_eq_coweightEquiv` (`Weyl/Cartan.lean:78`); `TauCeti.sub_mem_posRootCone_of_genWeightSpace_ne_bot_of_isHighestWeightVector_of_lieSpan_eq_top` (`HighestWeight/Module.lean:309`); `TauCeti.Comodule.isFaithful_iff_matrixCoefficientSubalgebra_sup_antipode_eq_top` (`Faithful/Basic.lean:311`). Each matches the hypotheses the README states for it.
  - The two old import paths `Representation/PointsAction.lean` and `Representation/SemisimplePoint.lean` do not exist at the pin; the `…/Basic.lean` files do.
- **Manifest** (`sources check`): `sources.toml: 0 problem(s)`. No extraction line number (`CH line N` and the like) remains in the README.
- **Citations resolved on main** (`b74d90d4`):
  - ReductiveGroups §9A item 1 constructs the Chevalley Lie algebra and its comparison with the Lie algebra of the group of §9B. Layer 9D, "classification, relative groups and forms", holds the existence theorem.
  - LieHighestWeight §5.1 has `invariantForm_isSymm_iff_tits_sign`. The Serre bullet of §7.1 says "simplicity of `L` is not assumed". The former-layer table maps Layers 0, 1, 2, 4 and 5 to Tau Ceti and Mathlib names.
  - ReductiveGroupsPartIII §0.3 is group Chevalley restriction, and §0.5 says characters separate semisimple classes.
  - MotivesAndAlgebraicCycles §6.2 is the neutral group and its antipode, and §6.3 covers generation and functoriality.
- **Sources:**
  - KIR Theorem 5.6, formulas (5.4), printed p.61 (KIR line 2369) gives `h v_k = (n − 2k) v_k`, `f v_k = (k+1) v_(k+1)` and `e v_k = (n+1−k) v_(k−1)`. These are the `u_j` of README §2.1.
  - KIR Theorem 6.33, printed p.75 (KIR line 2919) states that `so(n, K)` is semisimple for `n > 2`.

## Adversarial pass (new and changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| R01, plain header | the file as edited | `lake env lean`: exit 0, 8 `sorry` warnings; 13 `#check`s: exit 0 | elaborates | R01 |
| `typeD` theorem, eigenspace form of `hspin` | `ι = ∅`; `Fin 1`; `Fin 2` with `(t,0)`, `(0,t)`; `Fin 4` with `(4,4)` | `ι = ∅`: `typeD = 0`, `S⁺ = K`, one jump of size 1 at 0, only the zero triple, `g = 1`. `Fin 1`: `so(2)` abelian, only the zero triple. `Fin 2`: `S⁺` weights `±1` against `0, 0`; the standard module is `2V(1)` in both. `Fin 4`: `a = (3,3,1,1)`, standard filtrations equal; `S⁺` top indices `A = 4` and `A − a_r = 3` | holds | gate |
| conjugacy via `intLieAlgebra` | abelian `L`; `sl₂`; zero triple; two `ℚ`-structures | abelian: `ad x = 0`, `Int = {1}`. `sl₂`: `exp(ad E)H = H − 2E`. Zero triple: `g = 1`. `ℚ`-structure: a subsingleton (library docstring of `ratLieAlgebra`) | holds | R02 |
| §0.3, native raising map, zero branch | `V(1)` at `j = −1`; zero triple; `μ = −2` | `e : M_(−1) → M_1`: onto since `1 ≠ −n`, injective since `−1 ∉ ℕ`. Zero triple: `M_j = 0` for `j ≠ 0`, `L_2 = 0`. `f` unique since `−2 ∉ ℕ` | holds | R03 |
| §1.2, kernel of `ρ(e)` | `V(0) ⊕ V(1)`, `v = (1, v₊)`; `V(1)`, `v₋` | `e v = 0` but `h v = (0, v₊)` is not a multiple of `v`; `ker e = M_0 ⊕ K v₊`, weights `≥ 0`. On `V(1)`, `e v₋ = v₊ ≠ 0` | eigenvector form true | R03 pattern |
| §3.1, native Cartan and dominance chain | zero triple; `sl₂`; `sl₃` regular | zero: labels `0`, `d_0 = dim L ≥ d_2 = 0`. `sl₂`: label 2. `sl₃` regular, `h = diag(2,0,−2)`: labels `(2, 2)`, `d = 1, 0, 2, 0, 2` at `−4…0`, symmetric | holds | R03 |
| §0.3, adjoint group | `L = sl₂` | adjoint datum `X = ℤα` gives `PGL₂`; `Lie = pgl₂ ≅ sl₂`, dimension 3, `[H,E] = 2E`, `[E,F] = H` | holds | R10 |
| §2.0, rank ranges | `so(2)`, `so(3)`, `so(4)`, `sp(2)` | `so(2)`: Killing matrix `[0]`, rank `0 < 1`. `so(3)`: dimension 3. `so(4)`: `6 = 3 + 3`, Killing. `sp(2)`: 3 | new ranges true; old false at `r = 1` | R04 |
| §2.1, `β_n` | `n = 0, 1, 2`; unsigned variant | with `v_j = j!·u_j`: `f v_j = v_(j+1)`, `e v_j = j(n+1−j) v_(j−1)`. `f`: `(−1)^(j+1) + (−1)^j = 0`. `e` (partner `n+1−j`): `j(n+1−j)((−1)^(j−1) + (−1)^j) = 0`. Parity ratio `(−1)^(n−j)/(−1)^j = (−1)^n`; for odd `n` no weight is `0`, so the diagonal vanishes. `n = 1`: `[[0,1],[−1,0]]`; `n = 2`: `(1, −1, 1)`. `v_0 = −H`, `v_(−2) = −2F`: `tr(H·H) = 2 = −2·(−1)`; `tr(E·(−2F)) = −2 = −2·1`. Unsigned, `n = 1`: `1 + 1 = 2 ≠ 0` | invariant, parity `(−1)^n` | R11 |
| §2.2, splitting | `V = 0`; `(2,2)` in dimension 4; `(3,1)`; `(4,4)` in `so(8)` | `O(0) = SO(0) = 1`: one class. `(2,2)`: 2. `(3,1)`: 1. `(4,4)`: 2 | holds with `dim V > 0` | R05 |
| §2.4, very even case | `r = 0, 1, 2, 4` | a very even partition of `2r` forces `4 ∣ 2r`. `r = 0`: one class. `r = 2`: `(2,2)`, two classes | holds | R05 pattern |
| §0.1, characteristic-2 Check | `sl(2, 𝔽₂)` | `(0,E,0)`: brackets `0`, `2E = 0`. `(0,E,F)`: `[E,F] = diag(1,−1) = diag(1,1) ≠ 0` | corrected | R06 |
| §3.2, support bound | `G₂`, `a = (−1,0)`; `a = 0` | positive roots `(1,0),(0,1),(1,1),(2,1),(3,1),(3,2)` give `−1, 0, −1, −2, −3, −3`; `D = 4, 2, 1, 2`, total `4 + 2·5 = 14`. New bound 3, old `−3`. `D(0)_0 = 14`, `dim H = 2` | new true, old false | R08 |
| §5.2, reductive clause | `GL₂`, `ν(x,y) = (x−y)/4`; `PGL₂` | `ν(α) = ½`; `det`: `ν = 0`; standard weights `±¼`, matching `ν((1,0)) = ¼ ∉ ½ℤ`. `PGL₂`: `ν(kα) = k/2` | holds | R09 |
| §5.3, faithful generation | `G_m`, faithful `z`, `s = 2`, `q = 4`; `SL₂`, `Sym² ⊂ V⊗V` | on `z^k`: `2^k = 4^(k/2)`; on the dual `2^(−1)`. `diag(a,a⁻¹)` on `Sym²`: `a², 1, a⁻²` | holds for every affine group | R09 pattern |
| §5.4, determination by a faithful comodule | `G_m`, character `t`, `r = 2` | `t` generates `ℂ[t]`; with `S(t) = t⁻¹`, `ℂ[t,t⁻¹]`. `r(t) = 2`, `r(t⁻¹) = ½` | corrected claim true; old false | R09 pattern |
| §5.5, reductive scope | `G_m`, `q = 4`, `s = 2i`, `s' = 2`; trivial `H`; `s = s' = u` | `|(2i)^k| = 2^k`: both patterns `1@k`, `r = r' = 2`, trace `2^k`. Trivial group: `g = 1`. `u`: `r = u`, `r' = 1` both fix `ker(u − 1)` pointwise, not conjugate. Old pair: `weightPattern q u 0 = 1` vs `weightPattern q 1 0 = 2` | holds; semisimplicity needed | R07, R09 |
| §1.3, trivial-action Check | `M = K[X]_(≤1)`, zero triple | coefficient map `a + bX ↦ (a, b)` sends `0 ↦ 0`; one jump of size 2 at 0 on both sides | holds | R12 |
| docstring, Layer 4 not statable | `sl₂ × sl₂`; `so(8)` | `IsKilling.instSemisimple` gives `IsSemisimple`, whose atoms are the factors; `TauCeti.existsUnique_dynkinType` types `D₄`. No pinned declaration attaches a standard or half-spin module to a typed ideal | reason accurate | docstring |

## Ownership and overlaps

- **Ownership.** I reran `roadmaps grep` this round over main and the open heads (index of 2026-12-04T22:54:59Z). The patterns were `IsSl2TripleOrZero`, `weightFiltration`, "zero-inclusive", "weight pattern", "positive real part" and half-spin separation.
  - **On main:** the hits are main's copy of this roadmap and its consumers. GlobalShtukasAndFunctionFieldLanglandsPartII cites LieHighestWeightPartII §5; SmoothRepresentationsOfLocalGroupsPartII, SheafConvolutionOnAbelianVarieties and TwistedAutomorphicDescents cite main's old labels (`N0`, `N2`, `N5`). None owns the objects.
  - **Open heads:** they hit main's copy of this roadmap (inside #2772) and unrelated uses: "positive real part" of a complex number or of `A_G(ℝ)` (#2951, #3027, #2744, #3555), and "zero-inclusive" in an unrelated sense (#3457).
  - **Conclusion:** none of the 14 open pull requests listed for this round, OrthogonalSpinGroups included, is a second owner. No `Suggested.lean` declaration reuses another roadmap's qualified name.
- **Overlap.** One open pull request ("references cite the work, not a third party's copy of it") changes main's copy of this roadmap, in its References only. This package's SOM reference carries no link (the old one pointed at a third party's copy; the manifest records SOM as uncertified).

## Notes for the maintainer

1. **This roadmap is already on main.** `TauCetiRoadmap/LieHighestWeightPartII` was merged on 2026-11-18 (`b8f8aad9`) from a later version of this package, after later board rounds, the red-team rounds and the pull-request review. This board folder still holds the 2026-11-08 submission, against which this round's findings were written.
   - Main's text settles R01–R12 in substance: no `letI`, `intLieAlgebra` throughout, and `reductiveCommHopfAlgProperty`.
   - It also has more: the headlines `exists_innerAut_iff_neutral_conjugate`, `forall_weight_halfIntegral_iff_highestWeight` and `existsUnique_positiveRealPart`, the newer section order, and an old-label table whose labels (`N0`, `N2`, `N5`) SmoothRepresentationsOfLocalGroupsPartII, SheafConvolutionOnAbelianVarieties and TwistedAutomorphicDescents on main cite.
   - The repaired package is therefore an out-of-date second copy, and porting it again would drop main's ids and statements. Whether to close it in favour of main, or to redo further work as a revision of main's text, is the operator's decision; no edit of this package settles it.
2. **Repeated attempts.** `rounds.log` shows this job started fifteen times on 2026-12-04. Nine attempts ended "submitted" (10:20, 12:16, 13:07, 13:45, 16:07, 20:01, 21:13, 22:10, 22:44), two ended "failed" on disk space, and three were released as left claimed by a previous process. After each submission the job was dispatched again on a reset board branch with the same two gate failures. The submissions reach the board's open pull request for this job ("[Fix: package] LieHighestWeightPartII (round 3): submission", label `needs-review`, last updated 22:44), so the redispatch seems to come from the scheduler treating the job as open while that pull request awaits review. The package text is the same at every submission; the cause lies outside the package.
3. **Lean names.**
   - `innerAutGroup` is removed; no roadmap cites it.
   - The conjugacy theorems gain `[LieAlgebra ℚ _]`.
   - `…_typeD` gains `[Invertible (2 : K)]` and states `hspin` through eigenspaces.
   - `exists_conj_positiveRealPart_of_weightPattern_eq` assumes reductivity, which is weaker than the old semisimplicity hypothesis.
4. **New supplier.** MotivesAndAlgebraicCycles §§6.2–6.3 (on main) backs §5.3. No section number of this package changed.
5. **Mutual citation, outside the findings.** NilpotentOrbits on main cites LieHighestWeightPartII §0.2 in its `Needs` lines and lists this roadmap as a consumer. This README in turn lists NilpotentOrbits N4 in Layer 2's Dependencies and N2.1 in its supplier contract (N2.2 and N2.4 only as comparisons). Main's copy of this roadmap has the same edges. The dependency check reports no cycle, the review did not raise it, and it is left unchanged.
6. **Locator hygiene.** Extraction line numbers were removed from the README; theorem, section and printed-page locators remain. The manifest's `MAT` entry is cited by main's README, not by this one, and is left as it is.
7. **No references requested.** No `needs-references.toml` was written: every text needed is in the cache, and SOM is settled as uncertified. Ownership against open pull requests was checked for the 14 listed in this round's brief and through `roadmaps grep` over all open heads.
8. **Disk space.** The state directory's disk has 23 GB free at this round, just above the 20 GB that the worker's targeted build for a `TauCeti.*` import requires; two earlier attempts were refused below it. No import can be dropped without changing a headline, because each supplies a carrier the statements use:
   - `intLieAlgebra` (`AdjointAction/InnerAutomorphismGroup`);
   - `spinPlus` and `typeDSpinPlusLieRep` (`Spin/Polarization/TypeD/Representation`);
   - `basePointsRepresentation` (`Representation/PointsAction/Basic`);
   - `IsSemisimplePoint` (`Representation/SemisimplePoint/Basic`);
   - `reductiveCommHopfAlgProperty` (`Reductive/Basic`).

   The object files of all five are present, and the build reported "built 0 Tau Ceti modules" at every earlier submission.
