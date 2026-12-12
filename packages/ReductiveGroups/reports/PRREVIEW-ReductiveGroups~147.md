# Review of ReductiveGroups (pull request #4396 at 22ad5d2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1607 changed lines since `2c00ae5`. I compared the seven divided layers (3, 4, 6, 6A, 7, 7a, 9D) word by word with the merge base, checked every new *Needs:* paragraph against its section and its sources, checked the seeded sample's locators in the sources, resolved the supplier citations, and ran the dependency check and the elaboration. Every statement, route, source and Check moves intact. One finding (P2): §9D.4's centre, derived-group and simply-connected/adjoint statements depend on the maximal tori and étale-local splitting that the split puts in §9D.5, but §9D.4's new *Needs:* line omits them, while §9D.5 needs §9D.4. There are five small corrections and no format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §9D.4's structure theorems over a base depend on §9D.5's maximal tori and étale-local splitting, which its new *Needs:* line omits, while §9D.5 needs §9D.4

The split exists so that a section can be assigned on its *Needs:* line alone. As written, an implementer given §9D.4 once §9D.1 is done cannot prove its targets, and §9D.4 and §9D.5 each wait for the other. In the base text both sat in one bullet with one *Needs:* line, so this question of order did not arise.

How I know: §9D.4 (lines 5667–5673) asks to "prove the derived subgroup semisimple and the center of multiplicative type" and to construct the simply connected and adjoint forms. Its locators are Conrad, *Reductive Group Schemes*, Theorems 3.3.4 and 5.3.1. Conrad's proofs of these depend on §9D.5's results, and the cover depends on §9D.3:
- The proof of Theorem 3.3.4 (p. 98, conrad-rgs lines 4076–4080) first passes fppf-locally to a split maximal torus. It then identifies `G/N_G(T)` with the scheme of maximal tori of Theorem 3.2.6, whose étale-local sections are Corollary 3.2.7 (conrad-rgs lines 3938–3945).
- The proof of Theorem 5.3.1 (p. 160, conrad-rgs lines 6692–6703) uses étale descent to reach a split triple and its open cell `U⁻ × T × U⁺`.
- The simply connected central cover over a base is Exercise 6.5.2 (p. 235, conrad-rgs lines 9761–9770), which rests on the Existence and Isomorphism Theorems.

The first two inputs are §9D.5's (the scheme of maximal tori, root subgroups after an étale splitting cover, étale-local splitting), and the third is §9D.3. §9D.2 says the same: its theory "supplies the centre of multiplicative type, the scheme of maximal tori, the étale-local splitting … of §§9D.4–9D.5" (line 5621). Yet §9D.4's *Needs:* (line 5681) lists only "§9D.1 for the centre of multiplicative type", and §9D.5's *Needs:* (line 5709) lists §9D.4, whose reductive predicate it uses.

The smallest repair would move the clause proving the derived subgroup semisimple and the centre of multiplicative type, and the sentence on central isogenies and the simply connected and adjoint forms, with the locators of Theorems 3.3.4 and 5.3.1, from §9D.4 to the end of §9D.5. §9D.5 already proves the centre and the derived group representable. §9D.3 and §9D.2's splitting would then join §9D.5's *Needs:* line, and §9D.4 would keep the predicates, the centre and derived subgroup as functors, and their base change. Any other division works too, provided these three statements come after the maximal tori and the splitting.

## C01 — The locators for §9D.5's statements stand in §9D.4

The parenthetical after §9D.4 (lines 5675–5679) cites Theorems 3.2.6 and 5.2.11, pp. 94–95 and 157–158, "for the schemes of maximal tori and of Borels". Those statements are now §9D.5's, and §9D.5 has no locator for them. The parenthetical also repeats §9D.3's Theorems 6.1.16–6.1.17. A reader of §9D.5 finds no source there. The fix is to move that clause into §9D.5; the repair of R01 can carry the whole parenthetical with it.

## C02 — §9D.8 cites ModularCurves as §0E in its text and as §0.5 in its new *Needs:* line for the same descent operations, and only §0.5 exists

