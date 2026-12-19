# PKG-ArithmeticGaussianGeometries

The accepted design (`packages/ArithmeticGaussianGeometries/design/`, review accepted with 0 findings, 7 corrections C01–C07 and 2 notes N01–N02) is written out as the roadmap folder:

- `packages/ArithmeticGaussianGeometries/README.md`: the design's 6 layers and 23 sections, every target, Check and worked example kept, ids unchanged, with the review's corrections applied, a Lean line at each section that has a declaration in `Suggested.lean`, and one new Check (1.2).
- `packages/ArithmeticGaussianGeometries/Suggested.lean`: the 7 headline theorems, each with `sorry`, 6 definitions of this roadmap, and 80 definitions of the supplier roadmaps restated with the bodies of their companion files.
- `packages/ArithmeticGaussianGeometries/metadata.toml`: `topic = "math.NT"`, in the form of the folders on main (one line).
- `packages/ArithmeticGaussianGeometries/additions.json`: the five `gaps` entries of the plan, each a section of this roadmap (no unit files, see below).
- `packages/ArithmeticGaussianGeometries/sources.toml`: unchanged; it already records the one source AAC26 with every section 1.1–6.3 under `cited_for`.
- `design/plan.json` is untouched.

## Headline theorems

From the Summary and the design's headline list (the review's step 7), all statable at the pins and all stated:

| headline | README | Lean name | status |
| --- | --- | --- | --- |
| The pure subspaces of a closed system over any commutative ring form a continuous rank lattice of total rank card ι, with meet ∩ and join sat(S + S′) | 1.2(a) | `IsClosedSystem.exists_orderIso_pureSubspace` | stated |
| Existence and uniqueness of a saturated realisation from generators (g1)–(g3), M of mass 1 and T over a commutative ring A | 2.2(a) | `existsUnique_isSaturatedRealisation` | stated |
| Asymptotic steps: decrease of the approximants, existence, purity, local rank P(‖x‖Z ≥ β), convergence | 3.2(b) | `Alphabet.IsColumnRealisation.exists_isAsymptoticStep` | stated |
| Two-column tests: f(T) = J(T) = ϑ + G(d(F x, F x′), ϑ) at a normal represented model, f J-dominated with bounded defect | 4.2 | `Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq` | stated |
| Local data: on every closed realisation of f, the action and the saturated realisation sending steps to asymptotic steps exist and are unique | 5.1(a) | `Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData` | stated |
| Two step subspaces: r((F x)_b + (F x′)_(b′)) = r((F x)_b) + r((F x′)_(b′)) | 5.3 | `Alphabet.IsLocalData.apply_sup_step` | stated |
| The prime defect bound | 6.3(a), (b) | `Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy` | stated |

