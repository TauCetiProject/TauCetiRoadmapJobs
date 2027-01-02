# Package report: PKG-EllipticCurveTorsorPointsPartV

The accepted design (`packages/EllipticCurveTorsorPointsPartV/design/README.md`, accepted by REV-DESIGN~3 with 0 findings, 0 small corrections, 0 format notes) is written out as `packages/EllipticCurveTorsorPointsPartV/README.md` (5 layers, 20 sections, the closing comparison, 5 `### Examples`, 5 `### Dependencies`), `Suggested.lean` (no headline statable; 50 lines, one `#check` pinning `WeierstrassCurve.sha`), `metadata.toml` (`topic = "math.NT"`, `core = true`, as the family's other packages and TateShafarevichFiniteness on main) and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so there is nothing to realise or remove. `sources.toml` is unchanged: no source was added or fetched; its OAI26lib locator already lists the files now restated (Op/VPlace, Spec/Cube, Spec/Trinomial, Spec/Uniform, Spec/Theta, Spec/Closure, Spec/Lifts) among the restated ones.

The review's notes: REV-DESIGN~3 has no finding and no small correction to apply. Its two points for the human reviewers are taken up below (the suppliers that are board targets only; (H2) stays a hypothesis).

## Headline theorems

| Headline (README) | Lean | What it lacks at the pins |
| --- | --- | --- |
| One field for all requests: S suitable for E ⇒ Wide(E, S, u) for all large u (3.15(d)) | not statable | the metrized theta model, its torus with the Aut(ℂ) action and its local metrics δ_e, ρ_e at isomorphisms ℂ ≅ ℂ_p (EllipticCurveEnvironments, its Part II); the canonical height of its points (EllipticCurveTorsorPoints 2.4); local differents, inertia subgroups and ur e at such isomorphisms (LocalDifferentsThroughEmbeddings, its Part II); and on these the arenas, poles, source fields, readiness and opening units of Layers 1 and 3. A faithful statement would be a long encoding of Layers 1 and 3. |
| Realisation: centered arena, rated catalog, pole, ready fields ⇒ SeedOutput(E, u) (5.20(a)) | not statable | the carriers above, plus switches (lightness, following), realisation over the places above a prime, prepared offsets, twists with centres (EllipticCurveTorsorPoints 3.6) and the catalog |
| Reduction to seeds: (H1) and (H2) ⇒ (LE); per curve, failure of SeedOutput at large u ⇒ bounded periods ⇒ Ш_loc(W/ℚ) finite (5.20(b)–(c)) | not statable | the hypothesis is about SeedOutput (carriers above); the conclusion is about the locally trivial classes of twists of EllipticCurveTorsorPoints 4.14–4.16 |
| Tau Ceti's Ш: (H2) ⇒ `WeierstrassCurve.sha` of every W/ℚ with Δ ≠ 0 is finite (5.20(d)) | not statable | the conclusion is at the pins (pinned with `#check`), the hypothesis (H2) is not: it quantifies over metrized theta models and asserts the failure of SeedOutput |

The module docstring of `Suggested.lean` names each of these and what it lacks; nothing is stated in their place. The triage's C9 asked for 2.5, 2.7(a), its G1–G3 and a structure-by-structure encoding of Arena, Switch, Realizes, Prepared and SeedOutput. The brief of this lane admits only headline theorems with a few simple definitions, and forbids a long encoding standing in for a headline: 2.5 and 2.7(a) are route lemmas, G1–G3 are not in the accepted design (DESIGN report, "The filed text was revised after the triage"), and the encoding would be dozens of definitions on carriers absent from the pins (a metrized theta model would have to be replaced by Mathlib's points, the transport that EllipticCurveTorsorPoints 4.15(d) makes for twists, then arenas, switches, realisation and prepared offsets rebuilt on it).

## Elaboration

`lake env lean packages/EllipticCurveTorsorPointsPartV/Suggested.lean`, run from the content checkout: exit 0, **0** `declaration uses 'sorry'` warnings (the file states no theorem), no error, no warning; the one other message is the output of the `#check`, verbatim:

```
@WeierstrassCurve.sha : {K : Type u_1} →
  [inst : Field K] →
    [NumberField K] →
      (W : WeierstrassCurve K) → AddSubgroup (TauCeti.ContCohomology.H1 (TauCeti.AbsoluteGaloisGroup K) W.PointCoeff)
```

