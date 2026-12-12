# Review of CstConjectureForDaggerVarieties (pull request #5289 at ad44e75)

**Verdict:** accepted

**Summary.** An incremental re-review of the 69 lines changed since `cc53cfa`, which close five of this roadmap's declared supplier contracts: one by citing PhiGammaModulesAndIwasawaCohomology §1.0c, four by stating the result here (§0.4, the new §0.10, §2.9, §5.5). The new statements agree with Colmez–Nizioł at the locators given, the cited supplier sections exist and state what is used, and the title and description (41 closures, 17 and 12 declarations kept) agree with this head. Accepted, with two small corrections, two format notes and two questions, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: 16 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

Carried from the previous review, now with 16 in place of 21. The supplier contracts and the *Needs:* lines that refer to them still declare, as "must provide" contracts, statements no roadmap states:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- PadicHodgeTheory: proper-pair-resolution-over-c.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

This change introduces none and closes seven against main. The repair, for a later change, is the one applied here: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap where it is special to it.

## C02 — The scope and contract entries for PadicHodgeTheory do not name §3.3, which the new §0.10 uses

A reader who checks §0.10's inputs against the list of what is taken from PadicHodgeTheory does not find one of them. The *Needs:* line of §0.10 (line 244) cites "PadicHodgeTheory §§3.3–3.5, Fontaine's functors and the Colmez–Fontaine theorem with descent data", and the Layer 0 Dependencies (line 252) were updated to "§§0.2–0.5, 3.3–3.7 and 5.2". The Scope bullet (line 949) and the first paragraph of `### From TauCetiRoadmap.PadicHodgeTheory` (line 992) still read "§§3.4–3.7 and 5.2". Writing "§§3.3–3.7 and 5.2" in both, with "Fontaine's functors" among what is supplied, makes the three lists agree.

## N01 — Citations use the label "VB3", which VectorBundlesAndIsocrystals does not carry

Carried. Lines 719, 747, 823 and 1004 write "VectorBundlesAndIsocrystals VB3, Countable inverse systems of BC objects". The supplier numbers its layers 0–6; the unit is in its Layer 5. "VectorBundlesAndIsocrystals, Layer 5, *Countable inverse systems of BC objects*" would resolve directly.

## N02 — Some locators are still lines of a text extraction

Carried. The passages this change writes cite printed pages (for example "CN25 Lemmas 5.3–5.4, pp. 32–33"), but the sentence of §0.4 it rewrites keeps "(CN25 lines 1913–1919)" for the proof of Proposition 5.23 (line 129; the place is p. 38), and line 1004 keeps "(CN25 Remark 3.15, line 764)". The same form stands in the untouched text throughout. A reader of the manuscript cannot follow a line number; the proposition or remark with its printed page suffices.

## Questions for the author

- New: what route is intended for the positivity criterion that §5.5 now states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), which the README sets aside because PadicHodgeTheory §0.4 gives only `φ(B′_cris)⊆B_cris⁺⊆B′_cris`. For the trivial line and r=1 the hypothesis yields, for μ=tλ∈B_cris⁺, that θ(φⁿ(μ))=0 for every n≥0; I could not get from there to μ∈tB_cris⁺ (elements such as Σ_j pʲ·γ_(p^(2j))(t^(p−1)/p) satisfy the vanishing and do not look divisible by t in B_cris⁺), nor show that such an element violates the hypothesis on every x in (B_cris⁺)^(φ=p). What stopped me: no proof or counterexample in the texts I can read.
- Carried: which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts? VectorBundlesAndIsocrystals *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only. Is a natural injection of B_st into B_dR on sympathetic algebras meant to be part of the natural-period-hom contract? What stopped me: the contract does not say.

## Previous findings

