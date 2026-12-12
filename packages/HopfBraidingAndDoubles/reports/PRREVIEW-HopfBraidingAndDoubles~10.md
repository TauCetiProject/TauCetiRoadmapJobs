# Review of HopfBraidingAndDoubles (pull request #5469 at 270c3ff)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 280 changed lines since `d39b787`. The two findings of the previous review are repaired (the search-and-certificate procedure is replaced by a finiteness theorem and a transport theorem, and every new section now has a needs line whose citations resolve), and the new mathematics was recomputed and holds, including the claim that S separates the 33 groups of [CGR] Theorem 2. Two findings remain: the text sets as a target "here" the theorem that irreducible characters form a basis of class functions, which the pinned Tau Ceti already proves, and the restricted 33-group classification is a target whose proof rests on a classification of groups with few conjugacy classes that nothing owns. There are three small corrections and one format note; one question of scope is left for the human reviewers.

## R01 (P2) — The character basis and the count `|Irr(C)| = |ConjClasses(C)|` are set as targets here, but the pinned Tau Ceti already proves them

An implementer told to "prove here" a theorem would prove again what the library has, and the three sentences that say it is this roadmap's target are untrue at the pin. In "Actual centralizer-induced modules" the text has "For every finite centralizer C over ℂ, prove here that its irreducible characters form a basis of the complex class functions on C, and hence `|Irr(C)|=|ConjClasses(C)|`" (lines 330–332); its needs line says the "character-count comparison" is a target here (lines 340–341); and the supplier refinements say "character spanning/count … remain finite-double targets here" (lines 566–567).

At the pinned Tau Ceti, `TauCeti/RepresentationTheory/CharacterTable/Table.lean` has `TauCeti.card_irreducibleCharacters : Nat.card (irreducibleCharacters k G) = Nat.card (ConjClasses G)` for a group whose order is invertible in an algebraically closed field `k`, with `TauCeti.basisIrreducibleCharacter` (the irreducible characters as a basis of the class functions); `TauCeti/RepresentationTheory/CharacterTable/Completeness.lean` has `TauCeti.ClassFunction.basisOfIrreducibleCharacters` and `TauCeti.ClassFunction.le_span_irreducibleCharacters`. These apply to every centralizer over ℂ. The smallest change: replace "prove here that …" by a citation of these declarations, move them into the needs lines of this subsection, of "CGR S/T and the finite function carrier" and of the rank-bound subsection (which all rely on "the character-count comparison"), list them in the supplier contracts, and drop the character basis and count from the three lists of targets. The sentence on the proof route (lines 333–334) then goes with it.

## R02 (P2) — The restricted 33-group classification is a target whose proof rests on a classification of groups with few conjugacy classes that no section, supplier or library declaration provides

The text asks to "State the corresponding restricted classification and S-distinguishing theorems" and says "Their proof requires the low-class-number reduction and completeness results cited in [CGR, reference 35]" (lines 474–477); the needs line repeats it as "its stated additional group-classification inputs" (lines 487–488). So a target of this roadmap cannot be proved from what the roadmap, its suppliers and the pinned libraries state: [CGR], printed pp. 13–14, reduces `r(G) ≤ 50` to class number `k(G) ≤ 9` and then reads the groups and their centralizer orders from the tables of A. Vera López and J. Vera López (Israel J. Math. 51 (1985) and 56 (1986)), and calls the rest straightforward. That classification is not a target here, is not in the References, and I found it in no roadmap on `main` or in an open pull request, nor in the pinned libraries. The roadmap's own bound `|G| ≤ 50^(2^49)` does not replace it, as the text itself says.

Either make the input a target: state the classification of finite groups with at most 9 conjugacy classes, with their centralizer orders, as a section here with the primary source and its locators in the References, and cite that section in the needs line; or keep [CGR] Theorem 2 as a cited remark (with the two corrected counts) and remove the sentence that asks for the classification and S-distinguishing theorems to be stated. The S-distinguishing claim itself is sound for the list: the pairs of equal order and equal rank are separated by S (computed in the collapsed evidence), so it can stay as a target relative to the list if the first option is taken.

## C01 — `IsMoritaEquivalent.matrix` is Mathlib's, not a section of NoncommutativeFlatness

In "Finite-group double supplier refinements" (line 569) the text says "NoncommutativeFlatness §0.10 supplies `IsMoritaEquivalent.matrix`". That theorem is declared in Mathlib (`Mathlib/RingTheory/Morita/Matrix.lean`, beside `ModuleCat.matrixEquivalence` and `moritaEquivalenceMatrix`), and NoncommutativeFlatness §0.10 lists it among its own Mathlib needs. Say that Mathlib supplies all three, and that §0.10 supplies the ring-level equivalences of Morita equivalence (progenerator, full idempotent corner, invertible bimodules) if those are used.

## C02 — The clause on "an additional Hopf-action section" still points at nothing a reader can find

