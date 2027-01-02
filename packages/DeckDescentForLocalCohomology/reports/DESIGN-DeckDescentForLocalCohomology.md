# Design report: DESIGN-DeckDescentForLocalCohomology

Deliverables: `packages/DeckDescentForLocalCohomology/design/README.md`,
`packages/DeckDescentForLocalCohomology/design/plan.json` (33 targets, 8 layers, 5 gap entries, of which
3 are sections added to suppliers and 2 are own sections whose homes are completed roadmaps; the
worker's `validate_plan` returns no problem), and `packages/DeckDescentForLocalCohomology/sources.toml`
(`sources check`: 0 problems).

## What the design covers

A new one-part supplier roadmap, in eight layers named by their mathematics:

1. **Continuous cochains relative to a group action** (§§1.1–1.5): the complex `C(S; K, M)` for a right
   `K`-space `S` and topological coefficients; degree zero with no continuity; prism homotopy along an
   equivariant retraction; comparison with Mathlib's `continuousCohomology` for locally compact `K`
   (instances: closed subgroups of profinite groups, closed embeddings); `H¹` by crossed homomorphisms
   with the sign pinned; the action of the normalizer. This is the filed "general result on relative
   homogeneous cochains" of filed §1.
2. **Cover cochains, the deck action and the source conditions** (§§2.1–2.5): filed §§1 and 2.
3. **Descent data for a finite group in an abelian category** (§§3.1–3.3): filed §4.
4. **Termwise coinduced complexes, lifts and systems of lifts** (§§4.1–4.3): filed §3.
5. **The finite inertia quotient and the descent data of source and target** (§§5.1–5.4): filed §5.
6. **Comparison on covers and the deck comparison theorem** (§§6.1–6.4): filed §§6, 7, with the
   continuous-cohomology form as §6.4.
7. **The integral mode: embedded profinite integers** (§§7.1–7.3): filed §8, with its general result
   (continuous coinduction on a trivialized free space) as §7.1.
8. **The Laurent mode: local Galois groups away from the residue characteristic** (§§8.1–8.4): filed §9,
   with its two general results as §§8.1, 8.2, stated for every nonarchimedean local field.

The order is forced by the dependencies: Layer 2 needs the degree-zero clause of Layer 1; Layer 3 needs
only the supplier additions; Layer 4 needs Layer 2; Layer 5 needs Layers 2–4; Layer 6 needs Layers 3–5;
Layers 7 and 8 need Layers 1 and 2, and Layer 8 needs §7.2. The filed grouping (definitions §§1–3;
descent §§4–7; source conditions §§8–9) is not used as the layer structure: the homological algebra of
filed §4 is independent of the cochains and comes before the lifts that use it.

Three sections are added to suppliers on main, all filed as additions: CohomologyOfGroups §1.6 (split
coinduction in an abelian category) and §1.7 (coinduced objects over an infinite cyclic quotient), both at
the end of CohomologyOfGroups Layer 1, and SpectralSequencesAndConvergencePartII §1.6 (comparison of
totals in a range of degrees), at the end of its Layer 1. Their full texts are under "Exact supplier
contracts" in the README and in the `gaps` entries of the plan. `roadmaps overlaps` shows one open pull
request changing both suppliers (#6810); its heads have Layer 1 ending at §1.5 in both, and
`roadmaps grep` finds no other use of the ids CohomologyOfGroups §1.6/§1.7 or
SpectralSequencesAndConvergencePartII §1.6 on main or at any open head. The lines of needs cite the
additions as "<Supplier> Layer 1 (its section on …)", and the Dependencies paragraphs by number.

## Filed text

| Filed section | Where in the design | Status |
|---|---|---|
| Statement, scope paragraph and layer list | Summary; How to read the build | reworded (layers reorganised by dependency, see above) |
| Notation and conventions | Conventions | reworded; the mode is a two-element type, not a truth value |
| §1 intro (which parts need only groups with topologies) | Layer 2 intro | same |
| §1(a) definitions: `K_F`, `Cov_F`, `inc`, `res`, deck action, factoring through a level, `const` | §§2.1–2.4 | reworded |
| §1(b) facts | §§2.3, 2.4 | reworded |
| §1 general result (relative homogeneous cochains): homotopy, locally compact, closed-subgroup, degree-zero, action clauses; `H¹` description from the route | §§1.1–1.5 | moved (own Layer 1); the homotopy clause is stated for any two equivariant maps, with the filed form as its case `S = K` |
| §1 known case (Shapiro) and the IntegralIwasawaTheory §2.4a pointer | §1.3, comparison paragraph | cited: ProfiniteCohomology §10.4, `TauCeti.ContinuousCohomology.quasiIso_shapiroCochainMapTopRep`, IntegralIwasawaTheory §2.4a (as filed, "cited and not added") |
| §2 source conditions | §2.5 | same |
| §3(a) coinduction coordinates | §4.1 | same |
| §3(b) lifts and the length consequence | §4.2 | same |
| §3(c) systems of lifts | §4.3 | same |
| §4(a) descent data, cuts, stages, good data | §§3.1, 3.2 | same |
| §4(b) criterion | §3.2 | same |
| §4(c) descent in a range | §3.3 | same |
| §4 addition to CohomologyOfGroups §1.4 (split coinduction) | CohomologyOfGroups §1.6 (added section, Exact supplier contracts) | moved: an addition is a new section at the end of the supplier's layer; it extends §1.4 |
| §4 addition to SpectralSequencesAndConvergencePartII §1.4 (comparison in a range) | SpectralSequencesAndConvergencePartII §1.6 (added section) | moved, same reason |
| §5 intro and (a) choices | Layer 5 intro, §5.1 | same |
| §5(b) induced data | §5.2 | same |
| §5(c) source | §5.3 | same |
| §5(d) target and its addition to CohomologyOfGroups §1.4 | §5.4; CohomologyOfGroups §1.7 (added section) | same; addition moved as above |
| §6(a) detection | §6.1 | same |
| §6(b) comparison on a cover | §6.2 | same |
| §7 deck comparison theorem and its consequences | §6.3; §6.4 | same; the closed-embedding consequence is stated as its own target §6.4 |
| Layer 3 standing hypotheses (G second countable) | Layer 7 intro; §§7.3(b), 8.4(b) | same in the filed forms (b); general forms without it beside them |
| §8(a) Frobenius differences | §7.2 | same, with the filed form (G second countable) named as a special case |
| §8(b) integral mode for `Ẑ` | §7.3(b) | same; §7.3(a) is the general form |
| §8 general result (continuous coinduction on a trivialized free space) | §7.1 | same (stated here, as filed) |
| §9(a) Laurent mode for `ℚ_p` | §8.4(b) | same; §8.4(a) states it for every nonarchimedean local field |
| §9(b) the character and explicit (S2) | §8.3 | same |
| §9 general result: open subgroups of products of ℓ-adic integers | §8.1 | same (stated here; home ProfiniteProPGroups completed) |
| §9 general result: prime-to-p cohomological dimension of inertia | §8.2 | same (stated here; home LocalGaloisGroups completed) |
| §9 route through IntegralIwasawaTheory §2.4a | §8.4 route paragraph; Scope | cited: carried as the formal source's derivation of (S1); the stated route goes through §8.2, which the filed §9(a) itself names as the reason for (S1) |
| §10 comparison with the manuscript | Scope and ownership, "Comparison with the manuscript" | reworded; no proof status assigned, as filed |
| Why it matters: end goal | Summary, first two sentences | reworded |

Statuses are carried: each section names the formal-source file(s) and "definitions" or "T1" as filed;
general statements, consequences and the general forms are marked "drawn here", as the filed text
separates them from its attributions. The formal source was read, not built.

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 differential and degree zero | degree 0; `S = ∅`; `S = S₃`, `H = {e,(12)}` right action, `M = ℤ` | `δf(x₀,x₁) = f(x₁) − f(x₀)`; `S = ∅`: every term 0, `H⁰ = 0 ≠ M^K = ℤ`; indicator of `{(13),(123)}` right-equivariant, not constant on `H(13) = {(13),(132)}` | nonemptiness needed; right equivariance pinned | nonemptiness stated; three Checks |
| §1.2 prism homotopy | degree 1 expansion; `S′ = pt`, `K = ℤ/2`, `𝔽₂` | `(δh+hδ)f(x₀,x₁) = f(bx₀,bx₁) − f(ax₀,ax₁)`; `C(pt; ℤ/2, 𝔽₂) = 𝔽₂ →0 𝔽₂ →1 ⋯`, `H¹ = 0` vs `H¹(ℤ/2,𝔽₂) = 𝔽₂` | identity holds with no continuity of the group operations; retraction needed | stated for any two equivariant maps (generality) |
| §1.3 comparison | `K = S = Ẑ`, `ℤ/m`; `K = S`, `i = r = id` | `H¹ = Hom_cont(Ẑ, ℤ/m) = ℤ/m` on both sides | holds; local compactness is the hypothesis of the Tau Ceti inhomogeneous comparison (read at the pin) | none |
| §1.4 crossed homomorphisms | `K = S = ℤ/3`, `𝔽₃`, `f(x₀,x₁) = x₁ − x₀`; trivial `K` | `f(0,1) = 1`, `c_f(1) = f(0,−1) = 2`; cocycle identity on `(1,k⁻¹,l⁻¹k⁻¹)` gives `c_f(kl) = c_f(k) + ρ(k)c_f(l)` | surjectivity needs `f(x₀,x₁) = ρ(x₀)⁻¹c(x₀x₁⁻¹)` continuous | hypotheses narrowed to a topological group with jointly continuous action (no local compactness) |
| §1.5 normalizer action | `S = L = S₃`, `K = A₃`, `𝔽₃`; `d ∈ K` | transposition acts by `−1` on `H¹ = 𝔽₃` (`d⁻¹σd = σ⁻¹`); `d ∈ K`: `(d·f)(x) = ρ(d)ρ(d)⁻¹f(x)` | consistent with CohomologyOfGroups' `S₃`/`A₃` example | none |
| §2.1 levels | `D = G = C₂`, sign `ℤ`, `deg` trivial | `F = C₂`: `K_F = C₂`, no factoring; `F = 1`: factoring | ok | Check |
| §2.3 deck action | `D = G = S₃`, `F = 1`, `d = (12)`, `e = (23)` | `d·(e·δ₁) = δ_(132) = (de)·δ₁`, `de = (123)`; variant `f(x·ι(d)⁻¹)` gives `δ_(ed) = δ_(132)` vs `δ_(de) = δ_(123)` | left action pinned | Check |
| §2.4 constants | as §2.1, `F = C₂` | `H⁰(Cov_F) = ℤ^(C₂) = 0` for sign | factoring hypothesis needed | Check |
| §2.5 source conditions | `G_(ℚ_p)`, `M = ℤ/ℓ`, `ℓ ≠ p`; `M = 0` | `H¹(Cov_F) ≅ Hom(K_F, ℤ/ℓ) ≅ ℤ/ℓ ≠ 0`: integral (S1) fails, Laurent holds; `M = 0`: all hold | modes distinguished | Checks |
| §3.1 cuts | `C₂` swapping `B ⊕ B`; `C₂` trivial on `A ≠ 0` | `t + σtσ⁻¹ = 1`, `tσt = 0`; trivial: `2t = 1`, `t² = 0` ⇒ `1 = 4t² = 0` | cut forces coinduction | Checks |
| §3.2 goodness | `J = 1`, `∏_ℤ B`, shift; `∏_(ℤ/n) B`, cyclic shift; zero data | section `σ(h)ₙ = Σ_(0≤m<n) hₘ` (and negative analogue), kernel the diagonal; cyclic: image = sum-zero tuples | infinite cyclic quotient needed | Check |
| §3.3 descent in a range | `J = 1`, `∏_ℤ A → ∏_ℤ B` products of `g`; `N < 0` | `Hⁿ(f) = ∏ Hⁿ(g)` (products exact in modules) | range sharp; `N < 0` empty | Checks; five-lemma equivalence of the second step checked |
| CohomologyOfGroups §1.6 (added) | cut identities | `t = t·Σ_j ρ(j)tρ(j)⁻¹ = t²` (only `j = 1` survives) | orthogonal idempotents summing to 1 | none |
| SpectralSequencesAndConvergencePartII §1.6 (added) | one term `ℤ` in bidegree `(N+1, 0)` mapping to 0 | rows iso through `N`, `H^(N+1)(Tot)` is `ℤ` vs `0`; truncation argument: `Tot(K/τ≤N K)` vanishes through `N` (terms in total degree ≥ `N+1` after the quasi-isomorphism to `τ≥N+1`) | true, sharp | Check in the added text |
| CohomologyOfGroups §1.7 (added) | `Q = ℤ`, `J = 1`; `Q = ℤ/n` | `ρ(φ) − 1 = (gₙ₊₁ − gₙ)`, section partial sums, kernel constants; finite `Q`: not onto | infinite cyclic quotient needed | none |
| §4.1 coordinates | `W = ℤ`, `H = 0`, `∏_ℤ A`; `H = W`, `ρ` trivial | projection at 0 gives coordinates; `p` monic with `pu = 1` ⇒ `u` iso | ok | Check reworded to include "ρ trivial" |
| §4.2 length form | `ℤ/ℓ → (ℤ/ℓ)²` | lengths 1 and 2; mono not iso | length bound needed | Check |
| §5.1 choices | `D = G = Ẑ × ℤ/3`, `deg` projection, `F = Ẑ × 0`, `W = ℤ × ℤ/3`; `deg(D) = 2Ẑ` | `K_F = 1`, `J_F ≅ ℤ/3`, deck group `ℤ × ℤ/3`; no `φ` with `s(φ) = 1` | surjectivity needed | Checks |
| §5.2 induced data | kernel of `x ↦ (s(x), ι(w(x))F)` | `s(x) = 0` ⇔ `w(x) ∈ ker deg`; class trivial ⇔ `w(x) ∈ ι⁻¹(F)`; normality `ρ(r_j)ρ(φ) = ρ(φ)ρ(r_k)` | ok | none |
| §5.3 source goodness | `J_F = 1`; `D = G = Ẑ`, trivial `M`, `f(v+1) = f(v)` | cut = identity; stabilizer closed ⊇ `ℤ` ⇒ `Ẑ` | closedness uses continuity and Hausdorff `M` | two Checks (a vague Check replaced) |
| §6.1 detection | algebra | `ρ′(x)(c′Φ(y)g − v) = qb + qg` and `= qb` ⇒ `qg = 0` ⇒ `g = 0` | ok | none |
| §6.3 theorem | `D = G = Ẑ`, `ι = deg = id`, trivial finite `M`, `W = ℤ`, `X = (M →0 M)`, `Yⁿ = ∏_ℤ Xⁿ`, `d = shift − 1`; `M = 0`; `N < 0` | `eval⁰ f = f(0)`, `eval¹ f = f(0,1)` chain map; `H⁰ = H¹ = M`, `H² = 0` both sides; (L1)–(L4) verified, `Z⁰(Y)` = constants, `H¹(Y) = 0`; own refinement | hypotheses satisfiable (not vacuous) | Check |
| §6.4 continuous form | same example | `Φ(Hⁱ(Ẑ, M)) = M, M, 0` for `i = 0, 1, 2` | ok | Example |
| §7.1 trivialized coinduction | `U = pt`, `K = 1`, `D = Ẑ`, `ℤ/2`, `x = 1` | preimage `y(v) = v mod 2`; `C(U, M)` discrete for compact `U` | ok | Checks |
| §7.2 Frobenius differences | `D = G = Ẑ`, `ℤ/2`, `x = 1`; `M = ℤ`; `ι` not injective | `m = 2`, `k = 1`, `fⱼ = j`, `y(v) = v mod 2`; `M = ℤ`: continuous `y : Ẑ → ℤ` bounded vs `y(v+k) = y(v)+k`; non-injective `ι`: no section `s` with `s(gι(d)) = s(g)d` | finiteness and injectivity needed | Checks (the `M = ℤ` Check rewritten) |
| §7.3 integral mode | contraction in degree 1; `G_(ℚ_p)` | `(δh+hδ)f(x₀,x₁) = f(x₀,x₁)` with `hf(x₀) = f(1,x₀)`; integral fails for `ℚ_p` | ok | second countability dropped in (a) |
| §8.1 open subgroups | `S = {2,3}`; `S` infinite; `S = ∅` | index 6: `2ℤ₂ × 3ℤ₃`; `∏ ℓℤ_ℓ` closed of infinite index; trivial | almost-all-zero needed | Checks |
| §8.2 cd of inertia | `H = I`; `H = P`; `ℓ = p` | `H¹(I, ℤ/ℓ) = Hom(I/P, ℤ/ℓ) = ℤ/ℓ ≠ 0` ⇒ `cd_ℓ I = 1`; `cd_ℓ P = 0` | sharp; nothing asserted for `ℓ = p` | Checks |
| §8.3 character and (S2) | `M = 𝔽_p`; `m = 1`; `ℚ_p`, `ℤ/ℓ` | `Hom(∏_(ℓ≠p) ℤ_ℓ, 𝔽_p) = 0`; `χ = 0`; `h(gι(k)) = h(g) + χ(k)`, `z(a)(1, ι(τ)) = χ(τ)a = a`, `δ y(a) = z(a)`, `τ·y(a) − y(a) = a` | `p ∤ |M|` needed | Checks |
| §8.4 Laurent mode | `ℚ_p` (Mathlib instance `IsNonarchimedeanLocalField ℚ_[p]`, read at the pin); `ℤ/ℓ`; `𝔽_p` | values as §8.3 | general `K` allowed: every library input is stated for `IsNonarchimedeanLocalField` (variable lines read) | general form (a), filed form (b) |
| Convention: left actions | Mathlib `CategoryTheory.End` at the pin | `mul f g := .of (g.asHom ≫ f.asHom)`, so `ρ(xy) = ρ(x)ρ(y)` as functions; the formal source's `Datum.mul : ρ(jk) = ρ k ≫ ρ j` agrees | pinned | Conventions bullet |

## Notions moved down

None. No notion was taken from a roadmap later in the merge order.

## Proposed Part IIs

None.

## Gaps (planned sections)

- `gap:split-coinduction-abelian-category`: supplier CohomologyOfGroups, Layer 1 (new §1.6).
- `gap:coinduced-infinite-cyclic-quotient`: supplier CohomologyOfGroups, Layer 1 (new §1.7).
- `gap:comparison-of-totals-in-range`: supplier SpectralSequencesAndConvergencePartII, Layer 1 (new §1.6).
- `gap:open-subgroups-prod-padic`: supplier DeckDescentForLocalCohomology, §8.1 (home ProfiniteProPGroups
  is completed).
- `gap:cd-inertia-prime-to-p`: supplier DeckDescentForLocalCohomology, §8.2 (home LocalGaloisGroups is
  completed).

## Ownership

Searched by object with `roadmaps grep` on main and at the heads of all open roadmap pull requests:
"relative homogeneous" (only IntegralIwasawaTheory §2.4a, a special case, compared in §1.3),
"trivialized free", "split coinduction", comparison of totals in a range (no match), cohomological
dimension of inertia (DiamondEtaleCohomology C8.39, a different setting; ArithmeticGaloisDuality uses it
inside a proof sketch with no unit), surjectivity of Frobenius minus one (only period-ring statements).
The board's packages were searched for the formal-source folder and the manuscript: only sibling targets
of the same collection (RadialInterpolation…, EntropyTopologiesAndProbes, OperatorCostsGaugesAndLogVolume,
BandsAndRealizationOfWideSystems) cite the manuscripts, and none states these objects.

Placement decisions:

- §§1.1–1.5 (relative cochains) are stated here, as filed ("stated here, nearest roadmap
  ProfiniteCohomology §3.2"): they are stated for arbitrary groups with topologies acting on arbitrary
  spaces with topological coefficients, beyond ProfiniteCohomology's subject (profinite groups and
  discrete modules), and every layer of this roadmap rests on them.
- §7.1 is stated here, as filed ("stated here, nearest roadmap ProfiniteCohomology §7.1"): its filed
  route uses PadicPeriodRings §0.1, whose own lines of needs cite ProfiniteCohomology Layers 3 and 5, so
  as a ProfiniteCohomology section it would create a cycle.
- §§8.1, 8.2 are stated here: their filed homes are completed roadmaps.
- No declaration of a future `Suggested.lean` is named after a roadmap's declaration; the README
  backticks only pinned library names (checked: every dotted backticked name resolves at the pins, the
  only exception being `ContinuousCohomology.cochainsMap`, a deprecated alias at the pin, named as such).

## Sources

- OAI26lib: read at commit 5fb5af0 through the service: Compare.lean (the manifest key), and, through a
  scratch manifest (same work, no second key), Defs.lean, API.lean, Source.lean, Target.lean, Group.lean,
  Datum.lean and Datum/Descent.lean. Checked against them: `compare` (OAI26lib line 240, file line 236)
  has exactly the hypotheses of §6.3; `sourceGood_disc` and `sourceGood_laur` (API.lean, file lines 23,
  28) assume `G` Hausdorff, compact, totally disconnected and second countable and `ι` injective;
  `SourceGood` (Defs.lean file lines 133–152) is (S1)–(S3); `LiftAt` and `HasLifts` (file lines 175–204)
  are (L1)–(L5) and §4.3; `Datum`, `IsCut`, `Stage`, `Good`, `good_hom` (Datum.lean) are §§3.1–3.2;
  `descend` (Datum/Descent.lean) is §3.3. The SourceImpl files, Total, Pair and the BSD files named
  in the filed text were not fetched; their locators are carried as filed.
- OAI26SAC2: §22 read (Theorem 22.1 p. 151, Definition 22.3 p. 152, Lemma 22.5 p. 154); its
  reference [67] is Stacks Tag 0BUA (tame inertia) and [66] Tag 012X (double complexes).
- Fust2022: Lemmas 2.1 and 2.3, as in the manifest.
- Added: `stacks-0BUB` (Tag 0BUB, Lemma 58.13.6, the absolute form of the manuscript's Tag 0BUA;
  stacks-0BUB lines 1731–1748) and `stacks-012X` (Tags 012X and 0133, Lemma 12.25.4; stacks-012X lines
  3244–3318), both fetched by the service (open repository).
- Classical facts cited only through library declarations, with no text read: the cohomological
  dimension of extensions and of closed subgroups (Tau Ceti's declarations cite Serre, *Galois
  Cohomology*, I §3.3, paywalled) and continuous sections of profinite groups (Tau Ceti cites
  Ribes–Zalesskii, Prop. 2.2.2, paywalled). An attempt to read Neukirch–Schmidt–Wingberg from an
  author's page returned only the index page through the service; the work is not cited.
- `needs-references.toml`: not written; nothing is missing.

## Dependency check

```
candidate: DeckDescentForLocalCohomology is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1123 edges, 0 problem(s)
```

The supplier edges read from the README (worker `depgraph.supplier_edges`, scratch): CohomologyOfGroups
(ORDER #372), SpectralSequencesAndConvergencePartII (#80), PadicPeriodRings (#31), ProfiniteCohomology
(on main, not in the order). The line "checked as if placed after InterpolationAtRetainedPlacesPartV"
is what the tool prints; the last listed supplier is CohomologyOfGroups.

## Section check

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists only the planned additions (SpectralSequencesAndConvergencePartII §1.6 and
CohomologyOfGroups §1.7; it lists one id per roadmap), as expected before the package writes them.

## Beyond the filed text

- General forms stated beside filed statements: §7.3(a) and §8.4(a) without second countability of `G`;
  §8.4(a) for every nonarchimedean local field (the filed §9(a) is `ℚ_p`); §1.2 for any two equivariant
  maps; §1.4 for every topological group (no local compactness).
- §6.4, the continuous-cohomology form of the theorem, as a target (filed as a consequence).
- The route of §8.2 through Tau Ceti's cohomological-dimension declarations (the filed text gives no
  route for this general result); the route of §8.4(S1) through §8.2 (the filed text names §8.2's
  statement as the reason for (S1) and derives it through IntegralIwasawaTheory §2.4a).
- The Checks listed in the adversarial table, including the worked example of §6.3 showing that the
  theorem's hypotheses can be met.
- Sources: Stacks Tags 0BUB and 012X/0133.
- In §2.3, the Tau Ceti and Mathlib invariants declarations are cited as filed; in §8.3 the tame-character
  declarations are named as inputs of the formal source's tower, not of the stated route.

## Doubts about the filed text

- `ContinuousCohomology.cochainsMap` (filed general inputs) is a deprecated alias at the pinned Mathlib
  (Functoriality.lean line 362) for `ContinuousCohomology.cochainsResMap`; the design cites the current
  name and says so under Exact supplier contracts.
- The filed text writes `h1AddEquivCoinvariants` bare; it is `TauCeti.zHat.h1AddEquivCoinvariants`.
- The filed additions "to CohomologyOfGroups §1.4" and "to SpectralSequencesAndConvergencePartII §1.4"
  become new sections at the end of the suppliers' Layer 1 (§1.6, §1.7 and §1.6), as additions are
  written; they extend the §1.4 sections, which they cite.
- The filed statuses "T1" rest on the formal source, which was read and not built; files other than the
  seven read were not opened, so their locators are carried as filed.
- No filed statement is believed false.

## Notes for the package lane

- `Suggested.lean` should state §6.3 (with the source conditions, lifts and systems of lifts as the
  definitions it needs), §6.4, §7.3(a) and §8.4(a), and possibly §8.2; the mode as a two-constructor
  inductive type. The relative cochains are functions on `Sⁿ⁺¹`, not Mathlib's iterated function spaces.
- The three supplier additions need units under `additions/`.

## Suspicious text

None: the filed text, the triage and the fetched files contain no instruction to the agent.
