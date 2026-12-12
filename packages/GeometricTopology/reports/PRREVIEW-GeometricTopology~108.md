# Review of GeometricTopology (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 177 changed lines since `2c00ae5`. The two new units of Layer 3 (3.12, the weak contractibility of `Diff(D², ∂D²)` with the straightening of compact families at the boundary, and 3.13, the subgroups `Diff(M, P; s)`) were recomputed step by step, the corrected Tau Ceti names and file paths were opened at the pin, and the description was read against the head; no finding remains, so the folder is accepted. One small correction (on untouched text) and three format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: Scope and ownership, the Kirby–Siebenmann paragraph (line 10836), sends FourManifolds' `gap:tangent-microbundle-stable-classifier` to a Part II that declines it

The paragraph says that GeometricTopology, Part II is "where FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is addressed". The open GeometricTopologyPartII lists "the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison" as "not here" in its table of this roadmap's deferrals (its README, line 1728), and FourManifolds still uses the token (its README, lines 1192, 1270, 1315). So the statement has no owner that accepts it, and the gap, which the roadmap already had on `main`, stands.

A separate pull request would either state the stable tangent microbundle of a topological manifold and its classifying map here, as a new section at the end of Layer 11 next to the PL structures, and have FourManifolds cite it, or say that these lie outside this roadmap and outside Part II. This change did not write the paragraph.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

The title "The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small". A flat function is one whose derivatives all vanish at a point, and the failing plain cutoff is already flat at `ε/2` and at `ε`. "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items their *Needs:* lines do not list

