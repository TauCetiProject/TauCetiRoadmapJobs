# Review of LinesOnSurfacesInThreeSpace (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `7bd4391`. I checked all five corrections against the sections they describe and against DistinctDistances at this head: the needs lines of §2.2 and §4.3, the Check of §3.1, and the scope sentences on §3.2 and on DistinctDistances. All five are true, and the new scope wording of §3.2 removes an overclaim (a computed instance is in the table). Accepted, with one small correction (the §4.3 needs line still leaves out §3.1) and one format note; neither blocks, and nothing is left for a human to decide.

## C01 — The needs line of §4.3, which this change completes with §1.1, still leaves out §3.1, although the route uses it directly

A reader who takes the needs line as the list of what the route uses will not find where the third case of the route comes from. That case passes from "`Nᵢ Δᵢ ∈ (P)` for every `i`" to "the second fundamental form is degenerate at every regular point of `Z(P)`". This step is the second statement of §3.1: at a point with `Nᵢ(p) ≠ 0`, `II_p` in the frame `u_j(p), u_k(p)` is `q(p)`, and it is nondegenerate if and only if `Δᵢ(p) ≠ 0`. The second case also uses §3.1's notion "generically nondegenerate in the chart `i`". §3.2 and §4.1 already need §3.1, so the scheduling does not change. The line (README line 624) would read `*Needs:* §1.1, §1.3, §2.1, §2.2, §2.4, §3.1, §3.2, §4.1, §4.2.`

## N01 — The revised sentence of "Scope and ownership" (line 786) writes `Nᵢ Δᵢ`, but nothing in the paragraph introduces the index `i`; adding "in a chart `i`" after "at a general point" would define it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.1 Check (changed): the two asymptotic directions of `x₁ x₂ − x₃` are the directions of the two lines of Layer 1 | `P = x₁ x₂ − x₃`, `i = 3`, point `(a, b, ab)` | `N = (x₂, x₁, −1)`, `u₁ = (0, 1, x₁)`, `u₂ = (−1, 0, −x₂)`; `H u₁ = (1, 0, 0)`, `H u₂ = (0, −1, 0)`; `a = c = 0`, `b = −1`, `Δ₃ = 1`, `N₃ Δ₃ = −1` | true: Layer 1's lines `{x₁ = a, x₃ = a x₂}` and `{x₂ = b, x₃ = b x₁}` have directions `(0, 1, a) = u₁` and `(1, 0, b) = −u₂` | none |
| §2.2 needs line (changed), adds §1.1 | third statement, `d = 2` and `d = 3` | entry degree `(d−2)+2(d−1) = 3d−4`: 2, 5; vanishing at `3d−3` points of a line gives vanishing on it (Tau Ceti line lemma) | §1.1 is used; the line is right | none |
| §4.3 needs line (changed), adds §1.1 | route, `d = 3` | minor of degree `≤ 15` vanishing at `> 15` points of `ℓ` vanishes on `ℓ` (line lemma, §1.1); third case `15 ≥ 3d−4 = 5` | §1.1 is used; §3.1 is used and not listed | C01 |
| Scope sentence on §3.2 (changed): lines through every point of `Z(P)` where `Nᵢ Δᵢ ≠ 0` | sphere `x₁²+x₂²+x₃²−1` over `ℂ`, `i = 3`, `p = (1, 0, 0)` | `N(p) = (2, 0, 0)`, regular; `II_p = 2(v₂²+v₃²)`, nondegenerate; `u₁(p) = (0, −N₃, N₂) = 0`, so `Δ₃(p) = 0` | old "every nondegenerate regular point" covered `p`, which §3.2 in chart 3 does not; the new wording matches §3.2 and the Summary | none |
| Scope sentence on DistinctDistances (changed): consumes §§1.1–1.3, §2.1, §5.2, §5.3 | DistinctDistances README at this head | it cites §§1.1–1.3, §2.1 (its 2.3), §1.1 (its 3.2), §5.2, §5.3 (its 3.3–3.4, contracts), and "Layer 5" | same set; §5.1 enters only through §5.2–5.3 | none |
| §2.2 locator (sampled) | Guth–Katz Lemma 4.14; Guth lecture "Special points and lines", Prop. 4.2 | Guth–Katz: regular `x` is flat iff `(∇_{e_j×∇p}∇p)×∇p` vanish, degree `≤ 3d`; Guth: for `x ∈ Z(P)`, `S_P(x) = 0` iff critical or flat | supports the statement; the README's `3d−4` is sharper and correct | none |
| §4.3 locator (sampled) | Guth lecture "The regulus detection lemma", Thm 1.1 | `|P₂(L)| ≲ BL`, `≤ B` lines per plane or regulus, `B ≥ L^{1/2}`; unproved, from the lemma and lecture 15 (PDF title as cited) | as the README says | none |
| 1.3 `card_lines_subset_inter_le` (headline) | `x₁²−x₂²` and `x₃(x₃−1)`; `x₁x₂` and `x₁x₃` | 4 common lines `= 2·2`, so the bound is attained; common factor `x₁` gives infinitely many lines, excluded by `IsRelPrime` | true, and sharp | none |
| 2.4 `card_special_lines_le` (headline) | `x₃ − x₁³` (`d = 3`); `x₃(x₃−1)` | bound `3·5 = 15`, 1 special line; reducible: infinitely many; `3d−4 ≥ 2` for `d ≥ 2`, no ℕ truncation | true; irreducibility is needed | none |
| 3.2 `asymptotic_lines_subset_zeroLocus` (headline) | `x₃ − x₁x₂ − x₁³` at `0` | asymptotic `e₁, e₂`; restriction to `K e₁` is `−t³ ≠ 0`; `K e₂ ⊆ Z(P)` | the flecnode hypothesis is needed | none |
| 4.2 `totalDegree_eq_two_of_two_asymptotic_lines` (headline) | `x₁x₂ − x₃`, chart 3; `x₃ − x₁x₂ − x₁³` | `N₃Δ₃ = −1`, degree 2; the cubic has one family only and degree 3, and fails the hypothesis | consistent | none |
| 4.3 `card_lines_many_double_points_le` (headline) | `d = 3`; smooth cubic | `9d−12 = 15`, bound 45; each of the 27 lines meets 10 others, so `≤ 10 < 16` points: none counted | consistent | none |
| 5.2 `exists_exceptional_lines_triple` (headline) | `d = 0, 1, 3`; `x₁x₂x₃` over `ℚ` | `d²/2+d+3d² ≤ 5d²` iff `d ≤ 1.5d²` (true for `d ≥ 1`; `d = 0`: `Z(P) = ∅`); `(d−d_t)+(3d_t−4) ≤ 3d` | true | none |
| 5.3 `exists_exceptional_lines_double` (headline) | `d = 0, 1`; `x₁x₂ − x₃` | `d²/2+3d+9d² ≤ 13d²` iff `3d ≤ 3.5d²` (true for `d ≥ 1`); each line of the quadric is in case 2, case 3 fails | case 2 is needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed bullet) | DistinctDistances, as consumer of §§1.1–1.3, §2.1, §5.2, §5.3 | yes, at this head | yes: its citations are exactly these ids | consumer pointer, not a supplier edge |
| §2.2, §4.3 (changed needs lines) | §1.1, through it Tau Ceti `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` | yes, `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean` at the pin | yes: over a domain, vanishing at more than `totalDegree` parameters gives vanishing on the line | no changed needs line cites another roadmap |

