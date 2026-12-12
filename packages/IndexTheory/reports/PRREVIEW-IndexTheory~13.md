# Review of IndexTheory (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 README lines changed since `583ae4d`. The change repairs the previous review's small correction: the inherited gap `banach-gfinite-density` is now a citation of CompactGroupsPartII §2.1 at all five places, that section is on `main` with exactly the hypotheses the README states, the citation creates no cycle, and the folder declares no supplier gap. The description's sentences about IndexTheory agree with this head. Accepted, with two format notes carried from the previous review, both about untouched text and neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: the From Mathlib contract omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line (lines 380–381) but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 (lines 350–356) carries no locator

The bijection above it cites Freed, display (3.13). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (at `583ae4d`) had no finding. Its remarks:

- C01, the inherited gap `banach-gfinite-density` — repaired: §3.4 (lines 688–690, 706–707), Layer 3 Dependencies (line 742) and both contract paragraphs (lines 1694, 1723–1726) now read "CompactGroupsPartII §2.1"; no `gap:` token or "must provide" sentence remains in the folder.
- N01, the From Mathlib contract — not repaired, untouched. Carried as N01.
- N02, the §1.6 isomorphism without a locator — not repaired, untouched. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.4 route (lines 688–691): §2.1's density applied to the `C¹`-section norm | G = S¹ rotating `C¹(S¹, ℂ)` | Orbit map: `‖τ_h f − f‖_{C¹}` → 0 by uniform continuity of f, f′. G-finite vectors = trigonometric polynomials; Fejér means `σ_N f` → f and `(σ_N f)′ = σ_N(f′)` → f′ uniformly: dense | holds | none |
| Same, why orbit continuity and not norm continuity | same action, mode `e^{inx}` | `‖τ_h − 1‖ ≥ sup_n |e^{−inh} − 1| = 2` for h/π irrational: not norm continuous; §2.1 assumes orbit maps only, as the contract sentence (line 1725) says | hypotheses agree | none |
| Same, negative control on compactness | ℤ shifting ℓ²(ℤ) | a nonzero vector has infinitely many independent translates: G-finite submodule = 0, not dense; §3.4 has G a compact Lie group | hypothesis present | none |
| Same, degenerate cases | trivial group; E = 0 | trivial group: every orbit span has dimension ≤ 1, all vectors G-finite (matches the Check "`ind_t^G = ind_t`"); E = 0: 0 dense in 0 | holds | none |
| Contract sentence (lines 1723–1726) against §2.1 and `gFiniteSubmodule_dense` | clause by clause | compact Hausdorff group ↔ `[CompactSpace G] [T2Space G]`; complex Banach ↔ `[NormedSpace ℂ E] [CompleteSpace E]`; continuous orbit maps ↔ `hπ`; finite-dimensional orbit span ↔ `IsGFinite` | agrees | none |
| Real target of §3.4 against the complex hypothesis of §2.1 | real coordinate function f on M | f ∈ `C¹(M, ℂ)`; a G-finite approximant p has G-finite conjugate, so Re p = (p + p̄)/2 is G-finite with real span of dimension ≤ 2·dim: real orthogonal V results | compatible | none |

