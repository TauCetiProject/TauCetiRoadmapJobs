# Review of GL2ModularityLifting (pull request #5277 at 8d5fd48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 24 changed lines since `d2ef351`. These lines add §5.19 (Breuil–Diamond weight-two lifting), its consumer line and two references; I checked them against Breuil–Diamond's Théorème 3.2.2, FLHS §2, Kisin, Gee and Gee–Kisin and against the cited supplier sections, and the elaboration and the dependency check are clean. The statement of §5.19 is supported, but three findings block: (1) the paragraph that justifies alternative (b) names as the excluded Taylor–Wiles configuration one that never occurs over a totally real field (`PSL₂(𝔽₅)`), not the `PGL₂(𝔽₅)` case of Kisin and §5.7; (2) the route rests on modular lifts that are potentially ordinary exactly at prescribed places above p, which no cited section provides; (3) the route patches through §5.6 over a field ramified above p, and the Layer 1–2 data that §5.6 assumes do not cover that case. There is one small correction (the description does not mention §5.19) and no format note; nothing is left for a human to decide.

## R01 (P2) — The justification of alternative (b) excludes a Taylor–Wiles configuration that cannot occur over a totally real field, so it does not show that (b) suffices

The problem: an implementer who follows this paragraph proves an empty statement and never deals with the case that actually blocks Taylor–Wiles places at p = 5. The paragraph is in §5.19, line 1261. It says that Breuil–Diamond's five-adic hypothesis "excludes that the projective kernel field `K₀` of `ρ̄` has `Gal(K₀/F) ≅ PSL₂(𝔽₅)` with `ζ₅∈K₀`". Over a totally real F we have ζ₅ ∉ F, so F(ζ₅)/F is a nontrivial abelian extension of degree 2 or 4. If F(ζ₅) ⊂ K₀, that extension would be a quotient of `A₅`, which is perfect. So the configuration never occurs, with or without (b). The paragraph's own last sentence proves exactly this, and it uses (b) only to get the degree two. If excluding this configuration were all the hypothesis did, it could be dropped.

The real obstruction is `Gal(K₀/F) ≅ PGL₂(𝔽₅)` with `ζ₅ ∈ K₀`. Then F(ζ₅) is the quadratic subextension of K₀, so √5 ∈ F. Three sources say so: Kisin, *The Fontaine–Mazur conjecture for GL₂*, §2.2, condition (3), p. 678 (kisin-fm line 1865); Gee, *Modularity lifting theorems*, p. 42 (gee-mlt lines 2122–2126); and this README's §5.7 (line 1120). The witness is F = ℚ(√5), p = 5, with projective image `PGL₂(𝔽₅)` whose kernel fixes F(ζ₅). There (a) fails and Kisin's condition fails, while the configuration the paragraph names is absent. The paragraph follows FLHS §2, p. 6 (FLHS15 lines 256–265), which argue the same impossible case (see Source issues).

Alternative (b) is still true, by the following argument. The smallest change replaces everything from "it excludes that" to the end of the paragraph with: "it excludes that `Gal(K₀/F) ≅ PGL₂(𝔽₅)` with `ζ₅∈K₀` (Kisin's condition, as in §5.7). Under (b) the projective image lies in `PGL₂(𝔽₅) ≅ S₅`, and its composite with `PGL₂(𝔽₅)→𝔽₅^×/(𝔽₅^×)²` is ω modulo squares, the character of `F(√5)/F`. If the projective image is all of `PGL₂(𝔽₅)`, that character is nontrivial, so `√5∉F` and `[F(ζ₅):F] = 4`; `ζ₅∈K₀` would then give `S₅` a cyclic quotient of order four, which it does not have."

## R02 (P2) — The route of §5.19 needs a modular lift of ρ̄ through prescribed local components, potentially ordinary exactly above T, and no cited section provides one

The problem: §5.6 makes the points of a component modular only when the component already carries a modular point. Without such a seed on the components of ρ, the route stops. The route (line 1259) says that the proof "combines prescribed-type and ordinary modular lifts with quaternionic level raising". In Breuil–Diamond's proof (p. 37, BD14 lines 2173–2199), the automorphic π₀ that is ordinary exactly above T comes from Gee–Kisin's lemma: their reference [25, Lem. 5.3.2], which is Lemma 5.2.5, p. 27, in Gee–Kisin arXiv v5 (gee-kisin lines 1249–1277). That lemma puts Gee's Corollary 3.1.7 (*Automorphic lifts of prescribed types*) together with the ordinary lifts of Barnet-Lamb–Gee–Geraghty.