The supplier refinements end with "the explicit double-block construction does not rely on an additional Hopf-action section" (lines 577–578). The previous round's remark is repaired in the subsection itself, but this clause keeps the reference: no roadmap is named, and TensorGroupActionsAndEquivariantization on `main` has no section on Hopf actions. Drop the clause; the sentence before it already says what §1.2 supplies.

## C03 — The description carries two validation paragraphs that disagree and does not name the suppliers the change adds

The description says "Validation: complete source, README and body crossreview pending. New-head CI not yet run." and, further down, "independent pinned-source and complete-README/body review PASS. Current-head hosted build passed". Keep the one that describes this head. It also says "Every new section names exact supplier contracts" without saying which roadmaps become suppliers: NoncommutativeFlatness §0.10, FiniteTensorAndExactModuleCategories §0.1, BraidedFusionAndModularData §§1.1, 2.1–2.2 and TensorGroupActionsAndEquivariantization §1.2 are new in the needs lines and the supplier contracts; one sentence naming them would tell a reader what the change adds to the dependency graph.

## N01 — "Equal modular matrices do not in general imply isomorphic groups" has no witness

The sentence (lines 467–468) is true (isocategorical non-isomorphic groups have braided-equivalent doubles), but the text gives neither an example nor a source. A reference, or one named pair of groups, would let a reader check it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Character basis and count, "prove here" (lines 330–332) | pinned Tau Ceti | `TauCeti.card_irreducibleCharacters`, `basisIrreducibleCharacter`, `ClassFunction.le_span_irreducibleCharacters` under `IsAlgClosed k`, `Invertible (Nat.card G : k)` | already proved | R01 |
| Restricted classification, 33 groups (lines 471–480) | [CGR] Theorem 2 list | 8+6+8+7+4 = 33; proof reduces to `k(G) ≤ 9` and tables of its reference [35] (CGR lines 605–626) | statement matches source; input unowned | R02 |
| Corrected counts | D₉; Z₂×S₃ | `(81+7)/2 = 44`; centralizers G, G, Z₆, Z₆, Z₂², Z₂²: `6+6+6+6+4+4 = 32 = 4·8` | hold | none |
| S separates the list | pairs of equal `(|G|, r)` | D₄/Q₈: `Tr S = 6` vs `2`; D₈/Q₁₆/SD₁₆: `6, 2, 4`; Z₂×S₃ real, Dic₃ has entry `−i/4`; D₉ has `(2/9)cos(4π/9)`, Z₃²⋊Z₂ entries in ℚ(ζ₃); Z₄ has `i/4`, Z₂² real | holds | none |
| `r(G) ≤ R ⇒ |G| ≤ R^(2^(R−1))` | R = 1; k = 1, 2; G = C₂ | `P_j q_j = P_j − Σ P_j/d_i ∈ ℤ_{>0}`; `d₁ ≤ k`; `d_j ≤ (k−j+1)k^(2^(j−1)−1)`; C₂: k = 2, `|G| = 2 ≤ 4`, r = 4, bound 65536 | holds | none |
| Finite family of classes with `r(G) ≤ R` | R = 1 | only the trivial group: `r(1) = 1`, `B_1 = 1` | holds | none |
| Transport of S, T along `f : G ≃* H` | general | `G(a,b)`, centralizers and characters pull back; formulas (2.12), (2.14) are sums over transported sets | holds | none |
| Mathlib induction against the left tensor model (lines 342–346) | `Representation.ind`, action `⟦h₁⊗a⟧ ↦ ⟦h₁h⁻¹⊗a⟧` | relation `[ch⊗cw] ↦ h⁻¹c⁻¹⊗cw = h⁻¹⊗w`; action `[hg⁻¹⊗w] ↦ gh⁻¹⊗w` | holds | none |
| Block isomorphism and `ModuleCat.matrixEquivalence` (lines 303–320) | `Matrix.lean` at the pin | needs an index `i : ι`, hence "nonempty class"; `moritaEquivalenceMatrix` over a base `R₀` | as cited | C01 |
| S, T formulas against [CGR] (2.12), (2.14) | vacuum row | `S_0i = |K_b|ψ(1)/|G|`, `S_00 = 1/|G|`; `T = χ(a)/χ(e)` | match source | none |
| `ord(T) = exp(G)`; factoring through `SL₂(ℤ/mℤ)` | trivial G; general | `x^m = 1` makes `p_A` depend on residues; `T^n = 1` forces `a^n = 1` in the regular module of `C_G(a)` | holds | none |
| `S_CGR = Tr(M⁻¹)/|G|` | C₃, i = (1,0), j = (0,1) | `Tr M/3 = ζ₃/3`, `S = ζ₃⁻¹/3` | holds | none |
| 3.1 (affected: EGNO presentation) | EGNO (7.46), (7.47) | both in §7.14, EGNO lines 8257, 8276; factor `H ⊗ H*cop` | locators hold | none |
| 3.2 (affected: Drinfeld map convention) | EGNO Proposition 8.3.8, Example 8.3.9 | `R = Σ h_i ⊗ h_i*`, map `f ↦ (id⊗f)(R₂₁R)`; `R = Σ g ⊗ δ_g` (EGNO lines 9883–9897) | locators hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Finite-group double: exact basis and convention comparisons | HopfologicalAlgebra Layers 1–3 | yes, on `main` | yes: antipode bijectivity, Hopf modules, finite duals | as in the existing contracts |
| Finite-group double: exact basis and convention comparisons | QuantumGroups §8.5 | yes, on `main` | yes: finite-module tensor and duals | as in the existing contracts |
| Actual centralizer-induced modules | NoncommutativeFlatness §0.10 | yes, on `main` | yes: ring Morita equivalences; the matrix theorem it names is Mathlib's | C01 |
| Actual centralizer-induced modules | FiniteTensorAndExactModuleCategories §0.1 | yes, on `main` | yes: `k`-linear refinement and restriction to finite-dimensional modules of a progenerator equivalence | the particular restriction is a target here |
| Same-carrier trace, twist and fusion comparison | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on `main` | yes: S and fusion identities, `S²`, Verlinde for modular categories | hypotheses stated in the text |
| Same-carrier trace, twist and fusion comparison | TensorGroupActionsAndEquivariantization §1.2 | yes, on `main` | yes: simple equivariant objects by stabilizer cocycles; cited as not reconstructed | C02 |