The header imports the one Tau Ceti module the file uses (`TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField`, whose object file exists at the pin); first line `module`, then the import, then `@[expose] public section`. No `set_option`, no sorry'd data, no admitted example.

`#check @name` comparison: `Suggested.lean` has no declaration, so there is no elaborated type to compare with a README statement. Separately, all 24 backticked library names of the README were elaborated with `#check @name` in one scratch file at the pins (Mathlib modules NumberTheory.NumberField.InfinitePlace.Embeddings, NumberTheory.Bertrand, NumberTheory.LSeries.PrimesInAP, LinearAlgebra.Matrix.GeneralLinearGroup.Card, RingTheory.DedekindDomain.Ideal.Lemmas, FieldTheory.Galois.Basic, FieldTheory.IsAlgClosed.AlgebraicClosure, FieldTheory.AlgebraicClosure, NumberTheory.Padics.Complex; Tau Ceti Selmer.NumberField and Affine.Point.Reduction): no error. New names this package cites: `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean, line 61), `IsDedekindDomain.exists_forall_sub_mem_ideal` (RingTheory/DedekindDomain/Ideal/Lemmas.lean, line 916), `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean, line 106), `Nat.exists_infinite_primes` (Data/Nat/Prime/Infinite.lean, line 35), `IsAlgClosed.exists_root` (FieldTheory/IsAlgClosed/Basic.lean, line 78), `algebraicClosure`, `PadicComplex`.

## What the README could not support, and what this package corrected

The design was accepted while ten of its thirteen supplier roadmaps were board targets only (REV-DESIGN~3, "For the human reviewers"). At the package stage I checked each against the merge order (`board/merge-order/ORDER.txt`, this roadmap at line 642) and the board:

