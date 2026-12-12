# Review of KatoEulerSystems (pull request #5277 at 9df4214)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `7dd32de`, and a reading of the pull request's title and description against this head. The change repairs all four small corrections of the previous review: 7.9 now cites and lists 4.10, 4.10 marks 7.2 and 7.9 as used by its Checks only, CMRankZeroConverse's use is placed in its §§1.2 and 1.4, and EllipticCurveModularityPartII is a downstream consumer and no longer a supplier. I found no defect in the changed passages and no sentence of the title or description that this head contradicts; there are no findings, no small corrections and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

In the proof of 4.10 (line 1623), "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`". Carried from the previous review; the sentence is unchanged.

## Previous findings

The previous review had no findings (R); its small corrections and format note are accounted for here.

- C01 — repaired: the subsection `### From EllipticCurveModularityPartII` is gone from the supplier contracts; Downstream consumers now reads "`EllipticCurveModularityPartII` §6.0e uses the weight-two labelled classes of 2.0, the admissible coefficient places of 4.1, and the reciprocity law of 5.3 at `n = 0`".
- C02 — repaired: "`CMRankZeroConverse` uses in its §§1.2 and 1.4 the local dimensions of 4.10 for f and `f*` at the central twist."
- C03 — repaired: 7.9 cites "(4.10; Kato Proposition 14.12, pp. 241–242 …)" and its *Needs:* opens "4.1–4.2, 4.10, 5.1, 5.3"; 4.10 adds "The Checks below also use 7.2 and 7.9 of this roadmap; the statement and its proof do not."
- C04 — repaired: the description counts nine corrected sentences and lists nine; the note on skipped identifiers now adds "or as another roadmap's section number".
- N01 — not repaired: "lowers the weights by `2r`" stands; written again above as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 7.9, local step now citing 4.10 | k=2, r=1 (elliptic curve) | 4.10: H⁰ = H² = 0, dim H¹ = 2, dim H¹_f = 1; 7.9 uses 2, 1, 0, 0; quotient 2 − 1 = 1 | agree |
| 7.9, local step now citing 4.10 | k=4, r=2 (central) | r in `[1, k−1] = [1, 3]`; 4.10 applies; same four values | agree |
| 7.9 against Kato 14.12 | hypotheses | Kato: `1 ≤ r ≤ k−1`; (1) dim 2, (2) dim 1, (3) H^q = 0 for q ≠ 1; proof from 12.5(3) | same statement, pp. 241–242 |
| 4.10, sentence on its Checks | Checks 1–4 | Check 1 names 7.9 twice; Check 4 names 7.2 and 7.9; proof names §3.1 and three suppliers only | true; no cycle 4.10 → 7.9 → 4.10 |
| downstream line on EllipticCurveModularityPartII §6.0e | its *Needs:* at this head | "KatoEulerSystems §2.0 for the labelled classes, §4.1 for admissible coefficient places and §§5.1 and 5.3 for the reciprocity law of the class at m=1"; text uses n=0, r=1 | true |
| downstream line on CMRankZeroConverse | its §§1.2, 1.4 | §1.2 *Needs:* names the central local-dimension contract of this roadmap; §1.4 uses the quotient of dimension 1 | true |
| scope clause "in every coefficient degree and including CM forms" | EllipticCurveModularityPartII §6.0e | "coefficient field K_f of arbitrary degree d"; "covers CM and non-CM factors" | true |
| removed supplier subsection | 7.9 *Needs:*, Layer 7 text | no *Needs:* line names EllipticCurveModularityPartII; lines 2738, 2747, 3003 name §6.0e only as owner of the case K = ℚ, χ = 1 | no dependency lost |

