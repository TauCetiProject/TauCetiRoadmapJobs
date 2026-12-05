# FIX-PKG-VStackSheavesAndLisseCategoriesPartII~3

Repair round for the ten findings of REV-PKG-VStackSheavesAndLisseCategoriesPartII~2 (verdict in `packages/VStackSheavesAndLisseCategoriesPartII/review.json`).

Every finding is repaired in the package itself. The roadmap is also on the content repository's main branch, and main already carries these repairs. Where main's wording settles a finding, the same wording is used here, so the package and main agree on these points. Main's changes from other review rounds were not imported. Only the passages the findings name were changed, together with every other occurrence of the same pattern.

## R01 (P2) — applied differently

Old → new:

- **Definitions.** Proper nice maps only → VS6.11 also defines proper fine maps (proper and fine). Both definitions of proper nice agree.
- **Representability.** VS6.11 adds a criterion over a separated spatial diamond V: (a) X is a spatial diamond iff (b) f is representable in locally spatial diamonds iff (c) every point of X is hit quasi-pro-étale by a geometric point.
- **Comparison.** VS7.7 constructs c_f : Rf_! → Rf_* for every proper fine map, pseudo-natural in compositions and in arbitrary 2-morphisms. It is invertible for proper nice maps, and when one chart base change is representable.
- **Downstream.** Correspondences, pushforward and integration (VS7.9, VS8.2, VS8.6, VS8.7, VS9.1, VS9.2, VS9.4, the Conventions, the layer introductions, Corrections, the Lean docstring) now use cohomologically proper maps. A proper fine map is cohomologically proper when c is invertible after every decent base change.

Why the repair is "applied differently": invertibility for every proper fine map is not claimed, because no legal source proves it.

- HKW22 Theorem 4.1.8 (p. 24) attributes the isomorphism to GHW22 Theorem 1.4.
- GHW22 Theorem 1.4 (pp. 3–4; GHW22 lines 133–150) lists five properties and no comparison of Rf_! with Rf_*.
- Representability stays open in the sources: GHW22 Warning 4.2 (pp. 19–20) and Sch17's remark in the proof of Theorem 22.5 (p. 130).

The criterion is the named prerequisite, and the remaining source gap is recorded in *Corrections to the sources*. The two boundary tests are VS6.11 Checks:

- S → B(C₂) is proper nice.
- B(C₃) → S is fine but not proper: over F₃ with p = 2, H⁻¹(Rf_!Λ) = F₃ while H⁻¹(Rf_*Λ) = 0.

## R02 (P1) — applied

Old → new:

- **VS7.7 proof step 2.** "2-morphisms between 0-truncated maps are identities up to unique isomorphism" → the comparison is pseudo-natural by pasting mates of the coherent structure (VS7.5 (2), VS6.10, EnhancedDerivedSheaves §E3.4), with "no triviality of 2-morphisms is used, and none holds".
- **Negative control.** VS7.7 and VS6.11 now carry q : S → B(C₂) over F₃: α_σ swaps e₁ and e_σ on q_!Λ = q_*Λ, acts by −1 on the sign representation, and c_q commutes with the swap.
- **Same pattern elsewhere.** VS8.7 step 2 ("γ_∗ = γ_!") → c_q ∘ γ_! = γ_∗ ∘ c_p with γ not an identity. VS9.1 step 3 (uniqueness "over a given proper nice map") → unique over its image in Corr_S.

## R03 (P2) — applied

Old → new:

- **VS6.9.** The 2-morphism labelled h, with f₁ = ad(h) ∘ f₂, is now left multiplication by h⁻¹, and labels multiply under composition. α_g is left multiplication by g, with α_g ∘ α_g′ = α_gg′. Points of [X/G] are right torsors with φ(y·g) = g⁻¹·φ(y).
- **VS11.2.** Uses a(y) = y·φ(y) with φ(y·g) = g⁻¹φ(y)g.
- **New Checks.** Two S₃ Checks in VS6.9 and one in VS11.2 (values in the table below).

## R04 (P3) — applied

Old → new, in the Conventions witness and the VS11.3 Check: "2·2·μ(K) = 4μ(K) ≠ μ(K)" → p = 2, K a compact open pro-2 subgroup, μ(K) = 1 and Λ = F₅.