| Supplier | State | What the package does |
| --- | --- | --- |
| EllipticCurveTorsorPoints | ORDER 640; package on the board (pull request head 2cfe5a6) | cited, ids checked at that head; its package now owns the base parameter, horizontal sums, edges and tags (its 1.1(a), (c)) and Often (its 3.13(c)) |
| EllipticCurveTorsorPointsPartIV | ORDER 641; accepted design | cited (5.21; and 1.8(a) for the monotonicity of Often) |
| LocalDifferentsThroughEmbeddings | ORDER 638; package on the board (head d42cfa4) | cited, ids checked at that head |
| LocalDifferentsThroughEmbeddingsPartII | ORDER 639; package on the board (head 83a9656) | cited, ids checked at that head |
| EllipticCurveEnvironmentsPartII | ORDER 173; package on the board (head 340b45e) | cited (2.7, 4.14) |
| EllipticCurveEnvironmentsPartIII | in no merge order; design under review (head 25080d5) | 1.1(e) cited as the sibling package of EllipticCurveTorsorPoints cites it (its 3.10, 3.11 and 4.15 use the same clause); see the note below |
| LocalDifferentsThroughEmbeddingsPartIII | in no merge order; untriaged board issue, no board package, no design | its statements are written here (notions moved down, below) |
| AbelianTorsorPointsPartVI | in no merge order; triage only; its filed text cites this Part V (§§3(a), 9, 10, 14(a), 16(d), 19) and its triage asks it to cite 2.5 | 2.5 is written here (a cycle otherwise) |
| AbelianTorsorPointsPartV | in no merge order; triage only | the base parameter, horizontal sums, edges and tags are cited from EllipticCurveTorsorPoints §1.1, which now defines them (that package's F01 repair) |
| EllipticCurveTorsorPointsPartIII | in no merge order; design under review (head fcbe0e9) | its 3.11(e) (ρ_d(g·P) = ρ_e(P) for an isometry of pads) is the last clause of EllipticCurveTorsorPoints §2.3(e); 4.19(e) cites that |

Corrections made, each a departure from the design text:

1. **Needs lines.** The design named the ten board-only roadmaps on its needs lines without ids ("the sections of X that the Dependencies of this layer list"). Every needs line now lists the sections it uses. The six board-only suppliers that stay (EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIV, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII) are written with the name before every id and no section sign, on the needs lines and in the Dependencies (the form of the sibling packages; one Conventions sentence says so); EllipticCurveEnvironments (open pull request) and the two PressureLawsAndTaggedPackets roadmaps keep the sign. These citations must gain the sign when each supplier opens its roadmap pull request.
2. **Moved down from LocalDifferentsThroughEmbeddingsPartIII** (below): 1.3(a), 3.8, 3.9, 3.10, 3.14(a), 4.19(a)–(b), now this roadmap's statements with routes, status T1, each with a sentence saying it belongs with that roadmap's fractions of embeddings and places above a prime, or its auxiliary Galois fields.
3. **2.5** is stated here for every d ≥ 1 and finite abelian group Γ, with a T1 route, and a sentence saying it belongs with the jobs and requests of AbelianTorsorPointsPartVI.
4. **Often** (the Conventions, 4.18, 4.19) is EllipticCurveTorsorPoints §3.13(c); its monotonicity in the field (4.19(e)) is EllipticCurveTorsorPointsPartIV §1.8(a).
5. **4.16(d)**, interpolation step: the route now applies LocalDifferentsThroughEmbeddingsPartII §1.2(k) and (i) directly to the uniformiser that the opening by θ gives, as the filed §16(d) does, instead of a clause of LocalDifferentsThroughEmbeddingsPartIII.
6. **4.19(e)**: transport of ρ by EllipticCurveTorsorPoints §2.3(e) (last clause) instead of EllipticCurveTorsorPointsPartIII §3.11(e); the route now writes out the three transported quantities.
7. **3.10** is stated for any number field F (the design fixed F = starter(E)); 3.15 takes F = starter(E). Nothing else changes: the route never used what F is.
8. **2.7**: the design's Check "Compare. AbelianTorsorPointsPartVI §3.8 states encodings …" tested nothing; it is now a Compare line without an id (AbelianTorsorPointsPartVI's filed §8 has encodings and keys of that shape).
9. **Relation to the manuscript, item 7** no longer cites LocalDifferentsThroughEmbeddingsPartIII's closing comparison; it says that the opening gives a uniformiser of loc(K, e), to which 4.16(d) applies LocalDifferentsThroughEmbeddingsPartII §1.2(k).
10. **Statuses**: the status "Cited" is gone from the Conventions; 3.15(d) and 5.20(b)–(d) keep the filed "given the instance of the class of place data", with the added sentence that the routes of 3.8(e) and 3.9(b) written here use no class and LocalDifferentsThroughEmbeddings §3.8(g) proves the instance.
11. **Added Checks**: 3.8 (four: p ∤ n and |w| < 1 needed in (d), the hypothesis of (c), every place above each prime in (e)), 3.9 (two), 3.10 (one: the batch of ℚ(2^(1/3)) at 3, strictly between c and 2c), 4.19 (two). **Added Compare** in 3.8 (PressureLawsAndTaggedPacketsPartIII §3.6(d′) is the case S = {p} of (e); (c), (d) over any normed, resp. ultrametric, field). **Downstream consumers**: AbelianTorsorPointsPartVI.

Note for the maintainers: EllipticCurveEnvironmentsPartIII is cited (3.12, for 1.1(e): ρ_w(P) = 1 for nonzero P ∈ G_n when |n|_w = 1) but is in neither merge order; its design is under review. Its own suppliers include LocalDifferentsThroughEmbeddings (ORDER 638), so its intake places it before this roadmap; EllipticCurveTorsorPoints (ORDER 640) depends on the same clause. If its review renumbers 1.1(e), the citation must follow.

## Notions moved down