- Previous findings: R01 repaired (no table search, filter, certificate or checker remains; lines 456–469 state the finite-family and transport theorems); R02 repaired (four needs lines and a supplier subsection; the character count it asked about is in Tau Ceti, hence R01 above); C01 partly (C02 above); N01 and N02 repaired.
- Source locators checked against the text: 9 ([CGR] (2.12), (2.13), (2.14), (2.15), (2.25), Theorem 2 with the paragraph after it and the reduction to `k(G) ≤ 9`; [EGNO] (7.46), (7.47), Proposition 8.3.8, Example 8.3.9).
- Library declarations opened at the pin: `ModuleCat.matrixEquivalence`, `ModuleCat.toMatrixModCat`, `MatrixModCat.toModuleCat`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix` (`Mathlib/RingTheory/Morita/Matrix.lean`); `Representation.ind` (`Mathlib/RepresentationTheory/Induced.lean`); `FDRep.char_orthonormal` (`Mathlib/RepresentationTheory/Character.lean`); the `IsSemisimpleModule k[G] V` instance (`Mathlib/RepresentationTheory/Maschke.lean`); `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`); `TauCeti.card_irreducibleCharacters`, `TauCeti.basisIrreducibleCharacter` (`TauCeti/RepresentationTheory/CharacterTable/Table.lean`); `TauCeti.ClassFunction.basisOfIrreducibleCharacters` (`TauCeti/RepresentationTheory/CharacterTable/Completeness.lean`).
- Cross-roadmap citations resolved: 6 in the changed text, all on `main`; none of the cited roadmaps cites HopfBraidingAndDoubles.
- Record against the merge base: no layer or item removed, retitled or renumbered; 280 insertions, no deletion; `Suggested.lean` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; the file is unchanged, the four elaborated signatures were read against the README and none has lost a binder. `RMat.antipode_sq`, reported as found in no library, is declared in `Suggested.lean`.
- Headline theorems (R-matrix and braiding dictionary, ribbon dictionary, double and centre equivalence) are untouched; the change refines the finite-group worked example and adds no headline, so nothing new is owed in `Suggested.lean`. The downstream-use check belongs to a full review and was not run.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData; QuasiHopfAlgebrasAndTwists owns the twisted double `D^ω(G)` (its open revision states a rank bound for the twisted family by the same class-equation argument, for its own objects); BraidedFusionAndModularData owns the general Verlinde formula and modular action, cited here; the ordinary double of a finite group is owned here; nothing else shared.

Source independence: changed passages only; 7 passages compared with 2 sources ([CGR], [EGNO]), none shared beyond formulas and the list of groups the mathematics forces; largest share of the new locators [CGR], 9 of 11; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The new sections compute the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), on the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 as read.

## Not verifiable

- [CGR] reference [35] (A. Vera López and J. Vera López, Israel J. Math. 51 (1985) and 56 (1986)): not read; the README cites it only through [CGR] (R02).
- [Kassel]: not cited by the changed text; not opened.

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, by the product rule 4·8 and its formula 2n²+14 at n = 3; affects nothing.

## For the human reviewers

- Scope: the last new subsection (README lines 471–480) makes [CGR] Theorem 2 a target; its proof needs the classification of finite groups with at most 9 conjugacy classes. Whether that belongs in a roadmap on Hopf doubles is yours to decide (R02).
- Licence: [CGR] is cited as arXiv hep-th/0001158v2 only; it is published as Nucl. Phys. B 581 (2000) 679–717. Its Theorem 2 has a sketched proof resting on external tables.
