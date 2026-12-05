# FIX-PKG-VStackSheavesAndLisseCategoriesPartII~3

Repair round for `REV-PKG-VStackSheavesAndLisseCategoriesPartII~2`, which has ten findings:
- P1: R02.
- P2: R01, R03, R07, R10.
- P3: R04, R05, R06, R08, R09.

**Outcome: no package input was edited.** I checked every finding against the sources and by computation, and all ten are correct. But this board folder is a superseded copy of a roadmap that is already on the content repository's main branch, and main's text settles all ten.

## Why this copy is not edited

- **The roadmap is on main.** `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/` was added to content main by commit `87d575e3` ("VStackSheavesAndLisseCategoriesPartII: roadmap"). No later commit touches the folder, so its README at content main `a26bbf0b` (2090 lines) is the merged text. Every main line number below refers to that file.
- **This folder is the original package submission.** It has not changed since the round-2 repair.
  - The repairs of rounds 3–8 were made on the package's job branch, which this board checkout cannot reach.
  - The port took that branch and added the REV-PKG~8 and pull-request-review repairs, as `reports/PORT-VStackSheavesAndLisseCategoriesPartII.md` records.
  - The board's `review.json` still carries REV-PKG~2's needs_changes verdict, so the round keeps being dispatched.
- **The two texts disagree on layer ids.**
  - On main: VS8 is categorical traces, VS9 the Lefschetz–Verdier formula, VS10 locally profinite sets and classifying stacks.
  - In this copy: VS8 is locally profinite, VS9 traces, VS10 the formula.
  - The copy's `Suggested.lean` docstring also cites the old ids (VS9.9, VS10.1–VS10.8).
- **Repairing the copy in place would do harm.** Applying R10 here produces a third text. If any version of this copy were ported, it would swap the subjects of main's VS8 and VS10, a P1 under the record rule. It would also drop main's later repairs.
- **Syncing the copy to main is a different job.** It means replacing the whole README, and `sources.toml` and `design/plan.json` with the job branch's versions, which this checkout cannot read.
- **The rule for a second copy applies.** For a second copy of a roadmap on main, repairing its statements is wasted work and nobody edits the copy. Whether it is retired or becomes a revision of main is the author's decision.

So each finding below is marked not actionable in this package. Each section gives my verification and the place in main's README where it is settled.

## R01 (P2) — not actionable in this package: settled on main (Conventions, VS7.7, VS6.11 Checks, Corrections to the sources); this folder is a superseded copy of that roadmap

**Verified: correct as a scope finding.**
- HKW22 Theorem 4.1.8 (HKW22 lines 1165–1169) asserts a pseudo-natural isomorphism Rf_! → Rf_* "on the class of proper morphisms".
- It cites GHW22 Theorem 1.4, which lists only (1)–(5): agreement with Scholze, pseudo-functoriality, the projection formula, proper base change and the right adjoint (GHW22 lines 133–155). It has no comparison.
- This copy restricts the comparison to proper nice maps with "This covers every use in Hansen–Kaletha–Weinstein" (board README line 33). It leaves the general case unplanned (lines 440 and 1971).

**On main.**
- "covers every use" does not occur.
- The Conventions (line 29) define proper fine and cohomologically proper maps.
- VS7.7 (lines 548–582) constructs c_f : Rf_! → Rf_* for every proper fine map, pseudo-natural for composites and arbitrary 2-morphisms. It is an isomorphism for proper nice maps.
- Both boundary tests are Checks:
  - q : S → B(C₂) is kept as proper nice (lines 353 and 578);
  - B(C₃) → S is excluded as fine but not proper (lines 354 and 579).
- The source gap is recorded under Corrections to the sources (line 1935).
- Invertibility of c_f for every proper fine map is stated there as not settled by the sources (line 554). Any change to that point is a revision of main.

## R02 (P1) — not actionable in this package: settled on main (VS7.7 proof step 2 and its Check, VS6.11 Check); this folder is a superseded copy of that roadmap