The *Needs:* line (line 1271) cites §5.3, §5.6, SerreWeightAndLevelOptimisation §6.9 and local deformation rings. None of them gives such a lift. SerreWeightAndLevelOptimisation §6.11, which is not cited, gives only Khare–Wintenberger's types A/B/C over fields unramified at p, with no control of ordinarity. The only statement of this kind I found, PotentialAutomorphyInfrastructurePartII §8.15, comes after this roadmap in the merge order. The contract that EllipticCurveModularityTotallyReal declared before this change named these inputs (BLGG12 Theorems 6.1.5 and 6.1.8, BLGG13II Theorems 2.1.2 and 3.1.2), and §5.19 leaves them out.

The smallest change is to state the lifting lemma and add it to the *Needs:* of §5.19. The lemma: for p > 2, ρ̄ modular, `ρ̄|G_{F(ζ_p)}` absolutely irreducible and the five-adic condition, there is a modular lift with the prescribed determinant, unramified outside S, through a chosen irreducible component of the fixed-type potentially Barsotti–Tate ring at each v|p and of the fixed-type ring at each v∤p in S. It could go at the end of Layer 5, or as a supplier addition at the end of SerreWeightAndLevelOptimisation Layer 6 next to its §6.11, with those locators.

## R03 (P2) — §5.19 patches with §5.6 over a field in which p ramifies, but §5.6 rests on Layer 1–2 data and Taylor–Wiles primes stated only for p unramified

The problem: the patching step of the route has no supplier in the setting where it is used, and that setting includes the case alternative (b) is about. §5.6 (line 1102) assumes "a Hecke eigensystem 𝔪 of level U (Layer 1) … with the Taylor–Wiles systems of Layer 2". For odd p, Layer 1's data (§1.1, line 98) "retain p unramified in F and nontrivial residual cyclotomic inertia". Layer 2's Taylor–Wiles places come from GlobalGaloisDeformations §5.7, and both of its settings take F unramified above p (that README, lines 1060–1066).

The route of §5.19 works over an extension on which every type is trivial on inertia. In Breuil–Diamond's proof this extension makes ρ̄ and ψε⁻¹ trivial at the places above p (BD14 line 2180), so ω is trivial there and p ramifies with index divisible by p − 1. The first Check of §5.19 already lands in this case: an elliptic curve with additive, potentially multiplicative reduction at v|p has a type ramified at v that only an extension ramified at v kills. At p = 5 with √5 ∈ F (for example FLHS's field ℚ(√5)), F itself is ramified at 5.

The smallest change is to state the Hecke data and Taylor–Wiles places over a totally real field in which p may ramify, under cyclotomic irreducibility and, at p = 5, Kisin's condition (Gee names Kisin's (3.2.3) as the definitive statement, MLT p. 42). They could be sections of this roadmap or supplier additions at the end of GlobalGaloisDeformations Layer 5; §5.19 then cites them next to §5.6. The other option is to cite a section that states patching at that generality.

## C01 — The description does not mention the new §5.19 of GL2ModularityLifting

A reader of the description learns of no change to this roadmap. Its first bullet counts "31 new units in 15 supplier roadmaps", and the table of new units has no row for GL2ModularityLifting. This head, however, adds §5.19, the Breuil–Diamond weight-two lifting theorem. EllipticCurveModularityTotallyReal §2.2 now cites it in place of its former weight-two lifting contract. Add the row "GL2ModularityLifting | §5.19 | EllipticCurveModularityTotallyReal", and raise the counts of that bullet, and those that depend on it, to include the new unit.

## Questions for the author

- Which section gives what §5.6 requires of each `B_v` for the component of lifts `μ(ε ∗; 0 1)` at a place above p of a ramified local field: a geometrically integral, formally smooth generic fibre? LocalGaloisDeformationRings §3.9 gives a dense regular open and allows singular intersections of components. Its §8.9 treats the ordinary weight-two rings only for unramified `F_v`. I found no statement for this component.

## Previous findings