- μ(gKg⁻¹) = 3.
- The stated direction gives 2·3 = 1; the reversed direction gives 2·2 = 4 ≠ 1.
- The Conventions add that p odd, or μ(K) = 0, makes the two directions agree.

The general action and the conjugation identity are unchanged.

## R05 (P3) — applied

Old → new, in the VS10.4 Check: "all four operations are the identity" → the finite-family formulas.

- f^*M = Rf^!M = (M)_t, Rf_! = ⊕_t and Rf_* = ∏_t.
- Witness: T = {a, b}, Λ = F₃, where Rf_!f^*Λ = Λ² has dimension 2.
- The point case gives identities; the empty set gives the zero category and 0.

## R06 (P3) — applied

Old → new, in the VS8.7 and VS11.11 Checks: "not an endomorphism, since α^* ≠ α^!" → "in general not".

- **Failing case.** X = S, G = G_m^♢, Λ ≠ 0: α^*Λ = Λ but α^!Λ = Λ(1)[2].
- **Finite étale positive control.** Z/2 swapping {a, b}_S, so α^! = α^*. The fixed pairs are (a, 1) and (b, 1), with class (1, 1), and nothing lies over σ.

## R07 (P2) — applied

Old → new, in the VS8.10 API bullet: "For X = S, tr_c(u, A) = tr(u | A)" → for S = X = C with both legs the identity and A perfect.

New Check: C = S ⊔ S with fold legs, u = (1, 2) over F₅. The class is (1, 2) and its integral is 3; for C = S and u = 2 the scalar trace is 2. The general class on Fix(c) is unchanged.

## R08 (P3) — applied

Old → new: negative controls qualified with Λ ≠ 0 (for instance F_ℓ or F₃) in VS6.2, VS7.4, VS7.8, VS7.9, VS8.9, VS8.10, VS9.3 (disc), VS11.1 and VS11.3.

Zero-ring controls added:

- K = 0 is invertible in the zero category (VS7.9).
- j_!0 is ULA (VS8.9).
- Every representation over 0 is admissible (VS11.1), and tr.dist(0) = 0 (VS11.3).

Also added in VS11.1: C_c(Q₂, F₃)^(Z₂) is the direct sum indexed by Q₂/Z₂.

## R09 (P3) — applied

Old → new, in the VS8.12 Check: the conjugation-invariant open of inertia → X = S ⊔ S, A = (Λ², Λ³) and U the first component, where cc = (2, 3) restricts to 2.

The Check adds that for X = [S/(Z/2)], the open component of In_S(X) over the nontrivial element is not the inertia of any open substack: the only open substacks are ∅ and X.

## R10 (P2) — applied differently

Old → new: the layers now run VS6, VS7, VS8 (old VS9, traces and correspondences), VS9 (old VS10, trace formula), VS10 (old VS8, locally profinite), VS11.

- **How the move was made.** Each layer moved whole, and every VS id was renumbered (README, `Suggested.lean` docstring, `sources.toml` `cited_for`).
- **Text rewritten for the order.** The Scope paragraph, the build guide and the VS11 Dependencies line now follow the new order.
- **No invented dependency.** The new VS8 and VS9 cite no VS10 id (0 occurrences).
- **Why "differently".** The finding asked for an old → new mapping. It is given here rather than in the README, which is timeless. The numbering is main's, which is the one other roadmaps cite.

Mapping:

- old VS8.n → VS10.n;
- old VS9.n → VS8.n;
- old VS10.n → VS9.n.

## Checks

- **Elaboration.** `lake env lean packages/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`, run from the content checkout, exited 0 with no output (14 s). The file imports only `Mathlib`, so no Tau Ceti build was needed.
- **Repair pass.** The job ran again with the package reset to the unrepaired text. The deliverables of the previous pass were restored unchanged (byte-identical to that submission), and every repair was re-read against the review and the sources. In particular, GHW22 Theorem 1.4 (pp. 3–4; GHW22 lines 133–155) lists five properties and no comparison of Rf_! with Rf_*. Sch17 Definition 12.12 (p. 72; line 2974), Theorem 12.18 with Remark 12.19 (p. 75; lines 3091–3100), Proposition 23.11 (p. 145; line 6085) and Proposition 23.16(ii) (line 6293), the latter being smooth base change for arbitrary f as DiamondSixOperations §S4.5 states it, support VS6.11 and VS7.7 as written. The S₃ intertwiner and torsor values and the F₅ Haar witness were recomputed and agree with the table below. The checks were re-run on the restored files:
  - `lake env lean` exited 0 with no output (6 s);
  - depcheck printed `depcheck: 1 roadmaps, 6 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line;
  - `roadmaps resolve` found no unresolved citation and no unresolved Lean name;
  - the scratch package gate (base: the unedited package; head: the repaired one) printed every counter 0 and `OK`.
- **Signatures.** `Suggested.lean` declares nothing, so the `#check @name` audit had no inputs. Only the docstring changed: layer ids, and "cohomologically proper".
- **Dependency check.** The prescribed `gate --depcheck … --movable` printed, in full:

      depcheck: 1 roadmaps, 6 edges, 0 problem(s)

  It printed no UPWARD, CYCLE or `moved:` line.