**Verified: correct.** Take S a geometric point and q : S → B(C₂), the trivial torsor.
- q is proper nice: its base change along any T → B(C₂) is the corresponding C₂-torsor, finite étale of degree 2.
- q is 0-truncated, but Aut(q) = C₂(S) = C₂.
- Over F₃, on q_!Λ = q_*Λ = Λ[C₂] the nontrivial 2-cell α_σ swaps e_1 and e_σ. On q^*(sign) it acts by −1 = 2 ≠ 1.

So "2-morphisms between 0-truncated maps are identities up to unique isomorphism" (board line 648) is false. Triviality of 2-cells holds when the target is a v-sheaf, not when the map is 0-truncated.

**On main.**
- VS7.7 proof step 2 (line 569) gets compatibility with 2-morphisms by pasting mates and says no triviality of 2-morphisms is used.
- The Check at line 578 gives the swap on Λ[C₂], the −1 on the sign character, and c_q(e_g) = δ_g commuting with the swap.
- The VS6.11 Check at line 353 records α_σ.

## R03 (P2) — not actionable in this package: settled on main (VS6.9 statement and S₃ Checks, VS11.2 statement and S₃ Check); this folder is a superseded copy of that roadmap

**Verified: correct.** Compose permutations right to left, and let H = S₃, G = {1, t}, f₂(t) = (12) and h = (123).
- f₁(t) = h(12)h⁻¹ = (23).
- A right-H-equivariant map H → H is x ↦ kx. It intertwines the actions through f₁ and f₂ iff kf₁(g) = f₂(g)k, that is f₁ = ad(k⁻¹) ∘ f₂. So k = h⁻¹, not h (board lines 365 and 384).
- Numerically, (123)(23) = (12) but (12)(123) = (23). With h⁻¹ instead, (132)(23) = (13) = (12)(132).
- Board VS11.2 (line 1656) uses the left-torsor formula y ↦ φ(y)·y with φ(gy) = gφ(y)g⁻¹, against the right torsors of the copy's own VS6.9.

**On main.**
- VS6.9 (line 270) labels 2-morphisms by h acting as left multiplication by h⁻¹.
- The Checks at lines 297–298 give (13) = (13) against (12) ≠ (23), and (12)(123) = (23), (123)(12) = (13). I recomputed all four products.
- VS11.2 (line 1615) uses a(y) = y·φ(y) with φ(y·g) = g⁻¹φ(y)g.
- Its Check (line 1628) gives (123)⁻¹(12)(123) = (13) against (123)(12)(123)⁻¹ = (23). I recomputed both.

## R04 (P3) — not actionable in this package: settled on main (Conventions witness, VS11.3 Check); this folder is a superseded copy of that roadmap

**Verified: correct.**
- On the affine group {(a, b)} with left Haar measure |a|⁻² da db, right translation by g = diag(p, 1) sends a to ap. So μ(Eg) = |p|⁻¹μ(E) and χ_G(diag(2, 1)) = |2|_p⁻¹.
- Over ℚ₃, |2|₃ = 1. Then χ = 1 and both directions give μ(K), so the witness at board line 38 ("over ℚ_p") fails for odd p.
- At board line 1705 (p = 2), μ = 0 gives 0 on both sides.
- With p = 2, Λ = F₅ and μ(K) = 1, left invariance gives μ(gKg⁻¹) = μ(Kg⁻¹) = 2⁻¹ = 3:
  - the stated direction gives 2·3 = 1 = μ(K);
  - the reversed direction gives 2·μ(Kg) = 2·2 = 4 ≠ 1.

**On main.** Both occurrences have p = 2, a pro-2 subgroup K, μ(K) = 1 and these values: the Conventions (line 34) and the VS11.3 Check (line 1665).

## R05 (P3) — not actionable in this package: settled on main (VS10.4 Check); this folder is a superseded copy of that roadmap

**Verified: correct.**
- For T = {a, b} and Λ = F₃, f^*Λ = (Λ, Λ) and Rf_!f^*Λ = Λ², of dimension 2, not 1. So the Check at board line 880 is false.
- For finite discrete T, f is finite étale, so f^* = Rf^! is M ↦ (M)_t. Rf_! is ⊕_t and Rf_* is ∏_t, which agree.
- For T a point all four are identities. For T empty, f^* lands in the zero category and both pushforwards give 0.

