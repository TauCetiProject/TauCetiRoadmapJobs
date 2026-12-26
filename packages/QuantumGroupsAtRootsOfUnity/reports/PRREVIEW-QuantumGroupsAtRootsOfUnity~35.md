# Review of QuantumGroupsAtRootsOfUnity (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `d6212b7`. Both small corrections of the previous review are repaired at this head: the Demazure-module item of 7.1 now cites KacMoodyPartII 5.5 with 6.4, as its Needs line does, and the three Needs lines of 1.1, 1.8 and 7.1 write their QuantumEnvelopingAlgebras sections with `§§`. I checked every re-pointed citation against KacMoodyPartII as it stands: (G1) and (W) are stated in its §5.6, (P) and (G2) in its §6.3, and the `A`-basis of `V_A(λ)`, the string property and the extremal vectors in its §5.5, each with hypotheses that cover the use here. No statement, hypothesis or conclusion changes, and the `editorial` kinds of the fingerprint record are right. Accepted, with two small corrections and no format notes, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the Dependencies of Layer 1 and the Needs line of 1.7 still cite QuantumEnvelopingAlgebras sections as bare lists, and this roadmap's own section numbers shadow eight of them

This is about `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, in text the change does not touch:

- the Needs line of 1.7 (line 457): "QuantumEnvelopingAlgebras 0.1 (maps of data), 5.3 (the presentation of `U̇_A`)";
- Layer 1's Dependencies (line 535): "QuantumEnvelopingAlgebras 0.1, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1".

The ids after the first carry no sign of their own, and this roadmap has sections 2.1, 2.3, 3.1, 4.1, 4.2, 5.3 and 7.1. Running the content repository's reader (`read_citations` and `drop_ambiguous` of `.github/scripts/gen_umbrella.py`) on this head, it drops `5.3` on line 457 and `2.1`, `2.3`, `3.1`, `4.1`, `4.2`, `5.3`, `7.1` on line 535, so those supplier edges are lost without a warning. The three Needs lines this pull request signed (1.1, 1.8, 7.1) now keep all their ids. In a separate pull request the two lines would read `QuantumEnvelopingAlgebras §0.1 (maps of data) and QuantumEnvelopingAlgebras §5.3 (the presentation of U̇_A)` and `QuantumEnvelopingAlgebras §§0.1, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1`.

## C02 — The description does not say that three Needs lines of this roadmap gain `§§` signs

The description's item for this roadmap ends "The dependency lists follow.", and gives the signing of QuantumEnvelopingAlgebras references only for KacMoodyPartII. At this head the Needs lines of 1.1, 1.8 and 7.1 here change in the same way (`QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3, 7.1`; `§§3.2, 3.3, 4.2, 7.1`; `§§3.2, 5.3`). A sentence such as "The Needs lines of 1.1, 1.8 and 7.1 write their QuantumEnvelopingAlgebras sections with § signs, so that they cannot be read as internal references" would make the item complete.

## Verified sound

Earlier remarks (previous review, at `b798c12`): C01, body of 7.1 citing "5.5 and 6.3–6.4": repaired; lines 993–994 now read "(KacMoody, Part II 5.5, with 6.4 identifying `V_A(λ)`)". C02, three bare QuantumEnvelopingAlgebras lists: repaired on lines 341, 515 and 1038 (the reader keeps every id there); the same form remains on two other untouched lines (C01 above).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4, (G1) at KacMoodyPartII §5.6 | rank one, `n = 2`; `A₂`, degree `α₁+α₂` | `(θ^(2),θ^(2))_L = (1−v⁻²)⁻²(1+v⁻²)⁻¹ = ((1−v⁻²)(1−v⁻⁴))⁻¹`; `(θ²,θ²)_L = [2]²·` that, leading term `v²`. `A₂`: `(θ₁θ₂,θ₁θ₂)_L = (1−v⁻²)⁻²`, `(θ₁θ₂,θ₂θ₁)_L = v⁻¹(1−v⁻²)⁻²` | holds; §5.6 states basis, homogeneity, `Fᵢ^(n)`, characterization | none |
| 5.4, negative control `x = θ₁θ₂+θ₂θ₁` | `A₂`, degree `α₁+α₂` | `(x,x)_L = 2(1+v⁻¹)(1−v⁻²)⁻²`, constant term 2, not 1 | excluded by the characterization | none |
| 5.4, (G2) and 5.3, (P) at KacMoodyPartII §6.3 | `A₂`, words 121, 212 | `T₁(F₂) = F₂F₁ − vF₁F₂`; `F₂F₁` needs coefficient `v`, so the unbarred `ℤ[v⁻¹]`-spans differ; barred spans agree | §6.3's item on Lusztig's normalization states both | none |
| 5.5, (W) at KacMoodyPartII §§5.6, 6.4 | `sl₂`, `λ = 2ω`; `A₂`, `λ = ω₁` | `sl₂`: `𝐁(λ) = {1, F, F^(2)}`, kernel spanned by `F^(m)`, `m ≥ 3`; rank 3. `A₂`: `F₁F₂v = 0`, `F₂F₁v ≠ 0`; basis `v, F₁v, F₂F₁v`, rank 3 | holds; §5.6 gives basis, kernel, `ψ_λ`; §6.4 the lattice | none |
| 7.1, global basis of `V_A(λ)` at KacMoodyPartII §5.5 with §6.4 | `sl₂`, `λ = nω`; Ryom-Hansen §§2.5–2.6 | `G_λ(θ^(m)) = f^(m)u_λ`, `m ≤ n`: `n+1` vectors, rank of `V_A(nω)` is `n+1`. Source (2.6.2): `ℤ[q,q⁻¹]`-basis from Kashiwara 1991 §7.2, §5.5's route | supported; body and Needs now agree | none |
| 7.1, Demazure item | `SL₂`, `λ = nω`, `w = s` | `v_(sλ) = F^(n)v_λ`; `E^(k)F^(n)v_λ = [k choose k]F^(n−k)v_λ`; `B_s(λ) = B(λ)`, one string, met wholly | holds; (3.5.1)–(3.5.4) read in the source | none |
| 6.3, filtration theorem (headline, consumes 5.5) | `sl₂`, `V(1) ⊗ V(1)` | ranks `3 + 1 = 4 = 2·2` | consistent with (W) as cited | none |
| 7.2, strong linkage (headline, consumes 7.1) | `SL₂`, `Δ(ℓ)` | `s_(α,ℓ)·ℓ = ℓ − 2`; `dim L(ℓ−2) + dim L(ℓ) = (ℓ−1) + 2 = ℓ+1` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3, 7.1 | yes | yes | datum; `U_A`, PBW and base change, `v = 1`; `U̇_A`; weight laws of a type-1 module (odd order there, imposed at every `ℓ` here, as 1.1 says). Signs only |
| 1.1 | QuantumGroups 8.5; ReductiveGroups §§9B, 9C | yes | yes | unchanged |
| 1.8 | QuantumEnvelopingAlgebras §§3.2, 3.3, 4.2, 7.1 | yes | yes | signs only |
| 1.8 | ReductiveGroups §§9B, 9C, 10A.2, 10B | yes | yes | unchanged |
| 5.4 | KacMoodyPartII §5.6 | yes | yes | transport to `U`: `ψ`-invariant `A`-basis of `U⁻_A`, homogeneous, contains `Fᵢ^(n)`, characterization |
| 5.4 | KacMoodyPartII §6.3 | yes | yes | `G(b_𝐢(c))⁻` unique `ψ`-invariant element of `F̄_𝐢^(c) + v⁻¹𝓛⁻` |
| 5.5 | KacMoodyPartII §5.6 | yes | yes | nonzero `G(b)⁻u_λ` an `A`-basis of `U⁻_A u_λ`; kernel; `ψ_λ`-invariance |
| 5.5 | KacMoodyPartII §6.4 | yes | yes | identifies `V_A(λ)` with QuantumEnvelopingAlgebras §4.1's |
| 5.5 | QuantumEnvelopingAlgebras 4.1 | yes | yes | unchanged; single id, kept by the reader |
| 7.1 | KacMoodyPartII §§2.2, 3.2 | yes | yes | crystal bases, `εᵢ`, `φᵢ`; `L(λ)`, `B(λ)` |
| 7.1 | KacMoodyPartII §5.5 | yes | yes | `A`-basis in every type, string property, extremal vectors |
| 7.1 | KacMoodyPartII §6.4 | yes | yes | lattice identification (its own Needs brings §6.3) |
| 7.1 | QuantumEnvelopingAlgebras §§3.2, 5.3 | yes | yes | signs only; both ids now kept |
| 7.1 | ReductiveGroups §10B; SchubertGeometry S3.2, S5.5–S5.6 | yes | yes | unchanged |
| Layer 5 Dependencies | KacMoodyPartII §§0.1, 5.2, 5.4–5.6, 6.3, 6.4, 7.3–7.5, 7.8 | yes | yes | 5.5 enters through 5.6 |
| Layer 7 Dependencies | KacMoodyPartII §§2.2, 3.2, 5.5, 6.4 | yes | yes | agrees with 7.1's Needs |

- Source locators checked against the text: 3, all in Ryom-Hansen (arXiv:0905.0236v1): §§2.5–2.6 with (2.6.2) (RyomHansen03 lines 123–155); (3.5.1)–(3.5.4) with Kashiwara 1993 Theorem 3.3.3 (lines 344–372); Lemma 3.4 (line 375). The seeded sample (0.2, 1.2, 1.5, 2.1, 2.2, 3.2, 3.4, 4.1, 6.1, 6.3, 7.3, 8.3, 8.4, 9.1, 10.2) falls in text the change neither touches nor affects.
- Cross-roadmap citations resolved at this head: KacMoodyPartII §§2.2, 3.2, 5.4, 5.5, 5.6, 6.3, 6.4 and its Downstream consumers paragraph, which places (P), (G2) in 6.3 and (G1), (W) in 5.5–5.6, as this roadmap now does; QuantumEnvelopingAlgebras §§0.1, 3.1, 3.2, 3.3, 4.1, 4.2, 5.3, 7.1; QuantumGroups 8.5; ReductiveGroups §§9B, 9C, 10A.2, 10B; SchubertGeometry S3.2, S5.5, S5.6.
- Dependency reader on this head: 315 citations read, 303 kept; the 12 dropped lie on untouched lines (8 on the two lines of C01, 4 in prose outside Needs and Dependencies).
- Automatic checks: all passed. Dependency check: `depcheck: 151 roadmaps, 779 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. No change outside the pull request's own folders and its record file.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 19 warnings, all `declaration uses sorry`.
- Fingerprints: every unit of this folder is recorded `editorial` and read so. The diff changes supplier citation ids, `§` signs and Needs and Dependencies lists only; no statement, hypothesis or conclusion. 7.1 drops KacMoodyPartII §6.3 from its Needs, but §5.5 gives the `A`-basis it used §6.3 for, in every type, so it loses no result it rested on. The kinds are right.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no Lean declaration removed. `metadata.toml`: `topic = "math.QA"`, `core = true`.
- Filed text: none found.

