# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `90aa369`: three citations rewritten by the merge of `main` (the Hypotheses of §6.5 and the Scope paragraph now say "AdelicAlgebraicGroups Layer 2" for "AA.2", and the Needs line of §7.10 lists the sections of EtaleCohomologyFoundations it uses in place of the range F.2–F.4). Every id cited exists at this head and states what is used; no statement changed. No finding. The small correction of the previous review is repaired in the description; three format notes (two carried over, one new), none blocking; one licence question is left for the human reviewers.

## N01 — Two dependencies of the new units are still missing from the dependency lists

The Needs line of §6.30 (line 2768) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses, and Layer 2's Dependencies (line 1112) do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs (its Needs line cites it).

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which only §§2.2 and 2.4 are cited by section

No Needs line or route cites AdelicAlgebraicGroups §2.1 or §2.3 by number, while the supplier contract (line 5686) keeps "§§2.1–2.4 and 4.1". The Hypotheses of §6.5 now cite "Layer 2" for the split-centre quotient, which is §2.1 there; writing "§2.1" in §6.5 (line 2220), or "§§2.2, 2.4 and 4.1" in the contract, would make the two agree.

## N03 — The EtaleCohomologyFoundations contract does not name §0.8, which the Needs line of §7.10 now cites

The Needs line of §7.10 (line 3048) cites EtaleCohomologyFoundations §0.8 (algebraic proper supports and finite traces), the section that gives the finite étale trace used in the last interface bullet. The supplier contract (line 5711) lists "§§F.1–F.8" and Scope and ownership (line 5634) "§§F.0–F.8", so a reader who goes from the contract to the supplier does not find the trace. Adding "§0.8" to the contract entry would do.

## Previous findings

- none: the previous report (of `90aa369`) had no finding.
- C01 (small correction) — repaired: the description's note on corrected owners now says that #3027 makes the same `CohCorr` correction in §7.10a, §8.2 and the EtaleDualityAndPerverseSheaves contract and that the heads conflict there; #4355 is on `main` and merged here with both edits kept; #4628 and #4629 are listed as conflicting in this README; #4186, #4189 and #4349 are said to conflict with `main` until they contain it.
- N01, N02 (format notes) — not applied; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.10, last interface bullet (Needs line changed): the normalized trace of a finite étale level map is a retraction of pullback over rational `ℓ`-adic coefficients | degree `d` cover; `d = 2`, `ℓ = 2`, coefficients `ℚ₂` and `𝔽₂` | EtaleCohomologyFoundations §0.8: trace ∘ unit = multiplication by rank `d`. `(1/d)·tr∘f* = 1` in `ℚ₂`; in `𝔽₂` the composite is `2 = 0` | holds rationally, fails mod `ℓ`, as the bullet's "rational" says; §0.8 is the section that supplies it | none |
| §7.10, first Check against the fourth bullet | zero-dimensional fibre of size `d`, `g = 1` | `e_1 = 1_U/vol(U)` has trace `d`; `1_U` has `vol(U)·d` | the Check and the bullet agree | none |
| §6.5 (Hypotheses changed): `τ(G) = |π₀(Z(Ĝ)^Γ)| / |ker¹(k,G)|` with the Tamagawa measure and split-centre quotient of AdelicAlgebraicGroups Layer 2 | `𝔾_m`; `SL₂`; `PGL₂`; the norm-one torus of a quadratic extension | `𝔾_m`: `Z(Ĝ)^Γ = ℂ^×`, `π₀ = 1`, `τ = 1`. `SL₂`: centre of `PGL₂(ℂ)` trivial, `τ = 1`. `PGL₂`: `μ₂`, `τ = 2`. Norm-one torus: `Γ` inverts `ℂ^×`, fixed points `±1`, `τ = 2` | all four agree with the known Tamagawa numbers (1, 1, 2, 2); the split-centre quotient is needed for `𝔾_m`, and Layer 2 (§2.1, §2.4) defines it | none |

