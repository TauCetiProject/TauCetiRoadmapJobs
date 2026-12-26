# PKG-ExtractionOfGaussianFlagsPartIV

The accepted design (`design/README.md`, `design/plan.json`, accepted by REV-DESIGN~2 with 0 findings) is written out as `packages/ExtractionOfGaussianFlagsPartIV/README.md`, `Suggested.lean` and `metadata.toml`, with one supplier addition (`additions/lattice-form-of-fano.md` and `.lean`, recorded in `additions.json`). `design/plan.json` is unchanged: neither `gaps` entry turned out to be stated already. `sources.toml` is unchanged (`sources check`: 0 problems).

## Headline theorems

| headline | README | status at the pins |
| --- | --- | --- |
| Producing located cubes: if ledgerD ≤ G, Gossip(V) and V has no port, then Produces(V) | 5.19(b) | not statable. It lacks the hyperfinite carriers of the HyperfiniteLengthCategories family (internal types, transfer, testable types, legality; scales, R_G, residue averages; length categories and their subobject lattices with R_G-valued dim; flags, excess, sectors, bins, tapes and menus), and the stacks, located cubes and Produces of ExtractionOfGaussianFlags that are built on them. Mathlib's `Hyperreal` has none of these. |
| The first half of the extraction theorem: equipped and without a port ⇒ Fields(O, P) | 6.20 | not statable, for the same carriers (recipients, equipment, NoPort, Writes, Carries, Fields) |
| The quotient of a lattice by an isotone valuation modulo a convex subgroup | 0.21 | **stated**: `exists_valuationQuotient` |
| The stop lemma over a linearly ordered field | 0.22 | **stated**: `stop_of_fano` (with the abbreviation `Trio` and the predicate `IsFormBasis`) |
| The lattice form of Fano's theorem and its dual, for subgroup lattices closed under halving | ProjectiveConfigurationTheorems §1.4 (addition); 4.11(b) is its case Sub V | **stated** in the supplier's file, through the addition's declarations: `TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving`. Its case 4.11(b) is not statable here (Sub V is hyperfinite). |

The module docstring of `Suggested.lean` names 5.19(b) and 6.20 as not statable and says what they lack. It also says that the general Fano form sits in the supplier's file.

`exists_valuationQuotient` states 0.21(ii), the strict increase of 0.21(iii) read in Λ, and the modularity of L_N. It states them as the existence of a modular lattice `Q` (in the universe of `L`) and a surjective `LatticeHom L Q` with:
- `q a ≤ q b ↔ val a - val (a ⊓ b) ∈ N`;
- `q a = q b ↔ val (a ⊔ b) - val (a ⊓ b) ∈ N`;
- `q a < q b → 0 < val b - val a ∧ val b - val a ∉ N`.

Why this form:
- No lattice structure on `Antisymmetrization` is defined, because doing so would need data whose well-definedness is 0.21(i) itself: sorry'd data otherwise.
- The convex subgroup is an `AddSubgroup Λ` with `(N : Set Λ).OrdConnected`. Tau Ceti's `TauCeti.ConvexSubgroup` is multiplicative only; the README says the two notions agree.
- Following note N01 of REV-DESIGN~2, (V1) and (V2) are hypotheses, and the declaration does not take the name of ContinuousRankLatticesAndFiltrationsPartIII's `IsIsotoneValuation`.

## Review notes applied (REV-DESIGN~2)

- **C01** (needs of 1.1 omit HyperfiniteLengthCategoriesPartIV §2.7, which defines d₁ and tr): applied.
  - §2.7 is added to the 1.1 entry of Layer 1's Dependencies, which the *Needs:* line of 1.1 now points to (see the citation form below).
  - It is also added to the 3.8 entry of Layer 3's Dependencies, since dragFee averages d₁.
  - It is added to the HyperfiniteLengthCategoriesPartIV list under `## Exact supplier contracts`.
  - `design/plan.json` is not edited: the brief allows only the `gaps` change.
