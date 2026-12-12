# Review of AdelicAlgebraicGroups (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 259 changed lines since `2c00ae5`. The three new units (§2.8, §3.9, §4.15), the archimedean condition added to the definition of an admissible maximal compact subgroup in §3.1 with its new Check and the statement on `K ∩ M_P(𝔸)`, the three new rows of the downstream-consumer table and the new reference were each recomputed and read against their sources ([BPCZ] §2.4, [Arthur] §8, [Witte Morris] §19.4); no statement, Check or locator was found wrong. Accepted, with one format note, not blocking. Nothing is left for a human to decide.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous review had no findings; its small correction and two format notes at this head:

- C01 (the description's sentence on six other pull requests conflicting in the downstream-consumer table) — repaired: the description now says that #3027 "inserts a §2.6 … at the end of Layer 2, where this pull request inserts §2.8; that is the only conflict of an open pull request with this head in that README". A trial merge confirms it: #3027 conflicts with this head in this README and not with `main`; #4628 and #4629 conflict in this README with `main` itself, to the same extent as with this head, and change none of the lines next to this pull request's insertions, which the description's closing note on those pull requests says.
- N01 (`PontryaginDual` absent from the Layer 4 Dependencies and from *From Mathlib*) — not repaired: the name occurs in the README only on the *Needs* line of 4.15 (line 5243); written again as N01.
- N02 (`AA.x.y` in the three new consumer rows) — repaired: lines 5999–6001 read "§4.15 *levi-central-character-lattice*", "§3.9 *parabolic-quotient-height*, …" and "§2.8 *rational-compact-open-mass*".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.8, `|ω|(W) ∈ ℤ[1/p]`, positive, for nonempty compact open `W` | `G_m/ℚ_p`, `dT/T`, `U = 1 + p^nℤ_p`; `p = 2, n = 1`; `G_a`, `W = ℤ_p^×`; trivial group over `ℚ_2`, form `2` | `(1 − 1/p)/((p − 1)p^{n−1}) = p^{−n}`; `1/2` with index 1; `1 − 1/p ∉ ℤ`; `|2|_2 = 1/2` (`d = 0`) | holds; Checks true |
| 2.8, scaling and index | `ω → pω` on `1 + p^nℤ_p`; `U′ ⊂ U` | `p^{−n−1}`; route gives `|ω|(W) = n·|f(1)|·Nq^{−md}` | holds |
| 2.8, nonarchimedean hypothesis | `SO(2)` over `ℝ`, `x dy − y dx` | mass `2π`, irrational | negative control true |
| 2.8 global form | smooth `𝓗/𝒪_{F,S}`, almost all `v` | `#𝓗(k_v)q_v^{−d}`, in `ℤ[1/p_v]`; char 0 makes `G` smooth | agrees with §2.4 Weil formula |
| 3.1, archimedean condition and new Check | `GL₂/ℚ`, `K_∞ = n(x)O(2)n(−x)`, `x ≠ 0` | `n(−x)diag(a,b)n(x) = [[a, x(a−b)],[0,b]]`; orthogonal iff `a = b = ±1`; `K_∞ ∩ M_0(ℝ) = {±I}` of order 2, not 4 | Check true; excluded by the new condition, as intended |
| 3.1, `O(n) × ∏GL_n(ℤ_p)` under the new definition | transpose-inverse on the diagonal torus | sends `diag(a_i)` to `diag(a_i^{−1})`: stabilises `S_0(ℝ)` | older Check still true |
| 3.1, `K ∩ M_P(𝔸)` admissible | `θ` on `s_0`; `M_P = Z(A_P)` | `s_0 ∩ k = 0` (compact versus split), so `θ = −1` on `s_0`, hence `θ(M_P) = M_P` | route sound |
| 3.9 opening, `Y_P^Q(t)` inside the `d_P^Q` region of threshold `c·min(t, t^n)` | root `α = Σ n_β β` of `n_P/n_Q`; `t ≥ 1`, `t < 1` | `α(H_0) ≥ const + m log t`, `m = Σ_{β ∈ Δ_0^Q∖Δ_0^P} n_β ≥ 1`; `≥ log t` resp. `n log t` | holds |
| 3.9 heights | `G = P = G_m/ℚ`, class of `(t; 1, …)`, translate by `a/b` | `|ab|·sqrt(a²t²/b² + b²/(a²t²)) = sqrt(a⁴t² + b⁴t^{−2})`; minimum `sqrt(t² + t^{−2}) ≥ √2` | Check true; `n_P ≥ 1` and `n_P(yh) ≤ n_P(y)‖h‖` follow from §3.5's exact submultiplicativity |
| 3.9 fibres | `SL₂/ℚ`, `P = B`, `Q = G` | `c²(Im z)² ≤ |cz+d|² < Im z/ε` gives `c² < 1/(ε Im z)`; count `≤ 1 + 2/√(εy) + 4/ε`; reduction: `(cε^n)^{−r}` | Check true; exponent `rn` as stated |
| 3.9 deep separation | `SL₂/ℚ`; `z = e^{iθ}`, `π/3 < θ < π/2` | `Im γz ≤ 1/(c² Im z) < 1/ε`; `z − (−z̄) = 2cos θ ∈ (0,1)`, both of height `sin θ > √3/2` | `C = 1/ε` works for `ε ≤ 1`; `C = ε` fails: both Checks true |
| 3.9 volumes | `SL₂/ℚ`, `P = G`, `g_∞ = diag(y^{1/2}, y^{−1/2})`; `P = P_0` | `2ρ_0(H_0(g)) = log y`, band area `≍ 1/y`; for `P_0`, left action of `a` scales by `δ_{P_0}(a)^{−1}` | both sides agree with [BPCZ] (2.4.5.23) |
| 3.9 covering | `g = nmk`, `m = μ p a k_M` | `g = μν·n′p·a·k′`, `n′p` in a compact of `N_0(𝔸)M_0(𝔸)^1` | route sound |
| 4.15 (i) | `Z_M = μ₂`; unramified `v`; `Res_{E/ℚ}G_m` | `μ₂(𝔸) = ∏{±1}` compact; `Z_M(F_v)/Z_M(𝒪_v) ≅ Hom(X,ℤ)^{Frob} ≅ Z_M^0(F_v)/Z_M^0(𝒪_v)`; `dim c_M^1 = 1` | holds |
| 4.15 (ii) | `G_m/ℚ`; `GL₂` diagonal torus, level 3; `Res_{E/ℚ}G_m`, `E = ℚ(√−5)`; `SL₂` | `k = 0`, one point; 2 orbits (`#(ℤ/3)^× = 2`) over one point; even `n`, 2 characters each (`h_E = 2`); finitely many, differential 0 | four Checks true; `Z(𝔸) = (Z(𝔸) ∩ Z_M(𝔸)^1) × A_G(ℝ)^0` makes the lattice claim exact |
| Consumer rows | AutomorphicSpectralTheoryPartII §§4.1, 4.5, 4.7, 4.8 and §§2.1–2.4; BorelRegulators §3.5 | their *Needs* lines at this head cite §4.15 (lines 1151, 1305, 1350, 1372), §3.9 (494, 520, 548, 576), §2.8 (300) | rows true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ReductiveGroupsPartII, RG2.0 *smooth-group-analytic-charts* | on `main` and at this head, RG2.0.2, "Analytic charts and Haar Jacobians in characteristic zero" | yes: analytic charts on `G(K)` for smooth affine `G` over a characteristic-zero local field | the same hypotheses as 2.8 |
| 3.1 | ReductiveGroupsPartII, RG2.3 (*reductive-model*, *hyperspecial-vertices*) | on `main` and at this head, in Layer RG2.3 (lines 3470 and 4059) | yes: `𝒢(O)` of a reductive `O`-model is hyperspecial; hyperspecial points and their models over a nonarchimedean local field | used for the finite places of the admissibility definition, which the change leaves as they were |
| 3.1 | ReductiveGroupsPartII, RG2.4 (*iwasawa-parabolic-integral*) | on `main` and at this head, in RG2.4.4 (line 5971) | yes: `G(K) = KQ(K)` for special `x` and every parabolic `Q` containing the minimal one, with `𝒢(O) ∩ Q(E) = 𝒬(O)` in the hyperspecial case | gives `G(F_v) = P_0(F_v)K_v` at finite `v`; nonarchimedean only |
| 3.1 | RepresentationTheory/LieGroups, layer 9 | on `main` and at this head, "Layer 9: the Cartan, Iwasawa, and KAK decompositions", §9.4 | yes: the Iwasawa decomposition of a real reductive group with Cartan involution `θ` and `K = G^θ` | covers the archimedean places, where the changed clause takes `K_v` as the fixed points of a Cartan involution |
| 3.1 (changed sentence), 3.9, 4.15 | otherwise no other roadmap: sections of this roadmap and Mathlib `PontryaginDual` | §§1.1, 1.2, 1.7, 2.1, 2.2, 2.4, 3.1, 3.4, 3.5 | yes | named targets found at lines 1475, 1553, 1774, 1824, 2930, 2937, 2946, 3120, 3386, 3424 |

- Source locators checked against the text, 8: [BPCZ] §2.4 pp. 202–208, (2.4.1.3) p. 202, Lemma 2.4.4.1 (3) and (4) p. 207, (2.4.5.23) p. 208 (`bpcz` lines 852–1132, printed pages read from the running heads); [Arthur] §8 pp. 37–38 (`arthur` lines 2003–2071); [Witte Morris] §19.4, Exercise 1, p. 402 (`witte-morris` line 16834).
- Library declarations opened at the pin, 1: `PontryaginDual` (`Mathlib/Topology/Algebra/PontryaginDual.lean`).
- Cross-roadmap citations resolved, 7: RG2.0 from 2.8; RG2.3, RG2.4 and RepresentationTheory/LieGroups layer 9 from the admissibility definition of 3.1; and the three consumer rows against the consumers at this head.
- The roadmap as a record: 3 headings added (§2.8, §3.9, §4.15), none removed or renumbered; no layer changed; the one deleted line is the archimedean clause of the admissibility definition, replaced by a stronger one; `Suggested.lean` is `main`'s.
- Duplication: no other roadmap on `main` or at an open head states the parabolic-quotient estimates, the rational masses or the central lattice; AutomorphicSpectralTheoryPartII and BorelRegulators cite them.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error. No file outside the pull request's roadmap folders is changed.
- Title and description against this head: the sentences on this roadmap (the §3.1 condition, the table row "§2.8, §3.9, §4.15", SelmerIwasawaCohomologyPartII no longer a consumer, the note on #3027) agree with the head.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared.

Source independence: 7 passages compared with 3 sources (changed passages only), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- [BPCZ]'s citations of Mœglin–Waldspurger I.2.2(vii) and Langlands, Lemmas 2.11–2.12, behind (2.4.1.3) and Lemma 2.4.4.1, were not opened: the README cites [BPCZ] for the statements, which were read there.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