Line 5751 consumes "ModularCurves §0E" for "the sheaf, torsor, twisting and effective affine descent operations". The new *Needs:* paragraph (line 5757) cites ModularCurves §0.5 for the same operations. On main, ModularCurves numbers Layer 0 as §§0.1–0.10, with §0.5 *Effective descent and spreading out*, and has no §0E. Writing §0.5 at line 5751 would make the two agree. The same retired ids also appear in text this pull request did not write, and a separate pull request can fix them: §0E at lines 106 and 1358, and §0B, now ModularCurves §0.2 *Finite locally free group schemes and Cartier duality*, at lines 120 and 2359.

## C03 — #3027 gives §§7a.1–7a.3 and §9D.1 of this README other subjects

At its head, #3027 adds four sections to this README and cites them from its other sections:
- **7a.1 Rational Borel pairs and the rational Bruhat decomposition**
- **7a.2 Rational maximal tori**
- **7a.3 The Lang map as a finite étale torsor**
- `### 9D.1 Unitary groups of Hermitian spaces`

This pull request gives the same four ids to the q-Frobenius setup, Lang's theorem, fixed-coset lifting and groups of multiplicative type over a base. The two heads conflict in this README. Whichever of the two merges second renumbers its additions and its citations. #4628 and #4629 carry this pull request's sections unchanged, so they do not compete for these ids.

## C04 — The description's first sentence presents #4355 as not yet merged

"Stacked on #4355, whose commits are included; the rest is new." #4355 is on main (commit `ff9cde3`, an ancestor of the merge base `2c00ae5`), and this head has merged main. The diff against main therefore holds only this pull request's own changes, and a reader of the sentence looks for a dependency that no longer exists. Suggested wording: "#4355 has merged; the change against main is this pull request's own."

## C05 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which exists neither on main nor in an open pull request

The paragraph at line 6980 names "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3". No roadmap of that name is on main or in any open pull request. This pull request did not write the sentence. In a separate pull request, the clause can be dropped, or replaced by the roadmap on main that states the half-discriminant and the orthogonal group scheme of a form on `Rⁿ`.

## Previous findings

