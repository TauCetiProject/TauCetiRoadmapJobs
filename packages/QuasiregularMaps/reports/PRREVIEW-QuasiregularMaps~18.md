# Review of QuasiregularMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `7bd4391`. The change removes the supplier-gap tokens from sixteen *Needs* lines and relabels the six gap paragraphs of the SobolevMapsBetweenManifolds contract as statements of what is used. I opened every SobolevMapsBetweenManifolds section those lines cite, and DifferentialGeometry 12.1, on `main`, and compared each with what the citing section uses and with the relabelled paragraph that names it; all hold. Accepted, with seven small corrections and one format note, none blocking: three in the changed text, one on the order with the other open pull request that rewrites the same lines, three in untouched text. Nothing is left for a human to decide.

## C01 — The relabelled Jacobian paragraph says `J(A) = det A` "for endomorphisms" without the condition that one orientation is used on both sides

The paragraph now reads as a statement of what SobolevMapsBetweenManifolds §6.1 gives, and its clause "and `J(A) = det A` for endomorphisms" (README line 1927) leaves out the hypothesis that §6.1 carries: "when `V = W` with one orientation". With two orientations the value is `−det A`: the identity `(ℝ², std) → (ℝ², −std)` has `J = −1` and `det = 1`, the witness the Conventions use (line 154), and the pinned Tau Ceti proves it as `Orientation.orientedJacobian_eq_neg_det_of_ne` (`TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`). "For an endomorphism with one orientation on both sides", the wording of the Conventions at line 132, makes the clause say what §6.1 supplies.

## C02 — Layer 1 names SobolevMapsBetweenManifolds §6.1 as the only provider of the linear oriented Jacobian, which the pinned Tau Ceti already has

The rewritten *Needs* lines of §1.2, §1.3 and §1.5 (lines 247, 276–277, 325) rest `J(A)` on SobolevMapsBetweenManifolds §6.1 alone. At the pin, `TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean` defines `Orientation.orientedJacobian` by the volume-form identity and proves `orientedJacobian_comp`, `orientedJacobian_neg_left`, `orientedJacobian_neg_right`, `abs_orientedJacobian` (equality with `normDet`), `abs_orientedJacobian_le` and `orientedJacobian_self`: everything Layer 1 uses. Naming these declarations on the three lines, and in the "In Lean" sentence of the contract paragraph (lines 1923–1925) for the linear part, would let Layer 1 stand on Mathlib and Tau Ceti. §6.2–§6.3 remain the providers of `J_f` for Layer 2.

## C03 — The removed token for the weak differential also stood for SobolevMapsBetweenManifolds §3.1, and no rewritten *Needs* line names §3.1 in its place

By the contract paragraph (lines 1910–1911) that token covered §4.3 and §3.1, the agreement of chartwise null sets with the null sets of `TauCeti.riemannianVolume`. The rewritten lines keep §4.3 only, while four sections use the agreement directly: §2.1 in its third bullet ("almost every" does not depend on the metric), §2.6 (the zero weak gradient is read in a chart), §2.7 (an almost-everywhere bound becomes a bound off a chartwise null set) and §2.8 (Rademacher in charts gives differentiability almost everywhere for the volume). The Conventions (lines 108–113) justify exactly this step by §3.1. No schedule changes, since SobolevMapsBetweenManifolds §4.3 itself needs §3.1; adding §3.1 to those four lines would make each complete.

## C04 — Another open pull request rewrites the same lines differently, and the description gives no order

Pull request #5316 ("Close 8 declared supplier gaps of the analysis roadmaps") changes the same lines of `TauCetiRoadmap/QuasiregularMaps/README.md`, and the two heads conflict. At its head the six paragraphs begin "What this roadmap uses:", wrapped and with a section on each clause, and the *Needs* line of §2.1 already names §3.1 (C03); its copy lacks the three mentions of PlanarQuasiconformalMaps that `main` has. So #5316 is the one to rebase after this merges, or to drop its QuasiregularMaps part. One sentence in the description saying which would settle it.

## C05 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

`IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` (line 94) and `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` (line 110) are proved under the same names, with the same hypotheses and conclusions, in `TauCeti/Analysis/Quasiregular/InnerOuter.lean`. `isACLpOn_iff_exists_hasWeakFDerivOn` (line 164) and `ae_hasLineDerivAt_of_hasWeakFDerivOn` (line 181) are `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` and `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` in `TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`. As acceptance tests these four ask an implementer for nothing. A separate pull request could name them in the module docstring as proved and keep `isQuasiregularOn_iff_isACLpOn` (line 195), which the pin does not have, stated on Tau Ceti's carriers.