The rows of the previous review for untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | AutomorphicGaloisRepresentations §1.5 | yes | yes, as in the review of `7dd32de`; README unchanged since | "Rank-two newform realisation" |
| 4.10 | AutomorphicGaloisRepresentations §4.5 | yes | yes; unchanged since | "Geometric coefficient-prime comparison" |
| 4.10 | AutomorphicGaloisRepresentations §7.2 | yes | yes; unchanged since | "Purity of the entire family" |
| 4.10 | PadicHodgeRegulators §0.1 | yes | yes; unchanged since | see N01 |
| 4.10 | PadicHodgeRegulators §1.1 | yes | yes; unchanged since | |
| 4.10 | PadicHodgeRegulators §1.5 | yes | yes; unchanged since | |
| 4.10 | ArithmeticGaloisDuality §D7.4 | yes | yes; the README changed since, not in §D7.4 | derived local duality |
| 7.9 | PadicFamilies §4.0.3 | yes | yes: cyclotomic torsion and the Euler-system bound | changed since, not in §4.0.3 |
| 7.9 | SelmerIwasawaCohomology §2.12a | yes | yes: the `[p^m]`-Selmer groups of abelian Kummer theory | |
| 7.9 | SelmerIwasawaCohomology §§2.19–2.20 | yes | yes: Poitou–Tate for Selmer groups of W and `W^*` | |
| 7.9 | SelmerIwasawaCohomology §4.9 | yes | yes: Bloch–Kato local condition on T and W | |
| 7.9 | SelmerIwasawaCohomology §4.26 | yes | yes: elliptic Bloch–Kato and classical Selmer; 7.9 extends the proof to abelian varieties itself | |
| 7.9 | AutomorphicGaloisRepresentations §6.1 | yes | yes: weight-two Tate-module decomposition | |
| 7.9 | ModularCurvesPartII §16.2 | yes | yes: the modular abelian variety `A_f` | |
| 7.9 | EllipticCurveModularity R29.4–R29.6 | yes | yes: Euler factors, parametrisation, modularity and continuation | elliptic specializations only |
| 7.9 | HeightsRationalPointsAndObstructions §1.7 | yes | yes: Mordell–Weil | |
| 7.9 | ModularForms Layers 7 and 9 | yes | yes: L-series convergence; newform invariants and twists | changed since, layers kept |

- Source locators checked against the text: 1, Kato2004 Proposition 14.12 (Kato2004 lines 4832–4849, printed pp. 241–242), for the changed sentence of 7.9.
- Seeded sample: none of the fifteen targets lies in, or cites, the changed passages (4.10's Needs sentence, the local step and Needs line of 7.9, two downstream lines, one scope clause, the removed supplier subsection).
- Cross-roadmap citations resolved at this head: 17 in the two changed *Needs:* lines (table above) and 2 in the changed list lines (EllipticCurveModularityPartII §6.0e, CMRankZeroConverse §§1.2, 1.4).
- Record: against the merge base no layer or item is removed or retitled; the one heading removed is the supplier-contract subsection `### From EllipticCurveModularityPartII`, which no README links to, and the description states its removal. No file outside the pull request's own folders changes against `main`.
- Title and description against this head: 30 gap slugs leave 8 consumer READMEs with 4 more of IntegralIwasawaTheoryPartII (34 slugs removed in all, as the description says); 31 units in 15 suppliers by its table; 14 rows of declarations kept; 23 READMEs and 3 Lean files in the diff. Its sentences on this folder (the new §4.10, the citation from §7.9, the consumer in place of the supplier, the scope sentences, the two contracts left declared on this roadmap) agree with the head. The quoted description is cut in its Notes for review; what follows the cut was read only for the conflict with the open revision of this roadmap, which it names with an order.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 166 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry`, at lines 50 and 75; the three elaborated signatures agree with 7.3 and 7.9 as before.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The open pull request that gives Kato's reciprocity law a layer of this roadmap conflicts with this head in this README and in EllipticCurveModularityPartII (trial merge); it adds §§0.0, 3a.1–3a.4, 4.2b, 4.4a and no §4.10; the description names the conflict, the order ("whichever merges second is rebased on the first") and the single owner to keep for the finiteness of `A_f(ℚ)`.

Source independence: 3 passages compared with 1 source (changed passages only: the local step of 7.9 against Kato 14.12 and its proof; the scope clause and the downstream line have no counterpart in a source), none shared beyond the statement's numbers; largest share Kato2004, the large majority of the README's locators. Contents not compared: the diff adds, removes and reorders no layer.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups in 7.9; CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