The rows for the untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.5 (Hypotheses) | AdelicAlgebraicGroups Layer 2 | yes, at this head and on main: "Layer 2: characters, quotient measures and Tamagawa measures" | yes | §2.1 the split centre, §2.4 gauge forms and Tamagawa normalization |
| §6.5 | AdelicAlgebraicGroups §2.4 | yes, at this head and on main: "2.4 Gauge forms and Tamagawa normalization" | yes | unchanged *Needs:* item; the Tamagawa measure whose volume `τ(G)` is |
| §6.5 | ReductiveGroupsPartII §RG2.1.5 | yes, at this head and on main: "RG2.1.5 arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism" | yes | unchanged *Needs:* item; `π₁(G)`, with `π₁(G)=0` iff semisimple simply connected, for the cover `S` of the derived group |
| §6.5 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes, both headings, at this head and on main | yes | unchanged *Needs:* item; dual group with its Galois action, and `Z(Ĝ)(R) = Hom(π₁(G), R^×)` (*dual-centre-and-fundamental-group*), giving `Z(Ĝ)^Γ` |
| Scope and ownership | AdelicAlgebraicGroups Layer 2 | yes | yes | adelic and Tamagawa measures (§2.4), quotient integration (§§2.2–2.3); character extension is no longer attributed to it |
| §7.10 | EtaleCohomologyFoundations §0.8 | yes | yes | canonical `Rf_!` and the finite trace, with trace ∘ unit = rank |
| §7.10 | EtaleCohomologyFoundations §§F.2.1–F.2.7 | yes, seven headings | yes | base change, constructible lower shriek, compact-support cohomology (F.2.5), projection and Künneth |
| §7.10 | EtaleCohomologyFoundations §§F.3.0, F.3 | yes | yes | dimension bound (the bounded alternating sum) and finiteness |
| §7.10 | EtaleCohomologyFoundations §§F.4.0–F.4.6 | yes, seven headings | yes | rational realization and finite-dimensional cohomology (F.4.5), continuous actions and finite-level comparison (F.4.6) |
| §7.10 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | unchanged part of the line; the integral Tate module |

- Folder against `90aa369`: 6 lines (3 insertions, 3 deletions), all in `README.md`, all brought by the merge of `main`; against `main` (merge base `2c00ae5`): 213 insertions, 10 deletions, 0 headings removed, 8 added, no layer removed or retitled, no Lean declaration changed, as before.
- No "AA.2" remains in the README (0 occurrences); 16 supplier headings opened in AdelicAlgebraicGroups, EtaleCohomologyFoundations and AbelianSchemesAndArithmeticModuli at this head.
- Seeded sample: none of the fifteen targets lies in a changed passage (the change touches §6.5, §7.10 and Scope and ownership).
- Description read in full as it stands on the pull request (its head there has the same folder as `49e29ba`: no difference). Its sentences on this roadmap agree with the head: eight new units; LocallyCompactAbelianGroups §1.4 as owner of character extension; at the merge base the Scope sentence reads "Layer 2 owns … continuous central-character extension", as the description says of `main`; the three lines changed since `90aa369` are `main`'s and are not changes of this pull request against its base.
- Files changed outside the folder since `90aa369`: the content of `main` merged in, and repairs in the pull request's other folders; against `main` the pull request changes 58 files in its 51 roadmap folders and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable) and elaborates with no error and no warning; there is no declaration for `#check` or the one-tactic probe.
- Overlap facts: no cited id is dropped by an open pull request and none is defined only by an open revision; this roadmap adds no id that another open pull request adds to it.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared.

Source independence: 3 passages compared with 0 sources (changed passages only): the changed text is three citations of other roadmaps and no source wording. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.18–2.22 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets (§§1.10, 1.13a, 2.15, 4.6, 6.13, 6.21, 7.1, 8.1, 8.21, 10.25, 10.29, 11.0b, 11.0e, 11.3, 15.6) are not changed since the head the previous review read and were not re-verified in a review of the change.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