Forms chosen for the Lean statements (each said in the module docstring and in the README's Lean line):

- 1.2(a): the pure subspaces are a subtype of the submodules whose joins are saturations, not sums, so the theorem asserts a bounded lattice `P` with an order isomorphism onto the pure subspaces, meets equal to intersections, `lr ∘ e` a continuous rank and `lr(e ⊤) = card ι`. Joins of `P` are then the least pure upper bounds, which are the saturations of sums by LatticeSystemsWithRealScalingAndPlaces 5.4(a). The new Check "The join is a saturation, not a sum" shows a sum that would violate modularity.
- 2.2(a): (g3) is written with the rate, `rate(Σ v_i·V_(α_i)) = rank(Σ v_i·U_(α_i))`, which equals lr ∘ sat by LatticeSystemsWithRealScalingAndPlaces 5.4(a); the README states both forms. Uniqueness is equality on distinguished subspaces (the realisation is a family of total maps constrained there).
- 5.1(a): the Lean statement covers the existence of a and r on a given closed realisation and their uniqueness; the existence of a closed realisation is 4.1(e) (EntropyProfilesAndGaussianModelsPartII 6.4), and the isomorphism between local data on different closed realisations stays in the README.
- 6.3: the bound by the maximum E_max of (b) is stated as "some allocation with the prescribed column sums bounds the left side", which is equivalent (a maximiser is such an allocation, and any such allocation is bounded by E_max); ρ = Fin m, [1 | v] is `Matrix.fromCols 1 v` reindexed to m + n columns, and the sum over all primes is the [0, ∞]-valued sum over `Nat.Primes`, bounded by `ENNReal.ofReal E`, harmless since E ≥ 0 (6.3(c)).

The six definitions of this roadmap, each needed by a headline: `IsSaturatedRealisation` (2.1), `stepApproximant` and `IsAsymptoticStep` (3.2), `Alphabet.IsNormalRepresentedModel` and `Alphabet.IsDominatedWithBoundedDefect` (4.1), `Alphabet.IsLocalData` (5.1). `IsSaturatedRealisation` takes M over a commutative A-algebra K read over A (A-matrices acting through `algebraMap A K`), so that one definition serves 2.2 (K = A) and Layer 5 (A = ℤ, K = ℚ, "M read over ℤ"); the README's 2.1 now says so in one sentence, with LatticeSystemsWithRealScalingAndPlaces 4.5 (restriction of scalars) as the reason the calculus is unchanged.

## Restated supplier definitions

`Suggested.lean` cannot import another roadmap, so it restates, under its own namespace `TauCetiRoadmap.ArithmeticGaussianGeometries`, the 80 supplier definitions its statements use: those of ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces (lattices, filtrations, matrix action, submodule, measured, finite-mass, lattice and closed systems, purity, local rank, rate), those of EntropyProfilesAndGaussianModels and its Part II (alphabets, paths, column functionals, the axiom packages, row allocations, generated families, rank density, Gaussian quadrants, representations, represented models), the column span of RealisationOfMatrixRankFunctionals, and lattice words, dense generation, morphisms of closed systems and closed realisations from the companion file of RealisationOfMatrixRankFunctionalsPartII. They were copied by script from the files at the open heads (and, for RealisationOfMatrixRankFunctionalsPartII, from its package on the board branch of its PKG job), and a second script compared every body with every supplier copy of the same name: all 80 are identical to at least one copy, and the only mismatches are a different binder letter in LatticeSystemsWithRealScalingAndPlaces's copy of `constFiltration` (`𝔏` for `L`, same definition) and an unrelated anonymous instance of ContinuousRankLatticesAndFiltrations. Only docstrings were changed ("README" became the supplier's name, and long lines were rewrapped).

## What the README could not support

Nothing. Every statement of the design is in the README; the generality of each Lean statement equals that of its README section (the forms above are equivalent restatements or, for 5.1(a), a named part of the section).

## Notions moved down from later roadmaps

None.

## Supplier statements (the plan's `gaps`)

The plan has five `gaps` entries, all with this roadmap as supplier. None of their natural homes is on the content repository's main branch (ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels are open pull requests), so each stays a section of this roadmap with its sentence saying where it belongs, and `additions.json` has a record for each, with this roadmap as `supplier` and no unit file:

| slug | id | layer | belongs with |
| --- | --- | --- | --- |
| rank-distance-extension-lemma | 1.1 | Layer 1 | ContinuousRankLatticesAndFiltrations Layer 1 |
| pure-subspace-rank-lattice | 1.2 | Layer 1 | LatticeSystemsWithRealScalingAndPlaces Layer 5 |
| pure-family-lattice | 1.3 | Layer 1 | LatticeSystemsWithRealScalingAndPlaces Layer 11 |
| realisation-sum-criterion | 2.4 | Layer 2 | LatticeSystemsWithRealScalingAndPlaces Layer 11 |
| shift-subgradient-shares | 6.2 | Layer 6 | EntropyProfilesAndGaussianModels Layer 9 |

