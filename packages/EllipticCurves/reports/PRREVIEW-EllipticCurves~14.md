# Review of EllipticCurves (pull request #4396 at 22ad5d2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 243 changed lines since `2c00ae5`. The new *Needs:* paragraphs, the moved and changed text, and the description were checked against this head, the cited suppliers on `main` and the pinned Tau Ceti proofs. One finding blocks: §1.3's *Needs:* line leaves out the dual (§1.7) and the invariant differential (§1.8), which its degree form and the identity `deg(1 − π_q) = #E(𝔽_q)` rest on, and adding them would create two cycles, so the degree form has to move to a later section. There are also six small corrections (three on the description, two on untouched text) and three format notes, and the humans keep the three questions carried over from earlier rounds.

## R01 (P2) — §1.3's degree form rests on §1.7 and §1.8, which its *Needs:* line omits; listing them closes two cycles

The *Needs:* line of §1.3 (line 481) names only §§1.1, 1.2 and Layer 0.5. So the section lists offer §1.3 as soon as those are done. But two of its statements cannot be proved before §1.7 and §1.8, and both of those sections list §1.3 among their own needs (lines 591 and 648). The first is the quadraticity and positive-definiteness of the degree (line 462). The second is the identity `deg(1 − π_q) = #E(𝔽_q)` (line 397), which Layer 3 consumes as "the Layer-1 identity".

How I know:

- **The quadratic form needs the dual.** Its input is §1.7's bilinearity of `(φ, ψ) ↦ φ̂ ∘ ψ`, from which AEC III.6.3 derives the form. At the Tau Ceti pin, `TauCeti.Isogeny.Hom.degreeForm` is defined in `Isogeny/Dual/Degree.lean` from `TauCeti.Isogeny.Hom.dual_add`. The docstring of `Isogeny/Hom/Degree.lean` says that bilinearity "is proved … from additivity of the dual".
- **The point-count identity needs the invariant differential.** `TauCeti.Isogeny.degree_oneSubFrobeniusIsogeny_eq_pointCount` (`Isogeny/OneSubFrobenius/Degree.lean`) rests on `isSeparable_oneSubFrobeniusIsogeny`. That lemma is proved from `(1 − π)^*ω = ω` by the differential criterion (`OneSubFrobenius/Separable.lean`, Silverman III.5.5), which is §1.8's separability criterion and additivity.
- **The other direction holds too.** §1.7 builds the dual from §1.3's `[deg φ]`, and §1.8 uses §1.3's `[n]` and the sum in the hom-group.

The cut puts a prerequisite of §§1.7–1.8 (`[n]`, the hom-group and its addition) in the same section as a consequence of them (the degree form). The smallest change that makes §1.3's *Needs:* true without a cycle is the one this pull request already made for Verschiebung (§1.11). Move these three passages into a new section after §1.8, for instance §1.12, the degree form, with *Needs:* §§1.3, 1.7, 1.8:

- the sentence beginning "⚠ The hard core of the layer";
- the identity `deg(1 − π_q) = #E(𝔽_q)`;
- the Check on the degree form.

The ordinary endomorphism-ring target uses the same form and could move with them.

## C01 — Five more *Needs:* lines leave out a section that their statement rests on

Each of these is a forward reference that creates no cycle, so adding the section to the line is enough.

- **§1.4 (line 503).** The factorisation `φ = φ_sep ∘ F^r`, with uniqueness, applies §1.5's factorisation theorem. Tau Ceti's `Isogeny/RelativeFrobenius/Factorisation.lean` imports `Isogeny/Factorisation.lean`. Add §1.5.
- **§1.6 (line 554).** Exhaustiveness identifies a separable isogeny with the Vélu quotient by its kernel. That needs §1.5 and the kernel as a set of points (§1.2): Tau Ceti's `Velu/Isogeny.lean` imports `Isogeny/Factorisation.lean`, and `Velu/Exhaustive.lean` imports `PointHom/Kernel.lean`. Add §§1.2 and 1.5.
- **§1.7 (line 591).** The separable step needs `Kˢᵉᵖ(W₁)/φ^*Kˢᵉᵖ(W₂)` to be Galois with group `ker φ`, citing AEC III.4.10(b),(c). That needs `#ker φ = deg φ`, which is §1.8's separable-implies-unramified milestone. Add §1.8.
- **§1.10 (line 685).** "Nonzero linear coefficient exactly when `φ` is separable" is §1.8's separability criterion read on formal groups. Tau Ceti's `coeff_one_formalSeries_ne_zero_iff_isSeparable` (`FormalSeries/Order.lean`) imports `Isogeny/Unramified.lean`. Add §1.8.
- **§7.2 (line 2067).** `LFunction_eq_of_isogeny` is a statement about Mathlib's `WeierstrassCurve.LFunction`, which the line does not name. The layer's Dependencies (line 2098) also say that Cassels' theorem comes after Layer 5, which the line leaves out. Add both, or remove Layer 5 from that sentence if it is not used.

