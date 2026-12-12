# Review of GenusOneCurvesAndJacobians (pull request #5442 at 7f3a1a6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `0668b63`, and a reading of the pull request's title and description against this head. The route of §7.2 now takes the models of `n·O` from §1.4 and every other class from §1.6, which is what those sections state and what [CFS] does; the two *Needs:* lines of §§1.6 and 2.6 cite ArithmeticStatisticsPartII by name and section, and both sections exist and state what is used; the description agrees with the head. No finding stands; one format note is carried over, not blocking, and nothing is left for a human to decide.

## N01 — Convention 8 still introduces `ω_Φ` "for non-singular Φ", while §1.5 takes models whose curve is smooth of genus one

Convention 8 (line 140) defines `ω_Φ` for non-singular Φ, that is by `Δ(Φ) ≠ 0`, and §1.5 refers to it without using §1.3. The two classes agree by §1.3, so nothing is false; "for Φ whose curve is smooth of genus one" in convention 8 would let §1.5 read from its own *Needs:* line.

## Previous findings

The review of `0668b63` had no finding (R); its small corrections and format note stand as follows.

- C01 — repaired: lines 1293–1295, "built for `D = n·O` by the explicit models of §1.4, and every other class of degree n is reached from the model of `(n−1)·O` (n = 3, 4, 5) or of `3·O` (n = 2) by one unprojection or projection of §1.6".
- C02 — repaired: the description reads "([CFS], Lemmas 3.14–3.15; [Fi5m], Lemma 2.3; [Fi], Proposition 5.23) move with them, and §1.6 adds [Fi5m], Lemma 2.4", and names `IsPrincipalIdealRing` and the primitive-vector statement of ArithmeticStatisticsPartII §1.7.
- N01 — not repaired: line 140, "For non-singular Φ, `ω_Φ` is …". Written again as N01.

The repairs introduced no new problem: the degrees the new route asks of §1.6 (unprojection from 2, 3, 4; projection from 3) are the degrees §1.6 states, and no statement, locator or Check changes.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §7.2 route, classes other than `n·O` | n = 3, 4, 5: `D ~ (n−1)O + P`; n = 2: `D ~ O + P` | one unprojection from degree n − 1, or one projection from degree 3 | n − 1 ∈ {2, 3, 4}, the range of §1.6's unprojection; for n = 2 project `3·O` from `−P`: `3O − (−P) ~ O + P` since `P + (−P) ~ 2O`; 3 ∈ {3, 4} | agrees |
| §7.2 route, level 0 kept | `Δ(Φ') = Δ(Φ)` (§1.6), `v(Δ(Φ)) = v(Δ_E) + 12ℓ(Φ)` (§7.1) | level 0 for every class | `π_{n'}(φ)` of minimal φ has `v(Δ) = v(Δ_E)`, so ℓ = 0 before and after | agrees |
| §7.2 route, a class `2O + P` | `y² = x³ − x`, `P = (0, 0)`, cubic `y²z − x²y − z³` | hyperplane class `2O + P` | line `z = 0` meets the cubic in `x²y = 0`: `(0:1:0)` twice, `(1:0:0)` once; gradient `(−2xy, 2yz − x², y² − 3z²)` has no common zero for `char ≠ 2, 3` | agrees |
| §1.6 *Needs:*, projection quartic of ArithmeticStatisticsPartII §1.7 | Weierstrass cubic of `y² = x³ + Ax + B` | `(I, J) = (c₄, 2c₆)` | supplier: `(I, J)(F) = (−48A, −1728B)`; here `c₄ = −48A`, `c₆ = −864B`, `2c₆ = −1728B` | agrees |
| §2.6 *Needs:*, soluble quartics of ArithmeticStatisticsPartII §1.5 | `g = x⁴`; `g = −x⁴ − y⁴` over ℝ | K-soluble iff `C_g(K) ≠ ∅` | supplier: `z² = g(x, y)`, `(x, y) ≠ (0, 0)`: `(1, 0, 1)` solves the first; the second has `z² < 0`, and `C_g(ℝ) = ∅` | agrees: same notion |

