# FIX-PKG-HarmonicMapsDictionary~2

This round repairs the review `REV-PKG-HarmonicMapsDictionary` of head f6509e9 and answers the one
gate failure listed in the brief. The review has one finding (F01, P2), three small corrections
(C01–C03), three format notes (N01–N03) and one question for the author. Every item is applied. The
gate line (`section-needs`, the citation `CATZeroSpaces §6.4`) is cleared: the four-point theorem the
package had added to CATZeroSpaces as §6.4 is now stated here, as 2.4, with a sentence saying it
belongs in CATZeroSpaces Layer 6. The section on the gate failure says why. Files changed:
`packages/HarmonicMapsDictionary/README.md`, `Suggested.lean`, `additions.json`, the `gaps` entry
of `design/plan.json`; the unit files `additions/four-point-cat-zero.md` and `.lean` are removed.

## REV-PKG-HarmonicMapsDictionary/F01 (P2) — applied

Verified at the head of the open MinimalSurfacesInThreeManifolds (via `roadmaps show`):
- its §2.3 defines weakly harmonic `u ∈ W^{1,2}(Σ, K)`, with Σ a compact Riemann surface that may
  have boundary, through `ϖ ∘ (u + tφ)` with `φ ∈ C_c^∞(int Σ)`, and defines `Φ(u) = ⟨u_z, u_z⟩ dz²`
  for harmonic `u`;
- its §2.4 (v) restates 3.4;
- its scope claims "harmonic maps of surfaces".

HarmonicMapsDictionary is in the merge order (ORDER.txt line 490). MinimalSurfacesInThreeManifolds is
neither in the order nor on main, so this roadmap stays the general owner.

Old: no mention. New: a paragraph in `## Scope and ownership`, after "These notions have their home
here…", naming MinimalSurfacesInThreeManifolds §2.3 and §2.4 (v) as the bordered, finite-energy
form, and saying that:
- for compact `N ⊂ ℝ^L` its weakly harmonic maps are 2.2's on int Σ;
- its Φ is 3.1's;
- its (v) is 3.4 on the interior of a connected Σ.

No *Needs:* line names it. The depcheck still reports 174 edges and 0 problems.

## REV-PKG-HarmonicMapsDictionary/C01 (small correction) — applied

Right: for C² `u`, `τ(u)` is only continuous, so pushing along `χ τ(u)` is not a C² variation.

Old (2.1 Check): "push u along χ τ(u) in a chart of N". New (2.1 API bullet, moved there under N01):
- take a constant chart vector `w` (= `τ(u)(x₀)` in the chart), with `⟨τ(u), w⟩ > 0` near `x₀`;
- take a cutoff `χ ≥ 0` supported there, with `χ(x₀) > 0`;
- the variation is C², and its derivative is `−∫ χ⟨τ(u), w⟩ dv_g < 0`.

The pattern search for "χ" and for other routes found no other occurrence.

## REV-PKG-HarmonicMapsDictionary/C02 (small correction) — applied

Right: the route uses only that ι extends to the closure of the interval, which needs completeness.
I took the reviewer's second option, which keeps the README and the Lean at the same generality:
- **Lean.** `exists_harmonic_factor_of_isRegularPoint` drops `d`, `hd` and `htree` and keeps
  `[MetricSpace T] [CompleteSpace T]`. Its docstring and the module docstring now say this.
- **Imports.** `TauCeti.GroupTheory.LambdaTree.Basic` is no longer used, so it is dropped.
- **README.**
  - The 7.3 bullet states the general form and says the tree is not used.
  - Summary item 3 gains one sentence saying the same.
  - Conventions and the ContinuumRandomTrees contract no longer speak of "the Lean statements" for ℝ-trees.

## REV-PKG-HarmonicMapsDictionary/C03 (small correction) — applied

Verified at the head of the open CATZeroSpacesPartII: its §3.4 *Trees* proves, through
characterization (3) of its §3.2 (angles), that real trees are CAT(κ) for every κ.

Old (Scope, "Cited, not redefined", the CATZeroSpaces bullet): no mention. New: one sentence saying
- that a geodesic space with the four-point condition is CAT(0) is 2.4, which 2.3 uses;
- CATZeroSpacesPartII §3.4 proves through angles that real trees are CAT(κ) for every κ, which
  contains the tree case at κ = 0.

The statement itself is unchanged, as the review says it stands. To clear the gate line it moved
from the CATZeroSpaces addition to this roadmap's 2.4 (see the gate section).

## REV-PKG-HarmonicMapsDictionary/N01 (format note) — applied

The five Lean names now stand in API bullets ("Prove `…`: …"), and the Checks keep their computed
instances:
- **1.2.** `tendsto_lintegral_ksApproxDensity` is a new API bullet.
- **2.1.** `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` is a new API bullet carrying the
  C01 route. The closed-disc Check stays.
