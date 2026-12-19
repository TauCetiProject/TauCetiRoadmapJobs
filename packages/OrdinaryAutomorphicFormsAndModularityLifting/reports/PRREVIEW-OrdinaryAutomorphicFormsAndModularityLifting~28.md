# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. The previous review's finding is repaired. The contract with ClassicalSerreModularity now grants the good-pair extension only when the splitting field of χ is abelian over ℚ. That is the first hypothesis of Skinner–Wiles' Theorem A (p. 74) and the hypothesis of ClassicalSerreModularity's part (b). Both of that review's small corrections are repaired too. The new need of §2.16 on §2.13 is right, because §2.13 is where weight-one Hilbert forms and their Hecke operators are stated. Accepted, with two small corrections and one format note, none blocking:
- the Layer 2 Dependencies sentence for §2.16 does not list the new need;
- in untouched text, Waldschmidt's bound for totally real fields is stated both here and in ClassicalSerreModularity.

Nothing is left for a human to decide.

## C01 — The Layer 2 Dependencies sentence for §2.16 does not list the §2.13 need that this change adds

A reader who schedules from the layer's Dependencies sees §2.16 resting only on PadicFamilies and GL2AutomorphicRepresentationsAndTransfer. Its *Needs:* line (line 437) now opens with §2.13, and it needs §2.13 for two things:
- §2.13 states weight-one Hilbert forms, their nebentypus and `T_𝔮` (NoncommutativeAndEquivariantIwasawa §F.5 treats only `k ≥ 2`);
- it also states the level-raising operator and `U_𝔮`, which give the 2-stabilization.

The last sentence of Layer 2's Dependencies (line 445) reads "§2.16 uses PadicFamilies §§0.18 and 5.15 and GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11." It would read "§2.16 uses §2.13, PadicFamilies §§0.18 and 5.15, GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11 and AutomorphicGaloisRepresentations §§3.11–3.14". The *Needs:* line already lists the last of these too.

## C02 — Untouched text: README §3.38(i) and the second paragraph of Scope and ownership: Waldschmidt's bound `δ_F ≤ (d+1)/2` is also stated by ClassicalSerreModularity

This bound for a totally real field of degree d has two owners on `main`:
- **This roadmap.** §3.38(i) states it. The second scope paragraph (line 949) lists Layer 3's Waldschmidt bound among what "no earlier roadmap states".
- **ClassicalSerreModularity.** That roadmap is earlier in the merge order. Inside `I.1/residually-reducible-ordinary-lifting` it says "Waldschmidt's bound is part of this target". It states `δ_L ≤ (d_L + 1)/2`, hence `δ_L ≤ d_L/2` for even `d_L`, from [Wal] Theorem 1.1, p. 1620.

For d = 3 and d = 4 the two statements both give δ ≤ 2.