Downstream use: 5.5 (Weyl lattices, consumed by the filtration theorem 6.3), 5 clauses: `λ ∈ X⁺` → Conventions; `𝐁` → 5.4 and KacMoodyPartII §5.6; `v_λ`, `V_A(λ)` → QuantumEnvelopingAlgebras §4.1 with KacMoodyPartII §6.4; basis and kernel → KacMoodyPartII §5.6; `ψ_λ` → KacMoodyPartII §5.2.
Downstream use: 7.1's Demazure-module item (consumed by Kempf vanishing and 7.2), 5 clauses: `A`-basis `{G_λ(b)}` → KacMoodyPartII §5.5 with §6.4; `B(λ)`, `ẽᵢ`, `f̃ᵢ`, `εᵢ`, `φᵢ` → KacMoodyPartII §§2.2, 3.2; extremal vectors and string property → KacMoodyPartII §5.5; `B_w(λ)` and its properties → 7.1 itself; base change to every `k` → 7.1 itself.

Overlap check: read KacMoodyPartII, TemperleyLieb, SpidersAndWebs. The integrality and characterization of the global basis, with (G1) and (W), are owned by KacMoodyPartII §§5.5–5.6 and cited here; `ψ` on `U_A`, the transport of `𝐁` to `U⁺` and the Demazure-module theorem are owned here, as KacMoodyPartII's Scope says. The Temperley–Lieb envelope and quotients are owned by TemperleyLieb and cited; SpidersAndWebs consumes this roadmap. Nothing is shared. The six other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 9 changed passages compared with 1 source (Ryom-Hansen, against 7.1's Demazure item), none shared: the diff changes citation ids and signs, and the item's shared content is formulas. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in RyomHansen03 at (3.5.3), §3.5, p. 9: the source writes `B_w(λ)` as the union of the `f̃ᵢ^k B_(sᵢw)(λ)`, without removing `0`; it should be that union with `{0}` removed, as 7.1 states it; affects nothing.

## For the human reviewers

- none
