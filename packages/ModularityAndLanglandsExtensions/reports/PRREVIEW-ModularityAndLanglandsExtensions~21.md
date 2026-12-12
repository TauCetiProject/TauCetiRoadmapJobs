# Review of ModularityAndLanglandsExtensions (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `4276caa`: accepted, with no finding. The base case added to the proof route of §3.34 agrees with the second assertion of Mœglin–Renard's Proposition 17.6 and with pp. 42–43 of their proof of Theorem 17.5, the needs line now names the three inputs taken from that source, and the section ids that the needs lines of §§2.9 and 2.23 take over from `main` all resolve. There are one small correction and one format note, both on text this pull request does not touch, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the body of §2.23 still cites ModularCurves §0E and §5C, which that roadmap does not have

A reader who follows the sentence "Use ModularCurves §0E and §5C's effective descent on the symplectic-frame torsor over K" (line 854) finds no such section: the ModularCurves README numbers these units §0.5 (effective descent and spreading out) and §5.3 (the twisted curve `Y(ρ)`), and the needs line of the same section (line 870) now cites them as "ModularCurves §§0.5, 5.2–5.3 and Layer 10". The smallest change is "ModularCurves §0.5 and §5.3's effective descent" in that sentence. The sentence is `main`'s and this pull request does not change it, so it may equally be corrected there.

## N01 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4, while the supplier contracts name that roadmap's §F.2.5 and its Hodge-type loci in prose. A line naming §3.4 would match. The change does not touch this text.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for.