## C06 — Untouched text: the items the pinned Tau Ceti realises carry no `*In Tau Ceti:*` line

At the pin, §1.1 is `LinearMap.minimalStretch` (`TauCeti/Analysis/InnerProductSpace/SingularValues/Least.lean`); §1.2 is `Orientation.outerDistortion` and `Orientation.innerDistortion` (`TauCeti/Analysis/InnerProductSpace/LinearDistortion.lean`); §1.5 has `orientedJacobian_wirtingerPartsCLM` (`TauCeti/Analysis/Complex/Wirtinger/LinearDistortion.lean`); §2.9 is `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`); §5.1 is `TauCeti.IsACLOn` and `TauCeti.IsACLpOn` (`TauCeti/Analysis/Calculus/ACL/Basic.lean`); the Euclidean form of §3.2 and §5.2 are the theorems of C05. Each item would keep its statement and gain such a line.

## C07 — Untouched text: the routes of §4.1 and §4.2 cite Heikkilä–Pankka §1, p. 1 for facts that page does not state

In §4.1 (line 821) the locator follows "the norm comparison of SobolevMapsBetweenManifolds §5.3", and in §4.2 it follows "the sign law of SobolevMapsBetweenManifolds §6.2". Page 1 of the article gives the definition with (1.1) for oriented Riemannian `n`-manifolds; it says nothing about a change of metric or of orientation. Both facts are the supplier's sections. Attaching the locator to the definition being transported, or dropping it from the two routes, would keep a reader from looking for them there.

## N01 — The six "Used from these sections:" lines are single unwrapped lines of 300–500 characters, with a capital after the colon