**On main.** The Check at line 1427 states exactly these formulas with the dimension-2 witness.

## R06 (P3) — not actionable in this package: settled on main (VS8.7 Check, VS11.11 Check); this folder is a superseded copy of that roadmap

**Verified: correct.** HKW22 says the construction fails "in general" (HKW22 lines 2020–2021). The copy drops that qualification at board lines 1245 and 1907.
- **Positive case.** C₂ swapping X = {a, b}_S: the action X × C₂ → X is finite étale, so α^! = α^*.
  - Fix(pr_X, α) = {(a, 1), (b, 1)}, so the class is (1, 1) over 1 and the fibre over σ is empty.
- **Failure.** X = S a geometric point, G = G_m^♢ and Λ ≠ 0: α is the structure map G → S, smooth of dimension 1.
  - α^*Λ = Λ, while α^!Λ = Λ(1)[2].

**On main.**
- The VS8.7 Check (line 917) says "in general" and gives the G_m^♢ failure and the étale case.
- The VS11.11 Check (line 1870) gives the same qualification, the values (1, 1) and empty, and the uniform construction over G.

## R07 (P2) — not actionable in this package: settled on main (VS8.10 API bullet and Check); this folder is a superseded copy of that roadmap

**Verified: correct.**
- Take S = X a geometric point, C = S ⊔ S with both legs the fold map (étale, so c₂^! = c₂^*), A = Λ = F₅ and u = (1, 2) ∈ H⁰(C, Λ).
- Fix(c) = C and tr_c(u, A) = (1, 2) ∈ Λ², with integral 3 over C.
- Here u is not an endomorphism of A over S. So "For X = S, tr_c(u, A) = tr(u | A)" (board line 1306) needs C = S, as HKW22 itself imposes: X = X′ = C = S (HKW22 line 1324).
- For C = S and u = 2 the class is the scalar trace 2.

**On main.** The API bullet (line 979) requires S = X = C with both legs the identity and A perfect. The Check at line 991 records the (1, 2) ↦ 3 witness.

## R08 (P3) — not actionable in this package: settled on main (each negative control carries Λ ≠ 0 or F_ℓ coefficients, with Λ = 0 controls); this folder is a superseded copy of that roadmap

**Verified: correct.** The coefficient convention (board line 30: nΛ = 0 for some n prime to p) admits n = 1 and Λ = 0. Then every D_ét(−, 0) is zero, and each negative control fails:
- the comparison at board line 676 is 0 → 0, an isomorphism;
- K = 0 is the unit, hence invertible (line 710);
- j_!0 is ULA and (D, 0) is dualizable (lines 1288 and 1320);
- C_c(G, 0) = 0 is admissible, with trace distribution 0 (lines 1648 and 1703).

Lines 203 and 587 argue with distributions without fixing Λ. Over F₃ with p = 2 the intended nonexamples still discriminate: C_c(Q₂, F₃)^(Z₂) is the direct sum of copies of F₃ indexed by Q₂/Z₂, which is infinite-dimensional.

**On main.**

| Board line | Main line | What main has |
|---|---|---|
| 203 | 108 | F_ℓ coefficients |
| 587 | 497 | F_ℓ coefficients |
| 676 | 601 | Λ ≠ 0, with the 0 → 0 control |
| 710 | 636 | Λ ≠ 0, with the zero-category control |
| 1288 | 960–961 | Λ ≠ 0, with the j_!0 control |
| 1320 | 994 | Λ ≠ 0 |
| 1648 | 1606–1607 | Λ ≠ 0, the Q₂, F₃ value, and the Λ = 0 control |
| 1703 | 1663 | Λ ≠ 0, with the Λ = 0 control |

## R09 (P3) — not actionable in this package: settled on main (VS8.12 Check; VS11.13 proof step 2); this folder is a superseded copy of that roadmap

**Verified: correct.**
- For X = B(C₂) over a geometric point, |X| is a point, so the only open substacks are ∅ and X. Their inertias are ∅ and In(X) = B(C₂) ⊔ B(C₂).
- The σ-component is open in In(X) but is the inertia of no open substack. So board line 1373 applies the open-restriction statement outside its hypothesis.
- For X = S ⊔ S and A = (Λ², Λ³): In(X) = X and cc(A) = (2, 3), which restricts to 2 on the first component.