Downstream use: DistinctDistances' application of §5.3 over `ℝ`, 6 clauses: field of characteristic zero → `CharZero ℝ` (Mathlib); nonzero `P` of degree `d` → its 3.3 polynomial; lines as `AffineSubspace` with `IsLine` → `Suggested.lean`; exceptional set `≤ 13d²` → §5.3; cases 1–2 (factors of degree 1, 2) → §5.3 with §5.1; case 3 `≤ 9d` points → §5.3 with §4.3. (A full downstream-use check belongs to a full review; this is the use the changed sentence names.)

- Source locators checked against the text: 14 README locators. They are Guth–Katz (arXiv v3) Lemmas 3.1, 4.12, 4.14, 4.21 and Corollary 3.6; Guth lecture 14, Propositions 4.2 and 4.3; lecture 15, its title and Lemma 1.1; lecture 24, Lemmas 0.2–0.4 and 0.6–0.8 and Theorem 1.1.
- Library declarations opened at the pin: `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (LineRestriction.lean), `TauCeti.finrank_restrictTotalDegree` and `TauCeti.finrank_homogeneousSubmodule_eq_multichoose` (Finrank.lean), `MvPolynomial.taylor` (OrderAt.lean).
- Cross-roadmap citations resolved: DistinctDistances (12 lines citing this roadmap, at this head); PolynomialMethodInCombinatorics 3.3 and its scope; PolynomialPartitioningAndIncidences §2.4 and its scope, at this head.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 11 `sorry` warnings, no error. The 27 elaborated signatures show no dropped binder.
- Merge-base comparison: no heading, layer, item or Lean declaration is removed or renamed; 5 layers kept with their ids and titles.
- Overlap check: read DistinctDistances, PolynomialPartitioningAndIncidences, PolynomialMethodInCombinatorics (on main), MultivariateResultantsAndDiscriminants (#7190) and PolynomialsInWittCoordinatesPartII (#7273). One object is shared. The count of lines of a plane in a zero set is §1.2 here, over every infinite field. PolynomialPartitioningAndIncidences §2.4 keeps its real-plane case in two variables, and both READMEs now say which is the case of which. The general statement's owner is this roadmap. Nothing else is shared. Ownership was checked against the 52 open pull requests listed and with the overlap tools.

## Not verifiable

- Elekes–Kaplan–Sharir, Proposition 8 (cited in §§2.1 and 2.4): not opened. The locator is untouched and lies outside the changed passages, and the README cites it through Guth–Katz Lemma 4.21, which I read.

Source independence: changed passages only. I compared 5 changed passages (two needs lines, one Check sentence, two scope sentences) with 3 sources (Guth–Katz, arXiv v3; Guth's lectures 14 and 24) and found no shared wording. No layer is added, removed or reordered, so the arrangement was not compared. Largest share: Guth's 18.S997 lecture notes, 12 of 23 locators.

Research link: Layers 1, 2 and 5 are the line-counting inputs (Bézout bound for lines, flat points, special lines) of the proof of the Erdős distinct distances bound by Guth and Katz (2015), consumed by DistinctDistances. Layers 3–4 are the flecnode and regulus-detection route of Guth's 2012 lectures, Katz (2014) and Kollár (2014). Rests on the README's Summary and References and on Guth–Katz §§3–4.

Scope: mainstream mathematics — the headline targets are those of Guth–Katz, Annals of Mathematics 181 (2015), 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; venue verified on the Annals' own site), with Guth's MIT OpenCourseWare lectures for the routes. The change adds no section, target or source. No cited author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- none
