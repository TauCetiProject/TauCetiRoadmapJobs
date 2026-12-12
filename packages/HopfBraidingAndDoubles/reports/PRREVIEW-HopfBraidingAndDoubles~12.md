# Review of HopfBraidingAndDoubles (pull request #5469 at f3ee3d6)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 116 lines changed since `270c3ff`. The character basis and count are now cited from the pinned Tau Ceti with the right hypotheses, and the three small corrections and the format note of the previous review are repaired. One finding remains, the previous R02 in a new form: the classification of finite groups with at most nine conjugacy classes is now a target here, but the text states neither the list nor a locator for it, and says itself that its two sources have not been read. There is one format note and one question; one question of scope is left for the human reviewers.

## R01 (P2) — The classification of groups with at most nine conjugacy classes is set as a target without its statement or a locator, on sources the text says nobody has read

The new subsection "Complete low-class-number input for the restricted CGR list" asks to "Construct the finite table L₉ of groups with at most nine conjugacy classes, using the presentations and identifications in [VL85, VL86]" (lines 507–509) and to prove that every finite G with `k(G) ≤ 9` is isomorphic to exactly one entry. The table is the whole content of that theorem, and the README does not give it: not the groups, not how many there are for each class number, not the theorem or table of [VL85] or [VL86] where they stand. The needs line then says the two papers' "primary tables and proofs have not yet been independently read or qualified here" (lines 535–536), and the References say "Specific primary table/theorem locators remain unqualified" (lines 664–665). So an implementer is handed a target whose statement exists only in two papers that the roadmap does not locate, and the 33-group classification and the S-separation on it (lines 484–488, 521–525) rest on it. Both papers are behind the publisher's paywall and I could not read them either; what [CGR] itself says (printed pp. 12–14) is that the groups of class number less than 13 are classified in its reference [35], which also gives the centralizer orders. That supports citing the papers; it does not supply the statement.

The smallest change is one of the two the previous review offered. Either state the classification here as a theorem a reader can check against the source: the groups with `k(G) ≤ 9` (or at least their number for each k, and for each group its presentation and centralizers), with the theorem or table numbers and printed pages of [VL85], [VL86] or of the earlier papers that prove each case, read at the source; and drop the two sentences about unread sources. Or, until someone has read them, keep [CGR] Theorem 2 as a cited remark with the two corrected counts and remove the sentences that make the 33-group classification, its S-separation and L₉ targets.

The reduction paragraph is sound as written and can stay under either option: for `k(G) ≥ 10` the class-equation argument of [CGR] gives `r(G) ≥ 10 + 2 + 3 + 4 + 4·5 + 2·6 = 51`, using only that a group with non-trivial centre and at most 2, 3, 4, 5 classes has order at most 2, 3, 4, 8.

## N01 — The new subsection and the References narrate the state of the work

"the missing group-classification interface" (line 506), "have not yet been independently read or qualified here" (lines 535–536), "explicit unproved source/implementation obligations" (lines 537–538) and "remain unqualified" (line 665) describe where the writing stands, not the mathematics. The repair of R01 removes most of them; the rest would read as plain statements of what the subsection proves and from what.

## Questions for the author

- Do [VL85] and [VL86] themselves prove the classification for `k(G) ≤ 9`, or do they prove the cases `k = 10, 11, 12` and tabulate the smaller cases from earlier papers? If the latter, the primary sources for L₉ are those earlier papers and belong in the References with their locators. I could not read either paper (publisher paywall), so I could not settle this.

## Previous findings