The worker's `additions.package_problems` on the package returns no problem. The README names no `gap:` slug and no "must provide" line.

## Review notes applied

- C01: 2.2(c) now ends "So (g1) may be checked over K, and the ranks on the right of (g3) are ranks of K-column spans; (g3) itself is asked for matrices over A."
- C02: 2.4 cites LatticeSystemsWithRealScalingAndPlaces 2.4(a), (b) and 1.5(a) for levelwise joins and meets, and 1.5 is added to its *Needs:* line, its Dependencies sentence and the supplier contracts; 4.4's *Needs:* line and Dependencies sentence add LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4.
- C03: the Check of 2.1 now says that (R4) is an equality and computes (c) directly: rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len(E).
- C04: the Conventions say that closed system, pure subspace and prime defect are the source's terms, and saturated realisation and local data this roadmap's names for the structures of SRI/ClosedSubPurePureData.lean and SRI/Local.lean.
- C05: the Check "Integrability is needed" of 1.3 starts "For ι nonempty".
- C06: the third step of the route of 3.5 uses only lattice words the supplier gives (o ∩ V, direct sums, v·e + scale_φ(o^ρ)) and N_S(φ) = ind(S + scale_φ(o^ρ)) + φ·card ρ.
- C07: the locators of 1.2 and 1.3 cover (a), (b), (d) and (a), (b) respectively; the remaining parts are marked as this roadmap's.
- N01: scale_(−max(a,c)) is now scale_(−c) in the route of 1.3(a) (twice).
- N02: the Summary's headline is "Local data", and the Scope says "their two-column tests, …" instead of "the identification of their local systems".

Further changes: the Summary was rewritten (538 words by whitespace count) with each headline's hypotheses, including the prime defect bound's local data at every prime; 1.2's "Saturation is needed for images" Check now also says o ∩ ker ℓ = 0 (5.3(e) there), which the new Check uses; Lean lines were added at 1.2, 2.1, 2.2, 3.2, 4.1, 4.2, 5.1, 5.3 and 6.3; a Conventions bullet "Lean" was added, and the Conventions bullets on finite-mass systems and on generality now say "over a commutative A-algebra K, read over A", matching 2.1 and `IsSaturatedRealisation`; and the Mathlib supplier contracts add `Matrix.reindex`, `finSumFinEquiv`, `Nat.Primes`, `OrderIso` and `algebraMap`, which the Lean statements use.

## Duplication sweep

No removal. Searched by object, in the pinned Mathlib and Tau Ceti (no submodule systems, closed systems, purity predicate, saturated realisations, row allocations or rank lattices: none of those identifiers or notions occurs), on main and at the heads of the 399 open roadmap pull requests (`roadmaps grep` for saturated realisation, asymptotic step, pure subspace, prime defect, local data, row allocation, normal represented, rd-nonexpanding, defect lattice, closed realisation). The hits are the suppliers themselves (LatticeSystemsWithRealScalingAndPlaces owns purity and saturation; EntropyProfilesAndGaussianModelsPartII and RealisationOfMatrixRankFunctionalsPartII name this roadmap as the owner of saturated realisations, local systems at primes and prime-defect bounds in their Scope sections), and three unrelated uses on main of words this roadmap also uses: "closed realisation" of a Laplacian in SchrodingerOperatorsAndSpectralTypes, "local data" in other senses, and "asymptotic step" in YangMillsConnectionsAndCaloricGauge. The last two are already recorded under "Nearby names" in the README. Ownership against open pull requests was checked through these searches over all heads and by reading the seven suppliers in full at their heads. `roadmaps overlaps` lists no open pull request that changes this roadmap and no dropped or revision-only id.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 (Checks) | LatticeSystemsWithRealScalingAndPlaces 4.4(b), 5.2(c), 5.3(b), 5.3(e) | yes | yes | scale_t commutes with S ↦ gS; rank–nullity for the rate; lr = rate on pure subspaces; strict monotonicity |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces 4.5 (via Conventions) | yes | yes | a system over R is one over R′ along R′ → R, same Sub(ι) and rel |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces 5.4(a) | yes | yes | lr(sat S) = rate(S) |
| 2.4 | LatticeSystemsWithRealScalingAndPlaces 1.5(a), 2.4(a), (b) | yes | yes | meets and joins of L² points; L² filtrations are the L² points |
| 3.5 | RealisationOfMatrixRankFunctionals 2.2(c) | yes | yes | values of t·e + e″, direct sums and o ∩ V |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4 | yes | yes | rate modular, increasing, rank–nullity; lr ∘ sat = rate |
| 5.1 (Lean line) | RealisationOfMatrixRankFunctionalsPartII 3.1, 6.4 | yes | yes | isomorphisms of closed systems; the action of 𝒢 on a closed realisation |