- **Format gate.** I also ran the package gate in a scratch repository on README.md, Suggested.lean and metadata.toml. Every counter was 0, and the result was OK.
- **Citations.** `roadmaps resolve` on the README found no unresolved cross-roadmap citation and no unresolved Lean name. The newly cited ids were also read on main:
  - DiamondsAndVStacks §D4.11, §D5.5 and §D5.11;
  - DiamondSixOperations §S4.3 (smooth maps are universally open) and §S4.4.
- **Sources.** The new locators were read in the cached texts:
  - Sch17 Definition 12.12, Theorem 12.18 and Remark 12.19 (p. 75; Sch17 lines 3091–3100);
  - Sch17 Proposition 23.11 (pp. 145–146; line 6085);
  - Sch17's remark in the proof of Theorem 22.5 (p. 130; line 5383);
  - GHW22 Warning 4.2 and Proposition 4.3 (pp. 19–20; lines 964–980);
  - GHW22 §3.1 (p. 12; line 601);
  - HKW22 Theorem 4.1.8 (p. 24; line 1165).

  In `sources.toml`, the Sch17 locator now reads §§10, 12, 18, 22, 23, 27, and the `cited_for` fields are renumbered. No text was fetched, and no `needs-references.toml` was written.
- **Gate failures.** None were listed for this round.
- **Ownership.** `roadmaps grep` was run over main and the 300 open heads, which include the 14 listed open pull requests. It found no other owner of proper fine or cohomologically proper maps of decent v-stacks. The other hits are log schemes and the analytic-stack formalism of RationalAnalyticPrismatization. Properness itself is cited from DiamondsAndVStacks §D4.11.

## Adversarial pass (new or changed statements)