- **3.2.** `riemannianJacobian_eq_sqrt_hopfDifferential` and
  `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` are API bullets. The Check now computes
  e² − 4|φ|² = ab − c² from e = (a + b)/2 and φ = ¼(a − b − 2ic).
- **5.1.** `preimage_sphere_eq_boundary_of_freeBoundary` and its route move to the API list. The
  interval Check (λ = 2/L) stays in the Checks.

## REV-PKG-HarmonicMapsDictionary/N02 (format note) — applied

`additions.json` title "four-point spaces are CAT(0)" → "Four-point spaces". This is the heading of
the section, now `### 2.4 Four-point spaces` in this README (see the gate section), and the
record names it as a section of this roadmap.

## REV-PKG-HarmonicMapsDictionary/N03 (format note) — applied

Old: "A revision could cite 1.3, 2.2 and 3.3 … That would be an edge from this roadmap to it."
New: "HigherTeichmullerTheoryDictionary cites SS26 for twisted pairs without defining harmonic maps;
SS26's equivariant harmonic maps, energies on Teichmüller space and minimal maps are 1.3, 2.2, 3.3
and 3.4."

I added 3.4 because minimal maps are 3.4, not 3.3 (the consumer list above already says SS26 uses 3.4).
I checked HigherTeichmullerTheoryDictionary at its head: it cites SS26 §2.4.3, Definition 2.26, for
twisted pairs, and defines no harmonic map.

## The question for the author (1.2, KS93 Theorem 1.10)

HWZ26 (§5.1, p. 16–17; HWZ26 lines 740–745) states the theorem for maps of finite energy on Ω, with
an L¹(Ω) density. Yes, the local form is meant as the theorem applied on each relatively compact
open subset. 1.2 now says so, and adds that the densities agree on overlaps. The reason is
uniqueness: for φ with compact support in U and small ε, the approximate densities of u and of its
restriction agree on the support of φ. KS93 itself remains uncertified.

## Gate failure: section-needs — cleared

The line was `UNRESOLVED: TauCetiRoadmap/HarmonicMapsDictionary/README.md:402: CATZeroSpaces §6.4:
not in the README`. §6.4 was the unit this package added to CATZeroSpaces
(`additions/four-point-cat-zero.md`).

**Why it could not stay.**
- The worker's section check (`sections.check_overlay`) writes only the package README into a
  clone of content main. It never applies the package's additions.
- The addition reaches CATZeroSpaces only through this package's own port.
- So the citation could never resolve. The earlier answer, "not clearable", was refused, and a
  further run would be refused the same way. It is a deadlock, not a wait for another pull request.

**What changed.** The brief allows two repairs of a gap: an addition to the supplier, or stating
the statement in this roadmap and citing it. With the first blocked, I took the second.
- **New section 2.4 *Four-point spaces*, at the end of Layer 2.** It holds the statement, its
  route and its four Checks as the unit had them, in this README's notation.
  - It is stated in CATZeroSpaces' generality: geodesic pseudometric spaces, `TauCeti.IsCATZeroSpace`.
  - A sentence says it belongs in CATZeroSpaces Layer 6, and that CATZeroSpaces Layer 1 Examples
    sketch the argument as a remark, not a target.
  - *Needs:* CATZeroSpaces §1.1 and Tau Ceti only. It cites no source: the unit's Sturm locator
    was the supplier's, and Sturm is not in this roadmap's manifest.
  - No Lean declaration: it is not a headline theorem of this roadmap. So no backticked own name.
- **2.3.** "(CATZeroSpaces §6.4)" → "(2.4)". *Needs:* "CATZeroSpaces §§1.1, 3.3 and 6.4" →
  "2.4; CATZeroSpaces §§1.1 and 3.3".
- **Layer 2 Dependencies.** "CATZeroSpaces §§1.1, 3.3 and 6.4" → "CATZeroSpaces §§1.1 and 3.3". The
  Tau Ceti bullet gains `TauCeti.IsGeodesicSpace` and `TauCeti.LambdaMetric.IsTree.four_point`.
- **Layer 2 Examples.** One line: the tripod as a Hadamard space (2.4).
- **Scope.** "The twenty sections" → "The twenty-one sections". The Layer 2 bullet names 2.4 and
  its home. The CATZeroSpaces bullet of "Cited, not redefined" cites 2.4 instead of
  CATZeroSpaces §6.4.
- **Supplier contracts.** The CATZeroSpaces §6.4 bullet is removed. §1.1 is listed for 2.3 and
  2.4, §3.3 for 2.3. The Tau Ceti entries for `IsCATZeroSpace`/`IsGeodesicSpace` and the Λ-tree
  names add 2.4.