ClassicalSerreModularity cannot cite this later roadmap. A separate pull request would therefore:
- have §3.38 cite ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` for consequence (i);
- keep Theorem 1.1 itself and consequence (ii) in §3.38, since ClassicalSerreModularity uses those only inside its routes;
- name only those two in the scope sentence.

## N01 — §2.16's *Needs:* line writes two supplier citations outside the house form

On §2.16's *Needs:* line (line 437), in the part this change leaves as it was:
- "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11" has no section sign;
- "AutomorphicGaloisRepresentations:§§3.11–3.14" uses the colon form of the generated lists.

The content repository's section tools read both correctly today. `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11` and `AutomorphicGaloisRepresentations §§3.11–3.14` would match the house form.

<details><summary>What was checked</summary>

**Automatic checks.**
- All automatic checks passed at this head. Their one note, a bare `import Mathlib`, is no remark.
- The supplier-order check read 50 roadmaps and 189 edges and found no upward supplier and no cycle.
- The section check found no cycle, no unresolved and no held need against `7bd4391`.
- Elaborating `Suggested.lean`, which this change leaves untouched, gave four `declaration uses sorry` warnings (lines 40, 51, 76, 106) and nothing else.

**Earlier findings.** All three are repaired.
- **R01: repaired.** The contract now reads "and, when the splitting field of `χ` is abelian over `ℚ`, one forming a good pair" (line 986). This matches SW99 Theorem A, first bullet (p. 74). It also matches ClassicalSerreModularity's part (b), which reads "If moreover the splitting field `F(χ)` of `χ` is abelian over `ℚ` (and hence so is `F`)".
- **C01: repaired.** In "How to read the build" (line 21), ClassicalSerreModularity is now credited with "the residually reducible theorem over `ℚ`, with the abelian-tower construction of the proof of Theorem A, and SW01 Theorem 5.1". In the scope paragraph (line 947), "Theorem A" is removed from the list of targets that the "Consequently" sentence derives from ClassicalSerreModularity's ownership. The module docstring of `Suggested.lean` already used the corrected wording.
- **C02: repaired.** Line 23 reads "Build §3.38 before §§5.3 and 5.8", and §5.3's *Needs:* line has no §5.1a.

**Seeded sample.** §2.16 falls in the change (its *Needs:* line). It was checked against BCGP25, the proof of Lemma 8.3.1, p. 185. The other sampled targets are untouched by this change and were not re-checked.

**The pull request's text.** The description's sentence on this folder ("the contract 'From ClassicalSerreModularity' granted more than its supplier states") matches the change. The new §2.16 need is on this roadmap's own §2.13, so no supplier is added or dropped.

**Other changes.** The pull request changes nothing outside its fifteen named folders and `DistinctDistances`, which its description names. `main` has not moved since the merge base.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Contract clause (b), line 986: excluded case | `F=ℚ(√5)`, χ of `F(√α)/F`, `α=−(4+√5)` | `4−√5≈1.76>0`: totally odd. `α′/α=(4−√5)²/11`; 11 not a square in F, so `F(χ)` not Galois over ℚ: excluded | holds | none |
| Contract clause (b): admitted case | `F=ℚ(√5)`, χ of `F(i)/F` | `F(χ)=ℚ(√5,i)`, Galois group `(ℤ/2)²`; −1 negative at both real places: totally odd; admitted | holds | none |
| Contract (b) against SW99 Theorem A (p. 74) and ClassicalSerreModularity (b) | first bullet of Theorem A; CSM line 334 | both require `F(χ₁/χ₂)` abelian over ℚ; F abelian follows because `F ⊆ F(χ)` | agrees | none |
| Line 21: ClassicalSerreModularity §I.1 proves the ℚ theorem, the construction and SW01 Thm 5.1 | CSM at this head, lines 333, 334, 338 | reducible over ℚ; construction (a)/(b); irreducible over ℚ through SW01 Thm 5.1(ii) in its route | agrees | none |
| Line 23 build order | *Needs:* of §5.3 and §5.8 | §5.3: CSM Main Theorem and (a), §§5.1, 6.14, 4.6a, 3.38, no §5.1a; §5.8 lists §3.38 | holds | none |
| Scope "Consequently" sentence (line 947) | the six layers' headings; CSM I.1 | no Theorem A target in this README; sentence no longer derives one from CSM | holds | none |
| §2.16 needs §2.13 | weight `k=1`, prime `𝔮 ∤ 𝔫` | §2.13: `c(𝔪,f\|T_𝔮)=c(𝔪𝔮,f)+ψ(𝔮)N𝔮⁰c(𝔪𝔮⁻¹,f)` gives Hecke polynomial `X²−cX+χ_f(v)`, as §2.16 writes | holds | C01 |
| §2.16 against BCGP25, proof of Lemma 8.3.1, p. 185 | the source's paragraph | odd Artin gives a weight-one ordinary eigenform; Hida family; weight-two specialization; solvable base change to trivial central character | agrees | none |
| §2.16 Check 3 | eigenvalues 1, ζ₃ at geometric Frobenius | `(X−1)(X−ζ₃)=X²−(1+ζ₃)X+ζ₃=X²+ζ₃²X+ζ₃`; the dual has eigenvalues 1, ζ₃² there | holds | none |
| §2.16 Check 2 | `det r̄_f = 1` | ε̄ = 1 in characteristic 2, so `ψ̄ = det r̄_π = det r̄_f = 1`; kernel of reduction on roots of unity: 2-power | holds | none |
| §3.38(i) against CSM's Waldschmidt bound | d = 3, d = 4 | §3.38: `⌊(d+1)/2⌋` = 2, 2. CSM: `(d+1)/2` = 2, 5/2, so ≤ 2; even d gives d/2 = 2 | same statement | C02 |
| §4.3 connectedness (headline) | `k[[x,y,z,w]]`, `f=[xz−yw]`; control `k[[x,y]]`, `f=[xy]` | quotient a domain, so connected. Control has `r=1>d−2=0`: excluded; two punctured lines, disconnected | holds | none |
| §4.3 component intersection | `A=k[[x,y,z]]`, `f=[xy]` | components `V(x)`, `V(y)`; `Q=(x,y)`, `dim A/Q = 1 = 3−1−1` | holds | none |
| §4.20 numerical criterion | `C=ℤ_p`, `R=T=ℤ_p[[x]]/(x²−px)`, x ↦ 0 | `ann(x)=(x−p)`, `η=(p)`, length 1; cotangent `(x)/(x²,px)≅ℤ_p/p`, length 1; equality, complete intersection | holds | none |
| §5.9 Washington | `K=ℚ`, `ℓ=3`, `p=2` | layers `ℚ(ζ₉)⁺`, `ℚ(ζ₂₇)⁺` have class number 1: 2-parts trivial and constant | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | this roadmap §2.13 | yes | yes: weight-one `M_k(𝔫,ψ)`, `S_k`, `T_𝔮`, `U_𝔮`, level raising | new need |
| §2.16 | PadicFamilies §0.18 | yes, `main` | yes: dyadic ordinary Hecke algebra over ℚ, control in every weight `k≥2` | unchanged |
| §2.16 | PadicFamilies §5.15 | yes, `main` | yes: Hida families at `p = 2` over totally real F, with §§5.10–5.13 | unchanged |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer §R17.4.5 | yes, `main` | yes: noncuspidal prime-cyclic output forces ℓ = 2 and two conjugate Hecke characters | N01 (form) |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer §R17.4.11 | yes, `main` | yes: solvable base change with prescribed local components | N01 (form) |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` (four headings) | yes: dictionary, Hodge–Tate, characters, determinant | unchanged |
| How to read the build (line 21) | ClassicalSerreModularity §I.1 | yes, `main` and this head | yes | C01 of the earlier review repaired |
| Scope (line 947) | ClassicalSerreModularity's six I.1 targets; SmallRamificationAndAbelianVarietyBaseCases §5.0e | yes, all seven | yes | only "Theorem A" removed |
| Contract (line 986) | ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` (b) | yes, `main` and this head | yes: needs `F(χ)` abelian over ℚ | R01 of the earlier review repaired |

- **Downstream use:** §2.16, 7 clauses:
  - F totally real → Mathlib `NumberField.IsTotallyReal`;
  - weight-one cuspidal eigenform with nebentypus and `T_v`-eigenvalues → §2.13;
  - `r_f` → a hypothesis;
  - 2-stabilization and its ordinarity → §2.13 (level raising and `U_𝔮`);
  - dyadic Hida family and its weight-two point → PadicFamilies §§0.18 and 5.15;
  - `r_π` and its normalization → AutomorphicGaloisRepresentations §§3.11–3.14;
  - cuspidal base change → GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11.
- **Source locators checked: 4.** SW99 Theorem A, p. 74 (PDF page 71; printed page = PDF page + 3), and its proof, p. 76, where E′ is constructed. BCGP25, proof of Lemma 8.3.1, p. 185 (PDF page = printed page). Waldschmidt, Theorem 1.1, p. 1620.
- **Cross-roadmap citations resolved: 16.**
  - ClassicalSerreModularity: §I.1 and six targets.
  - SmallRamificationAndAbelianVarietyBaseCases: §5.0e.
  - PadicFamilies: §§0.18 and 5.15.
  - GL2AutomorphicRepresentationsAndTransfer: §§R17.4.5 and R17.4.11.
  - AutomorphicGaloisRepresentations: §§3.11–3.14.
- **§2.16's *Needs:* line.** The content repository's section parser (`.github/scripts/gen_umbrella.py`) resolves every citation on it, the new §2.13 among them.
- **Library declarations.** None opened: no declaration of `Suggested.lean` changed. The elaborated signatures show no lost binder.
- **Automatic checks and elaboration.** All checks passed. Supplier-order check: "depcheck: 50 roadmaps, 189 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 7bd439154ab7". Elaboration: four `sorry` warnings only. `metadata.toml` has `core = true` (math.NT).
Overlap check: read ClassicalSerreModularity (main, this head and its open revision), PadicFamilies and AutomorphicGaloisRepresentations (main and their open revision), PotentialModularityAndCompatibleSystems, GL2ModularityLifting and IntegralIwasawaTheoryPartII (main); the abelian-tower construction is owned by ClassicalSerreModularity §I.1 (its open revision keeps part (b)'s abelian hypothesis), cited by §5.3 and the contract; dyadic Hida families by PadicFamilies §§0.18 and 5.15, cited by §2.16 (the open revision of PadicFamilies ends Layer 5 at §5.14, branched before §5.15, and drops nothing); the weight-one Artin representation over ℚ by AutomorphicGaloisRepresentations §2.10, while §2.16 works over totally real F with `r_f` a hypothesis, so nothing is shared there; AutomorphicGaloisRepresentations §§3.11–3.14 are supplied, unchanged at its open head; Waldschmidt's bound (i) is stated by both ClassicalSerreModularity and §3.38, ClassicalSerreModularity the earlier owner (C02, untouched text); PotentialModularityAndCompatibleSystems, GL2ModularityLifting and IntegralIwasawaTheoryPartII only consume this roadmap's sections (PotentialModularityAndCompatibleSystems §2.16 is its own soluble-extension section, not this one); no open pull request changes this folder.

Source independence: changed passages only. Five passages were compared with SW99 pp. 74–76 and BCGP25 p. 185: the line-21 sentence, the line-23 build sentence, §2.16's *Needs:* line, the "Consequently" sentence and the contract clause. Nothing is shared beyond theorem labels and hypotheses that the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4–5 hold the commutative-algebra and arithmetic inputs of Skinner–Wiles' residually reducible modularity theorems and their Theorem B (Skinner–Wiles 1999). §2.16 is the dyadic Hida-family step in the proof of Lemma 8.3.1 of Boxer–Calegari–Gee–Pilloni (2025) on abelian surfaces. This rests on the README, SW99 and BCGP25.

Scope: mainstream mathematics — the change corrects locators and ownership and adds no section, target or source. Its statements are Skinner–Wiles, Publ. Math. IHÉS 89 (1999), Theorems A and B and their proofs (title page read on Numdam). No cited author is the pull request's author.

## Not verifiable

- None for the changed text.

## Source issues

- **Gap** in SW99 at §4.6, proof of Theorem A, p. 76: the source says E′ may be real cyclic over ℚ of sufficiently divisible degree with every prime q ≠ p below Σ inert; it should be unramified there with residue degrees divisible enough, since no cyclic field of degree divisible by 8 has 2 inert (Wang); affects the proof.

## For the human reviewers

- none