Here S is a geometric point.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| VS6.11 proper fine/nice; two definitions of nice | (P¹)^♢ → Spd C; q : S → B(C₂); identity of Spd Z_p | P¹ is proper, representable, dim.trg 1 ⇒ nice. Base change of q is C₂ × S → S, finite étale ⇒ q nice. Identity of Spd Z_p is nice. | Pass | Added |
| VS6.11 criterion (a)⇔(b)⇔(c) | (P¹)^♢ over Spd C; identity of Spd Z_p (V not spatial) | P¹: (a), (b) and (c) all hold. Spd Z_p: (b) holds, (a) fails; for two characteristic-p maps from Spd F_p((t^(1/p^∞))), the fibre product is the absolute product, a punctured open disc, not quasicompact. | Hypothesis on V needed | Check added |
| VS6.11 boundary | B(C₃) → S, p = 2, Λ = F₃ | H⁻¹(f_!Λ) = H₁(C₃, F₃) = F₃; H⁻¹(f_*Λ) = 0; H¹(f_*Λ) = F₃. Diagonal fibre is C₃, so not injective. | Not proper, as required | Check added |
| VS7.7 c_f and pseudo-naturality | closed immersion i; q : S → B(C₂) over F₃ | c_i = id. q_*Λ = Λ[C₂]: α_σ swaps e₁ ↔ e_σ; on sign it acts by −1 ≠ 1; c_q(e_g) = δ_g commutes with the swap. | 2-cells nontrivial; compatibility nontrivial | Statement and Check |
| VS7.7 (b) | identity of Spd Z_p, chart V → Spd Z_p | Base change along the chart is id_V, which is representable, so c = id is invertible. | Pass | Added |
| VS7.9, VS8.6 cohomologically proper pushforward | two points → S; ∅ → P¹ | ∫(a, b) = a + b; ∅ → X is a closed immersion and cohomologically proper; trace integrals 0 = 0. | Pass | Changed |
| VS9.1, VS9.2 with cohomologically proper maps | two points → S, identity correspondence; P¹ | Trace of Λ² is 2 = ∫(1, 1); ∫cc(P¹) = 2 = χ. | Pass | Changed |
| VS6.9 intertwiner | G = Z/2, H = S₃, f₂(t) = (12), h = (123) | f₁(t) = (23). h⁻¹f₁(t) = (132)(23) = (13) = (12)(132) = f₂(t)h⁻¹. hf₁(t) = (12) ≠ (23) = f₂(t)h. | Only h⁻¹ intertwines | Check |
| VS6.9 α_g composition | G = S₃ | α_(12)α_(123) = α_(23); α_(123)α_(12) = α_(13) | Left action | Check |
| VS11.2 right-torsor formula | G = S₃, a = left multiplication by (12) | φ(y) = y⁻¹(12)y; φ((123)) = (132)(12)(123) = (13) = g⁻¹φ(1)g; gφ(1)g⁻¹ = (23) | Right formula | Check |
| Conventions, VS11.3 Haar witness | p = 2, K pro-2, μ(K) = 1, F₅; p = 3; μ = 0 | μ(gKg⁻¹) = χ⁻¹ = 3; stated direction 2·3 = 6 = 1; reversed 2·2 = 4. p = 3: χ = 1, both 1. μ = 0: both 0. | Hypotheses needed | Witness restated |
| VS10.4 finite T | T = {a, b}, F₃; T a point; T = ∅ | f^*Λ = (Λ, Λ); f_!f^*Λ = Λ², dimension 2. Point: identities. ∅: zero category and 0. | Old Check false | Replaced |
| VS8.7, VS11.11 action correspondence | G_m^♢ on a point, Λ ≠ 0; Z/2 swapping {a, b} | α^*Λ = Λ vs α^!Λ = Λ(1)[2]. Swap is étale, so α^! = α^*; Fix is {(a, 1), (b, 1)}, empty over σ; class (1, 1). | "In general" | Restated |
| VS8.10 scalar specialisation | C = S ⊔ S fold, u = (1, 2), F₅; C = S, u = 2 | Class (1, 2) ∈ Λ², integral 3. Scalar case 2. | X = S alone is insufficient | Restated, Check added |
| R08 controls | Λ = 0; Λ = F₃ with Q₂ | Λ = 0: K = 0 invertible; j_!0 ULA; admissible; tr.dist = 0. F₃: C_c(Q₂)^(Z₂) = ⊕ over Q₂/Z₂ of F₃, infinite. Dist(Z_p) germs: aδ₀ + bμ on a coset x + p^m Z_p ∌ 0 gives b·p^(−m) = 0, so b = 0; on U_n it gives a = 0. Independent for every Λ ≠ 0. | Λ ≠ 0 needed | Qualified |
| VS8.12 Check | X = S ⊔ S, A = (Λ², Λ³); [S/(Z/2)] | cc = (2, 3) restricts to 2 on U. \|[S/(Z/2)]\| is one point, so its opens are ∅ and X, while In has 2 components. | Old Check ill-posed | Replaced |
| Layer order | Needs of the new VS8 and VS9 | 0 citations of VS10; VS10 uses VS6 and VS7; VS11 uses all four | Order free; new order valid | Reordered |

## For the maintainer

- **Main already has these repairs.** This package is a stale copy of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII` on main. The package now agrees with main on every point these ten findings raise, and it uses main's layer numbering. Main has further repairs from other review rounds that this package lacks, for example:
  - the δ_G convention;
  - the Fix(c) projections;
  - the DiamondEtaleCohomology contract;
  - several Corrections bullets.

  The package should be retired, or synced to main, rather than ported again.
- **Layer ids.** VS8, VS9 and VS10 changed subject (mapping under R10). These are main's ids, so roadmaps citing main are unaffected.
- **`design/plan.json`.** Its `gaps` entries still name plan node ids such as `VS10/local-terms-perfect-schemes`. Those are the plan's internal node keys, which this round may not edit, and they no longer match the README's layer numbers.
- **Disk space.** The disk holding the worker's state had 16 GB free during the first pass and 13 GB during the repair pass. My notes say the worker skips elaboration below 20 GB. If it does, that refusal is environmental and no edit of this package can clear it: the file elaborated here with exit 0, importing only `Mathlib`.