- C01 of the previous review (the first Check of §12.2) is repaired. Line 2584 now reads "the 2-adic member of the system left by Paso 3, of weights `{0,k−1}`" and "each pair is an instance of the statement with `k′ = 2`, and with `k = 2` as well in step (3) after step (2)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.19 statement vs BD Th. 3.2.2 | S = places above p and ramified places; T = potentially ordinary places; types of ρ itself | BD14 2144–2172: p>2, modular, irreducible on F(ζ_p), p=5 clause, (i)–(v) hold for ρ; last assertion: parallel weight 2 (line 2171) | supported; witness narrowed to k_τ≥2, harmless | none |
| §5.19 (a) at p = 5 | F=ℚ(√5); projective image PGL₂(𝔽₅) with F(ζ₅)⊂K₀ | image of G_{F(ζ₅)} is A₅ ≅ PSL₂(𝔽₅): (a) fails; Kisin's condition (3) fails too | (a) excludes Kisin's case | none |
| §5.19 (b) paragraph | any totally real F; Gal(K₀/F)≅A₅, ζ₅∈K₀ | [F(ζ₅):F]∈{2,4}, abelian; A₅^ab = 1; impossible for every F | vacuous; wrong case named | R01 |
| (b), corrected argument | projective image S₅ under (b) | sign = ω mod squares ≠ 1 ⇒ √5∉F, [F(ζ₅):F]=4; S₅^ab = ℤ/2 ⇒ ζ₅∉K₀ | (b) implies Kisin's condition | R01 text |
| Check 1 of §5.19 | E potentially multiplicative at v∣p | N ≠ 0 ⇒ not potentially crystalline ⇒ not pBT; §§5.7, 5.10 assume pBT | true | none |
| Check 2 of §5.19 | ρ̄(G_F)=GL₂(𝔽₅), det ρ̄ = ω | ρ̄(ker ω)=SL₂(𝔽₅), projective PSL₂(𝔽₅): (a) fails; E[5] is an 𝔽₅-model, det ω | true | none |
| Check 3 of §5.19 | a²=3 in 𝔽₂₅, M=[[0,2],[1,0]] | det M = −2 ≡ 3, nonsquare; det(aM) = 3·3 = 9 ≡ 4 = 2² | true | none |
| Route vs BD proof | BD14 2173–2237 | F₀ even, types trivial on inertia; seed from Gee–Kisin's lemma; level raising above p; components μ(ε∗;0 1) | seed unowned; §5.6 out of scope | R02, R03 |
| §5.6 generality | §1.1 (line 98); GlobalGaloisDeformations §5.7 | §1.1: p unramified, ω∣I_v ≠ 1; §5.7: F unramified above p; route: ω∣I_w = 1 | not covered | R03 |
| §§5.7, 5.10 as §5.19 describes them | README lines 1120, 1179 | §5.7: strongly residually modular, residue field 𝔽_p; §5.10: every v∣p nonordinary pBT, 𝔽_p | description true | none |
| `odd_involution_descent` (unchanged) | `#check @`; elaboration | type as README §0.1; no variable block; one `sorry` warning | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.19 | SerreWeightAndLevelOptimisation §6.9 | yes, at this head | yes: quaternionic level raising; q∣p in the KW weight-two branch with trivial coefficient action, as BD use it | none |
| §5.19 | LocalGaloisDeformationRings §3.4 | yes | yes: potentially semistable quotients of fixed type | none |
| §5.19 | LocalGaloisDeformationRings §3.9 | yes | partly: dimension and a dense regular open; the Steinberg component above p is not stated | question |
| §5.19 | LocalGaloisDeformationRings Layer 4 | yes | yes: Barsotti–Tate components; §4.16 connects the nonordinary locus for any residue field once ζ_p ∈ K | none |
| §5.19 | LocalGaloisDeformationRings §8.8 | yes | yes: rings away from p, semistable extensions a flat domain with regular generic fibre | none |
| §5.19 | GL2ModularityLifting §5.3 | yes | yes: solvable totally real extension with prescribed completions, and descent | none |
| §5.19 | GL2ModularityLifting §5.6 | yes | no: rests on Layer 1–2 data with p unramified | R03 |