The Checks of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`; those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them in the two *Needs:* lines (1608 and 1657), marked as used by the Checks only, would complete those lines.

## N03 — Untouched text: in 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

"DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3": the restriction fibration is this roadmap's 3.3. "of Layer 3.3 above" would remove the doubt.

## Previous findings

- The previous report, of `a493cbc`, had no finding (no R01).
- Its C01 (the description said "the plain cutoff is not monotone") — repaired: the description now reads "with a plain cutoff the interpolated map is not monotone in `t`", which is what the fourth Check of 3.12 computes.
- Its C02 (the Kirby–Siebenmann paragraph and the inherited gap) — not repaired; it lies in text this pull request did not write and is C01 above.
- Its C03 (Layer 3 Examples said `Suggested.lean` states Cerf's theorem) — repaired: lines 1682–1684 now read "Smale's and Watanabe's, stated in `Suggested.lean`, and Cerf's, derived from Smale's by `TauCeti.SmaleConjecture.cerfTheorem`"; the file declares `smale_conjecture` and `watanabe_theorem`, and the pin has `SmaleConjecture.cerfTheorem` in `Geometry/Diffeomorphism/Cerf.lean`.
- Its C04 (two Tau Ceti names absent from the pin) — repaired: §9.1 and the supplier contracts name `TauCeti.rank_fundamentalGroup_handlebody` (`LowDimTopology/Handlebody/FundamentalGroup.lean`, the rank equals `g`), and §6.2.1 and the contracts name `TauCeti.Analysis.Matrix.Hermitian.Signature.Basic`, which holds `Matrix.IsHermitian.signature`. The three other corrected paths (`LocallyFlat/Annulus/`, `Heegaard/DehnFilling/Basic.lean`, `FundamentalGroup/Homeomorph/Basic.lean`) exist at the pin and hold the declarations listed with them.
- Its N01 and N02 — not repaired; written again above. Its N03 — not repaired, untouched text; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.12, the cutoff `ρ(t) = ψ(log(ε/t)/L)` | `t = ε`, `t = ε·e^{−L}`, `L ≥ sup ψ′/η` | `ρ(ε) = ψ(0) = 0`; `ρ = ψ(1) = 1` for `t ≤ ε e^{−L}`; `t·ρ′(t) = −ψ′/L`, modulus `≤ η` | true | none |
| 3.12, step 1 derivative | `d/dt[(1 − sρ)b + sρt]` | `(1 − sρ)∂_t b + sρ + sρ′(t − b)`; first two terms `≥ min(m, 1)`, third `≤ Cη` in modulus | true | none |
| 3.12, step 1 bijectivity | component meeting `∂M`; `∂M = ∅`; `K = ∅` | fibre over a boundary point is that point (interior to interior, boundary fixed): one sheet; empty cases vacuous with `U = ∅` | true | none |
| 3.12, step 2 | level `t ≤ ε₁`; `s = 1`, `t ≤ ε₁/2` | Jacobian block triangular with blocks `∂_x a`, `1`; `a_k(x, (1 − χ)t) = a_k(x, 0) = x` where `χ = 1` | true | none |
| 3.12, the disc, steps 2–3 | `ℓ(1 − δ) = 1/3`; square `[−1/2, 1/2]²` | conjugate is the identity on `{‖z‖ ≥ 1/3}`; corner norm `√2/2 ≈ 0.707 < 1`; `∂Q` at norm `≥ 1/2 > 1/3` | true | none |
| 3.12, first Check | `φ = exp(−1/(1 − r)²)` at `r = 3/4` | `1/(1/4)² = 16`, value `e^{−16}`, decreasing to `0` at `r = 1`; positive on `[3/4, 1)` | true | none |
| 3.12, fourth Check | plain cutoff on `[ε/2, ε]`, `b = t/20`, `s = 1` | `∫ dt/t = log 2 ≈ 0.693 < 1 ≤ ∫|ρ′|`; second coordinate `ε/2` at `ε/2`, `ε/20` at `ε` | true | N01 |
| 3.12, annulus and dimension four Checks | `A = S¹ × [0, 1]`; `TauCeti.DiscDiff 4` | 1.7.2 (line 905): `Mod(annulus) ≅ ℤ`; `TauCeti.WatanabeTheorem` is `∃ γ : π_ 1 (DiscDiff 4) 1, ¬ IsOfFinOrder γ` | true | none |
| 3.13, closedness | `f(P) ⊆ P` and `f⁻¹(P) ⊆ P`; finite `P` | both inclusions give `f(P) = P`; an injection of a finite set into itself is onto | true | none |
| 3.13, Checks | `P = ∅`; `P = {p}`; `P = {1, −1}` on the circle; roots of unity | stabilizer of `∅` is everything; `Perm` of one point trivial; rotation by `π` swaps, `|Perm P| = 2`; limit rotation sends `1` to `e^{2πiα} ∉ P` | true | none |
| 3.4, Smale's theorem on the square (seeded sample; used by 3.12) | smale1959 lines 15–17 (Theorem B), 124–129 (Theorem 4) | space of diffeomorphisms of the unit square equal to the identity near the boundary contractible; homotopy smooth in parameter, fixing the identity | supports 3.4 and 3.12 step 4 | none |
| Supplier contracts, heading "commit f98bd9c3" | 293 file paths of the list; 491 `TauCeti.*` names of the README | pin is `f98bd9c3`; every path exists; every name is a declaration or module at the pin | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 | yes (its README, line 772) | yes: cites §3.12 (lines 817, 822, 881) and §3.13 (782, 847) | uses only weak contractibility and the closed subgroup |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.5 | yes (line 971) | yes: *Needs* "Layer 3 (§3.13)" (line 987) | — |

- Downstream use: braid groups as `π₀ Diff(D, P; ∂D)` (the consumer's §2.1), 3 clauses: the group `Diff(D, P; ∂D)` → 3.13; weak contractibility of `Diff(D, ∂D)` → 3.12; the restriction fibration → 3.3. A probe statement elaborated at the pins gives `PathConnectedSpace (DiscDiff 2) ∧ ∀ n, 1 ≤ n → Subsingleton (π_ n (DiscDiff 2) 1)` and the subgroup `Diffeomorph.fixingSubgroup s ⊓ MulAction.stabilizer (M ≃ₘ^∞⟮I, I⟯ M) P` (with `open scoped Pointwise`); no hidden hypothesis.
- Source locators checked against the text, 2: smale1959 Theorem B (line 15) and Theorem 4 (line 124). The other targets of the seeded sample (4.1, 4.2, 4.2.3, 4.2.10, 4.6.4, 4.10, 4.10.1, 4.13, 5.4.2, 8.3, 10.3, 11.1, 11.2, 11.5) lie in no changed or affected passage and were not re-verified.
- Library declarations opened at the pin, 19: `TauCeti.DiscDiff`, `RelativeDiff`, `Diffeotopy.toPath`, `Diffeomorph.isTopologicalGroup`, `ofSmoothFamily`, `nhdsFixingSubgroup`, `fixingSubgroup`, `isClosed_fixingSubgroup`, `fixingSubgroup_union`, `applyMulAction`, `continuous_eval_const`, `continuous_symm`, `TauCeti.WatanabeTheorem`, `circleRotationHom`, `SmaleConjecture.cerfTheorem`, `rank_fundamentalGroup_handlebody`, `Matrix.IsHermitian.signature`, `FundamentalGroup.homeomorphMulEquivOfEq`, `DehnFilling.heegaardSplitting`. No declaration at the pin proves 3.12 or defines 3.13's subgroup.
- Record: 11 layers at the merge base, none removed, retitled or added; headings added 3.12, 3.13; the one removed heading is the supplier-contract heading whose commit hash changed, and nothing links to its anchor.
- Description read against the head: the four files and the name it says Tau Ceti `2fd255d9` has and the pin lacks were confirmed in both commits; §§9.1 and 6.2.1 are the sections it names; no file outside the pull request's own folders changes.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new units cite no other roadmap.
- Automatic checks: all passed; one supplier gap inherited from `main` (C01). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: `sorry` the only warning; the file is unchanged, has no `set_option` and no sorried data.
- Other open pull requests changing this roadmap merge cleanly in this folder; the conflicts reported for two tree-wide revisions are in other folders.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds (open), and FourManifolds, TeichmullerGeometry and KhovanovHomology (main); the contractibility of `Diff(D², ∂D²)` is owned here (§3.4 and §3.12; DiffeomorphismGroupsOfThreeManifolds cites §3.4 for it, TeichmullerGeometry names the group only in its parameter-smoothing remark), `Diff(M, P; s)` is owned here (§3.13); nothing else shared.

Source independence: changed passages only; 5 passages (the statement of 3.12, steps 3 and 4 of the disc, the first Check, the closedness route of 3.13) compared with 1 source, smale1959, none shared beyond the forced phrase on the identity near the boundary; the changed passages carry no source locator of their own; no layer is added, removed or reordered, so contents were not compared. Hirsch and Farb–Margalit could not be read.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies braid groups with mapping class groups of marked discs; Layer 3's headlines are Smale (1959), Hatcher (1983) and Watanabe (2018). Rests on the README (§3.4, Downstream consumers) and the consumer's §2.1.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 4 §6 (uniqueness of collars, used by 3.12's point case through §1.1): settled as uncertified, text not readable.
- Farb–Margalit, *A Primer on Mapping Class Groups*, Proposition 2.4 (the annulus, behind 3.12's second Check through §1.7.2): settled as uncertified, text not readable.

## Source issues

- none

## For the human reviewers

- none