- **C02** (Check of 5.18 at a = ∅): applied. It now reads: for b = ∅ and a ≠ ∅ the change is D(X(a), X(∅)) − D(X(a), 0); for a = b = ∅ it is D(X(∅), X(∅)) − D(0, 0) = 0.
- **N01** (proposed name of 0.21 in another roadmap's namespace): applied, as described above.
- **"Not verifiable" item on the section ids of ExtractionOfGaussianFlags, Parts II and III.** All three now have accepted designs on the board. Every id cited here is a heading there:
  - ExtractionOfGaussianFlags §§2.4, 2.5, 2.7, 2.8;
  - ExtractionOfGaussianFlagsPartII §§3.11, 4.15, 5.26;
  - ExtractionOfGaussianFlagsPartIII §§1.1, 1.4, 1.8, 2.9–2.11, 2.15–2.17.

  The Conventions bullet that hedged on those ids ("the groupings … that the scopes … set out", "where one of these roadmaps numbers its section k otherwise …") is reduced to the plain layer map.

## Citation form for board-only suppliers

Status of the suppliers at the time of this package:
- **Board-only** (accepted designs, no content pull request; checked with `roadmaps list`): HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIII.
- **Open pull requests:** ContinuousRankLatticesAndFiltrationsPartIII (#7443) and SamplingFromExpandingNets (#9158).
- **On main:** ProjectiveConfigurationTheorems and CATZeroSpaces.

The design's signed ids on *Needs:* lines gave 115 `UNRESOLVED … no roadmap has that name`. The package uses the form of the ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIII packages:
- each *Needs:* line names the board-only roadmaps without ids ("the sections of X and Y that the Dependencies of this layer list for this section");
- signed ids stay in every layer's `### Dependencies` paragraph, in the routes and in the supplier contracts;
- the open-pull-request and on-main suppliers stay signed on *Needs:* lines.

The new PCT section is cited on the *Needs:* line of 4.11 by its title ("ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem)"). It is cited as `ProjectiveConfigurationTheorems §1.4` in the 4.11 Dependencies, the route, the classification, the Scope and the contracts.

The conversion was done by a scratch script on *Needs:* lines only. Every converted id was already present in the matching Dependencies paragraph of the design, which mirrored the *Needs:* lines. Once these suppliers have content pull requests, the ids should be signed on *Needs:* lines again.

## Supplier additions and the plan's gaps

| gaps slug | realised as | where | id | check |
| --- | --- | --- | --- | --- |
| `lattice-form-of-fano` | unit `additions/lattice-form-of-fano.md` + declaration `additions/lattice-form-of-fano.lean` | ProjectiveConfigurationTheorems, "Layer 1: configuration theorems over a division ring", after §1.3 | 1.4 | see below |
| `valuation-quotient-convex-subgroup` | own section 0.21 (no unit file), with the sentence "This section belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3 (positive valuations and metric lattices), after its §3.3" | this roadmap, Layer 0 | 0.21 | its supplier is still a pull request (#7443), so the statement is stated here |

Checks on the PCT addition:
- `additions.package_problems` gives `[]`, and `apply_package` gives `[]` with ids `{}`, so 1.4 is accepted unchanged.
- §1.4 is the next free id: Layer 1 ends with `### 1.3`, there are no bold labels, and no sentence of PCT names 1.4.
- No other board package or open pull request adds a PCT §1.4. `roadmaps grep` finds no match. The one other open pull request touching ProjectiveConfigurationTheorems (#6810) leaves its README identical to main.
- The PCT `Suggested.lean` with the declaration appended elaborates with 9 `sorry` warnings (its 8 and the new one) and nothing else.

Neither statement is stated already, so `plan.json` keeps both entries:
- Mathlib and Tau Ceti have no Fano inequality for lattices: the grep hits are `Cofan` names and an author's name.
- Neither library has a modular-lattice instance on products (checked in Lean: `inferInstance` for `IsModularLattice (α × β)` fails to synthesize) or a quotient of a lattice by a valuation.
- `roadmaps grep` finds "lattice form of Fano", "Fano inequality" and "arguesian" nowhere.
- ContinuousRankLatticesAndFiltrationsPartIII §3.3 at #7443 is the real case through `SeparationQuotient`, with N = 0.

## What the README could not support; notions moved down

- Nothing in the design was unsupported. No notion was moved down from a later roadmap: every supplier is earlier in the merge order or on main.
- The design's "Downstream consumers" and Scope claimed that VerticalFluxReduction *uses* 0.21. VerticalFluxReduction's design cites it only in "Classification of (d) (a comparison)", and it stands earlier in the merge order. The package says VerticalFluxReduction *compares* its strictification quotient with 0.21 at N = 0. ExtractionOfGaussianFlagsPartV remains the user of 0.21.

## Duplication sweep (by object)

I checked against roadmaps on main, the open roadmap pull requests (`roadmaps grep`), the board packages and the pinned libraries. **No removals.**

What was checked:
- 0.21: Mathlib `Antisymmetrization` has the quotient type but no lattice structure for a custom preorder. Tau Ceti `TauCeti.ConvexSubgroup` and its quotient order are cited, not restated. ContinuousRankLatticesAndFiltrationsPartIII §3.3 is the real case, cited. HyperfiniteLengthCategoriesPartIII §0.21 is the relative-rank laws in Γ, cited.
- 0.22 and 4.13: nothing similar anywhere ("stop lemma" occurs nowhere).
- 4.12(a): modularity of a product proved componentwise. Mathlib lacks the instance (Lean check above), so it stays a step of the route.
- 2.6(a): Mathlib `Equiv.Perm.extendDomain` is cited.
- Everything else is the collection's own or is cited to the HyperfiniteLengthCategories family, SamplingFromExpandingNets and ExtractionOfGaussianFlags I–III, as the design had it.

Ownership against the open pull requests and closest roadmaps:
- I read the scope of the closest roadmaps from the overlaps listing of the tools (SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixing, GlobalAndLocalRegisters, RestrictionSpacesOfStations). None owns boards, marks, Fano inequalities or valuation quotients.
- The marks of SamplingFromExpandingNets §2.12 are a different object and are told apart in the Conventions.
- No declaration of `Suggested.lean` takes a fully qualified name of another roadmap's declaration.

## Adversarial pass

Statements written or changed in this package, and the key statements whose values I recomputed:

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.21 / `exists_valuationQuotient`, degenerate | L empty; N = ⊥ on the chain 0 < 1 with val 0, 1 in ℤ; N = ⊤ | empty Q, every clause vacuous; rel(1, 0) = 1 ∉ ⊥ so Q = L, and q 0 < q 1 gives val 1 − val 0 = 1 > 0, 1 ∉ ⊥; N = ⊤ gives Q a point and no strict pair | holds | none |
| 0.21, the pentagon | N₅ with val 0, 1, 1, 1, 2 at 0, a, c, b, 1; Λ = ℤ, N = 0 | rel(c, a) = 1 − 1 = 0, rel(a, c) = 0, so q a = q c; val(a ⊔ c) − val(a ⊓ c) = 0 ∈ N; Q = the 4-element Boolean lattice, modular, while L is not | holds; "Q modular" has content | none |
| 0.21 needs (V2) | chain 0 < 1, val(0) = 1, val(1) = 0 (modular, decreasing) | rel(0, 1) = 0 ∈ N, rel(1, 0) = −1 ∉ N, so q 0 < q 1, but val 1 − val 0 = −1 < 0 | false without (V2): hypothesis needed | none |
| 0.21 needs (V1) | 2 × 2 Boolean lattice, val 0, 1, 1, 1 at 0, a, b, 1 (monotone; 1 + 0 ≠ 1 + 1) | rel(1, a) = rel(a, 1) = 0 and rel(1, b) = rel(b, 1) = 0 force q a = q 1 = q b, while rel(a, b) = 1 ∉ N contradicts q a ≤ q b | no such Q: hypothesis needed | none |
| 0.21 needs convexity | ℤ, N = 2ℤ (not order-connected: 0, 2 ∈ N, 1 ∉ N), chain with val 0, 1, 2, 3 | c ≼ a (rel 2), a ≼ b (rel 0), not c ≼ b (rel 1): the relation is not transitive, so no order q can satisfy the ≤-clause | false without hN: hypothesis needed | none |
| 0.21(i), (h) of ContinuousRankLatticesAndFiltrationsPartIII §2.1 | general (V1), (V2) | val(a ⊓ b) + val(a′ ⊓ b′) = val((a ⊓ b) ⊔ (a′ ⊓ b′)) + val(a ⊓ a′ ⊓ b ⊓ b′) ≤ val((a ⊔ a′) ⊓ (b ⊔ b′)) + val(a ⊓ a′ ⊓ b ⊓ b′) | holds in every ordered abelian group | none |
| 0.21(iii) read in Λ | q a < q b | rel(a, b) ∈ N, rel(b, a) ∉ N and ≥ 0, so rel(b, a) > every n ∈ N; val b − val a = rel(b, a) − rel(a, b) > 0 and ∉ N | holds | statement added |
| 0.21 convexity rephrased | order-connected vs "0 ≤ x ≤ n ∈ N ⇒ x ∈ N" | a ≤ x ≤ b with a, b ∈ N gives 0 ≤ x − a ≤ b − a ∈ N | equivalent | wording |
| 0.21 Checks | ℝ × ℝ lex, N = 0 × ℝ, val (0, 0), (0, 1), (1, 0); ℤ with 2ℤ; two lines in K² | rel(a, 0) = (0, 1) ∈ N, rel(b, a) = (1, −1) ∉ N; rel(c, a) = 2, rel(a, b) = 0, rel(c, b) = 1; rel(ℓ₁, ℓ₂) = 1 | Checks true | none |
| 0.22 / `stop_of_fano` | the bases of the route | determinants over 𝔽₂: (e₁, e₂₃, e₂) = −1, (e₂, e₁₃, e₃) = −1, (e₃, e₁₂, e₁) = −1, (e₂₃, e₁₃, e₁₂₃) = 1, (e₁₂₃, e₂₃, e₁₃) = 1; thresholds 2·3/10 + 1/20 = 13/20 ≤ 16/20 and 2·1/10 + 1/20 = 5/20 ≤ 6/20 | holds in every linearly ordered field | none |
| 0.22, the three applications of 4.13(a) | X = Φ(e₁₂₃, 8/10), A, B, D = Φ(e₁, l), Φ(e₂, l), Φ(e₃, l) | X ≤ A ⊔ Φ(e₂₃, μ), Φ(e₂₃, μ) ≤ B ⊔ D, A ⊓ (B ⊔ D) ≤ ⊥ by (ind) for (e₁, e₂, e₃); likewise with (e₂, e₃, e₁) and (e₃, e₁, e₂) | each gives the meet ≤ Φ(e_jk, μ) | none |
| 0.22 Check without Fano | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂·w | (xor): x ⊕ y ∈ 𝔽₂x + 𝔽₂y; (ind): for a basis, every nonzero combination is λ∘(x, y, z) with λ ≠ 0 and (x, y, z) bijective, hence ≠ 0; conclusion fails: dim 𝔽₂·e₁₂₃ = 1 | Check true | none |
| 0.22 Check of models (new) | subspaces of ℚ^256, Φ(w, t) = ℚu_w for t < 1/4, 0 for t ≥ 1/4, the u_w independent | (xor) needs t ≥ 2s + 1/20 ≥ 1/4, where the left side is 0; a basis has three distinct forms (x = y allows at most 4 values), so (ind) holds; Φ(e₁, 1/10) ≠ 0; Fano holds over ℚ by PCT §1.4 | hypotheses consistent with Φ ≠ ⊥ | replaces the "trivial family" Check, which tested nothing |
| PCT §1.4 / `fano_le_of_halving`, degenerate | 𝓛 = ∅; 𝓛 = {0}; M = ℤ/3, 𝓛 = {0, M}, X = A = M, B = D = 0 | vacuous; 0 ⊆ 0; left M, right 0 + M + M = M | holds | none |
| PCT §1.4, both routes | first and second inclusions | (x − a) + (x − b) + (x − d) = 3x − x = 2x; y = 2x − a − b − d = w + z − a = v + z − b = v + w − d | both hold given halving | none |
| PCT §1.4 Checks | ℤ³ and 𝔽₂³ with the coordinate lines and X = ℤ(1, 1, 1); 𝔽₂³ and ℚ³ with the coordinate planes and X = {x₁ + x₂ + x₃ = 0} | the meets are spanned by (0, 1, 1), (1, 0, 1), (1, 1, 0) (determinant 2, even-sum vectors), 2·(1, 1, 1) in, (1, 1, 1) out; over 𝔽₂ the sums {x₂ = x₃}, {x₁ = x₃}, {x₁ = x₂} meet in 𝔽₂(1, 1, 1) ⊄ X (1 + 1 + 1 = 1); over ℚ they meet in 0 | Checks true | none |
| PCT §1.4 examples | odd-order group of order n; ring with 2 a unit | ((n + 1)/2)·2x = (n + 1)x = x; 2⁻¹·(2x) = x | halving holds | none |
| 4.11(b) with PCT §1.4 | 𝓛 = the subgroups given by Sub V | closed under ∩ and + (HyperfiniteLengthCategoriesPartIII §3.9(b)) and under halving (4.11(a)) | hypotheses supplied | citation now §1.4 |
| 5.18 Check (C02) | a = b = ∅; b = ∅, a ≠ ∅ | D(reset ∅, reset ∅) = D(0, 0) = 0 = D(X(∅), X(∅)); D(X(a), X(∅)) − D(X(a), 0) | true as reworded | C02 |
| Summary, NoPort | ExtractionOfGaussianFlags §2.5(c) | dim O = 1, id + id injective, a clock c at G with q ledgerD-moderate and v(ledgerD) ≼_q 1 for which Port(c, O) fails | agrees | reworded |
| 2.2(c), last two identities | one atom: (u, r) = (1, 1/2), (0.2, 0.5), (−2, 1), (0, −1); and (3, 1), (1, 1) | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); 0.49 + 0.09 = 0.58 = 2(0.04 + 0.25); 1 + 9 = 10 = 2(4 + 1); 1 + 1 = 2 = 2(0 + 1); 9 ≤ 2·4 + 2; 1 ≤ 0 + 2 | hold, r of either sign | none |
| 2.2(d) | sizes | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 as 2^60·Slack_700000001 ≤ β² (S2) | holds | none |
| 2.3 | quarter bound | 4^10 = 1048576 ≥ 10^6; n < 4 gives flex(0) = 0 | holds | none |
| 2.4(c) constant | c₀ = 8·(4·10^6)² | 1.28·10^14, √c₀ ≈ 1.131·10^7 ≤ β | holds | none |
| 3.8 Check | Ridge(water, 509999960) and (water, 509999990) | Q_509999962 water-moderate; Q_509999992 not | Check true | none |
| 4.12 Check, join bound | X = Y = const_(3/8), t = 3/4, s = 3/8 and 1/2 | cut of X + Y at 3/4 is ⊤; at s = 1/2 both cuts are ⊥, Lk(⊤, ⊥) = 1 | 2s ≤ t needed | none |
| 4.14 thresholds | xor chain; (ind) | 9·strip = 0.009 ≤ 1/20; 1/10 − strip − 3·strip = 0.096 ≥ 0.001 | hold | none |
| 5.15(a) constants | plus and minus sides | (strip − grain)² ≈ 10^(−6) ≥ 10^(−8); (10^(−4) − grain − 10^(−6))² ≈ 9.6·10^(−9) ≥ 10^(−10) | hold | none |
| 6.20 route | OAI26lib Fields.lean, `Equipped.fields` | its term is ⟨coarse, fine.le, produces (gossip on the stack V of itself), writes, carries⟩, the five fields of Fields in the order of 6.20 | agrees | none |

Context check for the Lean statements:
- Each declaration carries all its binders in its own signature. There are no section `variable`s; only the universe names are declared.
- I put `#check @exists_valuationQuotient`, `#check @stop_of_fano`, `#check @IsFormBasis` and `#print Trio` in one scratch file and compared the elaborated types with the README. They match 0.21(ii)–(iii) and 0.22: every hypothesis is present, `Q : Type u` sits in `L`'s universe, and `Φ : (Trio → Bool) → K → L`. Nothing changed.
- The same comparison for `fano_le_of_halving` matches the §1.4 unit.

## Elaboration

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartIV/Suggested.lean`, run from the content checkout, gives exactly **2** warnings, both "declaration uses `sorry`" (lines 68 and 96). There are no other messages, and the exit status is 0.

The imports are the five modules `#min_imports` printed: `Mathlib.Algebra.Field.Defs`, `Mathlib.Algebra.Group.Subgroup.Defs`, `Mathlib.Algebra.Order.Ring.Defs`, `Mathlib.Order.Hom.Lattice` and `Mathlib.Order.ModularLattice`, as `public import` lines under `module`. There is no `set_option` and no sorry'd data. Of the definitions, the abbreviation `Trio` and the predicate `IsFormBasis` both have real bodies.

The PCT addition was checked as above (9 `sorry` warnings, nothing else). All 23 library names the README backticks resolve at the pins (one scratch file of `#check @…`, no errors).

## Dependency check

```
depcheck: 153 roadmaps, 803 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 7d94085116c3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (simulated)

I simulated the full gate on a scratch `--shared` clone of the content checkout at 7d94085, with `origin/main` set to that commit. The clone held this folder and the PCT README and `Suggested.lean` with §1.4 applied.

```
gate ExtractionOfGaussianFlagsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Citations

`roadmaps resolve` on the package README, against main d55cfc7 and 534 open heads, lists only the eight board-only suppliers (HyperfiniteLengthCategories, Parts II, III, IV, VI; ExtractionOfGaussianFlags, Parts II, III), each "no roadmap … on main or in an open pull request". These are not defects.

Every id cited of those eight is a heading of their accepted board designs, checked by a scratch script over all "Roadmap §…" citations, so the edges resolve once they are content pull requests. The clauses used were checked by REV-DESIGN~2. I re-read these against the designs:
- HyperfiniteLengthCategoriesPartIII §0.21 (the laws of ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1(a)–(b) and 3.2 in Γ) and §2.7 (the leakage D);
- HyperfiniteLengthCategoriesPartIV §2.7 (tr, over, d₁);
- ExtractionOfGaussianFlags §2.5(c) (NoPort).

ContinuousRankLatticesAndFiltrationsPartIII §§2.1(b)–(d), (h), 3.1, 3.2 and 3.3 were re-read at #7443 (head 941929c). ProjectiveConfigurationTheorems §1.3 is on main. No open pull request drops an id this README cites, and no id is defined only by an open revision (the overlaps listing of the tools).

## Sources

- No new source. The References keep OAI26TSF (the manuscript) and OAI26lib (its formal library); both come from the same machine-written collection.
- The classical facts the README uses are cited to roadmaps or libraries that carry their own literature:
  - the CN inequality, through CATZeroSpaces §1.1 and HyperfiniteLengthCategoriesPartVI §4.13(b);
  - Fano's theorem on diagonal points, ProjectiveConfigurationTheorems §1.3 (Schultz, Hartshorne);
  - isotone and positive valuations and modularity, ContinuousRankLatticesAndFiltrationsPartIII §§2.1–3.3 (Loc10);
  - convex subgroups and the ordered quotient, Tau Ceti.
- Statements I take to be new with this collection:
  - the boards, the contest and zoom, grids and dragged families, the bundle theorem;
  - the grading bill of shifted bins, nests and floats, the grounding theorem;
  - marks, hits and Quiet, piers and the pivot theorem;
  - sides, rolls, docks, the reset and locating;
  - Produces (5.19(b)) and the first half (6.20);
  - the general forms 0.21 and 0.22 and the lattice form of Fano's theorem (PCT §1.4), whose routes are written out.

## Filed text

| filed section | where in the roadmap | verdict |
| --- | --- | --- |
| Scope | Summary, How to read the build, Conventions (numbering table) | reworded; "§20 … Part I §7(f)" follows to ExtractionOfGaussianFlags §2.7(f), "Part III §17(c)" to ExtractionOfGaussianFlagsPartIII §2.17(c) (the ids those texts carry now) |
| Statuses | Conventions, "Sources and statuses"; *Status:* T1 on every section | same status (T1; proved in the collection's Lean development at the locators); the two additions with their own routes |
| Owned elsewhere; notation | Conventions (standing data, mean squares, smallness, notation, words with other meanings); Scope and ownership; supplier contracts | reworded; citations follow to the current ids (HyperfiniteLengthCategoriesPartII §14 → §5.14, Part I §§4, 5, 7 → ExtractionOfGaussianFlags §§2.4, 2.5, 2.7, Part II §15(c) → ExtractionOfGaussianFlagsPartII §4.15(c), Part III §§1, 4, 8–11, 15–17 → ExtractionOfGaussianFlagsPartIII §§1.1, 1.4, 1.8, 2.9–2.11, 2.15–2.17); lk for HyperfiniteLengthCategoriesPartIII's D as filed |
| Sizes, (S1)–(S3) | Conventions, Sizes | reworded |
| §1 | 1.1 | reworded |
| §2 | 2.2 | reworded |
| §3 | 2.3 | reworded |
| §4 | 2.4 | reworded (gain, mass, C written κ, ϖ, c₀) |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded; (b) as filed (single σ), the repair of the first design round |
| §7 | 2.7 | reworded |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded |
| §11, the addition to ProjectiveConfigurationTheorems | ProjectiveConfigurationTheorems §1.4 (unit `additions/lattice-form-of-fano.md`, declaration `fano_le_of_halving`) | moved, as filed: to that roadmap, after §1.3; statement, examples, route and Checks carried |
| §12 | 4.12 | reworded (Fish.loss written Lk) |
| §12, the addition to ContinuousRankLatticesAndFiltrationsPartIII | 0.21 | moved: stated in this roadmap because that roadmap is still a pull request, with the sentence saying it belongs in its Layer 3 after §3.3; (i)–(iii) as filed |
| §13 | 4.13 (and 0.22, the general form of (b)) | reworded; the filed (b) stays 4.13(b), said to follow from 0.22 |
| §14 | 4.14 | reworded (pair written duo) |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded |
| §17 | 5.17 | reworded |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded |
| §20 | 6.20 | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded: the three arithmetic end goals, the refinement step, the extraction theorem of ExtractionOfGaussianFlags proved in ExtractionOfGaussianFlagsPartVI |

No filed statement is dropped, weakened or replaced. No row is `corrected` (no earlier repair corrected a filed statement) and none is `NOT CARRIED`.

## Beyond the filed text

- 0.22, the stop lemma over any linearly ordered field (the filed §13(b) is its case ℝˢ, kept as 4.13(b)).
- The Lean statements `exists_valuationQuotient` and `stop_of_fano`, with `Trio` and `IsFormBasis`. 0.21(iii) is also read in Λ in the README: q(a) < q(b) makes val(b) − val(a) positive and outside N.
- The order-connected description of a convex subgroup.
- The Checks and worked examples of the design, and the conventions with witnesses. The 0.22 Check "the hypotheses have models with Φ ≠ ⊥" replaces the design's "trivial family" Check, which every Φ passes.
- The comparisons with OAI26TSF §13.2 and §13.2.5, the Downstream consumers list, and the supplier contracts.
- The PCT §1.4 Check comparing with the diagonal points of 1.3, and the ℚ reading of the dual Check.

## Doubts about the filed text

- None about the mathematics: every statement I recomputed holds as filed.
- The filed status "proved in the collection's Lean development" rests on OAI26lib at commit 25d68c0. In this lane I opened only the manifest's cached file of that development, `lean/OAI/NumberTheory/EllipticRank/XTR/Fields.lean`, whose `Equipped.fields` is a closed term assembling 6.20 as the route says. The other files (Reef/…) were read by the design review at the same commit and not fetched again here. The statuses stay as filed.
