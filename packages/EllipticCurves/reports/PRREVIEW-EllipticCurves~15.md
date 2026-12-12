# Review of EllipticCurves (pull request #4396 at e24b4c3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 310 changed lines since `2c00ae5`. The new §1.12, the seven rewritten *Needs:* lines, the one added sentence of mathematics and the description were checked against this head, the cited suppliers on `main` and the pinned libraries. The previous finding is repaired: the degree form, `deg(1 − π_q) = #E(𝔽_q)` and the Frobenius subring now stand in §1.12 after the dual and the invariant differential, and the stated needs of Layer 1 have no cycle. Accepted, with two small corrections and three format notes, none blocking; four of the five concern untouched text, and the humans keep the three questions carried over from earlier rounds.

## C01 — Untouched text: `README.md`, §7.1, "Dependency — what is actually missing"

The note lists "restriction maps on continuous cohomology" among the Galois packaging with "none of it upstream yet". Pinned Mathlib has these:

- `ContinuousCohomology.map` (`RepresentationTheory/Homological/ContCohomology/Functoriality.lean`), the map `Hⁿ(G, X) → Hⁿ(H, Y)` along a continuous homomorphism;
- `Field.absoluteGaloisGroup.map`;
- `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), the joint kernel of the restriction maps of a Galois module.

A separate pull request would take these out of the list and cite them. The bullet moved here word for word, so this pull request is not asked to change it. Carried over from the previous review.

## C02 — Untouched text: `README.md`, Layer 3, "Supersingular invariants and the Frobenius over `𝔽_(p²)`" (iii)

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` and the criteria for `j = 0` and `j = 1728` are also stated in ModularCurvesPartII §12.1 on `main` (`gammaZeroPrime_mass`, `Σ_E 1/h_E = (p − 1)/12`). That gives one identity two owners. Have one cite the other in a separate pull request. Carried over from earlier reviews.

## N01 — The heading of §1.3 still ends "and the degree form"

§1.3 now only defines the degree (with `deg 0 = 0` stipulated); the quadratic form is §1.12 (line 677). A reader looking for the form by heading lands in §1.3 first. The heading would read more truly as "The standard isogenies, the hom-group, and the degree"; this is an offer, and the id and the text stay as they are.

## N02 — Untouched text: `README.md`, §1.12, line 694

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the ambiguity. The sentence moved from §1.3 word for word. Carried over.

## N03 — Untouched text: `README.md`, Exact supplier contracts

The contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. §7.1 consumes ProfiniteCohomology, and its *Needs:* line names Layers 2, 3, 4 and 10 and §§5.4 and 9.4 of it. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over.

## Previous findings

The previous review read `22ad5d2`.

- R01 — repaired. "#### 1.12 Quadraticity of the degree, and Frobenius in the endomorphism ring" (line 677) holds the three passages and the ordinary endomorphism-ring target, with "*Needs:* §§1.2, 1.3, 1.7, 1.8; Layer 0.5; Mathlib `QuadraticMap`"; §1.3's line no longer has to name §§1.7–1.8. The stated needs of §§1.1–1.12 are acyclic (order 1.1, 1.2, 1.3, 1.5, 1.4, 1.6, 1.8, 1.7, 1.9, 1.10, 1.11, 1.12).
- C01 — repaired, all five: §1.4 "§§1.1, 1.5"; §1.6 "§§1.1, 1.2, 1.4, 1.5"; §1.7 "§§1.3, 1.4, 1.5, 1.8"; §1.10 "§§1.1, 1.3, 1.4, 1.8"; §7.2 names Layer 5 and `WeierstrassCurve.LFunction`. None of the added edges closes a cycle (§1.5 needs only §1.1; §1.8 needs §§1.1, 1.3).
- C02 — repaired: "Layer 4 → §§4.1–4.4, 4.6 and 4.7", "101 in all"; the head has 21 section headings in this folder.
- C03 — repaired: "Five units already stated their needs and keep them, §4.7's now naming §§4.1 and 4.2".
- C04 — repaired: the description names the move of `v(Δ W) = v(Δ_min) + 12·fᵥ` to Layer 4.5a and now says §1.12 (not §4.1) uses a later predicate.
- C05, C06 — untouched text, carried as C01 and C02.
- N01 — repaired: `WeierstrassCurve.φ`, `WeierstrassCurve.ψ`, `FormalGroup`, `WeierstrassCurve.LFunction` and the `WeierstrassCurve.`-prefixed reduction classes all exist at the pin.
- N02, N03 — untouched text, carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.12 new sentence: every endomorphism `f` is a root of `X² − tX + deg f`, `t = deg(f ∔ 1) − deg f − 1` | `f = 0`; `f = −1`; `f = [n]`; `π₃` on `y² = x³ − x`; `π₅` on `y² = x³ + x` | `t` = 0, −2, 2n, 4−3−1 = 0, 8−5−1 = 2; polynomials `X²`, `(X+1)²`, `(X−n)²`, `X²+3`, `X²−2X+5`; each vanishes at `f` | holds | none |
| §1.12 derivation `f̂ = [t] − f` | expand `(f ∔ 1)^ ∘ (f ∔ 1) = [deg(f ∔ 1)]` | `f̂f + f̂ + f + 1`, so `f̂ + f = [t]`; then `f² − (f + f̂)f + f̂f = 0` | follows from §1.7's bilinearity | none |
| §1.12 rank of `ℤ[π_q]` | `y² = x³ − x` over `𝔽₉`; `y² = x³ + x` over `𝔽₅` | `π₉ = π₃² = [−3]`, rank 1; `π₅ = 1 ± 2i`, rank 2, index 2 in `ℤ[i]` | holds; "at most 2" now derived from the quadratic relation | none |
| §1.12 degree form and point count | `deg 0`, `deg [n]`; `y² = x³ − x` over `𝔽₃` | 0, n²; `deg(1 ∓ π₃) = 1 ± 0 + 3 = 4 = #E(𝔽₃)` | holds; rests on §1.7 (dual) and §1.8 (separability of `1 − π`), both listed | none |
| §1.3 after the move | what remains: `[n]`, `deg [n] = n²`, Frobenius, hom-group, CM vocabulary, `Aut` | Tau Ceti `degree_mulByIntIsogenyOfNeZero` (`Isogeny/MulByInt/Degree.lean`) is proved from `ψ_n`, no dual | needs line true without §§1.7–1.8 | none |
| Layer 1 stated needs | twelve sections | topological order exists (see Previous findings) | no cycle | none |
| §1.4 needs §1.5; §1.6 needs §§1.2, 1.5; §1.7 and §1.10 need §1.8 | converse edges | §1.5 ← §1.1 only; §1.8 ← §§1.1, 1.3; §1.2 ← §1.1 | no cycle | none |
| §7.2 needs line | named declarations | `WeierstrassCurve.bsdQuotient` (`BirchSwinnertonDyer/Quotient.lean`), `TauCeti.Isogeny.localPolynomial_eq_of_hasPotentialGoodReduction` (`TateModule/Isogeny.lean`) present; Layer 5 agrees with the layer's Dependencies | true | none |
| Headlines of `Suggested.lean` (file unchanged) | four theorems | Tate uniformisation, Nagell–Lutz with `4A³ + 27B²`, `LFunction_eq_of_isogeny`, `bsdQuotient_eq_of_isogeny`; elaborated types agree with the README | stand | none |
| §7.1 dependency note (untouched) | pinned Mathlib `ContCohomology/` | `ContinuousCohomology.map`, `tateShafarevich` present | "none upstream" false for restriction maps | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AlgebraicCurves §10.3 | yes, "The elliptic invariant differential" | yes: local Kähler injections, ω generating each local image | on `main` |
| §1.8 | AlgebraicCurves Layer 0 | yes | yes: the constant field as the intersection of the local rings | on `main` |
| §7.1 | ProfiniteCohomology Layers 2, 3, 4, 10 | yes | yes: low-degree complex, comparisons, finite-quotient colimit, all degrees | on `main` |
| §7.1 | ProfiniteCohomology §5.4 | yes, "Inflation-restriction" | yes | on `main` |
| §7.1 | ProfiniteCohomology §9.4 | yes, "The finite-level Galois dictionary" | yes | on `main` |