## C02 — The description's list of EllipticCurves sections leaves out §4.7

The description says "Layer 4 → §§4.1–4.4 and 4.6 (no §4.5, which Layers 4.5a and 4.5b carry)". The head also has "#### 4.7 A Galois-stable subgroup of order `p` at a good odd prime" (line 1216), so this folder gains 20 sections, not 19. Text that would be right: "Layer 4 → §§4.1–4.4, 4.6 and 4.7 (no §4.5, which Layers 4.5a and 4.5b carry)". The total "99 in all" should be recounted to match.

## C03 — "This README stated no needs before" is false at the merge base

At `2c00ae5` five units already carry *Needs:* lines:

- Layer 2's characters of a Galois-stable subgroup;
- Layer 3's supersingular invariants;
- the Layer 4 unit that is now §4.7;
- two units of Layer 5.

This pull request also rewrites the last clause of §4.7's line to cite §§4.1 and 4.2. Text that would be right: "Five units already stated their needs and keep them, §4.7's now naming §§4.1 and 4.2; every *Needs:* paragraph that closes a section is new text, written from what each section's statements use."

## C04 — The description says §4.1 still uses an exponent of Layer 4.5a, but this head moves that clause out of §4.1

The description says "Open in the text and left as written: `EllipticCurves` §4.1 uses an exponent of Layer 4.5a", and that "Targets … move verbatim". At this head, §4.1's local minimal discriminant no longer carries the comparison `v(Δ) = v(Δ_min) + 12·fᵥ`. The comparison now stands in Layer 4.5a's Weierstrass class (line 1392), and §4.1 mentions neither `fᵥ` nor Layer 4.5a. Text that would be right: "In EllipticCurves the comparison `v(Δ W) = v(Δ_min) + 12·fᵥ` moves from §4.1 to Layer 4.5a's Weierstrass class, where `fᵥ` is defined. Open in the text and left as written: `EllipticCurves` §1.3 uses Layer 3's ordinary predicate, which comes later; …"

## C05 — Untouched text: `README.md`, §7.1, "Dependency — what is actually missing" (lines 1966–1995)

The note lists "restriction maps on continuous cohomology" among the Galois packaging with "none of it upstream yet" (lines 1983–1988). Pinned Mathlib has these:

- `ContinuousCohomology.map` (`RepresentationTheory/Homological/ContCohomology/Functoriality.lean`), the map `Hⁿ(G, X) → Hⁿ(H, Y)` along a continuous homomorphism;
- `Field.absoluteGaloisGroup.map`;
- `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), the joint kernel of the restriction maps of a Galois module.

A separate pull request would take these out of the list and cite them. The bullet moved here word for word, so this pull request is not asked to change it.

## C06 — Untouched text: `README.md`, Layer 3, "Supersingular invariants and the Frobenius over `𝔽_(p²)`" (iii), line 988

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` and the criteria for `j = 0` and `j = 1728` are also stated in ModularCurvesPartII §12.1 on `main` (`gammaZeroPrime_mass`, `Σ_E 1/h_E = (p − 1)/12`). That gives one identity two owners. Have one cite the other in a separate pull request. Carried over from an earlier review.

## N01 — Some new *Needs:* lines name a module or path where a declaration is meant, or give a name without its namespace

Examples:

- `WeierstrassCurve.DivisionPolynomial` (line 481) is a Mathlib folder, not a declaration.
- `RingTheory/FormalGroup` (line 685) and `.../EllipticCurve/LFunction.lean` (line 2084) are paths. The declaration in the last is `WeierstrassCurve.LFunction`.
- `HasGoodReduction`, `HasMultiplicativeReduction`, `HasSplitMultiplicativeReduction` and `IsMinimal` (lines 1098 and 1214) lack the `WeierstrassCurve.` prefix.