- **`additions.json`.** The record `four-point-cat-zero` now names this roadmap as supplier, with
  layer "Layer 2: tension field and harmonic maps", id 2.4, title "Four-point spaces". The unit
  files are removed.
- **`design/plan.json`** (its `gaps` entry only). Supplier → HarmonicMapsDictionary; section →
  "Layer 2: tension field and harmonic maps, as 2.4 (belongs with CATZeroSpaces Layer 6:
  examples)"; one sentence of `detail` says the same.

**Ownership.** Nothing else states four-point ⇒ CAT(0) as a target:
- Mathlib and Tau Ceti at the pins have no such theorem (grep of every `IsCATZeroSpace` file).
- On main, CATZeroSpaces Layer 1 Examples has it only as a remark, not a target.
- ContinuumRandomTrees puts curvature bounds of real trees outside its scope.
- `roadmaps grep` over the open pull requests finds only CATZeroSpacesPartII §3.4 (real trees at
  every κ, through angles). The Scope already names it.

**Result.** `gate --sections`: 0 findings. `additions.package_problems`: `[]`.

## Checks

- **Elaboration.** `lake env lean` on `packages/HarmonicMapsDictionary/Suggested.lean`, run from the
  content checkout, gave 7 warnings "declaration uses `sorry`" (lines 167, 215, 240, 288, 302, 322,
  362), nothing else, exit 0. This run did not change `Suggested.lean`.
- **`#check @name`.** All 17 declarations, in one scratch copy, elaborated and were compared with the
  README. Rerun in this run, the output was byte-identical to the earlier one.
  - Only `exists_harmonic_factor_of_isRegularPoint` changed. It now has `[MetricSpace T]
    [CompleteSpace T]`, `IsEnergyMinimizing I u`, `Continuous u` and `IsRegularPoint u p`, and no
    tree binder, as 7.3 states.
  - The other 16 are unchanged. Their binders still carry the boundarylessness of source and target,
    the C¹ metric of 5.1 and `IsRiemannianManifold`.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`.
  No UPWARD or CYCLE line.
- **Section check** (`gate --sections`), on the package as it stands:
  ```
  sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Full gate on a scratch copy** (`gate <scratch>/gatewt HarmonicMapsDictionary`): every check 0
  (latex, tex, readme-ids-missing, statement-hygiene, imports, residue, metadata, depcheck, …) except
  `git=1`. That failure is an artefact of the copy, which is not a git repository.
- **The worker's other checks, run locally:**
  - `depgraph.sign_problems`, on the changed lines and on the whole README: `[]`.
  - `additions.package_problems` against content main: `[]`. The own-section record
    `four-point-cat-zero` matches the heading `### 2.4 Four-point spaces`, and no unit file is left.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 first-variation route with constant w (C01) | u(x) = abs(x)^(5/2) on ℝ into ℝ, x₀ = 1 | τ = u″ = (15/4)abs(x)^(1/2), continuous, not C¹ at 0; old push u + tχτ not C² at 0; new w = 15/4: Φ = u + s(t)χw is C², derivative −(15/4)² ∫χ abs(x)^(1/2) < 0 | new route holds, old fails | applied |
