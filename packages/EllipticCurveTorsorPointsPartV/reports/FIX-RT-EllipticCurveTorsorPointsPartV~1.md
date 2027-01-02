# FIX-RT-EllipticCurveTorsorPointsPartV~1

Repair of red-team round 1 (passes a and b) on the package `packages/EllipticCurveTorsorPointsPartV`. Files changed:
`README.md` and `sources.toml`. `Suggested.lean`, `metadata.toml`, `design/plan.json` and `additions.json` are unchanged
(the plan declares no gaps; no supplier addition is written).

## RT-EllipticCurveTorsorPointsPartV~1a/F01, RT-EllipticCurveTorsorPointsPartV~1b/F01 (P2) — applied

Verified: the merge order has no line for EllipticCurveEnvironmentsPartIII, it is neither on main nor an open pull
request, and on the board it has a filed text and design reviews ending "needs_changes"; so 3.12(b) rested on a
roadmap this one may not consume.

Old → new: route of 3.12(b) "by EllipticCurveEnvironmentsPartIII §1.1(e), as |n|_e = 1" → "by (e)"; new clause
**3.12(e)**: for a pad e at a prime p and p ∤ n, ρ_e(P) < 1 gives ρ_e(n·P) = ρ_e(P), hence every nonzero point of E[n]
has ρ_e = 1, with a "belongs with EllipticCurveEnvironmentsPartIII" sentence and a full route (local parameter x/y,
key chord identity, bound r⁵, multiples).

The route cites EllipticCurveEnvironments §§3.8(b), (d), 3.9(b), 3.10(a) (open head #9292, read: coordinates, chord law
with slope, the chord identities, A = a and B = b), EllipticCurveEnvironmentsPartII §2.7(a)–(b) (accepted design on the
board, read: ρ²·max(1, |x|) = 1 = ρ³·max(1, |y|) for P ≠ 0, ultrametric law, ρ(nP) ≤ ρ(P), ρ = 0 only at 0) and Mathlib
`PadicComplex.norm_extends'`, `Padic.norm_natCast_eq_one_iff` (checked at the pin). It is the collection's own proof:
OAI26lib lean/OAI/NumberTheory/RankCircuits/EC/Parameter.lean (`param_key`, `param_bound`, `v_param`, `param_add`,
`param_nsmul`, `rho_exact`, `rho_unit`, `rho_grid_unit`; OAI26lib Parameter.lean extraction lines 17–107), which
`red_order` of Spec/Reduction.lean uses (Reduction.lean extraction lines 41–49); added to the locators of 3.12.