- C01 — repaired: the route adds "At the base of the induction, `m=n=1`, the product formula is applied once more, now with `n=2m−1` outside the stable range", and the needs line names the three inputs "taken from" Mœglin–Renard with their locators.
- C02 — repaired: the description now reads "naming MetaplecticAutomorphicForms §3.12 (Kudla's Jacquet filtration) and §5.6 (the global theta lift)", and its list of Mœglin–Renard locators for §3.34 includes §16.2.
- N01 — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Route of §3.34, base case: product formula at `n=2m−1` | MR Prop. 17.6, second assertion and its proof, p. 41 | hypotheses in the source: local lifts to `Sp_{2(2m−1)}` nonzero at every place; at one place `v′` the lifts vanish for `n′<m`. README states both | agree | none |
| Route: "Yamana's criterion bounds the first occurrence … above by `2m−1`, the local vanishing … below by `m`" | `m=1`; `m=2` | `m=1`: `1≤n₀≤1`, so `n₀=n=1`. `m=2`: `2≤n₀≤3=n`; nonzero at `n=3` by persistence | true | none |
| Route: "the lift is nonzero and square-integrable" at `n=2m−1` | MR §16.2 (3′), (5′); `n=n₀` and `n>n₀` | `n=n₀`: cuspidal by (3′). `n>n₀≥m`: `n₀+n≥3m−1>2m−1` for `m≥1`, so (5′) gives square-integrability, not the induced case `n₀+n=2m−1` | true | none |
| Route: "the base case is on pp. 42–43" | MR proof of Thm. 17.5 | reduction to `m=n=1` ends p. 42; product formula used "in the reverse direction" with `τ_{v₀}=τ_{v₁}=0`, cases `η(Q_{v₀})=±1` on p. 43 (printed foot 42 before it) | agree | none |
| Needs of §3.34: three inputs and their locators | each against the source | stable range: §16.2 (2′)–(5′), p. 35; Jacquet modules of packet members: proof of Thm. 17.5, p. 42; product formula at `n=2m−1`: Prop. 17.6, p. 41 | locators right | none |
| Needs of §2.9: section ids | headings of EtaleCohomologyFoundations and InverseGaloisAndArithmeticFundamentalGroups | F.2.1 proper base change, F.2.2 smooth base change; F.4.0–F.4.6 adic realization; F.10.1, F.10.2, F.10.2b Frobenius; IG.0.T2 finite-coefficient, IG.0.T3 rational trace formula | all resolve, subjects match the labels | none |
| Needs of §2.23: ModularCurves §§0.5, 5.2–5.3 | headings of ModularCurves | 0.5 effective descent and spreading out; 5.2 full ordered bases and fixed pairing; 5.3 the twisted curve `Y(ρ)`; no heading 0E, 5B or 5C | needs line right; body sentence stale | C01 |
| Headline §4.34 `satoTate_elliptic` (unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

The rows for untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.9 | EtaleCohomologyFoundations §§F.2.1–F.2.2 | yes | yes: proper base change for torsion coefficients, smooth base change | ids as on `main` |
| §2.9 | EtaleCohomologyFoundations §§F.4.0–F.4.6 | yes | yes: stable lattices, adic systems, realization, finiteness, rational cohomology, continuous actions | |
| §2.9 | EtaleCohomologyFoundations §§F.10.1–F.10.2, F.10.2b | yes | yes: finite-field descent and the Frobenius comparison, finite and adic coefficients | |
| §2.9 | InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3 | yes | yes: the Grothendieck–Lefschetz trace formula, finite coefficients and rational constructible for all powers | earlier in the merge order (58 before 270) |
| §2.9 | PadicHodgeTheory (PH), de Rham comparison | yes | as in the previous review | unchanged clause, cited without a section |
| §2.23 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes | yes: the fixed-pairing twist for `p∈{3,5}` over every number field | unchanged |
| §2.23 | ModularCurvesPartII §§5.13–5.14, 4.10, 6.4–6.5 | yes | yes: fixed-pairing compactified curve, `X(ρ)`, geometric connectedness, analytic comparison, irreducibility | unchanged |
| §2.23 | ModularCurves §§0.5, 5.2–5.3, Layer 10 | yes | yes: effective descent, fixed pairing on full ordered bases, `Y(ρ)`, compactified coarse curves | new ids; the body sentence keeps the old ones: C01 |
| §2.23 | ModularForms Layer 10B | yes | yes: compact-Riemann-surface cohomology in the layer of dimension formulas | unchanged |
| §2.23 | PotentialModularityAndCompatibleSystems §§2.8–2.10, 2.23 | yes | yes: integral points, split-field density, potential realization of local Galois data | unchanged |
| §3.34 | ModularityAndLanglandsExtensions §§3.17, 3.22 | yes | yes | same roadmap, unchanged |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §§11.0g, 11.0h | yes | yes: local packets with their pairings; the global multiplicity formula | Jacquet modules of packet members are taken from the source, as the needs line now says |
| §3.34 | MetaplecticAutomorphicForms §3.12 | yes | yes: Kudla's Jacquet filtration | unchanged |
| §3.34 | MetaplecticAutomorphicForms §5.6 | yes | yes: the global theta lift | stable-range facts and the case `n=2m−1` are taken from the source, as the needs line now says |

- Source locators checked against the text: 4 in moeglin-renard-2018. Proposition 17.6 with its second assertion and proof, printed p. 41 (lines 2209–2232); the base case `m=n=1`, pp. 42–43 (lines 2288–2335, foot "42" at line 2295); §16.2, properties (3′)–(5′), p. 35 (lines 1900–1903); the induction step using Mœglin's results and Kudla's filtration, p. 42 (lines 2270–2278).
- Cross-roadmap citations resolved: 22 section ids in 8 roadmaps, by their headings at this head (EtaleCohomologyFoundations, InverseGaloisAndArithmeticFundamentalGroups and ModularCurves are identical to `main` here).
- Scope of the change: against `main` the folder differs by 21 lines, all in §3.34, its consumer line and the theta-interfaces sentence. The needs lines of §§2.9 and 2.23 are `main`'s text, merged in.
- Library declarations opened: none; the change adds no Lean declaration and `Suggested.lean` is unchanged.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. The dependency check printed `depcheck: 36 roadmaps, 191 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Record: the 6 layers at the merge base are kept with their titles; one heading added (§3.34), none removed or renumbered.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text. The README flags no locator as unverified.
- Pull request's text: read at its live state; the sentences on §3.34, its consumer, its supplier sentence and its Mœglin–Renard locators agree with the head.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. No open pull request drops an id this README cites. Two open tree-wide revisions (the one citing sections by heading ids and the one dividing large layers into sections) conflict with this head in this README in one place, the needs line of §2.9 (line 625), trial-merged at their live heads. That line is `main`'s text, `main` alone conflicts with them there in the same way, and the description already says that those two do not contain `main` yet; no line this pull request changes in the folder is involved, so no remark.

Source independence: changed passages only; 2 passages compared with 1 source (the base-case sentence of the route and the new clause of the needs line, against moeglin-renard-2018 pp. 41–43), none shared beyond the names of results and the inequalities the argument forces; largest share in the changed text moeglin-renard-2018, 4 of 4 new locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, read here.

## Not verifiable

- The works the route names through Mœglin–Renard (Rallis 1984, Mœglin–Waldspurger 1995, Mœglin 2006, Yamana 2014) were not read; their content is taken as Mœglin–Renard report it at the locators above. In particular the hypothesis on L-functions in Yamana's criterion, which the source calls easy to verify, was not checked.
- The case (3) formulas of §3.34 stand as in the previous reviews: checked against Mœglin–Renard's statement only.

## Source issues

- **Misprint** in moeglin-renard-2018 at the proof of Proposition 17.6, printed p. 41: the source says local nonvanishing for `n≥2m` is property (4′) of section 16.1; it should be section 16.2, where the primed properties are stated; affects nothing.
- **Misprint** in moeglin-renard-2018 at the proof of Theorem 17.5, printed p. 42: the source says the formula to be proved follows from the hypotheses at `v₁` and "lemma 16.4"; it should be Lemma 17.1, the case `η(Q)=η=1` (16.4 is a theorem); affects nothing.
- **Misprint** in moeglin-renard-2018 at the paragraph before Proposition 18.3, printed p. 45: the source says ε₁ and ε₂ are values of the character of `π_n(m)`; it should be the character of `π_n(m)^∗`, as for ε₃ and as Corollary 18.2 requires; affects nothing.

## For the human reviewers

- none