The rows for the untouched statements (`normPath_iff_index_eq`, `exists_index_eq`, §7.4 and GeometricTopology §1.7) stand as in the previous review, of `583ae4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 route and *Needs:* (lines 688, 706), Layer 3 Dependencies (742), contracts (1694, 1723) | CompactGroupsPartII §2.1 | yes, on `main` and at this head ("2.1 G-finite vectors in Banach representations", Layer 2) | yes: density of the G-finite submodule for a compact Hausdorff group on a complete complex normed space with continuous orbit maps | the roadmap does not name IndexTheory; CompactGroups' Scope names §2.1 as the owner |
| §3.4 *Needs:* | RepresentationTheory CompactGroups (Peter–Weyl) | yes, Layer 5 "the Peter-Weyl theorem" | yes | unchanged item |
| §3.4 *Needs:* | LieGroups Layer 6 | yes, "maximal tori, the Weyl group, and Weyl integration" | yes | unchanged item |
| §3.4 *Needs:* | TopologicalKTheory T6 and T6.1 | yes, "T6. Equivariant K-theory and associated-bundle products", item 1 | yes: sup-norm and L² section actions and the finite equivariant embedding, applying `gFiniteSubmodule_dense` | TopologicalKTheory's own text still names the theorem under the CompactGroups token; same theorem |
| §3.4 *Needs:* | CharacteristicClasses C2.5 | yes, "2.5 Fibre integration (C2.5)" at this head | as in the previous reviews | unchanged item; this pull request does not change C2.5 |
| §4.4 *Needs:* (line 941) | SmoothBundlesConnections Layers 3–4 | yes: Layer 3 "Connections and covariant differentiation" (B3.1–B3.3), Layer 4 "Curvature and gauge transformations" (B4.1–B4.2) | yes: principal connections and induced connections on associated bundles | wording from `main`'s citation rewrite; same sections as the former "B3–B4" |
| §4.4 *Needs:* | PseudodifferentialOperators P5 and P7 | yes: "Layer 5: Sobolev, Lp and Hölder mapping estimates (P5)", "Layer 7: Elliptic powers and changes of order (P7)" | yes: P5 has the weighted Schur estimates on K5a's scale; P7 §7.1 the powers of `L = 1 + ∇*∇` with their Sobolev domains, and the weighted Fourier–Schur `H¹ → L²` bound | unchanged item |
| §4.4 *Needs:* | ComplexKahlerGeometry K5a | yes: Layer 5 §§5.1–5.7 carry the label, §5.4 "The compact-bundle Sobolev scale (K5a)" | yes: chart localization and reconstruction maps and the localization norm of the bundle Sobolev scale | unchanged item |
| §4.4 *Needs:* | TopologicalKTheory T6.8 | yes: item 8 of "T6. Equivariant K-theory and associated-bundle products" | yes: `Z = P ×_H F`, invariant splittings with contractible space, the product `K_(G,c)(TX) × K_(G×H,c)(TF) → K_(G,c)(TZ)` | unchanged item |
| §4.4 *Needs:* | OperatorKTheory K4.1 | yes: "4.1 Atkinson's theorem in the Calkin algebra" under "K4. Fredholm indices and extensions" | yes: Atkinson's theorem for a bounded `T : H₀ → H₁` between two complex Hilbert spaces, the rectangular form §4.4 applies | unchanged item |
| §7.4 *Needs:* (line 1354) | SmoothBundlesConnections Layer 6 | yes, "Circle bundles, integral classes, and flat ambiguity" (B6.0–B6.6) | yes: line cocycle and curvature normalization | wording from `main`'s citation rewrite; same sections as the former "B6" |
| §7.4 *Needs:* | ComplexKahlerGeometry K5 and K7 | yes: "Layer 5: compact Hermitian elliptic theory and Serre duality (K5)", "Layer 7: projective, torus, Riemann-surface and Hopf examples (K7)" | yes: K7 §7.7 gives `h^(0,1) = g`, `b₁ = 2g` and the integral fundamental class of a compact connected Riemann surface; K7.1 the `ℂP¹` charts | unchanged item |
| §7.4 *Needs:* | CharacteristicClasses C1.4–C1.6 and C4 | yes at this head: "1.4 Smooth representatives of reductions and isomorphisms (C1.4)", "1.5 … line classes (C1.5)", "1.6 Ordinary classification of line bundles (C1.6)", "C4: Curvature classes and their integral comparison" | yes: smoothing of continuous isomorphisms, the line classes with their tensor law, complex lines classified by `H²(X; ℤ)` | unchanged item; this pull request's changes to CharacteristicClasses lie outside C1.4–C1.6 and C4 |
| §7.4 *Needs:* | GeometricTopology Layer 1, including §1.7 | yes at this head: "Layer 1: manifolds with boundary, gluing, tubular neighbourhoods and handles", "1.7 Compact smooth surfaces" | yes: smooth gluing; every compact connected smooth surface is diffeomorphic to exactly one standard model, the orientable one of genus g with b boundary components, and `rank H₁(F; ℚ) = 2g` for closed F | unchanged item; this pull request leaves the text of §1.7 as on `main` |

- Pull request text against the head: "2 of sections that `main` already had: IndexTheory `gap:smooth-surface-classification`, on GeometricTopology §1.7, and … `gap:banach-gfinite-density`, declared on CompactGroups, on CompactGroupsPartII §2.1, the section CompactGroups names as the owner", "IndexTheory now declares no supplier gap", "15 gap declarations" (12 + 1 + 2), the title's 17 (15 and the two ChromaticHomotopyTheory states itself), "README files (10)" and "Every cited roadmap is on `main`" all agree with the head. The folder's change against the base is 49 lines of README (23 insertions, 26 deletions), every hunk turning one of the two tokens into its citation; no heading, layer or Lean declaration is removed or added. The paragraph on other open pull requests names the citation rewrite merged from `main` for IndexTheory and the rule for whichever merges second.
- Source locators checked against the text: 0. No changed passage cites a source; none of the sampled targets lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened: `gFiniteSubmodule_dense` in `TauCetiRoadmap/RepresentationTheory/CompactGroupsPartII/Suggested.lean` (a roadmap signature, compared binder by binder with the contract sentence). The elaborated types of the three declarations of `Suggested.lean` carry every binder of the README statements; the file is unchanged.
- Cross-roadmap citations resolved: the seven rows above; CompactGroups' Scope and ownership bullet "G-finite vectors in Banach representations" assigns the density to CompactGroupsPartII §2.1.
- Automatic checks: all pass on this head, with no gap left in the folder. Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64.
- Merge base against head: 8 layers on both sides, none removed, retitled or added. The diff outside the ten folders the pull request owns is empty.

Overlap check: read PseudodifferentialOperators, OperatorKTheory and SeibergWittenTheory (on `main`; the open copies of PseudodifferentialOperators are in tree-wide pull requests, and the list by results and headings is empty); nothing shared. The Banach G-finite density is owned by CompactGroupsPartII §2.1 alone, and IndexTheory and TopologicalKTheory consume it. No open pull request drops an id this README cites.

Source independence: changed passages only; 5 changed passages read, 0 compared with a source since none cites one (they cite roadmap sections); largest share of the README's locators Atiyah–Singer I; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968); the changed §3.4 builds the equivariant embedding behind the equivariant topological index. Rests on the README's overview and References.

## Not verifiable

- The fifteen sampled targets (1.1, 2.2, 2.3, 2.4, 3.1, 4.2, 4.3, 5.1, 5.4, 6.3, 7.2, 7.3, 7.6, 8.1, 8.3) lie in text unchanged since the reviewed head; in this incremental round their locators were not opened.
- The description's statements about the nine other folders were read only where they bear on IndexTheory (the gap counts and the list of consumer roadmaps); each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