The previous report (of #2450 at `3c18bfc`) had no finding. It had one small correction and one format note.

- C01 (QuadraticFormsOverABase): not repaired; line 6980 is untouched by this pull request. Written again as C05.
- N01 (the third input of §3A.8's reduction): does not apply. §3A.8 is #2450's addition and does not exist at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 monomorphism ⇔ closed immersion | Frobenius of `𝔾_a`, char `p`; `μ_p → GL₁` | `t ↦ t^p` not onto, kernel `α_p`: neither. `k[t^{±1}] → k[t]/(t^p−1)` onto, kernel 1: both | holds; milne 5.34 p.107, 3.31 p.73, 3.34–3.35 p.75 | none |
| §3.2 `Lie(ker f) = ker df` | Frobenius of `𝔾_a` | `Lie(α_p) = k`, `df = 0`, `ker df = k`; `dim α_p = 0 < 1`, not smooth | holds; milne 10.14 p.190 gives left exactness of Lie | none |
| §3.3 headline `isIso_coinvariantsQuotient_of_isNormal` | `μ_p ⊂ μ_{p²}`; `N = G`; `N = 1` | coinvariants `k[t^p]`; basis `1,…,t^{p−1}`, rank `p`; `s^p = 1` gives `μ_p`; `k`; `O(G)` | holds; milne 5.13–5.14, 5.18, 5.21, 5.25, pp.101–105 | none |
| §3.4 the two Takeuchi headlines | constant `S₃` with `⟨(12)⟩`; `μ_p ⊂ μ_{p²}` | 3-dimensional coinvariants, no normal subgroup of order 2: not Hopf; `(t^p−1) ↔ k[t^p]` | holds; takeuchi Thm 3.1 p.253, Thm 4.3 p.261 | none |
| §3.5 `G°`, `π₀(G)` | `μ₃/ℚ`; `αₚ × ℤ/2` | `ℚ[t]/(t³−1) = ℚ × ℚ(ζ₃)`: 2 components, 3 geometric points, `deg π₀ = 3`; `G° = αₚ`, `deg π₀ = 2` | holds; milne 1.34 p.16, 2.37–2.38 pp.51–52, 5.58 p.114 | none |
| §4.1 Jordan decomposition | `[[2,1],[0,2]]` over `ℚ` | `g_s = 2I`, `g_u = [[1,1/2],[0,1]]`, commuting, product `g` | holds; milne 9.11 p.168, 9.17–9.18 p.170, 9.19–9.21 p.171 | none |
| §4.3 tori, smoothness of `D(M)` | `𝔾_m` pairing; `D(ℤ/p)` in char `p` | `t^a ∘ t^b = t^{ab}`; `k[u]/(u^p)`: tangent dimension 1 > 0, not smooth | holds; milne 12.5 p.232, 12.14 p.236, §12g p.239 | none |
| §6.1 `G = R(G)·G_der`, central isogeny | `GL_n` | `R = 𝔾_m`, `G_der = SL_n`, kernel of `(t,g) ↦ tg` is `{(ζ, ζ⁻¹)} ≅ μ_n`, central | holds; milne 6.44/6.46 p.135, 19.1–19.13 pp.397–400, 17.62 p.372 | none |
| §6.2 headline `linearlyReductive_iff_reductive_identityComponent` | `O₂/ℂ`; constant `ℤ/p`, char `p` | `O₂° ≅ 𝔾_m` reductive ⇒ linearly reductive; `ℤ/p`: `G° = 1` but `k[u]/(u^p)` indecomposable | char 0 needed; milne 22.42 p.477, 22.43 p.478 | none |
| §6.3 headline `linearlyReductive_iff_torus` | `μ_p`, `ℤ/ℓ`, `𝔾_m`, `SL₂` in char `p` | `μ_p` linearly reductive, not smooth; `ℤ/ℓ` disconnected; `𝔾_m` both; `SL₂` neither | hypotheses needed; milne 12.54 p.248, 12.56 p.249 | none |
| §6A.4 headline `exists_levi_complement` | `U = 1`; `G = 𝔾_a`; `𝔾_a ⋊ 𝔾_m` | `J = 0`; `J` augmentation, `k → k` bijective, `J = 0` fails; complements `{(a(1−t), t)} ↔ a ∈ k` | holds; mcninch §3.1 p.6, (3.2.1) p.7 | none |
| §7.1 headline `exists_conjugate_eq_of_isMaximalTorus` | Borels of `SL₂`; `ℝ`: diagonal vs `SO₂` | `w[[a,b],[0,d]]w⁻¹ = [[d,0],[−b,a]]`; unbounded vs compact real points: not conjugate over `ℝ` | holds; milne 17.6 p.353, 17.9–17.10 p.354, 16.33 p.335 | none |
| §7.2 root datum | `SL₂`, `PGL₂` | `α(diag(t,t⁻¹)) = t²`, `⟨α, α∨⟩ = 2`; in `PGL₂`, `α` generates `X*` | holds; milne 21.11 p.428, 21.12 p.430, 21.32 p.434, 21.37 p.435 | none |
| §7.3 headline `exists_levi_complement_of_isParabolic` | Borel of `GL₂` | `(I+aE₁₂)diag(s,t)(I−aE₁₂) = [[s, a(t−s)],[0,t]]`: free for `s ≠ t` | holds; milne 17.15–17.16 p.356, 7.18 p.143; conrad-feng H.1.1–H.1.2 p.238, 12.3.1 p.127 | none |
| §7.4 headline `exists_titsSystem_of_isBorel` | `SL₂(𝔽₃)`, `GL₂(𝔽₂)` | `6 + 18 = 24`; `2 + 4 = 6` | holds; milne 21.45 p.438, 21.47 p.439, 21.73 p.447, 21.75 p.448 | none |
| §7a.2 headline `lang_surjective` | `𝔾_m/𝔽₃`; `𝔾_a/𝔽₂`, `θ ∈ 𝔽₄` | `x⁻¹x³ = x²`, `i ∈ 𝔽₉ ↦ −1`, missed on `{±1}`; `θ² − θ = 1` | holds | none |
| §7a.3 fixed-coset lifting | `SL₂` over `F_q`, `B⁺` | `q(q²−1)/(q(q−1)) = q + 1 = |ℙ¹(F_q)|` | holds | none |
| §9D.4 centre of multiplicative type | `SL₂/ℤ`; conrad-rgs 3.3.4 proof | split `T`: `Z = ker α`, `α(t) = t²`, `= μ₂ = D(ℤ/2)`; split `T` exists only fppf-locally (Cor. 3.2.7) | needs §9D.5 | R01 |
| §9D.4 derived group semisimple | `GL₂/ℤ`; conrad-rgs 5.3.1 proof | `D(G) = SL₂`, `G/D(G) = 𝔾_m` by `det`; proof descends to split triple, cell `U⁻ × T × U⁺` | needs §9D.5 | R01 |
| §9D.4 simply connected and adjoint forms | `SL₂ → PGL₂` over `ℤ`; conrad-rgs Ex. 6.5.2 p.235 | kernel `μ₂`; cover over `S` built from existence and isomorphism theorems | needs §9D.3 | R01 |
| §9D.5 locators | parenthetical, lines 5675–5679 | 3.2.6 p.94, 5.2.11 p.157 state §9D.5's results; written in §9D.4 | misplaced | C01 |
| §9D.8 ModularCurves citation | ModularCurves Layer 0 on main | §0.5 *Effective descent and spreading out* present; no §0E | stale id | C02 |
| §1.1 invariants (untouched) | `μ_p/𝔽_p`, weight-one line | `t = 1 + u`, `u ≠ 0` in `𝔽_p[u]/(u^p)`: invariants 0, field points act trivially | holds | none |
| §8.1 split data (untouched) | `SL₂/ℤ → 𝔽₂` | centre `𝔽₂[u]/(u²)`, length 2, nonsmooth; dimension 3 | holds | none |
| Headlines of Layers 3A and 11 (file unchanged) | `n = 2`; type `A₁`; `μ₃` on `𝔸¹/ℝ` | `π₁` of unordered pairs `= ℤ = B₂`; `ℂ*/±1 ≅ ℂ*`, Artin group `ℤ`; orbit `{(t−1),(t²+t+1)}` closed | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | SchemeAndStackFoundations §§1.13–1.15 | yes, main | yes: group algebraic spaces, groupoids, torsors | |
| §3.3 | ModularCurves §0.5 | yes, main | yes: affine faithfully flat descent | |
| §3.5 | ModularCurves §0.5 | yes, main | yes: descent along a field extension | |
| §7a.2 | SchemeAndStackFoundations §0.7 | yes, main | yes: fibre-dimension semicontinuity and formula | |
| §9D.1 | SchemeAndStackFoundations §0.9 | yes, main | yes: limits, Noetherian approximation | |
| §9D.2 | EtaleCohomologyFoundations F.0.1 | yes, main | yes: étale module sheaves, stalks | |
| §9D.2 | EtaleCohomologyFoundations §F.0.2 | yes, main | yes: étale fundamental groupoid, `lisseMonodromyEquiv` | |
| §9D.4 | SchemeAndStackFoundations §1.1; ModularCurves §0.5 | yes, main | yes: descent of sheaves; effective descent | |
| §9D.5 | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes, main | yes: torsors, twisting; effective affine descent | |
| §9D.6 | SchemeAndStackFoundations §0.9 | yes, main | yes: finite-presentation spreading out | |
| §9D.7 | SchemeAndStackFoundations §1.1 | yes, main | yes: gluing along open covers | |
| §9D.8 | SchemeAndStackFoundations §§1.1, 1.13–1.16; ModularCurves §0.5 | yes, main | yes | text writes §0E (C02) |
| Layer 3, 9D Dependencies | the same sections, and EtaleCohomologyFoundations F.0.1–F.0.2 | yes, main | yes | |

- Source locators checked in the text: 84 (milne 60, conrad-rgs 16, conrad-feng 4, takeuchi 2, mcninch 2). Milne's page markers run 12 ahead of the printed pages; the other sources' markers match their printed pages. All agree with the README.
- Library declarations opened at the pinned Tau Ceti: `faithfullyFlat_imageι`, `faithfullyFlatDescentMulEquiv`, `finite_fixedSubgroup_frobeniusPoints`, `fullyFaithfulSchemeFunctor`, `isShortExact_mapDomainBialgHom_iff`, `existsUnique_dynkinType`, `nonempty_equiv_of_hasCartanType`, `multiplicativeTypeAffineGroupSchemeProperty`: all present.
- Record: the base README has 25 layers, and this head removes or retitles none. A word-level diff of Layers 3, 4, 6, 6A, 7, 7a and 9D against `2c00ae5` finds only these differences: the 27 headings, the *Needs:* paragraphs, internal cross-references, the reworded clause on nonreduced sources in §3.1, Layer 6A's opening statement moved into §6A.4, and Layer 7a's setup moved into §7a.1. Other roadmaps cite the old bullets and items (GroupSchemesOverABase, PurityForFlatCohomology, ElementarySubgroupsOfChevalleyGroups, AdmissiblePairsAndPadicHodgeStructures), and they still resolve through the note on former numbering.
- New needs that the description lists (§3.1 on Layer 0, §3.3 on §3.1, §6A.4 on Layer 2, §7.3 on Layer 3, §9D.3 on Layer 6) are each present and justified by the section's text. §6.3's line no longer repeats Layer 3, which it reaches through Layer 5.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups and RootSystems (main). The open lists name only GroupSchemesOverABase, through stacked heads that do not change its scope. Shared object: groups of multiplicative type over a base, stated here in §§9D.1–9D.2 over affine bases and in GroupSchemesOverABase Layers 1–3 over any base. That boundary, which GroupSchemesOverABase's own scope records, predates this change. The relative reductive theory is owned here, as GroupSchemesOverABase states. ChevalleyGroups and RootSystems share nothing with the change. Ids added twice: #3027 (C03). #2450 and #3027 conflict with this head in this README; #4628 and #4629 contain it.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the five roadmap folders the pull request names as its own, the diff against main is empty.
- Automatic checks: the worker's run passed every check. Elaboration of `Suggested.lean` gives 13 `sorry` warnings and nothing else. The file is unchanged since `2c00ae5`, so there was nothing new to probe with one tactic, and its elaborated signatures are the worker's, with no lost binder.
- Downstream use: not run, since this is a review of a change; the consumers that cite Layer 9D (GroupSchemesOverABase, ChevalleyGroups) still reach every section through the layer citation.

Source independence: changed passages only; 9 passages compared with 4 sources (milne, conrad-rgs, conrad-feng, takeuchi), none shared beyond statements the mathematics forces. The longest shared run, eight words of hypotheses in §9D.2 against Corollary B.3.6, is forced by the statement. Largest share milne, with 113 citations of the form "Milne, …"; the next is Conrad's two texts together, with 35. Contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 9D is the relative theory of reductive group schemes in Conrad's *Reductive Group Schemes* (after SGA 3), which GroupSchemesOverABase Layers 6–7 build on. Layers 7a–7f carry Lang's theorem and the Harish-Chandra functors of Dudas–Michel's lectures on finite reductive groups. This rests on the README's references and GroupSchemesOverABase's scope.

## Not verifiable

- Kohls's proof of Nagata's theorem, cited by §6.3, is settled as uncertified. I did not check whether its route uses Layer 3 directly; §6.3 reaches Layer 3 through Layer 5 in any case.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, which keeps edits to other roadmaps from slipping in unreviewed, flagged the four other roadmap folders this pull request also changes (EllipticCurves, QuadraticFormInvariants, VonNeumannAlgebras, ZerosOfLFunctions), but those folders belong to this pull request and each has a review of its own.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says that in characteristic `p` a group is linearly reductive iff its identity component is a torus and `p` does not divide the index; it should be "of multiplicative type", since the connected `μ_p` is linearly reductive and not a torus; affects nothing.

## For the human reviewers

- none
