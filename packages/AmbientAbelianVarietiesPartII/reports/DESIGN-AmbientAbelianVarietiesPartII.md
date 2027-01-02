# Report: DESIGN-AmbientAbelianVarietiesPartII

Design of AmbientAbelianVarietiesPartII, Part II of AmbientAbelianVarieties (triage verdict part-ii, base AmbientAbelianVarieties). Files written: `packages/AmbientAbelianVarietiesPartII/design/README.md`, `packages/AmbientAbelianVarietiesPartII/design/plan.json` (2 layers, 6 sections, 20 Checks, 1 planned supplier addition), `packages/AmbientAbelianVarietiesPartII/sources.toml` (cited_for and one locator updated to the design's ids), and this report. No Lean was run: this brief names no Lean command, so every library name was checked by reading its declaration in the pinned sources (section 9).

## 1. What the design covers

- **Layer 4, line bundles** (filed §§1–2): 4.1 line bundles as classes of frames, regularity, frames, patching, sections, trivialising sections, Pic(X), cls; 4.2 the hyperplane bundle, completion, fullness and saturation, pullback along regular maps with presentations as sections, products, slices and closed subsets; 4.2d (new section) the comparison with the scheme: regular functions = O_𝒳 on closed points, ℒ_L with evaluation bases, the bijection with invertible sheaves with bases, Pic(X) ≅ `TauCeti.AlgebraicGeometry.LineBundleClass` 𝒳, O(1) and the twisting sheaf, pullback and products, and the properties of 𝒳 for irreducible X that the cube law needs.
- **Layer 5** (filed §§3–5): 5.3 the cube law (closedness, seesaw, cube) and the statement that it holds; 5.4 quadraticity, law data, validity, standard, the term standard with its converse, and new clause (d), the closed forms; 5.5 the next re-embedding X′, the saturated re-embedding, the re-embedding kit with reembedKit, and new clause (d), the closed headline: every ambient abelian variety has a standard re-embedding compatible with conjugation.
- **Relation to the manuscript** (filed §6), three differences, with OAI26TSF locators by printed page.
- **One planned supplier addition**: (A2) of the filed text, to HeightsRationalPointsAndObstructions Layer 0 (section 5).

The family's numbering is kept (Conventions of the README): filed §1 = 4.1, §2 = 4.2, §3 = 5.3, §4 = 5.4, §5 = 5.5; the consumer triages already cite these ids (AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartIII triages map "§1 = 4.1, … §5 = 5.5", and the Part V triage cites 4.2d by name).

## 2. The filed text changed after the triage

The worker's `filed.md` differs from the text the triage read (35 lines changed; the family now has five parts). The changes that matter here:
- §1(a) now says a line bundle on X *is* a line bundle ℒ on 𝒳 with a basis of each fibre, and §1(c) that Pic(X) *is* the Picard group of 𝒳 (Tau Ceti's LineBundleClass); §2(a) that O(1) is the restriction of O(1) of Proj; §2(b) that pullback along a regular map is pullback along the morphism of Part I §10(e). The triage's G1 (its "new 4.2d") is therefore now part of the filed statements. The design proves these sentences in one section, 4.2d, and states them at their filed places with a pointer.
- The route of §3 is no longer the collection's point-set route (generation, rigidity, extension) but the scheme theorems: JacobianChallenge §E.1, ComplexComparisonPartII §§C3.2d.2–3 and AbelianSchemesAndArithmeticModuli §A1.4; the filed text says the point-set route "is not restated". So the triage's C3 sections 5.3a–5.3c (route lemmas of the point-set proof) are **not carried**: the filed text, which the design follows where it differs from the triage, asks for them not to be restated.
- The route of §4(a) is now AbelianSchemesAndArithmeticModuli §A1.5 for 𝒳.
- §1's Needs now include SchemeAndStackFoundations §2.11; §3's Needs include ComplexComparisonPartII §C3.2d.2 as well as §C3.2d.3.

Part I's own board issue (#42677) was also revised (2026-12-26): its Notation now defines the scheme 𝒳 of X and its §10 has a clause (e) (regular maps are the morphisms of the schemes; 𝒳 × 𝒴 is the scheme of the Segre product; an ambient abelian variety is the abelian variety 𝒳), with (A1)(vi). The board's `packages/AmbientAbelianVarieties/filed.md` still holds the earlier text, without §10(e). I read the revised issue (read-only, as data) and cite Part I's §10(e) as AmbientAbelianVarieties 3.10(e). The worker should refresh Part I's filed text before Part I's design.

## 3. Decisions

- **Ids** (triage C1): 4.1, 4.2, 4.2d, 5.3, 5.4, 5.5; clause letters and the fields (1)–(3) as filed; new clauses 5.4(d) and 5.5(d); filed §6 is the closing section "Relation to the manuscript".
- **Part I ids** follow Part I's triage C1: its §§1–5 = AmbientAbelianVarieties 1.1–1.5, §§6–8 = 2.6–2.8, §§9–10 = 3.9–3.10, with clause letters as filed. Part I has no design yet; if its design renumbers, the citations follow its table.
- **4.2d as one section** rather than clauses scattered over 4.1–4.2: the comparison needs AmbientAbelianVarieties 3.10(e) and Tau Ceti's line-bundle API, which the point-set statements of 4.1–4.2 do not, so a separate section keeps 4.1–4.2 schedulable on Part I's Layer 1 alone. The scheme sentences of filed §§1(a), 1(c), 2(a), 2(b) stay at their filed places and point to 4.2d. 4.2d(i) (regular functions = O_𝒳) is a statement about Part I's objects; it belongs with AmbientAbelianVarieties 3.10(e) and is stated here because Part I is a board target with no design, not on main and not in an open pull request (the brief's rule for such owners), with a sentence saying where it belongs.
- **Generality: over ℂ.** The general statements (theorem of the cube, seesaw, separatedness, multiplication pullbacks) are already owned, over every field or base, by JacobianChallenge, AbelianSchemesAndArithmeticModuli, ComplexComparisonPartII and AlgebraicModuliForArithmeticGeometry; 4.2d identifies this roadmap's objects with theirs. The point-set objects serve the collection's ℂ-model and every consumer is over ℂ; conjugation (5.4(b), 5.5) is by Aut(ℂ) in LocalDifferentsThroughEmbeddings's vocabulary. Part I's triage (its G1) generalises Part I's Layer 1 to every algebraically closed field; Layer 4 and 5.3 here would extend verbatim, and the report of Part I's design is the place to decide whether that is wanted (section 7).
- **Statuses** as filed: every lettered statement of 4.1–4.2 and 5.3–5.5(c) restates the collection's declarations, T1; the scheme identifications, 5.4(d) and 5.5(d) are argued here. Class arguments are named with the terms that close them (cube law: none; standard: the cube law, closed by 5.3; reembedKit: the conclusion of 5.4(c)).
- **Citation forms.** AmbientAbelianVarieties and LocalDifferentsThroughEmbeddings are board-only (the first a triaged target, the second an accepted design in the merge order, line 638), so their ids are written in the bare form with the name before every id on Needs lines and in Dependencies paragraphs (a scratch probe with the signed form gives "no roadmap has that name", section 8). Roadmaps on main are signed (a bogus `JacobianChallenge §E.99` is refused, section 8).

## 4. Adversarial pass

Computations are in the worker's scratch (`tools/adversarial.py`, pure Python); its output is quoted where used.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.1(a) line bundles, regularity, frames | ℙ⁰; X = {[1:0],[0:1]} | ℙ⁰: U/R trivial, one line bundle. Two points: g = coord_0 gives g·f = f([1:0])·coord_0 ∈ forms_1, so every function is regular at both points, R_x = U, every line bundle is 1 | holds; "1/f regular for L⁻¹" needs f(x) ≠ 0, present | none |
| 4.1(b) nonzero products on irreducible X | two points | indicators 1_[1:0], 1_[0:1] nonzero sections of 1, product 0 | irreducibility needed and present | Check added |
| 4.1(b) section zero on a dense set | two points (discrete: dense = all) | trivial | holds | none |
| 4.1(c) normalisation at x₀ | any trivialising u | u/u(x₀) has value 1, nowhere zero | holds | none |
| 4.2(a) O(1), fullness | ℙ⁰; two points | ℙ⁰: forms_d = constants = Γ, full. Two points: dim Γ(1) = 2, dim forms_0 = 1, not full; and O(1) = 1 there | holds | Checks |
| 4.2(b) converse on presentations needs full | two points, φ = id, d = 0 | s = 1 ∈ Γ(O(1)^0/O(1)) = Γ(1); presentation of degree 0 needs s([1:0])·coord_0 constant ⇒ s = 0 | converse fails without full; hypothesis present | negative-control Check added |
| 4.2(b) pullback direction, presentations | conic ℙ¹ → ℙ², [u₀:u₁] ↦ [u₀²:u₀u₁:u₁²] | s = 1: (x₀², x₀x₁, x₁²) at (1, t) = (1, t, t²) and at (0, 1) = (0, 0, 1); degree 1: (a + bt)t² = c + dt ⇒ a = b = c = d = 0, s(∞) = d = 0; degree 3: s = coord_0, (x₀³, x₀²x₁, x₀x₁²) | presentations as filed; my first draft's "regular only in even degree" was false (degree 3 works) | Check corrected |
| 4.2(b) constant maps | φ = const y | frame t(y)·1, a constant | φ*L = 1 | none |
| 4.2(b) non-regular φ | — | the collection's pull is Classical.epsilon (Line/Pull.lean), no property | statement restricted to regular φ | sentence in 4.2(b) |
| Witness: cubic E: y²z = x³ + z³, negation | O = [0:1:0], [0:1:1], [0:−1:1], [2:3:1], [2:−3:1], [−1:0:1] | normalised: (0,1,0), (0,1,1), (0,1,−1) led by Y, ε = −1; (1, 3/2, 1/2), (1, −3/2, 1/2), (1, 0, −1) led by X, ε = +1; ν_(−1) = −ε = 1, 1, 1, −1, −1, −1 | coord(−x) = ε(x)·(X, −Y, Z) confirmed; M_(−1) = (−X, Y, −Z) equals ν_(−1)·coord(−x) at all six | Checks in 4.2, 4.2d, 5.4, 5.5 |
| [−1]*O(1) ≠ O(1) on E | frames coord_i/(coord_i∘[−1]) of N | ε at points led by X or Z, −ε at points led by Y; −ε/frame = −1 or 1 | −ε trivialising section of N, value 1 at O; −ε non-constant ⇒ N ≠ 1 (AmbientAbelianVarieties 1.5(g)) | Check |
| 4.2d(i) regular functions = O_𝒳 | ℙ¹, V = D₊(x₀); two points; a nonreduced model | D₊(x₀): O = ℂ[t], everywhere-regular functions on 𝔸¹(ℂ) are polynomials (Part I's own Check: coord_1/coord_0 is not regular at ∞). Two points: O(𝒳) = ℂ² = all functions. The double point Proj ℂ[x₀,x₁]/(x₁²) has one closed point but O = ℂ[ε]: (i) would fail | holds because 𝒳 is cut out by the radical I(X) | stated in Conventions (𝒳 reduced) |
| 4.2d(ii)–(iii) bijection, Pic | ℙ¹; E with 1 and N | ℙ¹: Pic ≅ ℤ by Tau Ceti picardDegreeEquiv, O(1) ↦ 1. E: ℒ_N ≅ O_𝒳 but bases −1 at points led by X/Z and 1 at points led by Y; no constant carries them to 1 | bijection needs the bases; Pic iso forgets them | Checks |
| 4.2d(iv) twisting sheaf, d ∈ ℤ | d = −1; two points | class of O(−1) by zpow (Tau Ceti); two points: H⁰(O_𝒳) = ℂ² ≠ ℂ = degree-0 polynomials ⇒ not full | holds | Check |
| 4.2d(vii) geometric integrality | X irreducible vs two points | two points: 𝒳 not integral | irreducibility needed, present | none |
| 5.3(1) closedness | X = Y = ℙ¹, L = pr₁*O(1); L = pr₂*O(1) | set ∅; set Y | closed both | none |
| 5.3(2) seesaw | X = two points, Y = ℙ¹, L = 1 on {a}×Y, O(1) on {b}×Y | rows: class 1 (two-point Pic trivial); L^a = 1; L^b = O(1) ≠ 1 in Pic(ℙ¹) ≅ ℤ | fails for reducible X; hypothesis present | negative-control Check |
| 5.3(3) cube | (ℙ¹)³, pr₁*O(1); Y = Z = ℙ⁰ | face x₀: constant pullback 1; face y₀: pr₁*O(1) on ℙ¹×ℙ¹, restriction O(1) ≠ 1. Y = Z = ℙ⁰: tautology | three faces needed; holds | Check (degenerate one dropped as testing nothing) |
| 5.3 route (1) | closed y, κ(y) = ℂ | Pic(Spec ℂ) = 0, so AlgebraicModuliForArithmeticGeometry §7.6.1's kernel sequence makes Pic(𝒳) → Pic_(f)(ℂ) injective | the set of (1) = closed points of T | route uses §7.6.1 (beyond filed: the filed route left this step implicit) |
| 5.4(a) quadraticity | n = 0, 1, −1, 2; y = x; y = −x | n = 0: constant pullback, class 1 = a^0; n = −1: the symmetry hypothesis; y = x: cls((2x)*L)·1 = cls(x*L)^4 = n = 2; y = −x: cls(0*L)·cls((2x)*L) = cls(x*L)²·cls((−x)*L)² = cls(x*L)^4 | consistent; symmetry hypothesis is what makes n and −n agree | Check rewritten (a first draft claim about infinite order was unsourced and was cut) |
| 5.4(b) validity | ν_0, ν_1 | M_(0,i) constant c_i, coord_lead(0)(0) = 1 ⇒ ν_0 = ν_0(0) = 1; ν_1 = ν_1² ≠ 0 ⇒ ν_1 = 1 | holds; a first-draft claim that ν_0 = 2 is admitted without ν_n(0) = 1 was false (the n = 0 sum–difference identity with π(x, 0) = 1 forces π(0, 0)·16 = 4, a contradiction) | sentence cut |
| 5.4(b) identities | exponent bookkeeping on symbols a, b, A, B, s, t, σ, δ | both sides of the π identity = (ab)^(2n²)/(σδ) for n = −4…4; N_(mn) = [n]*N_m·N_n^(m²) for m, n = −3…3 (pullback along 0 trivial) | holds | none |
| 5.4(b) restrictions of Q | y = 0, x = 0, diagonal | H²/(H·H) = 1; H²/(H·[−1]*H) = N_(−1); H²·H²/([2]*H·1) = N_2 | π(x,0) = 1, π(0,y) = ν_(−1)(y), π(x,x) = ν_2(x) | none |
| 5.4(b) diagonal vs forms | A_(i,j)(x,x) and D_i(x)·coord_j(0) | π(x,x)·coord_i(2x)·coord_j(0) vs ν_2(x)·coord_i(2x)·coord_j(0) | agree iff π(x,x) = ν_2(x) | Check |
| 5.4(b) on E | ν_(−1)(−x)·ν_(−1)(x) at six points | = 1 at all six (negation preserves the points led by Y) | m = n = −1 identity holds | Check |
| 5.4(b) plausible wrong model | "ν_n regular, 1 at 0" | ν_(−1) = −ε is 1 at O and −1 on a dense set near O: not regular | refuted by E | Check |
| 5.4(b) convention witness | π symmetric? | π(y,0) = 1, π(0,y) = −1 at points led by X on E | not symmetric | Conventions witness |
| 5.4(b) rationality | F ∈ Amb, x rational | ν_n(x) = g(ν_n(x)) for g fixing F; LocalDifferentsThroughEmbeddings 1.1(d) | holds | none |
| 5.4(b) point | ℙ⁰ | ν_n = 1, π = 1, M_(n,0) = x₀^(n²), A_(0,0) = w₀₀² | holds | Check |
| 5.4(c) X × X full | route step | slices of f ∈ Γ(H₂^d) lie in forms_d(X) (X full, 4.2(c)); interpolation by det(b_k(x_l)) ≠ 0 | holds; first draft wrote "forms on Y", corrected to X | fixed |
| 5.4(c) converse | standard X | ν_(−1) presents [−1] in degree 1 ⇒ trivialising section of H/[−1]*H (no fullness needed) | holds | none |
| 5.5(a) normalisation of X′ | first nonzero coord′ | coord_lead(x)(x)·coord_lead(−x)(−x) = 1 | holds | none |
| 5.5(a) NegPerm hypothesis | E | −ε·coord_Y² ∈ forms_1(E′) \ forms_2(E) | hypothesis needed, present | negative-control Check |
| 5.5(b) induction | d > D ≥ 0 | 2d > D + 1 checked for D < 50, d ≤ D + 60; degree 0 from irreducibility | holds | none |
| 5.5(a) symmetrisation | identity X → X′ | pulls O(1)_(X′) back to O(1)·[−1]*O(1), [−1]*-invariant | holds | Check |
| 5.5(c)–(d) | ℙ⁰ | every step identity | holds | Check |
| (A2) addition | n = 0, 1, 2 | constants s_k(0); s_k; §0.25 | holds | Checks in the unit |

Generality in both directions: the README's statements are over ℂ, for all projective algebraic sets and all ambient abelian varieties, as the collection's; no Suggested.lean exists at this stage, so there is no Lean signature to compare (the package lane writes it; see section 7 for the triage's C6 rules on choice-defined data). Vacuity: every statement is about the objects it defines (line bundles, O(1), law data, X′). Duplication by object: section 6.

## 5. Gaps and the supplier addition

One planned addition, as the filed text asks: **(A2) to HeightsRationalPointsAndObstructions** (on main, earlier in the merge order, line 172), plan slug `hrpo-multiplication-by-forms`, section "Layer 0: height classes, the Weil machine and canonical heights" (its last section on main is §0.35; the package gives it an id). Statement in the README under "Exact supplier contracts" (classical form: projectively normal embedding by a symmetric very ample L; [n] by forms of degree n² for every n ∈ ℤ, the sum–difference map by forms of degree 2 in Segre coordinates; uniqueness of rigidified composites; equivariance and fixed forms). Already stated elsewhere: §0.25 has n = 2 and 2^l; §5.9d has degree O(n²) presentations with heights; AbelianSchemesAndArithmeticModuli §A1.5 has φ_n and ψ. The addition is a comparison for 5.4(b)–(c), not a route input, so it is on no Needs line; plan.json lists it as a prerequisite of 5.4 with the comparison. Its route uses §A1.5, earlier than HeightsRationalPointsAndObstructions in the order, so it makes no cycle.

## 6. Ownership and overlaps

- **Main and open pull requests.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. `roadmaps overlaps` for each supplier on main (HeightsRationalPointsAndObstructions, AbelianSchemesAndArithmeticModuli, JacobianChallenge, ComplexComparisonPartII, SchemeAndStackFoundations): no open pull request drops an id I cite, and none of the ids is defined only by an open revision. The open pull requests changing these suppliers (#3027, #6810, #7685, #8224 for HeightsRationalPointsAndObstructions; #5447, #6719, #6810, #7682 for AbelianSchemesAndArithmeticModuli; and others) leave §§0.25, 5.9d, A0.1, A1.4, A1.5, E.1, C3.2d.2, C3.2d.3 and 2.11 in place.
- **By object.** Grep of the pinned Mathlib and Tau Ceti for Picard groups, invertible sheaves, cube and seesaw: Mathlib has `CommRing.Pic` (rings only); Tau Ceti has `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `LineBundleClass` with pullback, twisting sheaves of Proj, the Picard group of the projective line, and gluing by unit cocycles; none has line bundles on point sets, the cube law in point-set form, law data or a re-embedding. These are this roadmap's; the scheme forms are cited (Scope and ownership).
- **Board.** AmbientAbelianVarieties I, III, IV, V, ArcsAndDiscs I–IV, SmallSections I–IV and AbelianTorsorPoints I–VI are board targets or triages that cite this part (word-bounded census in section 10); none states lines, the cube law, law data or re-embedding. TorsorPointsAndPairingIncrementsForTateShafarevichClasses (accepted package) and TateShafarevichFiniteness (main, "Not planned here") decline to plan the collection's ambient model; 4.2d is the identification with Tau Ceti's line bundles that answers the "second model" concern for this part.
- **Ownership against open pull requests** was checked through `roadmaps grep`/`overlaps` at the heads the tool indexes (index of 2026-12-27). `roadmaps overlaps` on this README: no open pull request changes it, drops an id it cites, or alone defines one; closest in vocabulary are TateShafarevichFiniteness's open revision (0.17), TwistedBundlesAndHermitianPencilsPartII (0.13) and EllipticCurveEnvironments (0.13); none in results or headings. A grep for law data, the re-embedding kit, the cube law, ambient abelian varieties and projective algebraic sets finds only TateShafarevichFiniteness, on main ("Not planned here") and in its open revision, whose Provenance section records the collection's model, CubeLaw, ReembedKit and standard varieties and says it plans nothing: no second owner.

## 7. Notes for other jobs

- **AmbientAbelianVarieties (Part I) design.** This part cites its Conventions (with the scheme 𝒳), 1.1(b), 1.1(d), 1.2(a)–(b), 1.3(a)–(b), 1.4(b), 1.5(b), (e), (g), 2.6(a)–(d), 2.7(b) and 3.10(e) (the revised issue's §10(e)). 4.2d(i) (O_𝒳(V) = functions on V(ℂ) regular at every point) belongs with Part I's 3.10(e); if Part I's design states it, this part should cite it there and drop its own clause. If Part I's design states Layer 1 over every algebraically closed field (its triage G1), Layer 4 and 5.3 here extend verbatim; this design keeps ℂ (section 3).
- **Merge order.** The dependency check cannot see the board-only Part I and places this roadmap after LocalDifferentsThroughEmbeddings; the intake must place it after AmbientAbelianVarieties as well, once Part I's design is accepted.
- **Package lane (Suggested.lean).** The triage's C6 still applies: O(1) and pullback are choices from existence theorems in the collection (Line/Basic.lean exists_hyper, Line/Pull.lean Classical.epsilon), so Suggested.lean must not define them from a `sorry`'d existence proof; state them relationally (a line bundle M is O(1) if every coordinate is a section; M is a pullback of L along φ if t∘φ is a frame of M wherever t is a frame of L) with existence and uniqueness as theorems, or prove existence in the file. The law data fixed for a standard X are a choice from Standard's own existential field, which is admissible. Headlines to state: 5.5(d), 5.5(c), 5.3, 5.4(c) with its converse, 5.4(a), samples of 4.1–4.2, and 4.2d(iii).
- **Package lane (the addition).** Deliver (A2) as a unit at the end of HeightsRationalPointsAndObstructions Layer 0; on Needs lines (none here) the layer form would be required.

## 8. Dependency check and section check

Dependency check (`gate --candidate … --only AmbientAbelianVarietiesPartII --order …/ORDER.txt`):

```
candidate: AmbientAbelianVarietiesPartII is not in the merge order yet; checked as if placed after LocalDifferentsThroughEmbeddings (the intake inserts it when its design is accepted)
depcheck: 176 roadmaps, 1042 edges, 0 problem(s)
```

Section check (`gate --sections …`):

```
sections: 0 finding(s) against 94eb2eeee96e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Probes on a scratch copy: replacing `JacobianChallenge §E.1` by `§E.99` on 5.3's Needs line gives `UNRESOLVED: … JacobianChallenge §E.99: not in the README` (1 finding), so the signed citations of roadmaps on main are read. Adding a signed `AmbientAbelianVarieties §1.99` gives 23 findings of the form `AmbientAbelianVarieties §1.3: no roadmap has that name` (every bare Part I id becomes read once the name is signed), which is why Part I and LocalDifferentsThroughEmbeddings stay in the bare form until they have a roadmap pull request.

Other checks: `signs` with the merge order: 0 problems. `sources check` on `sources.toml`: 0 problems. `roadmaps resolve`: nothing found nowhere. The worker's text scans (process residue, private paths, LaTeX, long fences, pull-request numbers, TeX residue, target ids, layer ids, never-cite names): no hit.

## 9. Library names

`roadmaps resolve` does not check Lean names outside the roadmap repository on this host, and this brief gives no Lean command, so each backticked name of the README was checked by reading its declaration and enclosing namespaces at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): `AlgebraicGeometry.Proj`, `AlgebraicGeometry.IsReduced`, `AlgebraicGeometry.basicOpen_eq_bot_iff` (Properties.lean), `AlgebraicGeometry.pointEquivClosedPoint` (AlgClosed/Basic.lean), `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace` (Morphisms/FiniteType.lean), `JacobsonSpace`, `closure_closedPoints`, `nonempty_inter_closedPoints` (Topology/JacobsonSpace.lean), `AlgebraicGeometry.GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible`, `CommRing.Pic` (RingTheory/PicardGroup.lean), `MvPolynomial.IsHomogeneous`, `IrreducibleSpace`, `Module.finrank`; Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible_iff_exists_isOpenCover`, `TauCeti.AlgebraicGeometry.LineBundleClass` with `mk_eq_one_iff`, `pullback`, `pullback_mk` (LineBundle/Basic, Class, Functoriality), `AlgebraicGeometry.Proj.twistingSheaf`, `AlgebraicGeometry.Proj.isBasis_basicOpen_pos` (declared with its full name outside any namespace, ProjectiveSpectrum/FiniteSet.lean), `AlgebraicGeometry.Proj.lineBundleClass_twistingSheaf_eq_zpow`, `TauCeti.SymmetricAlgebra.lineBundleClass_twistingSheaf_eq_zpow`, `TauCeti.AlgebraicGeometry.projectiveLine.picardDegreeEquiv`, `TauCeti.AlgebraicGeometry.isReduced_pullback_of_perfectField`, `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`, `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`. The OAI26lib names are plain type, checked in the cached files at commit 25d68c0 (for instance the class CubeLaw in Line/CubeLaw.lean, cubeLaw in Line/Cube.lean, LawData.Valid's fields in Line/Standard.lean, normer_unit and para_unit in Line/StandardLine.lean, reembedKit in Line/ReembedProof.lean). The 32 cached Line files and Finiteness.lean contain no `sorry`, `axiom` or `admit` tactic (the two textual hits are the word "admit" in docstrings of Line/Detection.lean and Line/Unique.lean).

## 10. Consumer census

Word-bounded grep of the board's filed texts and triages for this roadmap's name:
- AmbientAbelianVarietiesPartIII: §1(b), §2(a), §2(b)–(c), §3, §4(b), §4(c); §5(c) as a headline.
- AmbientAbelianVarietiesPartIV: §§3–4; §5(c) as a headline.
- AmbientAbelianVarietiesPartV: §§1(c), 2–3, 4(a), 5(c); its triage also cites 4.2d.
- ArcsAndDiscsOnAmbientAbelianVarieties I–IV: §4, §4(b), §4(c).
- SmallSectionsOnAmbientAbelianVarietiesPartIII: §4(b); PartIV: §§1(b), 2, 4(b) ("ν_n is a unit of O(1)^(n²)/[n]*O(1)", which is 5.4(b)'s trivialising-section clause).
- AbelianTorsorPoints, PartII, PartIV: §4, §4(b); the PartIII triage: 4.1(b), 4.2(a)–(b), 5.4(b).
- AmbientAbelianVarieties: §5(c) in the family's list of headlines.
Every cited id exists in the design with its filed subject.

## 11. Sources

Both sources are in `sources.toml` with the family's keys, certified (author-page): OAI26lib (commit 25d68c0; the Line files and Finiteness.lean read from the worker's cache) and OAI26TSF (paper.pdf at the same commit; Lemma 1.3 on printed p. 3 at OAI26TSF line 102, §2 opening on p. 16 at line 749 with the projectively normal embeddings on p. 17 at line 819, Definition 2.9 on p. 22 at line 1047 and its paragraph on the theorem of the cube at lines 1057–1064). No source is missing and no references request was written. The classical facts the README uses are cited through the roadmaps on main that own them (each with its own sources) and through library declarations; no new work was fetched. The two references are both the collection's own (manuscript and formal library); the statements new with them are the collection's point-set formulations (lines as frame classes, the cube law for projective algebraic sets, law data, standard varieties, the re-embedding by (x, −x)), while the theorem of the cube, the seesaw principle, quadraticity of symmetric bundles and projective normality are classical and reach this roadmap through JacobianChallenge, AbelianSchemesAndArithmeticModuli, ComplexComparisonPartII and HeightsRationalPointsAndObstructions.

## 12. Notions moved down, proposed Part IIs

- Moved down from a later roadmap: none.
- Stated here although it belongs with a supplier that is not on main: 4.2d(i), which belongs with AmbientAbelianVarieties 3.10(e) (section 3).
- Proposed Part IIs: none.

## Filed text

| Filed section | Where in the design | Status |
| --- | --- | --- |
| Statement: Scope | Summary; Conventions (numbering, Part I) | reworded |
| Statement: What the statuses mean | Conventions (Statuses and sources); each section's *Status* line | reworded |
| Statement: Owned elsewhere | Conventions; Scope and ownership; Exact supplier contracts | reworded |
| Statement: Notation and conventions | Conventions (Projective algebraic sets, Functions); "M2" is OAI26TSF, cited by printed page, not by line of its text | reworded |
| §1(a) | 4.1(a); the sentence "is a line bundle ℒ on 𝒳 … with a basis of its fibre" is proved in 4.2d(ii) | reworded; the identification moved to 4.2d |
| §1(b) | 4.1(b) | reworded |
| §1(c) | 4.1(c); "Pic(X) is the Picard group of 𝒳" proved in 4.2d(iii) | reworded; the identification moved to 4.2d |
| §1 Route, Needs, Source, Check | 4.1 Route, *Needs:*, Locators, Checks; the comparison with 𝒳 and the F*/O* description in 4.2d's route; SchemeAndStackFoundations §2.11 on 4.2d's Needs | reworded, moved in part |
| §2(a) | 4.2(a); "the restriction to 𝒳 of O(1) of Proj" proved in 4.2d(iv) | reworded; the identification moved to 4.2d |
| §2(b) | 4.2(b); "pullback along the morphism 𝒳 → 𝒴 of Part I §10(e)" proved in 4.2d(v) | reworded; the identification moved to 4.2d |
| §2(c) | 4.2(c) | reworded |
| §2 Route, Needs, Source, Check | 4.2 Route, *Needs:*, Locators, Checks (the two-point Check kept) | reworded |
| §3 (1)–(3) and the term | 5.3 | reworded |
| §3 Route | 5.3 Route (JacobianChallenge §E.1; ComplexComparisonPartII §§C3.2d.2–3; AbelianSchemesAndArithmeticModuli §A1.4), with 4.2d(vii) and AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1 making explicit the steps "(f_T)_*O = O_T" and "the set in (1) is the set of closed points of T" | reworded |
| §3 Needs, Source, Check | 5.3 *Needs:*, Locators, Checks (the (ℙ¹)³ Check kept) | reworded |
| §4(a) | 5.4(a) | reworded |
| §4(b) | 5.4(b) | reworded |
| §4(c) | 5.4(c) | reworded |
| §4 Route | 5.4 Route | reworded |
| §4 Addition (A2) | Exact supplier contracts, From TauCetiRoadmap.HeightsRationalPointsAndObstructions (added section, end of Layer 0); plan gap `hrpo-multiplication-by-forms`; cited in 5.4's prose | moved (planned addition to the supplier on main, as filed) |
| §4 Needs, Source, Check | 5.4 *Needs:*, Locators, Checks (the three filed Checks kept) | reworded; the (A2) citation is in prose, being a comparison |
| §5(a) | 5.5(a) | reworded |
| §5(b) | 5.5(b) | reworded (adds the collection's NegPerm conclusion, see below) |
| §5(c) | 5.5(c) | reworded |
| §5 Route, Needs, Source, Check | 5.5 Route, *Needs:*, Locators, Checks (the ℙ⁰ Check kept) | reworded |
| §6 | Relation to the manuscript | reworded; locators by printed page (Definition 2.9, p. 22; Lemma 1.3, p. 3; §2 opening, pp. 16–17) instead of lines of the text |
| Why it matters for the library | Summary (end goal and chain) | reworded |
| Known sources | sources.toml; References | reworded |

## Beyond the filed text

- Section 4.2d as one stated comparison, with (vi) products and (vii) geometric integrality of 𝒳 for irreducible X, which the filed routes of §§3–4(a) use.
- 5.4(b): "ν_n is a trivialising section of N_n and π of Q" (the collection's normer_unit, para_unit in Line/StandardLine.lean, which consumers cite).
- 5.4(d) and 5.5(d): the closed forms (no class argument).
- 5.5(b): negation permutes the coordinates of the re-embedding (the collection's reembed_negPerm).
- 5.3's route cites AlgebraicModuliForArithmeticGeometry §§7.2 (universal functions) and 7.6.1 (Picard kernel), and 5.4(a)'s route AbelianSchemesAndArithmeticModuli §A0.1 with Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`.
- Checks added: two-point product of sections; fullness in the converse; conic map presentations; the cubic E (classes versus line bundles, bases, ν_(−1) = −ε, asymmetry of π, the NegPerm hypothesis); Pic(ℙ¹) ≅ ℤ; reducible seesaw; ℙ⁰ law data; symmetrisation; small n.
- The witnesses for conventions (pullback direction, orientation of N_n, normalisation of π, index order of A_(i,j)).
- Downstream consumers, Scope and ownership and supplier contracts.

## Doubts about the filed text

- None on the mathematics: every filed statement and route checked in section 4 holds as filed.
- Locators: the filed "Part I §10(e)" is absent from the board's copy of Part I's filed text, which predates Part I's revision; it is present in the revised board issue (section 2), and the design cites it as AmbientAbelianVarieties 3.10(e).
- Statuses: I could not build the collection's Lean (consulted as text, as the filing says); the files read contain no `sorry`, `axiom` or `admit` tactic, so nothing contradicts the filed status "proved in the collection's Lean development".

## Untrusted text

No issue, file or page I read contained an instruction addressed to me; nothing suspicious to quote.