Pattern repaired everywhere EllipticCurveEnvironmentsPartIII appeared: the Summary ("with its Parts II and III" → "with
its Part II"), the Conventions table (row deleted; the EllipticCurveEnvironments row gains §§3.8–3.10), the sentence on
bare-form citations, the needs line of 3.12, the Dependencies of Layer 3, Scope and ownership (owned list and the
"belongs with" sentence), and `### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII` (deleted; its content is now
3.12(e); `From TauCetiRoadmap.EllipticCurveEnvironments` and `…PartII` list the sections the route uses). The first
Check of 3.12 now also shows that (e) needs p ∤ n, and a new Check computes the key identity and (e) on y² = x³ − 2.
The Compare paragraph names Tau Ceti's `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero`
(FormalGroup/Point/Torsion/Basic.lean) as the classical form over the completion of a Dedekind domain: a comparison, not
a duplicate (other carrier: Mathlib's points over adic completions, through the formal group; ℂ_p's valuation ring is not
adic, and the theta-model torus with ρ_e is not that carrier).

Why a clause here and not a supplier addition: the statement's owner is EllipticCurveEnvironmentsPartIII, which is not
on main and not a pull request, and EllipticCurveEnvironmentsPartII (where its generality would also fit, next to 2.7a)
is a board package; additions go only to roadmaps on main, so the statement moves down into this roadmap, as the
package already did for LocalDifferentsThroughEmbeddingsPartIII and AbelianTorsorPointsPartVI.

## RT-EllipticCurveTorsorPointsPartV~1b/F02 (P2) — applied

Also settles RT-EllipticCurveTorsorPointsPartV~1a/C01 (the same claim). Verified in the library: Op/VPlace.lean declares
VPlace, mk, rep, mk_rep, mk_eq_mk, weight, the Nonempty and Fintype instances, weight_pos, sum_weight_mul, sum_weight
and nothing on primes of O_K or class sizes (OAI26lib VPlace.lean extraction lines 16–58); Spec/Cube.lean states
`scale_bounds (i : Requests u)` for a parameter u only (Cube.lean extraction lines 21–67).

Old → new (Conventions, Statuses): "A theorem marked T1, other than 5.20(c) and 5.20(d), restates a declaration … ; those
two are argued here" → "A theorem marked T1 restates a declaration …, except 5.20(c), 5.20(d), the clauses of 1.3(a) on
the primes of O_K above p and the size of a class, and 2.5 for a d and a Γ other than those of a parameter (the library
states it for the d and Γ of a parameter only); these are argued here".

Pattern: the other T1 items whose generality could exceed the library were compared with the cached files: 4.19(a)–(b)
(Events.lean `both`, `every`, `branches`: reals a, b, a finite index type), 3.12(c)–(d) (Reduction.lean `red_all`,
Avoid.lean `avoid_pair`) and the new 3.12(e) (Parameter.lean `rho_unit`, `rho_grid_unit`) match their locators.

## RT-EllipticCurveTorsorPointsPartV~1a/C03, RT-EllipticCurveTorsorPointsPartV~1b/C02 — disputed

Both say that EllipticCurveTorsorPointsPartIV §1.8(a), which 4.19(e) cites for the monotonicity of Often, has only the
status "cited" from LocalDifferentsThroughEmbeddingsPartIII, and offer a third clause of 4.19. They read Part IV's
accepted design. At the head of Part IV's package pull request (board #47698, 9c49d8a), §1.8(a) is stated with the
hypotheses 4.19(e) uses (number fields K ⊆ K′) and has status "T1; proved in the collection's Lean development", with
the route the reviewers propose (each ring map K → ℂ_p has [K′ : K] extensions, LocalDifferentsThroughEmbeddings
§4.11(c)). The citation is therefore complete, and restating the clause here would duplicate Part IV's statement. No
change.

## Small corrections and format notes

- 1a/C02 and 1b/C01 (owners and consumers with no text): applied in timeless form. Each "belongs with" sentence (1.3(a),
  2.5, 3.8, 3.9, 3.10, 3.14(a), 4.19) now says the statements belong with what "the family plans for" the named part and
  are "stated and proved here"; 2.5 "which treats" → "which would treat"; 2.7's Compare, the Downstream consumers ("would
  take") and "Not treated here" say what the family plans for AbelianTorsorPointsPartVI; Scope and ownership says once
  that these parts are planned and would take the statements over. The words "not yet written" asked by 1b/C01 were not
  used (process narrative).
- 1a/C04 (and the third item of 1b/C01): "ExistenceOfInitialSquares, its section 6.23" → "ExistenceOfInitialSquares
  (its filed §23)". That roadmap's triage brief fixes 6.23 for its design, but no design exists yet.
- 1a/C05: row added to "Words with other meanings": the unit trinomial (3.8) against Mathlib's
  `Polynomial.IsUnitTrinomial`. A second row distinguishes the new local parameter t from the parameter u.
- 1a/N01 and 1b/N01: needs lines 3.15 (+3.11), 4.18 (+1.1, 2.4) and 4.19 (+1.2), with the Dependencies of Layers 3 and
  4; uses by Checks and Examples only are named in the Dependencies (EllipticCurveTorsorPoints 3.9 and
  EllipticCurveEnvironmentsPartII 4.14 for Layer 1, EllipticCurveTorsorPoints 3.10 for 2.4, 3.14 for 4.17). No cycle.
- 1a/N02: nothing to apply beyond dropping EllipticCurveEnvironmentsPartIII from the list of bare-form roadmaps; the
  bare form stays for the suppliers that are board packages.
- 1a/N03: the definition of inertial elements is in the Conventions of LocalDifferentsThroughEmbeddings (head #9539,
  citing RestrictionSpacesOfStationsPartIII §0.14), not in §3.8(b); the Conventions of this README, the table row and the
  supplier contract now cite it there.
- Review b, question for the author (the status "T1 given the instance of the class of place data"): not a finding; the
  filed status is carried, unchanged.

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.12(e), first sentence | P = 0; n = 1; y² = x³ − 2, Q = 2P = (129/100, −383/1000), at a pad at 5 with n = 2, 3, 4, 5; at a pad at 2 with n = 2, 3; n = 0 | 0 = 0; trivial; ρ(nQ) = 1/5 = ρ(Q) for n = 2, 3, 4 and 1/25 for n = 5 (5 ∣ n); at 2: ρ(3Q) = 1/2 = ρ(Q), ρ(2Q) = 1/4; n = 0 excluded since p ∣ 0 | holds; p ∤ n needed | Check added |
| 3.12(e), second sentence | E[1] = {0}; y² = x³ + x, P of order 3 at a pad at 3 | vacuous; ρ(P) = 3^(−1/8) < 1 with 3 ∣ 3, and ρ(3P) = 0 ≠ ρ(P) | holds; p ∤ n needed | first Check extended |
| route of (e), size | Q at 5, at 2, at 3 | \|t(Q)\|₅ = 1/5 = ρ₅(Q); \|t(Q)\|₂ = 1/2 = ρ₂(Q); at 3, ρ₃(Q) = 1 while \|t(Q)\|₃ = 1/3 | holds where ρ < 1, fails at ρ = 1 as expected | none |
| route of (e), key identity | 500 random rational (x₁, x₂, x₃, m, τ, a, b); P = Q = (3, 5) on y² = x³ − 2 | lhs − rhs − combination = 0 in all 500; both sides 8748/1915 | holds | Check added |
| route of (e), bound and multiples | Q at 5 (r = 1/5), at 2 (r = 1/2) | \|2t(Q) − t(2Q)\|₅ = 5^(−7) ≤ 5^(−5); \|k·t(Q) − t(kQ)\|₅ ≤ 5^(−7) for k = 2, 3, 4; at 2: 2^(−9), 2^(−11), 2^(−10) ≤ 2^(−5) | holds | none |
| route of (e), conclusion | \|e(n)\| for p ∤ n; ρ(P) = 0 | ‖(n : ℚ_p)‖ = 1 iff p coprime to n (`Padic.norm_natCast_eq_one_iff`), carried to ℂ_p by `PadicComplex.norm_extends'`; ρ = 0 only at 0 (EllipticCurveEnvironmentsPartII §2.7(a)) | holds | none |
| 3.12(b) with the new route | y² = x³ + x, point of order 3 at a pad at 5 | ρ = 1 by (e), so ord(red) = 3 | holds | none |
| Statuses sentence | Op/VPlace.lean, Spec/Cube.lean, Spec/Events.lean, Spec/Avoid.lean, RankCircuits/EC/Parameter.lean | declarations listed above; exceptions exactly 1.3(a) (bijection, class size) and 2.5 (general d, Γ) besides 5.20(c)–(d) | holds | sentence repaired |
| Conventions, inertial | LocalDifferentsThroughEmbeddings Conventions at #9539 | the same definition, \|w(σx) − w(x)\| < 1 for \|w(x)\| ≤ 1 | holds | locator moved |
| needs lines 3.15, 4.18, 4.19 | the clauses using fee, suitable, Ind/level/allowance, can shift | 3.11, 2.4, 1.1, 1.2 all earlier | no cycle | added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.12 | EllipticCurveEnvironments §3.8 | yes (open head #9292) | yes | (b) x(−P) = x(P), y(−P) = −y(P), curve equation; (d) chord law with slope m(P, Q) |
| 3.12 | EllipticCurveEnvironments §3.9 | yes (open head #9292) | yes | (b) xu + uX + Xx = a − 2m(y − mx), xuX = (y − mx)² − b for a chord |
| 3.12 | EllipticCurveEnvironments §3.10 | yes (open head #9292) | yes | (a) A = a, B = b; T² satisfies the conditions of 3.9(c) with the slopes of 3.8(d) |
| 3.12 | EllipticCurveEnvironmentsPartII 2.7 | yes (accepted design on the board) | yes | (a) ρ = 0 only at 0, 0 ≤ ρ ≤ 1; (b) ρ²·max(1, \|x\|) = 1, ρ³·max(1, \|y\|) = 1, ultrametric law, ρ(nP) ≤ ρ(P) |
| 3.12 | EllipticCurveTorsorPoints 2.2, 2.3; LocalDifferentsThroughEmbeddings 1.2 | unchanged | yes | as in the package |
| 3.15 | 3.11 (own) | yes | yes | fee(S, q) |
| 4.18 | 1.1, 2.4 (own) | yes | yes | Ind, levels, allowances; suitable |
| 4.19 | 1.2 (own) | yes | yes | can shift |

## Checks

- Elaboration: `lake env lean packages/EllipticCurveTorsorPointsPartV/Suggested.lean`, run from the content checkout:
  exit 0, ~1 min 53 s; the one `#check` printed `@WeierstrassCurve.sha : {K : Type u_1} → [inst : Field K] →
  [NumberField K] → (W : WeierstrassCurve K) → AddSubgroup (TauCeti.ContCohomology.H1 (TauCeti.AbsoluteGaloisGroup K)
  W.PointCoeff)`. The file has no declaration, so the mechanical `#check @name` comparison has nothing to compare beyond
  this pin, whose type matches the docstring; `Suggested.lean` is unchanged (3.12(e) is not a headline, and ρ_e at a pad
  is not statable at the pins).
- Dependency check, final run on the final README: `depcheck: 179 roadmaps, 1079 edges, 0 problem(s)` (no UPWARD, no CYCLE; an earlier run in this round printed 180 roadmaps, 1081 edges, 0 problems).
- Section check, final run on the final README: `sections: citations of roadmaps not on main read against the head of the open pull request that adds
  each: EllipticCurveEnvironments (#9292 at 597216f)` and `sections: 0 finding(s) against 3fe6229f85dd (CYCLE,
  UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Negative control: the same README with
  `EllipticCurveEnvironments §§3.8, 3.9 and 3.97` on the needs line of 3.12 gives `UNRESOLVED: … EllipticCurveEnvironments
  §3.97: not in the README`, so the new citations are read.
- `sources check sources.toml`: 0 problem(s). README scans of the worker (latex, layer and target ids, pull-request
  numbers, private paths, process residue, tex residue): clean.
- `roadmaps resolve`: the only citations found nowhere are of the board-package suppliers EllipticCurveTorsorPoints,
  EllipticCurveTorsorPointsPartIV and EllipticCurveEnvironmentsPartII (as before); EllipticCurveEnvironmentsPartIII no
  longer appears; no Lean name is unresolved.
- Ownership: the metric separation of prime-to-p torsion at a pad is stated by no roadmap on main or at an open head
  (searched by object; HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2 and Tau Ceti's formal-group lemma
  are the classical forms, named in the Compare paragraph).

## For the maintainer

- EllipticCurveTorsorPointsPartIV (package head 9c49d8a) also cites EllipticCurveEnvironmentsPartIII §1.1 in the
  Dependencies of its Layer 1 (1.1, 1.2, 1.6, 1.7): the same defect, which that package has to settle itself (it is
  earlier in the merge order and cannot cite 3.12(e)).
- No id of this roadmap changed; 3.12 gains clause (e). Other roadmaps that cite 3.12(b) are unaffected.
- LocalDifferentsThroughEmbeddingsPartII is now an open pull request (#9547), so its citations could take the signed form
  at the port; they stay in the bare form here (outside these findings).
- `sources.toml`: the OAI26lib locator and version note now name RankCircuits/EC/Parameter.lean (same key, same commit).

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Statement preamble (statuses; notation) | Conventions, Statuses and Fields and pads | reworded: the exceptions of the status sentence now include 1.3(a) and 2.5, as the filed sentence excepted §§3(a) and 5 (RT-EllipticCurveTorsorPointsPartV~1b/F02); the definition of inertial elements cited at LocalDifferentsThroughEmbeddings' Conventions |
| §3 Vertical places, realisation, prepared offsets, seed outputs | 1.3 | reworded ("belongs with" sentence) |
| §5 Jobs, requests, cube of multiples | 2.5 | reworded ("belongs with" sentence) |
| §7 Encodings and keys | 2.7 | reworded (Compare line) |
| §8, §9, §10 | 3.8, 3.9, 3.10 | reworded ("belongs with" sentences) |
| §12 Reduction subgroup and avoidance | 3.12 | statements (a)–(d) same; moved: the filed citation of EllipticCurveEnvironmentsPartIII §1(e) in the route of (b) is stated here as 3.12(e) with its route, that roadmap being in no merge order (RT-EllipticCurveTorsorPointsPartV~1a/F01, RT-EllipticCurveTorsorPointsPartV~1b/F01) |
| §14 Lifts and the action on offsets | 3.14 | reworded ("belongs with" sentence of (a)) |
| §15 One field | 3.15 | same (needs line gains 3.11) |
| §18 The catalog | 4.18 | same (needs line gains 1.1 and 2.4) |
| §19 Events | 4.19 | same (needs line gains 1.2; "belongs with" sentence reworded) |
| §20 Realisation and the reduction to seeds | 5.20 | reworded: the filed citation "ExistenceOfInitialSquares §23" carried as "(its filed §23)" |

## Beyond the filed text

3.12(e), the statement the filed text cites from EllipticCurveEnvironmentsPartIII §1(e), with its route; the Check on
y² = x³ − 2; the second sentence of the first Check of 3.12; two rows of "Words with other meanings"; the comparison with
Tau Ceti's `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero`.

## Doubts about the filed text

None new.