The rows for the untouched statements stand as in the previous review, of `0668b63`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | ArithmeticStatisticsPartII §1.7 (projection of a plane cubic from a rational point) | yes, on main, bold unit of §1.7 | yes: `F_U = f₂² + 4f₁f₃` for U through `(0:1:0)`, `I(F_U) = c₄(U)`, `J(F_U) = 2c₆(U)`, integrality | citation reworded only |
| §1.6 | ArithmeticStatisticsPartII §1.7 (m = 3 of transitivity, in the statement) | yes, on main, first unit of §1.7 | yes: PID, primitive vector of `O³`, column of a matrix of `SL₃(O)` | unchanged; §1.6 proves general m itself |
| §2.6 | ArithmeticStatisticsPartII §1.5 (soluble binary quartic forms) | yes, on main, bold unit of §1.5 | yes: K-solubility over a field, invariant under `PGL₂(K)` | citation reworded only |
| §7.2 | RelativeJacobiansAndIntegralCurveModels Layers 0 and 3 | yes, on main: "Dedekind models and two-chart cohomology", "Separated Picard quotients and Néron comparison" | yes, as in the previous review | *Needs:* line unchanged |
| §7.2 | EllipticCurves Layer 4 | yes, on main: elliptic curves over local fields, minimal Weierstrass equations | yes | *Needs:* line unchanged |

- Changed passages: 15 lines; two *Needs:* lines reworded, one route paragraph rewritten; no statement, locator, Check or Lean declaration changed.
- Source locators checked against the text: 4, for the route: [CFS], the paragraph after Lemma 3.10, p. 13 (CFS lines 500–506: n = 3, 4 from `(n−1)·O` by unprojection, n = 2, 3 from `(n+1)·O` by projection, `n·O` from the explicit models), Lemma 3.11, pp. 13–14 (line 507), Lemma 3.12, p. 14 (line 528), Lemma 3.13, p. 14 (line 550). Of the seeded sample, §§1.4 and 1.6 fall in or under the change: §1.4 states the models `π_n` of `n·O` that the route now cites, and §1.6 the unprojection and projection with the degrees used.
- Cross-roadmap citations resolved: 5, on main (table above).
- Pull request's text against the head: the paragraph on §1.6 gives the route of §7.2, the locators and the two contract entries as the head has them; one heading added, none removed, no Lean declaration changed; no discrepancy found.
- Record: no layer or item removed or retitled against the merge base; 8 layers on both sides.
- Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; no change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings and nothing else; the file is unchanged since the merge base, so the earlier signature comparison and padding probe stand.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartI and EllipticSurfacesAndUniruledness (main). The case m = 3 of transitivity, the projection quartic and solubility of binary quartics belong to ArithmeticStatisticsPartII §§1.5 and 1.7 and are cited; general m, the unprojections and their integrality are stated only here; nothing is owned twice. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (the route of §7.2) compared with 1 source ([CFS], p. 13), none shared beyond the mathematics; largest share [Fi], as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); Layer 7 is their minimisation and reduction, with Fisher (2013) in degree 5. The integral unprojection of §1.6 is the step by which those papers prove the minimisation theorem. Rests on the README and the texts read.

## Not verifiable

- [We] (§2.6): the citation has no theorem number and the text is behind a paywall; not read.
- Equality of the discriminants of the cubic `y²z − x²y − z³` and of `y² = x³ − x`: not recomputed; it rests on [CFS], Lemma 3.12, p. 14, read at its locator.
- The description's counts of cycle groups (142 on `main`, 131 with the change): not recomputed.

## Source issues

- **Misprint** in CFS at the proof of Lemma 3.10(i), p. 16: the source says the point may be taken to be `(0 : 0 : 1)` and the cubic is then of the form (3.5); it should be `(0 : 1 : 0)`, the point of (3.5) in Lemma 3.14; affects nothing.

## For the human reviewers

- none
