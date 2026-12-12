# Review of ReductiveGroups (pull request #4396 at e24b4c3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1614 changed lines since `2c00ae5`. I checked that this head repairs the previous review's one finding (§9D.4 no longer waits for §9D.5: the centre of multiplicative type, the semisimple derived group and the simply connected and adjoint forms now close §9D.5, after the maximal tori and the étale-local splitting), reread §§9D.1–9D.8 against Conrad's text, checked the sampled locators, resolved the supplier citations of the changed sections, and ran the dependency check and the elaboration. No finding remains. There are three small corrections, all in text this pull request did not write, and one format note; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: §9D.5 calls the determinant of the Lie algebra of the universal Borel relatively ample, and it is its dual that is ample

§9D.5 (line 5684) says "the Borel scheme carries the relatively ample determinant line bundle of the Lie algebra of its universal Borel subgroup". The sentence stands word for word on main, and this pull request only moves it under the new heading. Conrad, *Reductive Group Schemes*, Theorem 5.2.11 (3), p. 158 (conrad-rgs lines 6599–6603), gives the ample bundle as the dual `det(Lie(B))*`. For `SL₂` the Borel scheme is `ℙ¹`, the quotient of the trivial bundle `sl₂ ⊗ O` by `Lie(B)` is the tangent bundle `O(2)`, so `det Lie(B) = O(−2)`, which is not ample, while its dual `O(2)` is. An implementer who takes the sentence literally states a false ampleness. In a separate pull request, write "the dual of the determinant line bundle of the Lie algebra".

## C02 — Untouched text: three citations of ModularCurves still use ids its headings no longer carry

This head writes ModularCurves §0.2 in §4.2 and §0.5 in §9D.8, as the previous review asked. The same retired ids remain in text this pull request did not write: §0E in the opening overview (line 106) and in Layer 0's *Base change and descent* (line 1358, whose own *Needs:* line already says §0.5), and §0B in the overview (line 120). On main, ModularCurves has §0.2 *Finite locally free group schemes and Cartier duality* and §0.5 *Effective descent and spreading out*, and no §0B or §0E. A separate pull request can write §0.5 for §0E and §0.2 for §0B.

## C03 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which exists neither on main nor in an open pull request

The paragraph at line 6987 names "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3". No roadmap of that name is on main or in any open pull request, and this pull request did not write the sentence. In a separate pull request the clause can be dropped.

## N01 — The simply connected central cover over a base has no locator in §9D.5

The source paragraph that now closes §9D.5 cites Theorems 3.3.4, 5.3.1, 3.2.6, 5.2.11 and 6.1.16–6.1.17; the simply connected central cover of a semisimple group over a base, which the new *Needs:* line derives from §9D.3, is Conrad's Exercise 6.5.2, p. 235. Adding that locator would be welcome.

## Previous findings