| 2.1 closed-disc Check | unit circle in closed disc | τ = −u; t ↦ squared norm of u_t has a max 1 at t = 0, so ⟨u, ∂_t u⟩ = 0 and −∫⟨τ, ∂_t u⟩ = 0 | holds | moved only |
| 1.2 `tendsto_lintegral_ksApproxDensity` bullet | identity of ℝ²; n = 1 curve at speed 1 | e_ε = 2 = 2e (e = 1); (1 + 1)/2 = 1 = 2 · ½ | holds | moved only |
| 1.2 KS93 local form | U ⊂ U′ relatively compact, φ supported in U | for x in supp φ and ε below its distance to the edge of U, the truncations of u, u restricted to U, and to U′ coincide, so ∫φ e_U = ∫φ e_U′ for all such φ | holds | clause added |
| 3.2 Check e² − 4 abs(φ)² = ab − c² | (2x, y); (x + y, y) | a, b, c = 4, 1, 0: 25/4 − 9/4 = 4, J = 2; a, b, c = 1, 2, 1: e = 3/2, φ = (−1 − 2i)/4, 9/4 − 5/4 = 1 = 2 − 1, J = det = 1 | holds | rewritten as computation |
| 3.2 equality-case bullet | (2x, y) on ℂ; z ↦ z on unit disc | E = ∞ so hypothesis fails while φ = 3/4; E = Area = π, Φ = 0 | holds | moved only |
| 5.1 free-boundary bullet and interval Check | [0, 2] into B¹ (k = 0), u(t) = t − 1; constant u ≡ 1 | ∂_ν u(2) = 1 = λ·1, −u′(0) = −1 = λ·(−1), λ = 1 = 2/L, preimage of S⁰ = {0, 2} = ∂M; constant: preimage = M | holds; constant excluded by nonconstancy | moved only |
| 7.3 factorisation without the tree (C02) | X = ℝ², u(x) = (x, 0) on ℝ; X = S², great-circle arc of length L < π at speed 1 on (0, L); constant u; tripod map | f(x) = x, f″ = 0, density 1 = (f′)²; arc isometric to [0, L], f = arclength, density 1; S a point, f constant, density 0; z ≠ 0 regular with f = Re((2/3)z^(3/2)) | holds in each; route uses completeness only | Lean binders dropped |
| 7.3 clamping step | competitor g = f off compact K ⊂ U, U with compact closure in V | clamp to [min, max] of f on closure of U ⊂ S gives clamp g = f off K and Dirichlet energy of clamp g at most that of g | holds | none |
| Summary item 3, added sentence | same instances as 7.3 | as above | holds | applied |
| Scope: MinimalSurfacesInThreeManifolds relation (F01) | its Checks z ↦ z², (x, 2y) | Φ = 0 in both texts; here a, b, c = 1, 4, 0 gives φ = (1 − 4)/4 = −3/4, its §2.3 gives −(3/4) dz² | normalisations agree | applied |
| Scope: CATZeroSpacesPartII §3.4 (C03) | tripod; ℝ | its §3.4 angle route: angle 0 or comparison angle π; κ = 0 case is the CN inequality of 2.4 | consistent | applied |
| 2.4 four-point ⇒ CAT(0) | ℝ with x = 0, y = 2, m = 1, z = 3; tripod with x, y at distance 1 on two prongs, z at 1 on the third; one-point space | a, b, c = 3, 1, 2: d(z, m) = 2 = 3 − 1, CN 4 ≤ 5 − 1 = 4 (equality); a = b = 2, c = 2, m the vertex: d(z, m) = 1 = 2 − 1, CN 1 ≤ 4 − 1 = 3; all distances 0, CN 0 ≤ 0 | holds | moved here from the addition |
| 2.4 route algebra | a ≥ b ≥ 0, c ≤ a + b | (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ a²/2 − ac + c²/2 ≤ b²/2 ⇔ (a − c)² ≤ b²; max(a, b) − c/2 ≥ 0 since 2 max(a, b) ≥ a + b ≥ c | holds | none |
| 2.4 Checks: geodesic hypothesis, converse | {0, 1} ⊂ ℝ; unit square in ℝ² | four-point holds in ℝ, no midpoint of 0 and 1, `IsCATZeroSpace` extends `IsGeodesicSpace`: not CAT(0); 2√2 ≈ 2.83 > 2 = 1 + 1 | both hold | none |
| 2.3 "a complete ℝ-tree is Hadamard" via 2.4 | tripod; ℝ | tripod geodesic and four-point (`IsTree.four_point`), complete, so Hadamard; ℝ likewise | holds | citation now 2.4 |
| Downstream: SS26 sections (N03) | SS26 line of the consumer list | uses 1.3, 2.2, 3.2, 3.3, 3.4; minimal maps are 3.4 | consistent | 3.4 added |

## For the maintainer

- **The section check and additions, for the worker.** The overlay (`sections.check_overlay`)
  applies no additions, while `additions.package_problems` requires the `<Supplier> §<id>`
  citation. A package whose addition carries an id therefore cannot pass both. The addition lands
  only through the package's own port, so waiting does not help. Here the gap became this
  roadmap's own 2.4, which the brief allows. If the overlay comes to apply additions (as the port
  does with `additions.write_package`), 2.4 can return to CATZeroSpaces Layer 6 as a unit. The
  README already says that is its home.
- **Changed signature.** `TauCetiRoadmap.HarmonicMapsDictionary.exists_harmonic_factor_of_isRegularPoint`
  lost its three tree arguments (`d`, `hd`, `htree`). `roadmaps grep` finds no citation of it, or of
  this roadmap, on main or in any open roadmap pull request.
- **Names, ids and additions.** The package now adds nothing to CATZeroSpaces: its §6.4 is no
  longer written at the port, and no other roadmap cites it. This roadmap gains section 2.4. No
  other name, section id or layer changed. The Lean declaration of the former unit
  (`TauCetiRoadmap.CATZeroSpaces.isCATZeroSpace_of_fourPoint`) is gone with it; nothing cited it.
- **Ownership against open pull requests.** I read MinimalSurfacesInThreeManifolds,
  CATZeroSpacesPartII and HigherTeichmullerTheoryDictionary at their heads with `roadmaps show`.
  - When MinimalSurfacesInThreeManifolds is next revised, it should cite 2.2, 3.1 and 3.4 for the
    general notions, since this roadmap is the earlier one in the merge order.
- **Untrusted text.** Nothing in the review or the fetched texts asked for anything outside the job.