- R01 — repaired: lines 330–341 now "reuse `TauCeti.basisIrreducibleCharacter` and `TauCeti.card_irreducibleCharacters`", with the Completeness declarations, in the three needs lines and the supplier contracts; names and hypotheses hold at the pin.
- R02 — partly repaired: the input is now an owned subsection (lines 504–539) with [VL85], [VL86] in the References, but without the list or any locator, on sources the text calls unread; R01 above.
- C01 — repaired: lines 623–627 give `IsMoritaEquivalent.matrix` to Mathlib `RingTheory/Morita/Matrix.lean` and the ring-level characterizations to NoncommutativeFlatness §0.10.
- C02 — repaired: the clause on an additional Hopf-action section is gone (line 635 ends at the stabilizer-cocycle classification).
- C03 — repaired: the description has one validation paragraph for this head and names the four suppliers the change adds.
- N01 — repaired: the unwitnessed sentence is replaced by "it supplies no converse outside the restricted classification below" (lines 478–480).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Character basis and count, cited (lines 330–341, 616–620) | pinned Tau Ceti | `card_irreducibleCharacters`, `basisIrreducibleCharacter` under `[IsAlgClosed k] [Invertible (Nat.card G : k)]`; `ClassFunction.basisOfIrreducibleCharacters`, `le_span_irreducibleCharacters` under `[Finite G] [IsAlgClosed k]`; ℂ satisfies all | holds | none |
| Classification L₉ of groups with `k(G) ≤ 9` (lines 506–514) | README, [CGR] pp. 12–14, [VL85], [VL86] | README: no list, no count, no locator; [CGR]: "class number less than 13 … classified [35]", centralizer orders there; VL papers unreadable | statement absent | R01 |
| Reduction `r(G) ≤ 50 ⇒ k(G) ≤ 9` (lines 516–520) | k(G) = 10, 11 | ℓ(2..6) = 2, 3, 4, 8, 12; at most ℓ(j)−1 classes with `k(C(a)) ≤ j`; k = 10: `10+2+3+4+4·5+2·6 = 51`; k = 11: `11+2+3+4+4·5+3·6 = 58` | holds | none |
| `r(G) = Σ_[a] k(C_G(a))` on the table, 33 groups (lines 521–524) | S₅; [CGR] (2.25), Theorem 2 | S₅: `7+6+5+6+6+4+5 = 39`, source (120, 39); list `8+6+8+7+4 = 33` | holds | none |
| Corrected counts kept (lines 491–493) | D₉; Z₂×S₃ | `(81+7)/2 = 44`; `4·8 = 32 = 2·9+14`; source prints 43 and 44 | hold | none |
| Transport gives no converse (lines 478–480) | reading | the sentence asserts only preservation under `G ≃* H`; no claim on non-isomorphic groups remains | holds | none |
| Matrix Morita attribution (lines 623–629) | Mathlib at the pin | `ModuleCat.matrixEquivalence (i : ι)`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix … [Nonempty ι]` all in `Mathlib/RingTheory/Morita/Matrix.lean` | as cited | none |

The rows for untouched statements stand as in the previous review, of `270c3ff`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Actual centralizer-induced modules | NoncommutativeFlatness §0.10 | yes, on `main` | yes: Morita equivalence of rings by progenerators, idempotent corners and invertible bimodules | matrix theorem now given to Mathlib |
| Actual centralizer-induced modules | FiniteTensorAndExactModuleCategories §0.1 | yes, on `main` | yes: finite-linear refinement of progenerator equivalences | unchanged citation |
| Finite-group double supplier refinements | NoncommutativeFlatness §0.10 | yes, on `main` | yes | as above |
| Finite-group double supplier refinements | FiniteTensorAndExactModuleCategories §0.1 | yes, on `main` | yes | as above |
| Finite-group double supplier refinements | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on `main` | yes: trace and fusion identities, square identity, Verlinde | unchanged citation |
| Finite-group double supplier refinements | TensorGroupActionsAndEquivariantization §1.2 | yes, on `main` | yes: simple objects by stabilizer cocycles | trailing clause removed |

- Source locators checked against the text: 4 in the changed passages ([CGR] (2.25) printed p. 12; Theorem 2 printed p. 13; the proof sketch printed pp. 13–14, CGR lines 564–626; reference [35], CGR line 1649). The seeded sample falls outside the changed passages.
- Library declarations opened at the pin: `TauCeti.card_irreducibleCharacters`, `TauCeti.basisIrreducibleCharacter` (`TauCeti/RepresentationTheory/CharacterTable/Table.lean`); `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, `TauCeti.ClassFunction.le_span_irreducibleCharacters` (`TauCeti/RepresentationTheory/CharacterTable/Completeness.lean`); `IsMoritaEquivalent.matrix`, `ModuleCat.matrixEquivalence`, `moritaEquivalenceMatrix` (`Mathlib/RingTheory/Morita/Matrix.lean`).
- Cross-roadmap citations resolved: 4 sections of 4 roadmaps, all on `main`.
- Record against the merge base: no layer or item removed, retitled or renumbered; 346 insertions, no deletion; `Suggested.lean` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; the file is unchanged and its four signatures stand as read before. `RMat.antipode_sq`, reported as found in no library, is declared in `Suggested.lean`.
- Ownership: no roadmap on `main` and no open pull request whose files I had states a classification of finite groups by class number; FiniteGroupInvariants, CFSGBasicProperties and SymmetricGroupBlocks mention the number of conjugacy classes only in other statements.
- The pull request's title and description agree with this head; the other open pull request touching the folder merges cleanly with it.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData; QuasiHopfAlgebrasAndTwists owns the twisted double `D^ω(G)`; BraidedFusionAndModularData owns the general Verlinde formula and modular action, cited here; the ordinary double of a finite group is owned here; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source ([CGR]), none shared beyond the formula (2.25) and the group names the mathematics forces; [VL85] and [VL86] could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The new sections compute the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), on the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 as read.

## Not verifiable

- [VL85], [VL86] (A. Vera López and J. Vera López, Israel J. Math. 51 (1985) 305–338 and 56 (1986) 188–221): both DOIs resolve only to the publisher's paywalled pages; the README gives no locator into them (R01).

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, by the product rule 4·8 and its formula 2n²+14 at n = 3; affects nothing.

## For the human reviewers

- Scope: README lines 504–539 make the classification of finite groups with at most nine conjugacy classes, with every centralizer identified, a target of a roadmap on Hopf doubles. No roadmap owns it; FiniteGroupInvariants on `main` treats finite-group invariants.
- Licence: [CGR] is cited as arXiv hep-th/0001158v2 only; it is published as Nucl. Phys. B 581 (2000) 679–717. Its Theorem 2 has a sketched proof resting on the tables of [VL85], [VL86], which are paywalled and were not read.