- none: the previous report (of `cc53cfa`) had no finding. Its C01 (21 inherited gaps) is partly repaired: five more are closed at this head, 16 remain (C01 above). Its N01 and N02 are not repaired and are carried; its question on B_st in §5.4 is carried.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| §0.4, arithmetic counterpart (Fil₁⊆Fil weakly admissible, bounds kept) | M=M₁⊕M₂, φ=p² on M₁ with Fil²=M₁, φ=1 on M₂ with Fil¹=M₂, r=2: degree t_H−t_N=(2−2)+(1−0)=1. README route (shrink on M₂, pull back): M₂ gets Fil⁰ only, degree 0, both summands weakly admissible. | Holds. Shrinking the top step of M itself gives M₁ degree 1−2=−1: the route's "on the part of positive slope" is needed |
| §0.10, Hom from an acyclic module | φ(e)=e, Fil¹=M_K: V=t⁻¹(B_cris⁺)^(φ=p), 0→Q_p→V→C(−1)→0; Hom into B_dR is K·incl, image in t⁻¹B_dR⁺ not B_dR⁺: jump −1; (Fil²)⊥=M_K∨, (Fil¹)⊥=0. | Agree. Weakly admissible line: V=Q_p, jump 0. Control φ(e)=pe, Fil⁰ only: V=0≠M∨, acyclicity needed |
| §0.10, bounded kernel V_stʳ=tʳV | Same line, r=1: Fil¹(M_K⊗B_dR)=B_dR⁺, so V_st¹=(B_cris⁺)^(φ=p)=t·V. | Agree |
| §0.2 and §0.5, citation of PhiGammaModulesAndIwasawaCohomology §1.0c | B-pair (B_e, tᵐB_dR⁺): m=−1 gives H⁰=B_e∩t⁻¹B_dR⁺=t⁻¹(B⁺)^(φ=p), bundle O(1); m=0: H⁰=Q_p; m=1: H⁰=0, H¹≠0. | Agree with the README's Examples (O(1), O, O(−1)) |
| §2.9, continuous retraction E_q→H_q | Point: E₀=H₀=B_dR⁺, Q₀=0, identity. Disc, q=0: evaluation at T=0, kernel = zero constant term, bijective onto Q₀. | Agree with CN25 Proposition 7.15, proof, p. 49 |
| §5.5, positivity criterion | r=0: tautology. Slope-1 line, r=1: X=Q_p·e, criterion is λ(e)∈B_cris⁺, tautology. Slope-0 line, r=1: λ=t⁻¹ sends x with θ(x)=1 outside B_dR⁺, hypothesis fails. | Consistent in the cases computed; general case not decided (question) |
| Title, "Close 41 declared supplier gaps" | Gap slugs, merge base against head: removed 5+1+1+7+6+2+8+1+1+1+3+4+1=41 in 13 READMEs, added 0. Description: 32+2+2+5=41. | Agree |
| Description, "These 17 stay declared", "Twelve further declarations" | Table: 3+1+1+1+1+2+5+1+1+1=17 slugs. This roadmap: 23 slugs at the base, 16 at the head = 3 in the table + 12 + proper-pair-resolution-over-c. | Agree |
| Description, files changed | 28 files: 24 READMEs and the four `Suggested.lean` named; nothing outside the pull request's 24 folders. | Agree |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `cc53cfa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 *Needs:* (line 97) | PhiGammaModulesAndIwasawaCohomology §1.0c | yes, on main, README line 524 | yes: B-pairs over a field at d=1, exact tensor equivalence with bundles, duals, cohomology as the difference-map complex | on main; no merge-order edge added upward |
| §0.5 *Needs:* (line 169) | PhiGammaModulesAndIwasawaCohomology §1.0c | yes | yes: the cohomology roof gives H⁰ of the glued bundle | the identification of X_stʳ(M) is §0.5's own statement |
| §0.4 *Needs:* (line 142) | PadicHodgeTheory §§3.4–3.5 | yes, lines 632 and 659 | yes: finite-rank Harder–Narasimhan filtration, weak admissibility, descent data | its filtered degree is t_N−t_H; the README's §0.3 states the sign dictionary |
| §0.10 *Needs:* (line 244) | PadicHodgeTheory §0.5 | yes, line 176 | yes: injective K⊗_(K₀)B_st→B_dR | — |
| §0.10 *Needs:* | PadicHodgeTheory §§3.3–3.5 | yes, lines 609–659 | yes: V_st, Colmez–Fontaine over every complete discretely valued K with perfect residue field, transported to descent data | §3.3 missing from the scope and contract lists (C02) |
| §0.10 *Needs:* | VectorBundlesAndIsocrystalsPartII §0.9 | yes, line 172 | yes: item 3, Hom(tʲB_dR⁺/tᵏB_dR⁺,B_dR)=0 for j<k, general K | — |
| §2.9 *Needs:* (line 538) | LocallyAnalyticDistributions §§0.0–0.2 | yes, lines 44, 254, 287 | yes, as on main | unchanged citation |
| §2.9 *Needs:* | VectorBundlesAndIsocrystalsPartII §§2.8, 4.2–4.3 | yes, lines 476, 698, 720 | yes, as on main | unchanged citation |
| §5.1 *Needs:* (line 841) | AdicSpacesPartIV F1.9; LocallyAnalyticDistributions §0.0; VectorBundlesAndIsocrystalsPartII §0.9 | yes | yes, as on main | only the reference to §0.10 changed |
| §5.3 *Needs:* (line 867) | PadicHodgeTheory §§3.4–3.7 and 5.2 | yes, lines 632–706, 944 | yes, as on main | only the reference to §0.10 changed |
| §5.5 *Needs:* (line 900) | PadicHodgeTheory §0.4 | yes, line 105 | yes: B_cris⁺, its Frobenius, and the two inclusions around B′_cris | supplies the ring, not the criterion |
| §5.5 *Needs:* | VectorBundlesAndIsocrystals, *VS Hom vanishing from torsion period modules* | yes, line 1526 | yes, as on main | unchanged citation |
| Layer 0 Dependencies (line 252) | CrystallineCohomology §CR.4.7; VectorBundlesAndIsocrystalsPartII §§0.9, 6.6–6.7 | yes | list entries | — |
| Contracts, `### From TauCetiRoadmap.PhiGammaModulesAndIwasawaCohomology` | §1.0c | yes | yes | — |