From LocalDifferentsThroughEmbeddingsPartIII (untriaged board issue #45885; not in a merge order; no text a roadmap can cite), all general statements on number fields inside ℂ, stated here in the generality the issue's §§8–12 give them, with routes from LocalDifferentsThroughEmbeddings, its Part II and Mathlib:

- 1.3(a) VPlace(K, p), mk, weights, the bijection with the primes above p (filed §3(a), "cited" from its §9(a));
- 3.8(a)–(e) the unit trinomial and the simultaneous uniformiser (filed §8); the route of (e) is the Chinese remainder theorem in O_K (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`), not the collection's approximation route, so it uses no class of place data (the triage's G1 route);
- 3.9(a)–(b) calm extensions and the opening unit (filed §9), including the lemma that rad(K, ·) is constant on the pads at a prime when K is Galois;
- 3.10(a)–(b) the batch and its budget (filed §10), through the last break of LocalDifferentsThroughEmbeddingsPartII §1.2(h);
- 3.14(a) lifts from inertia (filed §14(a)), through LocalDifferentsThroughEmbeddingsPartII §1.2(a);
- 4.19(a) intersections of fractions of embeddings and 4.19(b) branches (filed §19(a)–(b)).

From AbelianTorsorPointsPartVI (not in a merge order; itself a consumer of this roadmap): 2.5, jobs, requests and the bounds on their scales (filed §5).

No `gaps` entry is added (the brief: a statement found missing at the package stage is written the same way, with no new `gaps` entry), and `additions.json` records no own section: the plan planned none, and the sibling package of EllipticCurveTorsorPoints did the same for its Often.

## Duplication sweep and removals

No target is deleted. Re-pointed to an earlier owner (citations replacing a citation of a roadmap that cannot supply): the base parameter, horizontal sums, edges and tags (EllipticCurveTorsorPoints §1.1); Often (EllipticCurveTorsorPoints §3.13(c)); monotonicity of Often (EllipticCurveTorsorPointsPartIV §1.8(a)); transport of ρ between pads (EllipticCurveTorsorPoints §2.3(e)); integral interpolation through the opening unit (LocalDifferentsThroughEmbeddingsPartII §1.2(i), (k)). Removed from the supplier contracts: AbelianTorsorPointsPartV, AbelianTorsorPointsPartVI, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddingsPartIII.

Searched by object for the statements now stated here, with `roadmaps grep -i --readme-only` over main (3d8f787) and 550 open heads ("simultaneous uniformi", "unit trinomial", the trinomial equation, "VPlace", "fraction of the embeddings", "normal closure of their compositum", "last break", "opens K at", "calm over"): the hits are other objects (Bers' simultaneous uniformization in GeometricallyFiniteKleinianGroups and HyperbolizationOfHakenManifolds; irreducibility of unit trinomials in IrreducibilityCriteriaAndPrimeDivisors and Mathlib `Polynomial.X_pow_sub_X_sub_one_irreducible_rat`; last upper breaks in LocalFieldsRamification; places of curves). The one overlap by object is PressureLawsAndTaggedPacketsPartIII §3.6(d′), the one-prime case of 3.8(e), now a Compare line. Mathlib and Tau Ceti at the pins have no statement on classes of embeddings into ℂ_p with weights, on roots of X^n − wX − 1 in ℂ_p, or on inertia subgroups of Aut(ℂ). Ownership against open work: the closest roadmaps of the overlap report (EllipticCurveEnvironments #9292, TateShafarevichFiniteness #9248 and main, PressureLawsAndTaggedPacketsPartIII, ArithmeticTensorProductFormulaPartIV/VII) were read by the design rounds and rechecked here by scope: no second owner. No declaration of `Suggested.lean` takes a name of another roadmap (it declares none).

## Supplier citations, checked

Each id was opened at the copy named in the table of the previous section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.4, 3.14 | EllipticCurveEnvironments §4.11 | yes (open PR #9292, read by the section check) | yes | good primes (b), metrized theta models (c), δ_w(0) = 0 (d) |
| 1.1, 3.13, 3.15 | EllipticCurveEnvironments §1.1 | yes | yes | grids (b), points of order n (c) |
| 3.12 | EllipticCurveEnvironmentsPartII 2.7 | yes (board package) | yes | ρ(0) = 0, evenness, ultrametric, ρ = 1 iff P ≠ 0 and \|x\| ≤ 1 |
| 3.13, 4.17 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (c) δ = ρ at a standard place (over a good prime) |
| 3.12 | EllipticCurveEnvironmentsPartIII 1.1 | yes (design head 25080d5) | yes | (e) \|n\|_w = 1 ⇒ ρ_w = 1 on nonzero points of G_n |
| 1.1, 1.3, 2.5, 2.6, 2.7, 3.15 | EllipticCurveTorsorPoints 1.1 | yes (package head 2cfe5a6) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 1.1, 1.2, 3.12, 3.14 | EllipticCurveTorsorPoints 2.2 | yes | yes | (a) E(K), algebraic points in a number field |
| 3.12, 4.17, 4.19 | EllipticCurveTorsorPoints 2.3 | yes | yes | (e) transport; ρ_(w·g) = ρ_w∘g; last clause for 4.19(e) |
| 1.2, 2.4, 4.18 | EllipticCurveTorsorPoints 2.4 | yes | yes | (a) cofinite good primes; (b) quadratic, invariant |
| 2.6, 4.16–4.19 | EllipticCurveTorsorPoints 3.6 | yes | yes | (b) twisted action on T(K), centres and their transport |
| 4.18 | EllipticCurveTorsorPoints 3.7 | yes | yes | finite orbits |
| 2.4, 3.11, 3.13–3.15 | EllipticCurveTorsorPoints 3.9 | yes | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂ |
| 3.13, 3.14 | EllipticCurveTorsorPoints 3.10 | yes | yes | (c) unramified at good p ∤ m |
| 3.11 | EllipticCurveTorsorPoints 3.11 | yes | yes | (b) the diffLog bound for p ∤ m |
| 2.6, 3.15, 4.18, 4.19, 5.20 | EllipticCurveTorsorPoints 3.13 | yes | yes | (a) Input, (b) Fine, (c) Often, (d) Approx |
| 2.6, 4.18, 4.19, 5.20 | EllipticCurveTorsorPoints 4.14 | yes | yes | (b) period ≥ 1, hardness; (d) killing in a class; (e) scaling |
| 5.20 | EllipticCurveTorsorPoints 4.15, 4.16, 4.17 | yes | yes | frames (a)–(b); 4.16(d), (LE), (g); 4.17(c)–(d) |
| 4.19 | EllipticCurveTorsorPointsPartIV 1.8 | yes (accepted design) | yes | (a) Often_K ⇒ Often_K′ for K ⊆ K′ (cited there from LocalDifferentsThroughEmbeddingsPartIII 2.8(a); a one-line count) |
| 4.18, 5.20 | EllipticCurveTorsorPointsPartIV 5.21 | yes | yes | the approximation property holds, with (a) and (b) as used |
| 1.1, 3.10 | LocalDifferentsThroughEmbeddings 1.1 | yes (package head d42cfa4) | yes | (e) fixing composita and generated fields |
| 1.1, 2.4, 3.8–3.10, 3.12, 3.14, 3.15, 4.16 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a) number fields; (b) restrictions of AutC and pads; (c) index; (e) hull |
| 1.1, 1.2, 3.9, 4.19 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (a) padQ, padAlg; (d) isometry by g fixing K |
| 3.9, 3.14, 4.16 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | (b) ur, inertia = Aut(ℂ/ur e), inertia fixes padQ |
| 1.3, 3.8, 3.14 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (d) O_K integral at every pad; (e) n_𝔭 = e_𝔭f_𝔭 ring maps induce 𝔭 |
| 1.1, 2.4, 3.13–3.15, 4.16 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | inertial (b) statement 2; (c) diffLog ≥ 0, cofinite Unram, R_K = Σ diffLog; (g) |
| 1.3, 3.8 | LocalDifferentsThroughEmbeddings 3.9 | yes | yes | (a) centre; (b) equal centres iff equal absolute values |
| 3.9, 3.10, 3.13–3.15, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package head 83a9656) | yes | laws 2, 3, 4, 8, 9, 10; consequences (c) |
| 3.8–3.10, 3.13, 3.14, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | notation (stab, Orbit, idx, rad); (a), (b), (b′)(i), (f), (h), (i), (k) |
| 3.9, 3.10, 3.13–3.15, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | the class of laws holds |

## Adversarial pass

Statements written or changed by this package; the statements carried unchanged from the design were checked by the design rounds (REV-DESIGN~3 table).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3(a) VPlace, weights | ℚ(i) at 2, 3, 5; ℚ at p | at 2: one class of 2 maps, e·f = 2·1, weight 1; at 3: one class of 2 maps, e·f = 1·2, weight 1; at 5: two classes of 1 map, e·f = 1, weights 1/2; ℚ: one class, weight 1 | sums 1; class sizes = local degrees | none |
| 2.5 scales | d = 1; d = 3; zero map; Γ trivial | d = 1: scales ±1 < 2; d = 3: 26 edges, scales exactly {±1, …, ±7}, max 7 = 2³ − 1; zero map: 0 (excluded); #jobs = 26·#Γ | bound and nonvanishing hold; edge ≠ 0 needed | stated for every d, Γ |
| 3.8(b) | n = 1, w = 1; n = 2, w = 0 | x = x + 1 has no root, so n > 1 is needed; ±1 ∈ alg | holds | none |
| 3.8(c) | n = 2, w = 10; w = e − 1 | 11 > e and root 10.0990 > e; at the threshold root 2.17752 ≤ 2.71828 | hypothesis needed and sufficient here | Check added |
| 3.8(d) | ℂ_2, w = 0, n = 2; ℂ_5, w = 1, n = 2; ℂ_3, w = 0, n = 2 | roots ±1, \|2\|_2 = 1/2 < 1, distinct; (1 ± √5)/2, \|√5\|_5 = 5^(−1/2) < 1, distinct; in ℂ_3 \|2\| = 1, no conflict | p ∤ n and \|w\| < 1 both needed | two Checks added |
| 3.8(e) | ℚ(i), S = {2, 5}; S = ∅; ℚ, S = {p} | w = 5(1 + i): \|·\| = 2^(−1/2) at 2, 1/5 at both places above 5 = rad; 2 + i fails at the other place; S = ∅: w = 1; ℚ: w = p, rad = 1/p | holds; one uniformiser per place is needed | Check added |
| 3.9(a) | ℚ ⊆ ℚ(i) at 5 and at 2 | at 5, e(i) ∈ ℚ₅ (5 ≡ 1 mod 4), calm, diffLog 0 ≤ 0; at 2 not calm, diffLog(ℚ(i), 2) = log 2 > 0 | consistent | Check added |
| 3.9(b), the radius lemma | ℚ(i) at 5; the cubic field of discriminant −23 at 23 | ℚ(i): rad 1/5 at both places; cubic (non-Galois): 23 = 𝔭₁𝔭₂², rad 1/23 over 𝔭₁, 23^(−1/2) over 𝔭₂ | Galois needed for constancy | none |
| 3.9(b) | K₀ = ℚ, T = ∅ | w may be 0, θ a root of unity of prime order n, \|θ\| = 1 at every place | conditions on T vacuous, sizes hold | none |
| 3.10(a) | F = ℚ(2^(1/3)), q = 3; F = ℚ(i), q = 2 | (x − 1)³ − 2 = x³ − 3x² + 3x − 3 Eisenstein; v₃(108) = 3; c = log 3 = 1.0986; batch ℚ(2^(1/3), ζ₃): e = 6, different exponent 1 + 2·3 = 7, diffLog = (7/6)·log 3 = 1.2817 ≤ 2c = 2.1972; ℚ(i): batch ℚ(i), log 2 ≤ 2·log 2 | holds; c alone fails | Check added |
| 3.10(b) | F = ℚ(i), F₁ = ℚ(√5), q = 3 | batch ℚ(i, √5), \|disc\| = 400 = 2⁴·5², 3 ∤ 400 | holds | none |
| 3.14(a) | ℚ(i), σ = conjugation, at 2 and at 5 | at 2: \|v(x̄) − v(x)\| = \|2b\| ≤ 1/2, inertial, and i ∉ ur e, so inertia moves i; at 5: \|v(i) − v(−i)\| = \|2\| = 1, not inertial, and inertia fixes i ∈ padQ e | consistent both ways | none |
| 4.16(d) route | the uniformiser y = (above(τ)⁻¹θ)^n − 1 | y ∈ loc(K, e), \|e(y)\| = rad(K, e) by opening at g = above(τ)⁻¹; LocalDifferentsThroughEmbeddingsPartII 1.2(k) asks exactly this of its x | the interpolation applies | route rewritten |
| 4.19(a) | [K : ℚ] = 4, sets of 3 and 2 maps; I = ∅; a = 0 | 3 + 2 − 4 = 1 = (1/2 − 1/4)·4, against b(1 − a)·4 = 1.5; I = ∅ gives Often(K, 1, true) by all maps; a = 0 gives Often(K, b, f ∧ g) | sharp; degenerate cases hold | Check added |
| 4.19(b) | ℚ(i), p = 5, f = "e(i) ≡ 2"; K = ℚ | Often(K, 1/2, f) with one map; exactly one of the two branches: 1 = (1/2)·2; ℚ: one branch | holds | Check added |
| 4.19(e) route | the transport of a stamp | \|e′(g(z))\| = \|e(z)\| for all z gives the hypothesis \|g(x(Q))\|_(e′) = \|x(Q)\|_e of EllipticCurveTorsorPoints 2.3(e), also at Q = 0 | the cited clause applies | route rewritten |
| 3.15(d), 5.20 statuses | the class of place data | routes of 3.8(e) (CRT) and 3.9(b) use no class; filed status kept | consistent | wording |

## Dependency check

```
depcheck: 174 roadmaps, 1017 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line (the baseline on the design text gave the same line).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 9a87dd4de362 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check cannot read the six board-only suppliers. In a scratch clone of the content repository with the supplier texts added and committed (the packages of LocalDifferentsThroughEmbeddings, its Part II, EllipticCurveTorsorPoints and EllipticCurveEnvironmentsPartII at their board heads, the designs of EllipticCurveTorsorPointsPartIV and EllipticCurveEnvironmentsPartIII, and EllipticCurveEnvironments and the two PressureLawsAndTaggedPackets roadmaps at their open heads), `.github/scripts/check_sections.py --roadmap EllipticCurveTorsorPointsPartV` gave `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`, and `gen_goals.Closure(...).stated_edges` gave 149 edges: the 103 supplier edges are exactly the 103 ids written on the needs lines (no id dropped, none read as an own id), and the 46 internal edges are exactly the own ids written there. Negative control: a bogus `LocalDifferentsThroughEmbeddings 1.97` on the needs line of 3.11 gave `UNRESOLVED: … LocalDifferentsThroughEmbeddings §1.97: not in the README`.

Full gate on a clean clone with the three files (`gate --base 9a87dd4 --supplier-gaps add`): every counter 0, `OK`. `additions.package_problems`: `[]`. `signs`: 0 problems. `roadmaps resolve` lists only the expected leads: the six board-only suppliers, found on no main and in no open roadmap pull request.

## Sources

The References hold only the source collection (OAI26TSF, the manuscript, for the closing comparison; OAI26lib, its formal library). The classical facts the added routes use are cited to Mathlib (counts of embeddings and of Galois automorphisms, the Chinese remainder theorem, algebraic closures, Dirichlet, Bertrand, GL₂ over a finite field) or to supplier roadmaps (LocalDifferentsThroughEmbeddings and its Part II for pads, centres, local degrees, inertia, uniformisers and integral interpolation), never to the collection alone. The Check of 3.10 uses Eisenstein's criterion, the transitivity of differents and the tame exponent e − 1 without a citation, as computations. New with the collection, in my reading: arenas, switches, realisation, prepared offsets and SeedOutput (Layer 1), the stage Wide (3.15), the torsion pole from two fresh primes (3.11–3.13), the catalog and events (Layer 4) and the reduction to seeds (5.20); the opening unit from a trinomial (3.8–3.9) and the batch bound (3.10) are elementary consequences of classical local theory in the collection's presentation. No text was requested; `needs-references.toml` was not written.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Statement preamble (scope, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership | reworded; the citations of LocalDifferentsThroughEmbeddingsPartIII §§8–12, AbelianTorsorPointsPartV §1, AbelianTorsorPointsPartVI §7 and Part III §11(e) as below |
| §1 Arenas | 1.1 | reworded; "edges, horiz, tag … of AbelianTorsorPointsPartV §1(b)" follows that text to EllipticCurveTorsorPoints §1.1(c), which defines them (EllipticCurveTorsorPoints package, F01) |
| §2 Switches | 1.2 | reworded |
| §3 Vertical places, realisation, prepared offsets, seed outputs | 1.3 | reworded; (a), filed "cited" from LocalDifferentsThroughEmbeddingsPartIII §9(a): that roadmap is in no merge order and has no text, so the citation is recorded as a supplier gap and (a) is written here with a sentence saying where it belongs; T1 |
| §4 Starter field and suitable sets | 2.4 | reworded |
| §5 Jobs, requests, cube of multiples | 2.5 | filed "cited" from AbelianTorsorPointsPartVI §7: that roadmap is in no merge order and its filed text cites this roadmap (a cycle), so the statement is written here for every d and Γ, with a sentence saying where it belongs; T1 |
| §6 Timing | 2.6 | reworded |
| §7 Encodings and keys | 2.7 | reworded; AbelianTorsorPointsPartV §1(b) follows to EllipticCurveTorsorPoints §1.1(c) |
| §8 The unit trinomial | 3.8 | filed "cited" from LocalDifferentsThroughEmbeddingsPartIII §10: written here as for §3(a); T1; the filed note that the route of (e) passes through the class of place data is carried as the collection's route, beside the route written here, which uses none |
| §9 Calm extensions and the unit | 3.9 | as §8 (LocalDifferentsThroughEmbeddingsPartIII §11); T1 |
| §10 The batch and its budget | 3.10 | as §8 (LocalDifferentsThroughEmbeddingsPartIII §12); stated for any F, the filed F = starter(E) being the case 3.15 uses; T1 |
| §11 Fresh primes | 3.11 | reworded |
| §12 Reduction subgroup and avoidance | 3.12 | reworded |
| §13 The torsion pole | 3.13 | reworded |
| §14 Lifts and the action on offsets | 3.14 | (a) as §8 (LocalDifferentsThroughEmbeddingsPartIII §9(c)), T1; (b) reworded |
| §15 One field | 3.15 | reworded; status "T1 given the instance of the class of place data" carried |
| §16 Terms | 4.16 | reworded; the route of (d) cites LocalDifferentsThroughEmbeddingsPartII §1.2(k), (i), the filed §2(k), (i) |
| §17 Tables and stamps | 4.17 | reworded |
| §18 The catalog | 4.18 | reworded; Often is EllipticCurveTorsorPoints §3.13(c) |
| §19 Events | 4.19 | (a)–(b) as §8 (LocalDifferentsThroughEmbeddingsPartIII §§8(c), 9(d)), T1; (c)–(e) reworded; "Part III §11(e)" re-pointed to EllipticCurveTorsorPoints §2.3(e), which states the same transport (Part III is in no merge order); "LocalDifferentsThroughEmbeddingsPartIII §8(a)" to EllipticCurveTorsorPointsPartIV §1.8(a) |
| §20 Realisation and the reduction to seeds | 5.20 | reworded; (H2) a hypothesis as filed; status carried; (c), (d) from the design |
| §21 What the manuscript states | "Relation to the manuscript" | moved; its twelve differences kept; item 7 without the citation of LocalDifferentsThroughEmbeddingsPartIII |

The end goal of "Why it matters for the library" (finite Ш for abelian varieties over number fields, TateShafarevichFiniteness) opens the Summary in the README's own words.

## Beyond the filed text

- From the accepted design: 5.20(c) and (d); the Conventions with witnesses; the Checks and Examples; the comparison lines (Tau Ceti `WeierstrassCurve.Affine.Point.reduction`, HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2, TateShafarevichFiniteness §3.1(b)); the supplier contracts.
- Added in this package: the routes of 1.3(a), 2.5, 3.8(a)–(e), 3.9(a)–(b), 3.10(a)–(b), 3.14(a), 4.19(a)–(b) (the filed text cites these statements); the statements of 2.5 for every d and Γ, of 3.10 for every F, of 4.19(a) for every a, b and finite family; the Checks of 3.8 (four), 3.9 (two), 3.10 (one) and 4.19 (two); the Compare line of 3.8 (PressureLawsAndTaggedPacketsPartIII §3.6(d′)); the Downstream consumers entry for AbelianTorsorPointsPartVI; the `Suggested.lean` docstring.

## Doubts about the filed text

- §§3(a), 5, 8–10, 14(a), 19(a)–(b) have the status "cited", from LocalDifferentsThroughEmbeddingsPartIII (§§8–12) and AbelianTorsorPointsPartVI (§7). At this stage neither can supply: the first is an untriaged board issue, the second a triaged target in no merge order whose own filed text takes ET V §§3(a), 9, 10, 14(a), 16(d) and 19 from this roadmap. The statements are carried as filed and written here; the status "cited" cannot be carried without a supplier, and each section now says where its statement belongs.
- §19's "Part III §11(e)" (transport of ρ under isometries of pads) is EllipticCurveTorsorPointsPartIII's design 3.11(e); EllipticCurveTorsorPoints §2.3(e) states the same transport, so the citation was re-pointed rather than kept on a roadmap in no merge order.
- The paragraph on (H2) names ExistenceOfInitialSquares at its section 6.23 (the design's reading of the filed §23 through that board package's triage); it is prose for the status of (H2), not a need, and is carried as the design has it.