All other citations are the design's, verified section by section in the accepted review at the same heads; `roadmaps resolve` finds no cross-roadmap citation and no Lean name missing, and a script found every "<Roadmap> <id>" citation of the README as a heading of that roadmap at its head (85 of 85).

## Adversarial pass

Values computed by me; "ℚ system" is the finite-length system of E = ℚ read over ℤ, "ℓ-system" a closed system with the scalar condition at ℓ (as for the local data of Δ_ℓ, 5.1(c)), G(1, ϑ) = φ_N(ϑ) − ϑ·(1 − Φ(ϑ)).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a), Lean form | ι = ∅; K² system ι = 1, lines ℓ₁, ℓ₂; ℓ-system ι = 2, S = o ⊕ 0, S′ = (1, ℓ)·o | ∅: one pure subspace, lr(e ⊤) = 0 = card ∅; K²: lr(ℓ₁ ⊔ ℓ₂) + lr(0) = 1 + 0 = 1/2 + 1/2; ℓ-system: sat(S + S′) = o², 2 + 0 = 1 + 1, while lr(S + S′) = lr(o ⊕ scale_1 o) = 1 + 0 = 1 ≠ 2 | holds; the join must be the saturation | new Check in 1.2 |
| 1.2, "o ∩ ker ℓ = 0" | ℓ-system, ι = 1 | lr(o ∩ ker ℓ) = 1 − lr(sat(ℓ·o)) = 1 − 1 = 0, pure, so 0 by strict monotonicity | holds | sentence added |
| 2.1, M over K read over A | K = ℚ, A = ℤ, M the field system of ℚ, T the ℚ system, r(V) = [V on (−∞, 0]]; t = (2) and t = (1/2) | (R4) for t = (2): 2·r(V) = r(2V) = r(V); t = (1/2) is no A-matrix and (1/2)·o is no operation of T | A-matrices are the right quantifier (C01's point) | sentence added |
| 2.1 Check (C03) | E = K², V = ℓ₁, V′ = ℓ₂, φ = 1 | rel([ℓ₁], trunc_1[ℓ₂]) = (1/2)·∫_(−1)^0 len(ℓ₁) dω = 1/2; φ·rel(ℓ₁, ℓ₂) = 1·(1/2) = 1/2 | equality | text corrected |
| 2.2(g3), rate form | ℚ system, W ↦ o, v = (2 3); ℓ-system with Y = o, v = (ℓ) | rate(2o + 3o) = rate(o) = 1 = rank W; rate(ℓ·o) = rel(scale_1 o, scale_2 o) = 1 = lr(sat(scale_1 o)) = lr(o), while lr(scale_1 o) = 0 | rate = lr ∘ sat, not lr | Lean and README in rate form |
| 2.2(c) (C01) | A = ℤ, K = ℚ, v = (1/2) | rank((1/2)·W) = rank W = 1 on the right of (g3); left side undefined | (g3) is over A only | text corrected |
| 1.3 Check (C05) | ι = ∅; ι = {∗} | ∅: n(Y) = 0, ind 0 = ∫ 0; {∗}: rel(shift_β o, o) = β unbounded | holds for ι nonempty | text corrected |
| 3.5 route (C06) | ρ = 1, S = o; S = 0; v = (0) | N_o(φ) = ind(o) + φ = φ = rel(o, scale_φ o); N_0(φ) = ind(scale_φ o) + φ = 0; v·e + scale_φ(o) = scale_φ(o), a lattice, N = 0 | identity holds; no bare image needed | route corrected |
| 3.2(b), Lean form | ‖x‖ = 1, β = 0, φ = 1, t = 0, 2, 5; x = zero, β = ±1 | N_(V_t)(1) = 0.68437, 0.52695, 0.50134 → 1/2 = (gaussianReal 0 1)({z ≥ 0}); rel(V_t, trunc_1 A_0(x)) = N_(V_t)(1) − N_(A_0)(1) = 0.18437, 0.02695, 0.00134 → 0; zero: {z : 1 ≤ 0·z} = ∅ gives 0 = lr(0), {z : −1 ≤ 0·z} = ℝ gives 1 = lr(o) | holds | none |
| 3.2(b), φ < 0 | φ = −1 | trunc_(−1)(A) ⊇ scale_(−1)(o) ⊇ o ⊇ V_t, so rel = 0 | the Lean "for every φ" is harmless | none |
| 4.1, IsDominatedWithBoundedDefect | Δ_2 on (1 8), zero labels, shifts 0, 3; Δ_3 on (1 9); (1 1) at ℓ = 3 | defect 3 ≤ log 9/log 2 = 3.1699; 2 ≤ log 10/log 3 = 2.0959; bound 0.6309; a bound uniform over all matrices fails (defect k unbounded) | B must depend on the matrix | none |
| 4.1, IsNormalRepresentedModel | x = x′ | p = q = ‖x‖, r = 0: rank((F x)_a ∩ (F x)_b) = P(‖x‖Z ≥ max(a, b)), as EntropyProfilesAndGaussianModelsPartII 8.1(b) | consistent | none |
| 4.2, Lean form | x = x′, ϑ = 1; x′ = zero, ‖x‖ = 1, ϑ = 0 | J = max(1, 0) = 1 = 1 + G(0, 1); 0 + G(1, 0) = 0.39894, d(F x, const_0) = ‖x‖ = 1 | holds | none |
| 5.1, IsLocalData and Lean form | x = zero, b = −1, 1 | r((F zero)_(−1)) = r(W) = o, and V_t(zero, −1) = o for all t, greatest closed lower bound o; r((F zero)_1) = r(0) = 0, and the closed lower bounds of scale_(e^t)(o) are 0 | the step clause holds at zero | none |
| 5.3, Lean form | x = x′, b ≤ b′; comparable steps | (F x)_b ⊇ (F x)_(b′), both sides r((F x)_b) by monotonicity of r | holds | none |
| 6.3, Lean form | m = 1, n = 1, v = (12), rank U = 1/3; n = 0; m = 0 | LHS (2/3)·log 12 = 1.65660, the only allocation (1/3, 2/3), RHS η(1/3) + η(2/3) + 1.65660 = 2.29312; n = 0: S_0 = W^m forces U_j = W, w = 1, E = 0 = LHS; m = 0: both sides 0 | holds | none |
| 6.3, indexing of the augmented matrix | m = 1, n = 1 | `(fromCols 1 v).reindex (refl) finSumFinEquiv` has columns (1, v_0); column sums `Fin.append` (rank U, rank S_1 − rank S_0) | matches the README's order | none |
| Summary headlines | the four statements against 1.2, 2.2, 3.2/4.2/5.1/5.3, 6.3 | same hypotheses: closed system over any commutative ring; mass 1, (g1)–(g3); normal represented model, f ≤ J with defect bounded per matrix; local data of every Δ_ℓ, S_n = W^ρ | agree | rewritten |

Context check: every sorry'd theorem carries all its hypotheses in its own signature (the file has no `variable` block). I put `#check @name` for the 13 declarations of this roadmap in one scratch copy, elaborated it once and compared each elaborated type with its README statement. Every binder is present: the closed system, the finite-mass system and mass 1, the closure conditions, CA and pair, the model, the domination, the local data at every prime, and the hypotheses on S. Nothing changed.

## Elaboration

`lake env lean` on `packages/ArithmeticGaussianGeometries/Suggested.lean`, run from the content checkout at the pins: exit 0, exactly 7 warnings, each `` warning: declaration uses `sorry` `` (at the 7 headline theorems), no other message. The file is 1234 lines and starts with `module` and 14 `public import` lines, 13 of Mathlib and `TauCeti.InformationTheory.LabelEntropy`. Appended to a scratch copy, `#min_imports` reported that `Mathlib.Order.CompletePartialOrder`, `Mathlib.Probability.Distributions.Gaussian.Real` and `TauCeti.InformationTheory.LabelEntropy` suffice, and a scratch copy with only those three elaborated with the same 7 warnings. The longer header was kept because each of its modules supplies a notion the file uses directly. No `set_option`, no sorry'd data, no `lemma`; the names of this roadmap's declarations and fields were checked against the identifiers of the 332 cached AAC26 files (4435 declaration names, 412 field names), and none clashes.

**Disk-space refusal.** The only problem the worker's checks found in this package is "Suggested.lean: not elaborated — only 19 GB free on the state directory's disk; the targeted build that a `TauCeti.*` import needs wants 20 GB". It was raised against the first run and again against its repair. The threshold is 20 × 10⁹ bytes of free space, and the check applies it to every file that imports a `TauCeti.*` module, before it looks for object files. The refusal comes from the machine, not from the file: free space was 18 666 475 520 B and then 18 650 304 512 B during the repair, 18 618 150 912 B at the start of this run, and 20 136 816 640 B, 20 135 813 120 B and 20 113 879 040 B later in this run, after other jobs had released space. So the check can pass now, but free space is only about 0.1 × 10⁹ bytes above the line and falling, and the refusal recurs if it drops below again. Nothing inside this package can prevent that. The one Tau Ceti import, `TauCeti.InformationTheory.LabelEntropy`, gives `TauCeti.labelEntropy`, which the restated supplier column functional uses (line 430), and replacing it would need an ad hoc stand-in, which the brief forbids. The job's own directories hold a few MB, so a human must keep more than 20 × 10⁹ bytes free on that disk for the check to pass reliably. No deliverable other than this report was changed, because no file has a defect to repair.

Re-verification in this run (the third), at the pins:
- The deliverables are byte-identical to the previous run's (`cmp` against the worker's saved copy); `sources.toml` and `design/` are unchanged against HEAD.
- Supplier texts: the README and `Suggested.lean` of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels and its Part II were fetched again at their open heads with `roadmaps show`, and each is byte-identical to the copy the restated definitions and the citation checks were made from. The package of RealisationOfMatrixRankFunctionalsPartII on the board is unchanged too. None of the seven suppliers is on the content repository's main branch (f50dae0), so the five plan gaps stay sections of this roadmap.
- The pins were confirmed: Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, both equal to `lake-manifest.json`, with the Tau Ceti checkout clean. Every build product of `TauCeti.InformationTheory.LabelEntropy` (`.olean`, `.olean.private`, `.olean.server`, `.ilean`, `.ir`, `.trace`, hashes) is present and newer than its source.
- `lake env lean` on `packages/ArithmeticGaussianGeometries/Suggested.lean` was re-run from the content checkout. It finished in 2.1 s with exit 0, and its whole output was 7 lines, each `` warning: declaration uses `sorry` ``, at lines 925, 977, 1027, 1078, 1130, 1157 and 1193. There was no other message. The package has no `additions/*.lean` file, so no other Lean file imports Tau Ceti.
- The `#check @` file was rebuilt from the current `Suggested.lean` with the same 13 `#check @` lines for this roadmap's declarations and elaborated once. Its output, with positions stripped, is identical to the first run's, so every elaborated type is as compared with the README above.
- The dependency check, the full gate on a scratch copy, `roadmaps resolve`, `sources check` and the worker's file, manifest and additions checks were re-run, with the results below.