- R01 (§9D.4's structure theorems depended on §9D.5, which needed §9D.4): repaired. §9D.4 now ends "Construct the relative center and derived subgroup of a reductive `S`-group `G` as fppf subgroup sheaves (the centralizer of `G` and the sheafification of `S′ ↦ [G(S′), G(S′)]`)" and its *Needs:* line names neither §9D.1 nor §9D.5. §9D.5 closes with "Prove the derived subgroup semisimple and the center of multiplicative type …" and needs §§9D.1–9D.4. §9D.3 needs neither §9D.4 nor §9D.5: its split groups over a base are §8.1's. §9D.2's closing sentence now refers to §9D.5 alone.
- C01 (locators of §9D.5 standing in §9D.4): repaired. §9D.4 keeps Definition 3.1.1, p. 81; the other four locators stand at the end of §9D.5.
- C02 (ModularCurves §0E in §9D.8): repaired in §9D.8 (§0.5) and in §4.2 (§0.2). The occurrences in untouched text are C02 above.
- C03 (#3027 gives §§7a.1–7a.3 and §9D.1 other subjects): the description now says so, with the rule for the second to merge. A trial merge of the two heads gives one conflict hunk in this README, in Layer 7a's Dependencies, as the description says.
- C04 (the description's sentence on #4355): repaired; the sentence is gone.
- C05 (QuadraticFormsOverABase): not repaired; the text is untouched. Written again as C03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9D.4 centre as the centralizer sheaf, base change | `SL₂/ℤ → 𝔽₂`; `GL₂` | `Z = μ₂`, over `𝔽₂` it is `𝔽₂[u]/(u²)`, still the centralizer of `SL₂/𝔽₂`; `Z(GL₂) = 𝔾_m` | holds; the functor is defined on all `S′`, so pullback is restriction | none |
| §9D.4 derived group as sheafified commutators | `GL₂`; a torus `T`; residue field `𝔽₂` | `[GL₂, GL₂]` sheafifies to `SL₂`, quotient `𝔾_m` by `det`; `[T,T] = 1`; `SL₂(𝔽₂) = S₃` not perfect, perfect after an étale cover | agrees with conrad-rgs 5.3.1 (lines 6685–6691), which states this sheaf | none |
| §9D.5 centre of multiplicative type | `SL₂/ℤ`, proof of conrad-rgs 3.3.4 | `Z = ker α`, `α(t) = t²`: `μ₂ = D(ℤ/2)`; proof passes fppf-locally to a split maximal torus (lines 4076–4080) | needs §9D.5's tori; now placed there | none |
| §9D.5 derived group semisimple | `GL₂`, proof of conrad-rgs 5.3.1 | `D = SL₂`, `G/D = 𝔾_m`; proof descends to a split triple and its cell `U⁻ × T × U⁺` (lines 6692–6703) | needs the étale-local splitting; now placed after it | none |
| §9D.5 simply connected and adjoint forms | `SL₂ → PGL₂` over `ℤ`; conrad-rgs Ex. 6.5.2 | kernel `μ₂`, not smooth over `𝔽₂`; the cover rests on the existence and isomorphism theorems | needs §9D.3, which the *Needs:* line now lists | N01 |
| §9D.5 smoothness of the centre "only where it holds" | `SL_p` in characteristic `p` | centre `μ_p = Spec k[u]/(u^p)`: tangent dimension 1, dimension 0 | holds | none |
| §9D.5 ample bundle on the Borel scheme | `SL₂`, `Bor = ℙ¹` | `(sl₂ ⊗ O)/Lie(B) = O(2)`, so `det Lie(B) = O(−2)`; dual `O(2)` ample | sentence of main lacks "dual" | C01 |
| §9D.3 order against §§9D.4–9D.5 | §8.1's split data | §8.1 defines split reductive groups over a nonempty affine base itself; conrad-rgs 5.1.1 p. 136 | no cycle: 9D.1 → 9D.2, 9D.3, 9D.4 → 9D.5 → 9D.6–9D.8 | none |
| §9D.8, §4.2 ModularCurves ids | ModularCurves Layer 0 on main | §0.2 Cartier duality, §0.5 effective descent present | resolved | none |
| §3.1 monomorphism ⇔ closed immersion | Frobenius of `𝔾_a`; `μ_p → 𝔾_m` | kernel `α_p ≠ 1`, `t ↦ t^p` not onto: neither; `k[t^{±1}] → k[t]/(t^p − 1)` onto, kernel trivial: both | holds; milne 5.34 p. 107 | none |
| §3.4 Takeuchi order isomorphism | `μ_p ⊂ μ_{p²}`; `S₃ ⊃ ⟨(12)⟩` | `(t^p − 1) ↔ k[t^p]`; coinvariants of dimension 3, no normal subgroup of order 2 | holds; takeuchi 3.1 p. 253, 4.3 p. 261 | none |
| §6.2 characteristic-zero criterion | `ℤ/p` in characteristic `p` | `G° = 1` reductive, `k[u]/(u^p)` indecomposable of length `p` | characteristic 0 needed; milne 22.42 p. 477 | none |
| §6.3 Nagata | `μ_p`, `𝔾_m`, `SL₂` in characteristic `p` | `μ_p` linearly reductive, not smooth; `𝔾_m` both; `SL₂` neither | smooth connected hypotheses needed; milne 12.54 p. 248 | none |
| §7.4 Bruhat decomposition | `SL₂(𝔽₃)`, `GL₂(𝔽₂)` | `|B| + |BwB| = 6 + 18 = 24`; `2 + 4 = 6` | holds; milne 21.45 p. 438 | none |
| §1.1 invariants (untouched) | `μ_p/𝔽_p` on the weight-one line | `t − 1 = u ≠ 0` in `𝔽_p[u]/(u^p)`: invariants 0 although every field point acts trivially | holds; jantzen-1985 §2.10 p. 41 | none |
| §8.1 split data (untouched) | `SL₂/ℤ → 𝔽₂`; `GL(R ⊕ L)` | centre of length 2, dimension 3; root spaces `L`, `L∨` not free | holds; conrad-rgs 5.1.1 p. 136 | none |
| §8.2 pinnings (untouched) | `x_α(2t)` over `ℚ` and `𝔽₂` | tangent `2E₁₂`; over `𝔽₂` it is 0, no generator | holds; conrad-rgs 6.1.1 p. 186 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | SchemeAndStackFoundations §§1.13–1.15 | yes, main | yes: group algebraic spaces, groupoids, torsors | |
| §3.3, §3.5 | ModularCurves §0.5 | yes, main | yes: effective faithfully flat descent | |
| §4.2 | ModularCurves §0.2 | yes, main | yes: finite locally free group schemes and Cartier duality | repaired id |
| §7a.2 | SchemeAndStackFoundations §0.7 | yes, main | yes: dimension theory over a field | |
| §9D.1 | SchemeAndStackFoundations §0.9 | yes, main | yes: limits, Noetherian approximation | |
| §9D.2 | EtaleCohomologyFoundations F.0.1, F.0.2 | yes, main | yes: étale module sheaves; fundamental groupoid and monodromy equivalence | |
| §9D.4 | SchemeAndStackFoundations §1.1; ModularCurves §0.5 | yes, main | yes: descent of sheaves; effective descent | |
| §9D.5 | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes, main | yes: torsors, twisting; effective affine descent | |
| §9D.6 | SchemeAndStackFoundations §0.9 | yes, main | yes: spreading out | |
| §9D.7 | SchemeAndStackFoundations §1.1 | yes, main | yes: descent and gluing | |
| §9D.8 | SchemeAndStackFoundations §§1.1, 1.13–1.16; ModularCurves §0.5 | yes, main | yes | repaired id |
| Layer 9D Dependencies | the same sections | yes, main | yes | |

- Source locators checked in the text: 52 (milne 37 in the sampled sections, all on the cited printed pages, markers running 12 ahead; conrad-rgs 10; takeuchi 2; jantzen-1985 3).
- Record: the base README's 25 layers all stand with their titles. Every clause of the former bullet on relative reductive groups is at this head, in §9D.4 or at the end of §9D.5; the note on former numbering still maps that bullet to §§9D.1–9D.2 and 9D.4–9D.8.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups and RootSystems (main); the open lists name only GroupSchemesOverABase at stacked heads. Shared object: groups of multiplicative type over a base, here in §§9D.1–9D.2 and in GroupSchemesOverABase's opening layers, a boundary that predates this change; the relative reductive theory is owned here. Ids added twice: #3027 (§§7a.1–7a.3, §9D.1), which the description states; trial merges with the heads of #3027 and #2450 conflict in this README.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the five roadmap folders the pull request names as its own, the diff against main is empty.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` gives 13 `sorry` warnings and nothing else; the file is unchanged since `2c00ae5`, the ten headline names the README gives are declared in it, and the worker's elaborated signatures show no lost binder.
- The pull request's text: the entry for this folder agrees with the head (§9D.4 and §9D.5 as divided, §9D.5's need of §9D.3, ModularCurves §0.2 and §0.5, the collision with #3027).
- Downstream use: not run, since this is a review of a change; a citation of Layer 9D still reaches every section.

Source independence: changed passages only; 6 passages compared with 2 sources (conrad-rgs, milne), none shared beyond statements the mathematics forces (the longest run, the definition of the commutator subfunctor, is a formula). Largest share milne, with more than 110 citations of the form "Milne, …". Contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 9D is the relative theory of reductive group schemes of Conrad's *Reductive Group Schemes* (after SGA 3), which GroupSchemesOverABase builds on; Layers 7a–7f carry Lang's theorem and the Harish-Chandra functors of Dudas–Michel's lectures. This rests on the README's references and GroupSchemesOverABase's text.

## Not verifiable

- Kohls's proof of Nagata's theorem, cited by §6.3, is settled as uncertified and was not read.
- The locators of Jantzen's 1985 preprint in §1.1 other than §2.10, p. 41, and §3.9, p. 60: the extraction does not show the section heads, so §2.8 and §§4.2–4.16 were not matched to their pages.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says that in characteristic `p` a group is linearly reductive iff its identity component is a torus and `p` does not divide the index; it should be "of multiplicative type", since the connected `μ_p` is linearly reductive and not a torus; affects nothing.

## For the human reviewers

- none