The seven *Needs:* lines this head rewrites and §1.12's line cite no other roadmap.

- Source locators: the change since the previous head adds or alters none; the seeded targets (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources) lie in text the change neither touches nor affects.
- Library declarations opened at the pins: Mathlib `WeierstrassCurve.φ`, `WeierstrassCurve.ψ` (`DivisionPolynomial/Basic.lean`), `FormalGroup` (`RingTheory/FormalGroup/Basic.lean`), `QuadraticMap`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.IsMinimal`, `minimal`, `HasGoodReduction`, `HasMultiplicativeReduction`, `HasSplitMultiplicativeReduction` (`EllipticCurve/Reduction.lean`); Tau Ceti `WeierstrassCurve.bsdQuotient`, `TauCeti.Isogeny.localPolynomial_eq_of_hasPotentialGoodReduction`, `degree_mulByIntIsogenyOfNeZero`, `Isogeny/Dual/QuadraticRelation.lean`.
- Cross-roadmap citations: 6 resolved on `main` (table). No roadmap on `main` cites EllipticCurves §1.3 or §1.12 by number.
- The record: 12 layers at the merge base and at this head; no heading removed; 21 section headings added.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean` (unchanged): four `sorry` warnings (lines 43, 65, 84, 97), no error.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file changes outside the five roadmap folders of this pull request.
- Description against the head: the EllipticCurves entry matches (§§1.1–1.12, §§4.1–4.4, 4.6, 4.7, §§7.1–7.3; the added sentence in §1.12; the moved comparison clause). It states that §1.12 uses Layer 3's ordinary predicate, which comes later; that ordering is the one `main` has between Layers 1 and 3. #4629 also changes this README, and the description gives the rule for the two (whichever merges second is rebased).

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods; nothing shared with the changed passages (each cites EllipticCurves by whole layers, which still reach every section). ModularCurvesPartII §12.1 shares Layer 3's mass identity (untouched; C02).

Source independence: changed passages only; 10 passages compared (eight *Needs:* lines, the added sentence of §1.12 and its connecting clause) with 0 sources, none carrying a locator or source wording; largest share AEC, 49 of about 70 locators, text not read; no layer is added, removed or reordered, so contents were not compared.

Research link: §7.2 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3) and §7.3 states BSD over ℚ; §1.12's degree form is the input to Hasse's bound. The README names SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems as consumers. Rests on the README overview and MilneADT.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance): the external revisions it names were not opened. The passage is untouched.
- Whether #4628 and #4629 still carry this folder's text word for word after the new §1.12 was not rechecked.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 70) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 (for example line 323, "(AEC II.2, III.4–6, IV)") and two section comments of `Suggested.lean` carry AEC chapter numbers. This change leaves them untouched.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
