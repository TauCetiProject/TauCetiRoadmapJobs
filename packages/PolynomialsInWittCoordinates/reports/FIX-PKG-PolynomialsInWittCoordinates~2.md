# FIX-PKG-PolynomialsInWittCoordinates~2

Repair of the review `REV-PKG-PolynomialsInWittCoordinates` (one finding, one small correction, two format notes). Changed files: `packages/PolynomialsInWittCoordinates/README.md`, `packages/PolynomialsInWittCoordinates/Suggested.lean`, `packages/PolynomialsInWittCoordinates/sources.toml`. `design/plan.json`, `metadata.toml` and `additions.json` (`{"additions": []}`) are unchanged.

## F01 (P2) — applied

Second Check of 4.4: ν_(l,1) = D_(2ε_0) + ∇_0² → D_(2ε_0) − c_2·∇_0², which is D_(2ε_0) + ∇_0² for c of 3.2 and D_(2ε_0) for c′ of 3.3 (old value kept as a failing control). "For c of 3.2" added to the Examples of Layers 4 (with c′'s factorisation) and 5, and the third Check of 5.2. Values below.

## C01 (small correction) — applied

`sources.toml` version note: "no identifier or line is reused" → "no identifier is reused, and the Lean definitions of its formulas keep their shape". Two other phrases shortened to stay under 1000 characters (994). Verified: AAC26 ArtinHasseExponentials/WittVectorRangeCoeffToZModData.lean line 18 is the body of `truncArtinHasse`.

## N01 (format note) — applied

`exists_eq_prod_truncArtinHasse`: conclusion `∀ l i, …` → `∀ l, ∀ i < M, …`, and the docstring says "`ν_(l,i)` for `i < M`", matching 4.4's "ν_(l,i) ∈ A (l ∈ ι, i < M)". Equivalent statements: ν_(l,i) = 0 for i ≥ M lies in every piece and has 0^(p^dep(l)) = 0.

## N02 (format note) — applied

New last API bullet of 3.2: c is an Artin–Hasse residue sequence iff c_0 = c_1 = 1 and χ_n is multiplicative on the truncated generic Witt vectors over U_n = 𝔽_p[ξ_k, η_k : k < n][ν]/(ν^(p^n)), for every n. So the predicate does not depend on the universe. 3.2's *Needs:* gains `WittVector.map`. The Conventions point to it.

## Questions for the author (not findings)

The review asks for refereed texts for 1.1 (weighted homogeneity of structure polynomials) and 3.1 (the Artin–Hasse homomorphism over every ℤ_(p)-algebra). Hazewinkel's survey "Witt vectors. Part 1" (arXiv:0804.3888) is a likely open source for both. I did not open it in this round and added no citation. The README's routes for both are self-contained.

## Checks run

- Elaboration: `lake env lean packages/PolynomialsInWittCoordinates/Suggested.lean` from the content checkout: exit 0. The output is 11 lines, all `declaration uses 'sorry'` (the 11 sorried theorems), with no errors and no other warnings.
- `#check @name` for all 38 declarations, in one scratch copy of the file. The elaborated types were whitespace-normalised and compared with `scratch/signatures.md`. 37 are identical. The one that differs, `exists_eq_prod_truncArtinHasse`, changed only in its last conjunct, which now reads `∀ (l : ι), ∀ i < M, ν l i ^ p ^ dep l = 0 ∧ ν l i ∈ gradingPiece …`. The four definitions reported as having lost `[Fact p.Prime]` (`wittPoint`, `truncArtinHasse`, `familyValue`, `lowWeightAnn`) are unchanged. Their bodies do not use primality, as the review also found.
- Dependency gate (`gate --depcheck … --movable --content …`): `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- Scratch package gate (`gate . PolynomialsInWittCoordinates --base HEAD~1` in a scratch repository, base = the package at HEAD): every count is 0, and the result is `OK`.
- `roadmaps resolve packages/PolynomialsInWittCoordinates/README.md`: no cross-roadmap citation and no Lean name found nowhere. `WittVector.map` (newly named in 3.2) is in `Mathlib/RingTheory/WittVector/Basic.lean` line 251 at the pin, as a ring homomorphism `𝕎 R →+* 𝕎 S`.
- `sources.toml`: every string field is at most 1000 characters (`version_note` 994).

## Adversarial pass on the changed statements

The p = 2 values were computed by a script over 𝔽_2. It builds the matrices of D_I on the basis 1, X_0, X_0², X_0³, X_1, X_0X_1 of P_<2 from Δ(X_0) = X_0 + Y_0 and Δ(X_1) = X_1 + Y_1 + X_0Y_0, and compares every coefficient of the product of truncated factors with D_a, which is 0 on P_<2 when w_1(a) ≥ 2. I also checked the values by hand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.4, second Check (c of 3.2) | depth 2, p = 2, 𝔽_2, T = T_2, M = 2, c = 1, 1, 1, 0 | coefficient of X_0: ν_0 = ∇_0; of X_0²: c_2ν_0² + ν_1 = D_(2ε_0), so ν_1 = D_(2ε_0) + ∇_0², which sends X_0² ↦ 1, X_0³ ↦ X_0, X_1 ↦ 1 and the rest to 0; of X_0X_1: ν_0³ = D_(ε_0+ε_1); all coefficients agree with D_a | true | sequence named |
| 4.4, second Check (c′ of 3.3) | same, c′ = 1, 1, 0, 1 | ν_1 = D_(2ε_0) (X_0² ↦ 1, X_0³ ↦ X_0, X_0X_1 ↦ X_0): every coefficient agrees. ν_1 = D_(2ε_0) + ∇_0² gives mismatches at X_0² (extra ∂_1, X_1 ↦ 1) and X_0³ (c′_3ν_0³ + ν_0ν_1 = ν_0D_(2ε_0) ≠ D_(3ε_0)) | the old value is false for c′ | c′ clause added as a discriminating test |
| Layer 4 Examples | both sequences | χ_2(X, ∇_0)·χ_2(F X, D_(2ε_0) + ∇_0²) for c, and χ′_2(X, ∇_0)·χ′_2(F X, D_(2ε_0)) for c′: no coefficient mismatch | true | both named |
| 5.2, third Check | c of 3.2, N = 2 | ν_1² = (D_(2ε_0) + ∂_1)² = 0, ν_0² = ∂_1, ν_0⁴ = 0 on P_<2; g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩. For c′, g(e_c′(2)) = (1 + ν_1² + ν_1⁶)(1 + ν_0² + ν_0⁶) = 1 + ∂_1 too | true | c named |
| Layer 5 Examples | c of 3.2 | π(1, X_1, X_1², X_1³, X_0, X_0X_1) = Q_1, Q_(X_0), Q_(X_1), Q_(X_0X_1), Q_(X_0²) + Q_(X_1), Q_(X_0³); π(X_0²) = π(X_0X_1²) = π(X_1⁴) = 0; ∇_0³ = D_(ε_0+ε_1); D_(2ε_0)∇_0 + ∂_1∇_0 = D_(3ε_0). For c′ instead: π(X_0) = Q_(X_0²), π(X_0X_1) = Q_(X_0³) + Q_(X_0X_1) | true for c, other values for c′ | c named |
| 3.2, new test-ring bullet | n = 0; n = 1, p = 2; n = 2, p = 2 with c = 1, 1, 0, 0; c = 1, 0, 0, … | U_0 = 𝔽_p and χ_0 = 1. U_1 = 𝔽_2[ξ_0, η_0, ν]/(ν²): (1 + ξ_0ν)(1 + η_0ν) = 1 + (ξ_0 + η_0)ν = χ_1(ξ ⊕ η, ν). For 1, 1, 0, 0 the generic test over U_2 already fails in degree 3 (missing ξ_0²η_0 + ξ_0η_0², as in the Check of 3.2). For 1, 0, 0, … the bullet's c_1 = 1 fails | true in both directions (only-if: U_n has p·1 = 0 and ν^(p^n) = 0; if: map U_n → S, and `WittVector.map` is additive) | added |
| 4.4, Lean `∀ i < M` | M = 0; ν extended by 0 | M = 0: d(I) < 1 forces I = 0, so T = 1, the empty product, and the conjunct is vacuous. Extension by 0: 0^(p^dep(l)) = 0 since p^dep(l) ≥ 1, and 0 lies in every piece | equivalent to the old statement | quantifier narrowed to the README's |

## Pattern search

- Every Check and Example that uses χ_n, e_c, ν_(l,i) or g was scanned (README lines 9–572).
- The other c-dependent values already name their sequence: the Checks of 3.2 and 3.4, the Examples of Layer 3, and the second Check of 4.5.
- These values do not depend on c, since they use only c_0 = c_1 = 1 or c_i·i! ≡ 1 for i < p (first Check of 3.2): the Checks of 4.3, the first Check of 4.4, the Checks of 4.6, and the Checks of 5.3 and 5.4.
- No other text claims that no line of the source is reused. The Conventions bullet "Sources" says only that no identifier is used, which is true.

## Supplier citations

No changed section cites another roadmap. 3.2's *Needs:* gains a Mathlib name only, and the Checks and Examples of 4.4, 5.2 and Layers 4–5 cite this roadmap's own sections. The one supplier citation, PadicDifferentialEquationsAndRigidCohomology §RD.1.63, is unchanged.

## For the maintainer

- No Lean name changed, and no id changed. Only the last conjunct of `exists_eq_prod_truncArtinHasse` is narrowed, to an equivalent statement. No other roadmap cites this package.
- Ownership: the repair adds no construction another roadmap could own. The new bullet is API of this roadmap's own predicate.
- The scope warning and the licence remark of the review's "For the human reviewers" section are left to the maintainers, as the brief says. C01's corrected manifest note now states the shared shape of the formula definitions plainly.