**On main.**
- The VS8.12 Check (line 1047) gives the S ⊔ S witness and the B(Z/2) non-example.
- VS11.13 step 2 (line 1907) says it restricts to an open of the inertia, "not VS8.12".

## R10 (P2) — not actionable in this package: settled on main (layer order VS8 traces, VS9 trace formula, VS10 locally profinite, VS11 applications); this folder is a superseded copy of that roadmap

**Verified: correct.**
- In this copy, VS8 (locally profinite) uses VS6 and VS7 (Dependencies, line 1031).
- The VS9 and VS10 layers (board lines 1033–1623) contain no citation of any VS8 target: a mechanical grep finds zero.
- The guide (line 129) leaves the order free.
- So placing the locally profinite examples before the trace formalism follows the source's exposition, not a dependency.

**On main.**
- The headings at lines 696, 1067, 1300 and 1582 order the layers traces (VS8), formula (VS9), locally profinite (VS10), applications (VS11).
- No `*Needs:*` line or Dependencies paragraph of main's VS8 or VS9 cites a VS10 target. The only mentions in lines 696–1299 are two Checks at lines 878 and 1057 ("G as in VS10.6") that fix an instance; neither is a dependency.
- Main's numbering is the record. Repairing R10 here would create a conflicting numbering.

## Checks run

- **Lean elaboration.** `lake env lean` on `packages/VStackSheavesAndLisseCategoriesPartII/Suggested.lean` (unchanged), from the content checkout: exit 0, no output, 6.4 s.
  - The file imports only `Mathlib`, so no Tau Ceti module needed building, and the 20 GB disk threshold for targeted builds (13 GB free on the state disk this run) does not apply.
  - It declares nothing, so the `#check @name` comparison of elaborated types with README statements has no inputs. Nothing changed.
- **Dependency check** (`gate --depcheck … --movable`), complete output:

      depcheck: 1 roadmaps, 6 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- **Gate failures listed in the brief:** none.
- **Ownership against open pull requests:** no object was added, moved or restated, so no ownership question arises. The overlap listing reports no open pull request that changes this roadmap and no dropped or revision-only id.
- **Sources:** nothing was fetched or added, and no `needs-references.toml` was written. Passages read from the worker's cache:
  - HKW22 lines 1163–1170, 1320–1327 and 2016–2022;
  - GHW22 lines 130–158.
- **Untrusted text:** nothing in the review, the earlier reports, main's README or the source texts asked for any action.

## Adversarial pass

No statement was added or changed. The table records the witnesses each verdict rests on, recomputed this round.