Lines 1908, 1914, 1920, 1927, 1934 and 1939. Wrapping them like the text around them would help; putting its section number on each clause would help more.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Used: the class (SMBM §§4.2, 4.4, 4.5) | `id_M`; `x/|x|` on `ℝⁿ∖{0}`; cover `(k−1, k+1)` of `ℝ` | identity in class for all `p`; `x/|x|` smooth off `0`, no continuous extension, so not a member on `ℝⁿ`; §4.5 glues | Pass | None |
| Used: weak differential and null sets (§§4.3, 3.1) | `|t|` on `ℝ`; `dx²` and `e^{2x}dx²` | `Df = sign t` a.e., value at `0` free; densities `1` and `eˣ`, same null sets | Pass | C03 |
| Used: the norm (§§5.1–5.3) | `|t|^{1/2}`; `g = dx²`, `g' = 4dx²` | `‖Df‖ = 1/(2|t|^{1/2})`, `L^p_loc` iff `p < 2` on both sides; `‖Df‖' = 1/2`, factor `2` | Pass | None |
| Used: the Jacobian (§§6.1–6.3) | `diag(2,1)`; `id : (ℝ²,std) → (ℝ²,−std)` | `J = normDet = 2 ≤ 4 = ‖A‖²`; `J = −1`, `det = 1`: clause needs one orientation | Pass but one clause | C01 |
| Used: chain rules (§§4.6, 3.3) | `ℝ → S¹`; `g = y²`, `f = |t|^{1/2}` | preimage of a point `ℤ`, null; `2|t|^{1/2}·sign t/(2|t|^{1/2}) = sign t = D|t|` | Pass | None |
| Used: Euclidean case (§§1.2, 7.1) | fold; `o` on `Ω`, `−o` on `E` | `Du = diag(sign x₁,1,…)`, `‖Du‖ = 1`, `J_f = sign x₁ = det Du`; second case `J_f = −det Du` | Pass | None |
| §1.2 (*Needs* changed) | `diag(2,1)`; `R = diag(−1,1)` | `q_O = 4/2 = 2`, `q_I = 2/1 = 2`; `J(R) = −1`: `q_O = ∞`, `q_I = 0`, naive ratio `−1` | Pass | C02 |
| §1.3 (*Needs* changed) | `diag(3,2,1)`; `diag(1,0)` | `q_O = 27/6 = 9/2`, `q_I = 6`; `6 ≤ 81/4`, `9/2 ≤ 36`; projection `q_O = ∞ > 0 = q_I` | Pass | None |
| §1.5 (*Needs* changed, sampled) | `a = 1`, `b = 1/2`; conjugation | `‖A‖ = 3/2`, `ℓ = 1/2`, `J = 3/4`, `q_O = (9/4)/(3/4) = 3 = (3/2)/(1/2)`; `J = −1`, `q_O = ∞` | Pass | None |
| §2.1 (*Needs* changed, sampled) | `(M,o) → (M,−o)`; `max(0,t)` | `1 ≤ K·(−1)` false for `K ≥ 1`; `1 ≤ 1·1` on `t > 0`, `0 ≤ 0` on `t < 0` | Pass | C03 |
| §2.2 (*Needs* changed) | `z²`; MRV 2.20 | `(2|z|)²/(4|z|²) = 1`, `K_O = 1`; source: `K_O = ∞` off quasiregular maps, printed p. 14 | Pass | None |
| §2.3 (*Needs* changed) | `M = ∅`; fold | ess sup `0`, `K_O = 1`, set `[1,∞)`; fold: both sets empty | Pass | None |
| §2.4 (*Needs* changed) | radial `a = 1/2`, `n = 3` | `J = |x|^{−3/2}/2`, exponent `−3/2 > −3`, `L¹_loc`; SMBM §6.3 gives `L¹_loc` at `p = n` | Pass | None |
| §2.5 (*Needs* changed, sampled) | shear, `R = 1` | `σ₁σ₂ = 1`, `σ₁ − 1/σ₁ = x²`: `σ₁ = (1+√5)/2`, `K_O = σ₁² ≈ 2.618`; unbounded on `ℝ²` | Pass | None |
| §2.6 (*Needs* changed) | two balls to two points | `Df = 0`, not constant: connectedness used; SMBM §§4.2–4.3 give class and `Df` | Pass | C03 |
| §2.7 (*Needs* changed, sampled) | `−x`, `n = 2, 3`; `(x³, y)` | `J = 1`, `q_O = 1`; `J = −1`, `q_O = ∞`; at `x = 0`: `df = diag(0,1) ≠ 0`, `J = 0` | Pass | C03 |
| §2.8 (*Needs* changed) | winding map | singular values `2,1,1`: `q_O = 8/2 = 4`, `q_I = 2/1 = 2` | Pass | C03 |
| §2.9 (*Needs* changed) | radial `a = 1/2`, `n = 3`; fold | `K_O = 1/a = 2`, `K_I = a^{−2} = 4`; fold `1 ≤ K·(−1)` false | Pass | None |
| §4.1 (*Needs* changed) | `T²`, `g' = dx² + 4dy²` | `‖dπ‖' = 2`, `J' = ρ_N = 2`, `q'_O = 4/2 = 2 ≤ (2/1)² = 4` | Pass | C07 |
| §4.2 (*Needs* changed, sampled) | reflection `(ℝⁿ,std) → (ℝⁿ,−std)` | `J = −det R = 1 = ‖R‖ⁿ`: `1`-quasiregular; SMBM §6.2 has the sign law | Pass | C07 |
| §4.3 (*Needs* changed) | `θ = R`, standard orientations | `J(id∘R) = −1`: not quasiregular; SMBM §4.6(a) is for submersions and specialises | Pass | None |
| §4.4 (*Needs* changed) | radial `a = 2` after `a = 1/2`, `ℝ³` | composite the identity, `K_O = 1 ≤ 4·2 = 8` | Pass | None |
| Headline §3.2, Euclidean (Lean 94, 110; sampled) | radial `a = 1/2`, `ℝ³` | `det = |x|^{−3/2}/2`, `K² ℓ³ = 4·|x|^{−3/2}/8`: equality; with `K¹`: `1/2 ≤ 1/4` false | Pass | C05 |
| Headline §5.2 (Lean 164, 181) | `|x|^{1/2}` on `(−1,1)` | derivative `|x|^{−1/2}/2 ∈ L^p_loc` iff `p < 2`, on both sides | Pass | C05 |
| Headline §5.3 (Lean 195) | identity; reflection | `1 ≤ K·1` both sides; `det = −1`: `1 ≤ −K` false both sides | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | SobolevMapsBetweenManifolds §6.1 | yes | yes | definition, sign under reversal; also at the Tau Ceti pin (C02) |
| §1.3 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `|J(A)| = normDet A` |
| §1.5 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A) = det A`, one orientation |
| §2.1 | SobolevMapsBetweenManifolds §4.2 | yes | yes | continuous chartwise class |
| §2.1 | SobolevMapsBetweenManifolds §4.3 | yes | yes | `Df`, unique almost everywhere |
| §2.1 | SobolevMapsBetweenManifolds §5.1 | yes | yes | tangent norms; Riemannian case a specialisation |
| §2.1 | SobolevMapsBetweenManifolds §§6.1–6.3 | yes | yes | `J_f`, Hadamard |
| §2.2 | SobolevMapsBetweenManifolds §§4.2, 4.3, 5.1, 6.2 | yes | yes | chart-measurability gives the essential supremum |
| §2.3 | SobolevMapsBetweenManifolds §§4.3, 6.2 | yes | yes | — |
| §2.4 | SobolevMapsBetweenManifolds §§6.2–6.3 | yes | yes | `L¹_loc` at `p = n` |
| §2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction, locality, glued differential |
| §2.5 | DifferentialGeometry 12.1 | yes (bold label 12.1) | yes | `Bundle.ContMDiffRiemannianMetric.restrictOpenTangentSpace` |
| §2.6 | SobolevMapsBetweenManifolds §§4.2–4.3 | yes | yes | — |
| §2.7 | SobolevMapsBetweenManifolds §§4.4, 5.1, 6.2 | yes | yes | `Df = mfderiv f`; `J_f = J(mfderiv f)` |
| §2.8 | SobolevMapsBetweenManifolds §§1.2, 4.2, 4.3 | yes | yes | chart definition and chart formula |
| §2.9 | SobolevMapsBetweenManifolds §7.1 | yes | yes | class, `Df = Du`, `J_f = det Du` |
| §4.1 | SobolevMapsBetweenManifolds §§4.5, 5.3, 6.2 | yes | yes | metric copies; comparison; `J'_f = (ρ_N/ρ_M) J_f` |
| §4.2 | SobolevMapsBetweenManifolds §6.2 | yes | yes | sign law |
| §4.3 | SobolevMapsBetweenManifolds §§3.3, 4.6(a), 6.1 | yes | yes | submersion statement specialises |
| §4.4 | SobolevMapsBetweenManifolds §§4.6(b), 6.1 | yes | yes | no bound on `dg` |