- Source locators read at the text: 8 in 5 sources (BD14 Théorème 3.2.2 with proof, pp. 36–38, and §3.1, pp. 32–33; FLHS15 Theorem 2, p. 3, and §2, pp. 5–6; kisin-fm §2.2, p. 678; gee-mlt p. 42; gee-kisin §5.2.4–Lemma 5.2.5, p. 27, and Lemma 5.3.6, p. 30).
- Cross-roadmap citations resolved at this head: SerreWeightAndLevelOptimisation §§6.9, 6.11; LocalGaloisDeformationRings §§3.4, 3.9, 4.12–4.16, 8.8, 8.9; GlobalGaloisDeformations §§5.2, 5.7; ClassicalSerreModularity `I.2/potentially-barsotti-tate-lifting`; EllipticCurveModularityTotallyReal §2.2 and its supplier contract.
- Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all pass on this head.
- `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else; `#check @odd_involution_descent` in a scratch file shows every hypothesis in the signature. The file is unchanged; §5.19 is not statable at the pins (Galois representations of Hilbert eigenforms) and falls under the docstring's Layers 5–6 bullet.
- Record: the merge base and the head have the same 13 layers; the diff has 24 insertions and no deletion; 5.19 follows 5.18 and no earlier text names 5.19.
- Added list lines: line 2745 is true (EllipticCurveModularityTotallyReal §2.2 applies §5.19 to `r^∨` for `r = e·H¹(A)` of dimension two); lines 2974–2975 match the arXiv versions read and the journals.
- Downstream use: EllipticCurveModularityTotallyReal §2.2 applied to `r^∨`, 6 clauses: L totally real, ℓ odd → §5.19 standing hypotheses; `det r^∨ = ε_ℓ` → `det ρ = ψε` with ψ = 1; potentially semistable with weights {0,1} → §5.19; residual modularity with all `k_τ ≥ 2` → §5.19's witness; irreducibility on `G_{L(ζ_ℓ)}` → §5.19; ℓ = 5 with an `𝔽₅`-model of determinant ε̄₅ → §5.19 (b), whose justification is R01.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII. None states Breuil–Diamond's theorem or FLHS's alternative. Modular lifts of prescribed type are stated only in PotentialAutomorphyInfrastructurePartII §8.15, which is later in the merge order (R02). Kisin's potentially Barsotti–Tate theorem, owned by ClassicalSerreModularity, is imported here as §5.7, as before. The open pull requests that also change this roadmap (#4628, #5417) merge cleanly with it in this folder.

Source independence: changed passages only: 5 passages compared with 2 sources (the statement and the route of §5.19 with BD14 Théorème 3.2.2 and its proof; the alternative-(b) paragraph with FLHS15 §2; the Checks and the reference entries with both). Nothing is shared beyond the hypotheses the mathematics forces and the formula `Gal(K₀/F) ≅ PSL₂(𝔽₅)`. No layer is added, removed or reordered, so the contents were not compared; the largest share of the README's locators is kw2, as in the previous review.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. The added §5.19 is Breuil–Diamond's (2014) weight-two theorem, which Freitas–Le Hung–Siksek (2015) use to prove that elliptic curves over real quadratic fields are modular. Rests on the README and on BD14 and FLHS15.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes and modularity* (cited by §5.6, and by Gee for the condition (3.2.3)) is an author DVI file that the sources service cannot read. The five-adic condition was checked in Kisin's Fontaine–Mazur paper, §2.2, and in Gee's MLT, p. 42, instead.
- Gee's *Automorphic lifts of prescribed types*, Corollary 3.1.7, and Barnet-Lamb–Gee–Geraghty's ordinary-lift theorems were not read. R02 rests on Breuil–Diamond's proof and on Gee–Kisin's Lemma 5.2.5, which cite them.

## Source issues

- **Error** in FLHS15 at §2, p. 6: the source says Breuil–Diamond's five-adic hypothesis serves to exclude `Gal(K₀/K) ≅ PSL₂(𝔽₅)` with `ζ₅ ∈ K₀`, and refutes that case by the cyclotomic determinant, though over a totally real K it never occurs; it should be the case `Gal(K₀/K) ≅ PGL₂(𝔽₅)` with `ζ₅ ∈ K₀` (Kisin's), which the cyclotomic determinant also excludes since the quadratic subfield of K₀ is then K(√5); affects the proof.

## For the human reviewers

- none