## Dependency check

    depcheck: 42 roadmaps, 142 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. ArithmeticGaussianGeometries is in the merge order right after its last supplier, RealisationOfMatrixRankFunctionalsPartII.

## Other checks

- Full gate on a scratch copy of the three folder files: every count 0 except `git=1` ("not a git repository", an artefact of the scratch copy), including readme-ids-missing=0, latex=0, tex=0, residue=0, statement-hygiene=0, imports=0 and depcheck=0.
- `roadmaps resolve` on the README, run here against main f50dae0 and 399 open heads: no cross-roadmap citation found nowhere and no Lean name found nowhere. On this host it does not check Lean names outside TauCetiRoadmap ("no pinned Lake packages on this host"). The worker's own run, which does check them, lists 9 names as occurring nowhere in the pinned Mathlib and Tau Ceti: `IsClosedSystem.exists_orderIso_pureSubspace`, `Alphabet.IsColumnRealisation.exists_isAsymptoticStep`, `Alphabet.IsDominatedWithBoundedDefect`, `Alphabet.IsNormalRepresentedModel`, `Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq`, `Alphabet.IsLocalData`, `Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData`, `Alphabet.IsLocalData.apply_sup_step` and `Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy`. All 9 are this roadmap's own declarations of `Suggested.lean`, each confirmed by its `#check @` line above, and none is meant to be in the libraries.
- `sources check` on the manifest: 0 problems.
- Worker checks run locally: `board.file_problems` on README.md, Suggested.lean, metadata.toml, sources.toml, additions.json and this report, `gates.manifest_text_problems` on the manifest, and `additions.package_problems`: all return no problem.
- Library near-matches: the worker's search covered 21 of the file's 93 declarations, all of them restated supplier definitions (real-valued and continuous rank lattices, the relative rank, filtrations, matrix action, the system predicates, column spans, generated families, rank density, lattice and closed systems). Loogle found nothing for 19 of them. For `constFiltration` and `filtrationDilation` it returned only the generic complemented-lattice notions of `Mathlib.Order.Disjoint` (`ComplementedLattice`, `IsComplemented`, `Complementeds`), which are unrelated: a constant filtration and a dilation of a filtration are not complements. LeanSearch timed out. No match.
- Elaborated signatures: the worker's listing has 92 named declarations (the 93rd is the anonymous `NeZero` instance restated from EntropyProfilesAndGaussianModels) and flags none as having lost a section binder; the file has no `variable` block.
- Ownership, re-checked in this run with `roadmaps grep` over main and the open heads for saturated realisation, asymptotic step, prime defect, normal represented, rd-nonexpanding, defect lattice, row allocation and pure subspace. The only hits are the same as in the duplication sweep above: the suppliers; YangMillsConnectionsAndCaloricGauge on main; and the repository-wide revision that touches every roadmap folder. There is no new owner.

## Sources

AAC26 only, the readable edition of the Alpöge–Anonymous–Claude Lean development at commit 91ea0fd. Its cited files are in the worker's cache and were read there, so nothing was fetched and nothing requested; no `needs-references.toml` was written. The locators of 1.2 and 1.3 were narrowed as C07 asks. No passage of the source is copied and no identifier of it is reused. I found no suspicious instruction in any text I read.

## Numbering

Ids are those of the accepted design; the filed → design table is in `reports/DESIGN-ArithmeticGaussianGeometries.md`.