## N02 — Untouched text: `README.md`, §1.3, line 434

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the ambiguity. Carried over from the previous review.

## N03 — Untouched text: `README.md`, Exact supplier contracts

The contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. §7.1 consumes ProfiniteCohomology, and its new *Needs:* line names Layers 2, 3, 4 and 10 and §§5.4 and 9.4 of it. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over from the previous review.

## Previous findings

The previous review (of pull request #4811 at `340fcd3`) had no finding of its own.

- N01 — not repaired, and untouched by this change: "`a₃ = 0`, so over `𝔽₉` the Frobenius is `π₉ = π₃² = [−3]`" (line 434). Carried as N02.
- N02 — not repaired, and untouched: the contracts still have three subsections (line 2487 onwards). Carried as N03.
- D01 — stands on `main` (ModularCurvesPartII §12.1) and is untouched here. Carried as C06.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 local minimal discriminant (sentence shortened) | `y² = x³ − x` over `ℚ₂`; scaled by `aᵢ ↦ 2ⁱaᵢ` to `y² = x³ − 16x` | `v₂(Δ)` = 6 and 18 = 6 + 12; minimal ideal `(2⁶)` for both | holds | none |
| Layer 4.5a Weierstrass class, comparison clause (moved here) | same pair; `p = 3`; non-integral `y² = x³ − x/16` | `f₂ = (18 − 6)/12 = 1`; `(2¹⁸) = (2⁶)·(2)¹²`; `f₃ = 0`; non-integral gives −1, excluded by "integral model" | holds | none |
| Layer 4 opening: no §4.5 | headings at this head | §§4.1–4.4, 4.6, 4.7; Layers 4.5a, 4.5b; no 4.5 | true | none |
| §1.3 degree form against its *Needs:* | Tau Ceti `Hom.degreeForm`, `degree_oneSubFrobeniusIsogeny_eq_pointCount`; `y² = x³ − x` over `𝔽₃` | built from `dual_add` (§1.7) and `(1 − π)^*ω = ω` (§1.8); `deg(1 ∓ π₃) = 1 ± 0 + 3 = 4 = #E(𝔽₃)` | needs §§1.7, 1.8, which need §1.3: two cycles | R01 |
| §1.4 `φ = φ_sep ∘ F^r` | `[5]` on `y² = x³ + x`/`𝔽₅`; `[3]` on `y² = x³ − x`/`𝔽₃` | deg 25: r = 1, deg φ_sep = 5; deg 9, purely inseparable: r = 2, φ_sep an isomorphism; proof imports `Isogeny/Factorisation.lean` | holds; needs §1.5 | C01 |
| §1.7 dual | `y² = x³ − x`/`𝔽₃` | `π₃² = [−3]`, `π̂₃ = −π₃`, `π₃ ∘ π̂₃ = [3]`; separable step uses `#ker φ = deg φ` | holds; needs §1.8 | C01 |
| §1.10 formal group, linear coefficient | `F(z, z)`; `[p]` in characteristic p; `T ↦ T^p` | `[2](z) = 2z − a₁z² + …`; coefficient p = 0 and Frobenius 0, both inseparable; proof imports `Isogeny/Unramified.lean` | holds; needs §1.8 | C01 |
| §1.11 Verschiebung (split out) | `y² = x³ − x`/`𝔽₃`; `y² = x³ + x`/`𝔽₅` | #E = 4, a = 0: supersingular, V purely inseparable; #E = 4, a = 2: ordinary, V separable; deg V = p²/p | holds; *Needs:* §§1.3, 1.4, 1.7 complete | none |
| §7.2 BSD quotient, Cassels | 11.a2, 11.a3 | 1.26921·5/25 = 0.25384; 6.34605·1/25 = 0.25384; `LFunction_eq_of_isogeny` uses `WeierstrassCurve.LFunction` | holds; *Needs:* incomplete | C01 |
| §7.3 BSD statement (split out) | rank 0; Mathlib file | Reg = 1, leading term `L(E, 1)`; `WeierstrassCurve.LFunction` in `Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean` | holds | none |
| §7.1 dependency note (moved, untouched) | pinned Mathlib `ContCohomology/` | `ContinuousCohomology.map`, `ContinuousCohomology.tateShafarevich` present | "none upstream" false for restriction maps | C05 |
| Headlines of `Suggested.lean` (file unchanged) | four theorems | Tate uniformisation, Nagell–Lutz with `4A³ + 27B²`, `LFunction_eq_of_isogeny`, `bsdQuotient_eq_of_isogeny`; none closes in one tactic | stand | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AlgebraicCurves §10.3 | yes, "The elliptic invariant differential" | yes: local Kähler injections, ω generating each local image, classification of places, exact constants | on `main` |
| §1.8 | AlgebraicCurves Layer 0 | yes | yes: `k̃ = ⋂_P 𝒪_P` | on `main` |
| §7.1 | ProfiniteCohomology Layers 2, 3, 4, 10 | yes | yes: explicit low-degree complex, comparisons, finite-quotient colimit, all degrees | on `main` |
| §7.1 | ProfiniteCohomology §5.4 | yes | yes: inflation–restriction, discrete coefficients, any topological group | on `main` |
| §7.1 | ProfiniteCohomology §9.4 | yes | yes: the finite-level Galois dictionary | on `main` |

- Source locators: the change adds or alters none. For the moved §7.2 citations, Milne ADT Lemma 7.1(a) and Theorem 7.3 were read (MilneADT lines 3624 and 3666); the notes credit Cassels 1965 for elliptic curves.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 14 in Tau Ceti (`Hom.degreeForm`, `dual_add`, `degree_oneSubFrobeniusIsogeny_eq_pointCount`, `isSeparable_oneSubFrobeniusIsogeny`, the relative-Frobenius factorisation, `coeff_one_formalSeries_ne_zero_iff_isSeparable`, `nsmul_surjective`, `dual`, `sha`, `finite_selmerGroup`, `bsdQuotient`, `BirchSwinnertonDyerConjecture`, `ForcedDiscrete`, `ofDiscreteModule`) and 8 in Mathlib (the reduction classes, `VariableChange`, `EssFiniteType.of_comp`, `continuousCohomology`, `ContinuousCohomology.map`, `tateShafarevich`, `LFunction`, `RingTheory/FormalGroup`).
- Cross-roadmap citations: the 6 in the new *Needs:* lines resolve on `main` (table). No roadmap on `main` cites an EllipticCurves section by number.
- The record: 12 layers at the merge base and at this head, and no heading removed. Every moved passage is word for word except the comparison clause (§4.1 to Layer 4.5a), the §4.7 *Needs:* clause and §7.1's pointer to §7.3.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`, which is unchanged: four `sorry` warnings (lines 43, 65, 84, 97) and no error.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: the worker's all passed. There are no changes outside the five folders the brief names.
- Overlaps: #4628 and #4629 carry this pull request's Layer 1 and Layer 7 text word for word (they are stacked on it). So §1.3, §1.8 and §4.1 are one addition, not two adders. No id this README cites is dropped by an open pull request.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods; nothing is shared with the changed passages. EllipticCurvePeriodsAndModularParametrizations cites EllipticCurves Layers 4 and 7 as whole layers, which still reach §§4.1–4.7 and §§7.1–7.3. ModularCurvesPartII §12.1 shares Layer 3's mass identity (untouched; C06).

Source independence: changed passages only. 25 passages were compared, against 0 readable sources: 20 *Needs:* lines, the sentence on §4.5, the comparison clause, the shortened §4.1 sentence, the §4.7 clause and the §7.1 pointer. None carries a locator or source wording. The largest share of locators is AEC, 49 of about 70, whose text was not read. No layer is added, removed or reordered, so the contents were not compared.

Research link: §7.2 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne ADT I.7.1(a) and I.7.3, read), and §7.3 states BSD over ℚ. The README names SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems as consumers of §7.1's Selmer groups and Ш. This line rests on the README overview and MilneADT.

## Not verifiable

- AEC and ATAEC (Silverman) are not in the sources cache. The change adds no locator to them.
- "Pinned sources" (Provenance): the external revisions it names were not opened. The passage is untouched.
- Merge conflicts of #4628 and #4629 with this head in other roadmaps' READMEs were not rerun; that is the business of those folders' reviews.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, run by hand, reports the four other roadmap folders this pull request adds or changes (QuadraticFormInvariants, ReductiveGroups, VonNeumannAlgebras, ZerosOfLFunctions) as changes outside the folder. They are this pull request's own roadmap folders, each with a review of its own, and no file changes outside those five folders.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 70) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 (for example line 323, "(AEC II.2, III.4–6, IV)") and two section comments of `Suggested.lean` carry AEC chapter numbers. This change leaves them untouched.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