- Previous review (same head): it had no finding, so none is to be repaired. Its small corrections were each checked again against the text and the pins and stand as C01–C07 here; C07 now also covers the route of §4.2.
- Source locators checked against the text: 8. MartioRickmanVaisala1969: 2.1 (`ℓ(T)`, printed p. 7), 2.20 with (2.21)–(2.23) (printed p. 14), (2.24)–(2.25) (printed p. 15), pages read from the running heads. HeikkilaPankka2025: §1, p. 1 with (1.1); Appendix B, Proposition B.1 and Lemma B.2, p. 23.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 15, in the files named in C01, C02, C05 and C06.
- Cross-roadmap citations resolved: the 20 rows above, against SobolevMapsBetweenManifolds and DifferentialGeometry on `main`; this pull request changes neither folder.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. No gap token and no "must provide" remains in the README. The nineteen files changed outside the folder all lie in the fifteen other folders that are this pull request's own.
- Elaboration of `TauCetiRoadmap/QuasiregularMaps/Suggested.lean` (unchanged since the merge base): five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195), nothing else. The file has no `variable` block; the ten elaborated signatures lose no binder.
- Record and text: no layer, heading, item or Lean declaration is removed, retitled or renumbered. The description's row for this folder and its sentences "Lean files change in docstrings only" and "No section id and no `*Needs:*` id is renumbered" agree with the head.

Downstream use: not repeated; this is a review of a change that adds no statement.

Overlap check: read SobolevMapsBetweenManifolds (Conventions, §§1.2, 3.1, 3.3, 4.2–4.6, 5.1–5.3, 6.1–6.3, 7.1), DifferentialGeometry 12.1, and the copy of this README at the head of #5316; PlanarQuasiconformalMaps and TeichmullerGeometry are not touched by the change. The class, weak differential, norm and Jacobian of a map: owner SobolevMapsBetweenManifolds, cited here. The linear oriented Jacobian: at the Tau Ceti pin, restated by SobolevMapsBetweenManifolds §6.1 (C02). Nothing else shared.

Source independence: changed passages only. 22 passages compared (16 *Needs* lines, which hold citations only, and the 6 relabelled paragraphs) with 2 sources (HeikkilaPankka2025 §1, p. 1; MartioRickmanVaisala1969 2.20) and with the supplier's own wording: none shared beyond formulas. Largest share MartioRickmanVaisala1969. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Not verifiable

- Rickman1993, Ch. I, cited in the routes of §§2.4–2.7 and 4.3–4.4, and Ahlfors2006, Ch. I, cited by the sampled §1.5: settled as uncertified, cited by locator only.
- The sampled §§3.1, 3.2, 3.4, 6.1, 6.3, 7.1, 7.2 and 7.7 lie in text the change neither touches nor affects; only their locators into Martio–Rickman–Väisälä and Heikkilä–Pankka were opened, and these match.

## Source issues

- none

## For the human reviewers

- none