- Source locators read against the text, 6: CN25 Lemma 5.3 (pp. 32–33, CN25 line 1650), Lemma 5.4 (p. 33, line 1670), Remark 5.5(iv) (p. 34, line 1705), Theorem 5.8 and Corollaries 5.9–5.10 (pp. 34–35, lines 1730–1773), Proposition 7.15 proof (p. 49, lines 2427–2444), Remark 9.9(ii) (p. 58, line 2859). Of the seeded sample, §§0.4, 0.10 and 5.4–5.5 fall in or beside changed passages and were read; the others are unchanged since the earlier reviews.
- Library: no `BSt`, semistable period ring or filtered (φ,N)-module carrier at the pinned Mathlib or Tau Ceti (Mathlib has `Mathlib/RingTheory/Perfectoid/BDeRham.lean` only), so the docstring's new line for §0.10 is right that it is not statable.
- Cross-roadmap citations resolved at this head or on main: the 14 rows above.
- Record: against the merge base no heading, layer or item is removed or retitled; two headings added (§0.10, the PhiGammaModulesAndIwasawaCohomology contract); no Lean declaration added or removed; no trace of the five closed slugs remains.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file declares nothing, so the signature and one-tactic probes have no case.
- Description against the head for this folder: the bullet on the five declarations closed in this roadmap (§1.0c; §0.4; new §0.10; §2.9; §5.5), the three rows' worth of declarations kept in the table, the sentence on the twelve further declarations and on PadicHodgeTheory, and the line on this roadmap's module docstring all hold. The new supplier and the new section are stated; nothing is removed or renumbered.
- Other open pull requests: #4628 and #4629 are reported as conflicting in this README and #5417 as merging cleanly; no id this README cites is dropped by an open pull request. The id §7.10.3 that #3027, #4856 and this pull request each add to AlgebraicModuliForArithmeticGeometry is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory; Harder–Narasimhan filtration and weak admissibility of arithmetic filtered modules, and the semistable fundamental complex: owner PadicHodgeTheory §§3.4–3.7, cited here; period Hom from an acyclic (not weakly admissible) module, §0.10: stated only here; B-pair gluing: owner PhiGammaModulesAndIwasawaCohomology §1.0c, cited here.

Source independence: changed passages only; 7 passages compared with 1 source (CN25), none shared beyond formulas; largest share CN25, 158 of 171 source mentions; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. The changed lines state CN25 Lemmas 5.3–5.4, Theorem 5.8 and the splitting in Proposition 7.15 as targets. Rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The journal pagination of CN25 was not compared: the README cites the author manuscript, and pages were read from that text's running heads.
- The description beyond the part quoted to this review, and its sentences about the other 23 folders beyond the totals computed above, were not checked here; each folder has its own review.

## Source issues

- **Misprint** in CN25 at §5.1.2, p. 32: the source says the degree of a filtered module is t_N minus t_H; it should be t_H minus t_N, as Remark 5.5(ii) and the proofs of Lemmas 5.3–5.4 use; affects nothing.
- **Misprint** in CN25 at Lemma 5.3, proof, p. 33: the source says the degree of every subobject of the positive-slope quotient drops by at most one and so stays nonnegative; it should be every quotient object, which is what nonnegative slopes test; affects nothing.
- **Gap** in CN25 at Lemma 5.4, proof, p. 33: the source says to shrink the top nonzero filtration step of M itself by one dimension; it should be done on the positive-slope quotient and pulled back, since a slope-zero summand can carry the top step; affects the proof.
- **Gap** in CN25 at Remark 9.9(ii), p. 58: the source says the elements of M*⊗B_cris all of whose Frobenius iterates lie in M*⊗B_dR⁺ are exactly M*⊗B_cris⁺, without argument; it should be proved, only two inclusions around that set being standard; affects a stated result.

## For the human reviewers

- none