| Statement (board copy) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| VS7.7 step 2: 2-cells of 0-truncated maps trivial | q : S → B(C₂), Λ = F₃ | Aut(q) = C₂; on Λ[C₂], α_σ : e_1 ↔ e_σ; on q^*(sign), α_σ = −1 = 2 | False; main VS7.7 correct | none (R02) |
| Proper boundary | f : B(C₃) → S, p = 2, Λ = F₃ | Diagonal not injective; H⁻¹(Rf_!Λ) = H₁(C₃, F₃) = F₃; H⁻¹(Rf_*Λ) = 0; H¹(Rf_*Λ) = F₃ | Must stay excluded; main excludes it | none (R01) |
| HKW22 Thm 4.1.8 vs GHW22 Thm 1.4 | HKW22 lines 1165–1169; GHW22 lines 133–155 | HKW22 asserts the proper comparison; GHW22 lists (1)–(5) without it | Gap genuine; main records it | none (R01) |
| VS6.9 intertwiner | H = S₃, f₂(t) = (12), h = (123) | f₁(t) = (23); (123)(23) = (12) vs (12)(123) = (23); (132)(23) = (13) = (12)(132) | Map is h⁻¹; main correct | none (R03) |
| VS11.2 torsor formula | G = S₃, a = left mult. by (12), y = (123) | Right formula y⁻¹(12)y = (13); left formula y(12)y⁻¹ = (23) | Right-torsor formula needed; main correct | none (R03) |
| Haar witness | ℚ₃ and ℚ₂, Λ = F₅, μ(K) ∈ {0, 1} | ℚ₃: χ = 1, both sides μ(K). ℚ₂, μ(K) = 1: 2·3 = 1 vs 2·2 = 4. μ(K) = 0: both 0 | Needs p = 2 and μ(K) ≠ 0; main has both | none (R04) |
| Finite T operations | T = {a, b}, Λ = F₃; T = ∅; T a point | dim Rf_!f^*Λ = 2 ≠ 1; ∅: zero category, pushforwards 0; point: identities | Board Check false; main correct | none (R05) |
| Action correspondence | C₂ swap on {a, b}_S; G_m^♢ on S, Λ ≠ 0 | Swap: α finite étale, α^! = α^*, Fix = {(a,1),(b,1)}, class (1,1), σ-fibre empty. G_m^♢: Λ vs Λ(1)[2] | "only over G" false; main correct | none (R06) |
| Scalar trace class | X = S, C = S ⊔ S fold, u = (1, 2), F₅; C = S, u = 2 | Class (1, 2), integral 3; scalar case 2 | Needs C = S; main correct | none (R07) |
| Negative controls | Λ = 0; Λ = F₃, p = 2 | Λ = 0: comparison 0 → 0, K = 0 invertible, C_c(G, 0) admissible. F₃: C_c(Q₂, F₃)^(Z₂) = ⊕ over Q₂/Z₂, infinite-dimensional | Need Λ ≠ 0; main correct | none (R08) |
| Open substacks and inertia | X = B(C₂); X = S ⊔ S, A = (Λ², Λ³) | Opens of B(C₂): ∅, X; σ-component open in In(X) but not In(U) for any U. cc = (2, 3) restricts to 2 | Board Check outside hypothesis; main correct | none (R09) |
| Layer order | Board VS9 and VS10 citations of VS8; main VS8 and VS9 citations of VS10 | Board: 0 citations. Main: 0 dependencies (two instance-fixing Checks only) | Order free; main reordered | none (R10) |

## For the maintainer

- **This job has now run thirteen times with the same verdict.** It runs as the same round each time. The worker log records the first twelve as submitted (09:43Z, 13:06Z, 16:12Z, 19:45Z, 21:13Z, 21:35Z, 22:17Z and 23:18Z on 2026-12-04, and 00:07Z, 00:19Z, 00:47Z and 04:37Z on 2026-12-05). The twelfth submission's commit `64bc608a9` exists only on the job's fork branch, as the eleventh's (`da9ab5b68`), the tenth's (`c2dffc901`), the ninth's (`a800407a0`), the eighth's (`8f97d2e39`), the seventh's (`71535cb8a`), the sixth's (`28bdc737a`), the fifth's (`ca8e7efca`) and the fourth's (`8109ee9b0`) did. Yet the job was dispatched again, and the board folder still lacks this report. Each run re-verified the findings independently and reached the same verdict. Other jobs on this worker show the same loop: FIX-PKG-PerfectoidSpacesPartII~3 and FIX-PKG-LocalGaloisDeformationRingsPartII~2 were each logged as submitted several times on 2026-12-04. The repeat therefore looks like a worker or board submission problem, not a rejected verdict.
- **The board state lags main.** The fix is to record this package as ported and merged on the board, not another repair round of the copy. If these findings are raised again on this copy, the brief sends them to a human, which is the right place to retire it.
- **Do not port this copy.** It would undo main's layer ids, swapping the subjects of VS8 and VS10, and drop the later repairs.
- **One mathematical point stays open on main by design:** whether c_f is invertible for every proper fine map (R01). Any change to it is a revision of main.
- **No other roadmap is affected.** No name, id, supplier, gap or citation changed.
- **Disk.** The state disk had 13 GB free this run (99% used), below the worker's 20 GB threshold for targeted builds. This job is unaffected, because its `Suggested.lean` imports only `Mathlib`. Jobs whose Lean files import Tau Ceti modules can still be refused for disk alone, and no package edit can fix that.
