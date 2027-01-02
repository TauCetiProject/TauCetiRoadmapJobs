# Repair report: FIX-PKG-EllipticCurveTorsorPointsPartIV~2

One review: REV-PKG-EllipticCurveTorsorPointsPartIV (two findings, no small corrections, no format notes). Its section "For the human reviewers" (scope of the added headline 5.21(c)) lists no finding and changes nothing here.

## F01 (P1) — applied

Old: LocalDifferentsThroughEmbeddingsPartIII §§1.1, 1.5, 1.7, 2.8 cited as a supplier, though it is only a filed board target. New: Layer 0 states them (0.23 representative pads, PadIso, approximation; 0.24 equivariant functions, approximation of sections; 0.25 small spanning integers, Siegel's lemma with congruences), 1.8 states monotonicity and covering with T1 routes; "belongs with" sentences; every citation repointed.

Verification. The finding is right.
- Board issue #45885 (LocalDifferentsThroughEmbeddingsPartIII, last updated 2026-12-26) is a filed target. It has no triage, design, package or pull request.
- The board's origin/main has no folder `packages/LocalDifferentsThroughEmbeddingsPartIII`, and no open board pull request carries it.
- It is absent from `merge-order/ORDER.txt`, locally and on origin/main.
- The brief allows a supplier addition only to a roadmap on main. LocalDifferentsThroughEmbeddings itself is in content pull request #9539, not on main. So the statements are stated here, each with a sentence saying where it belongs (the precedent of the EllipticCurveTorsorPointsPartV package, board PR #47711, for other material of the same target).

What is stated, and from where:

| new text | statement | filed source (LocalDifferentsThroughEmbeddingsPartIII, issue #45885) | collection |
| --- | --- | --- | --- |
| 0.23(a) | representative pads over K, one for each absolute value; correspondence with the primes of O_K above p (argued here) | §1(a) | SF/Adelic/CRT.lean (padV, IsRep, exists_rep, IsRep.unique) |
| 0.23(b) | PadIso, inverse, PadIso(e∘g, e, g), transport of padQ e and of K ⊔ padQ e, transport to a representative | §1(d) | SF/Pad/Iso.lean (PadIso … toRep) |
| 0.23(c) | approximation at finitely many places with archimedean cost adelicCost K + Σ n_p log p | §1(b)–(c) | SF/Adelic/CRT.lean (adelic_target), Modulus.lean |
| 0.24(a)–(b) | equivariance for any map act, conjugates, closure laws, conj_g over g(K), coordinates in an equivariant basis | §5(a)–(b) | SF/Adelic/{Sections, Conjugate, Covariant}.lean |
| 0.24(c) | approximation of sections, the three bounds with weight ξ and bound ε, factor exp(log dim D + adelicCost K + Σ n_p log p) | §5(c) | SF/Adelic/Sections.lean (section_target) |
| 0.25(a) | algebraic integers with every \|σ(z)\| ≤ exp(adelicCost K + 1) span K | §2(a)–(b) | SF/Adelic/Small.lean (round_integer, small_span) |
| 0.25(b)–(d) | integral approximation at the representative pads, collision, Siegel's lemma with congruences (k·#ι < μ·#Λ, house ≤ exp(μ log p + adelicCost K + 1 + log[K : ℚ] + log 2)) | §7(a), (b), (d) (the box of §7(c) inside the route) | SF/Adelic/Entropy.lean (approx_int, local_collision, coefficient_box, local_samples) |
| 1.8(a)–(b) | Often: monotonicity and the covering criterion, now with routes | §8(a)–(b) | SF/Seed/Often.lean (Often.imp, Often.mono, often_cover), Often in SF/Twist/Approx.lean |

I read every statement against the extractions of those files at commit 25d68c0. The file line is the extraction line minus 4. Witnesses:
- `adelic_target`: OAI26lib file of SF/Adelic/CRT.lean, extraction lines 51–58.
- `section_target`: SF/Adelic/Sections.lean, lines 103–118.
- `local_samples`: SF/Adelic/Entropy.lean, lines 134–143.
- `small_span`: SF/Adelic/Small.lean, lines 40–41.
- `often_cover`: SF/Seed/Often.lean, lines 51–56.
- `PadIso` and `toRep`: SF/Pad/Iso.lean, lines 28–29 and 68–71.

The repair supports the three uses the finding names:
- 1.4(d): 0.24(c) with D = Sects(1, J) (dimension J), n_p = 3 and ε = e^H gives the archimedean cost log J + adelicCost K + Σ 3·log p + H.
- 3.11(b): 0.25(d) with #ι·k conditions, exponent k, μ and #Λ = d asks the strict count k·(#ι·k) < μ·d and gives the house bound of 3.11(b).
- 1.8(b): the covering criterion is stated with its hypotheses unchanged: invariance under the fixer of K, ι finite and nonempty, and the count.

The pattern was repaired at every occurrence. Citations of LocalDifferentsThroughEmbeddingsPartIII were replaced by own ids in:
- the Summary's sentence on how the roadmap sits in Tau Ceti, and the guide to the layers (a Layer 0 line);
- the Conventions: the family table loses the row of LocalDifferentsThroughEmbeddingsPartIII; Fields and pads; Sections; Class arguments and deep terms; the table of words with other meanings; Statuses and sources; One meaning per letter;
- the routes of 1.3, 1.4, 1.6, 2.9, 3.11, 3.12, 4.16 and 4.17, and the status of 3.11(b);
- the needs lines of 1.1–1.4, 1.6–1.8, 2.9, 3.11, 3.12, 4.16 and 4.17, and the Dependencies paragraphs of Layers 1–4;
- Scope and ownership, where the bullet of LocalDifferentsThroughEmbeddingsPartIII is replaced by a "belongs with" sentence and a bullet for PressureLawsAndTaggedPacketsPartIII;
- Exact supplier contracts: the section of LocalDifferentsThroughEmbeddingsPartIII is removed; a section for PressureLawsAndTaggedPacketsPartIII is added; the LocalDifferentsThroughEmbeddings list is extended; Mathlib gains four declarations;
- References and `sources.toml`: the OAI26lib locator names the Adelic files, Pad/Iso and Often; `cited_for` gains 0.23–0.25.

0.23 was added to the needs of 1.1, 1.2, 2.9, 3.12, 4.16 and 4.17, where PadIso or representative pads occur, and 0.24 to those of 1.7, 3.12 and 4.17, where the closure laws of equivariance or the approximation of sections are used.

New supplier inputs. The new routes also rest on these suppliers:
- PressureLawsAndTaggedPacketsPartIII §3.6(c), the integral form of weak approximation. That roadmap is in content PR #8415 and earlier in the merge order. Its filed numbering "§6(c)" is LocalDifferentsThroughEmbeddingsPartIII's own citation of it.
- LocalDifferentsThroughEmbeddings §§1.1(a), 1.2(a)–(b), 2.3(d), (f), 3.5(b), (d)–(e), 3.7(a)–(c), 3.8(b), (f), 3.9(b) and 4.11(c). All checked at content PR #9539.
- Mathlib `NumberField.Embeddings.card`, `NumberField.RingOfIntegers.basis`, `NumberField.RingOfIntegers.rank`, `Fintype.exists_ne_map_eq_of_card_lt` and `exists_linearIndependent`, all opened at the pin.

The ids 0.23–0.25 take the minor ids after the family's §22, so that "§n" in the family's numbering stays unambiguous; the Numbering convention says so. `design/plan.json` is unchanged: its `gaps` list is empty, and the brief adds no entry at this stage. `additions.json` stays `{"additions": []}`: no supplier on main owns these statements.

## F02 (P2) — not actionable in this package: the circuit closes through EllipticCurveTorsorPointsPartIII's design, which applies SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8, and through that roadmap's triage, which assigns the general theorem back to EllipticCurveTorsorPointsPartIII; neither text is in this package, and no edit of this package removes the circuit

Verification:
- **EllipticCurveTorsorPointsPartIII.** At board PR #47505, head 6ffc722, its design's §2.10(b) route applies SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(b), and its needs line lists "SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8". The review is right on this point.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII.** Its triage (`packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/target.md`, board origin/main) cites "EllipticCurveTorsorPointsPartIII 2.10a" for the span and discriminant of the field of a point. Its consolidation paragraph assigns that general form to EllipticCurveTorsorPointsPartIII. These two edges alone already form a circuit of two roadmaps, EllipticCurveTorsorPointsPartIII ⇄ SmallSectionsOnAmbientAbelianVarietiesPartIII, which does not pass through this roadmap.
- **The filed text of SmallSectionsOnAmbientAbelianVarietiesPartIII.** The board's `filed.md` copy cites "EllipticCurveTorsorPointsPartIV §8(b)" in its §9(d). The current body of board issue #42741 (updated 2026-12-26) cites "LocalDifferentsThroughEmbeddingsPartIII §8(b)" there instead, and names no EllipticCurveTorsorPoints part. The review's statement that the filed text carries the edge holds only for the older copy. The triage brief still maps it to this roadmap's 1.8(b), which now states that criterion.
- **This roadmap's edges.** It cites EllipticCurveTorsorPointsPartIII §2.10(b), the elliptic root-discriminant statement. That statement is EllipticCurveTorsorPointsPartIII's own, whoever owns the general theorem, and it is filed. Section by section, nothing here closes a circuit. The only section another roadmap of the circuit takes from here is 1.8, which needs only EllipticCurveTorsorPoints §3.13, LocalDifferentsThroughEmbeddings §§1.2 and 4.11 and Mathlib. The sections that use EllipticCurveTorsorPointsPartIII §2.10 are 2.10 and 4.17, downstream of 1.8.

Why no edit here settles it:
- Re-pointing to SmallSectionsOnAmbientAbelianVarietiesPartIII would keep the circuit, as the review says.
- Restating EllipticCurveTorsorPointsPartIII §2.10(b) here would duplicate a filed supplier's statement. It would also leave the edge EllipticCurveTorsorPointsPartIII → this roadmap, which §§2.1–2.9 and 3.11 carry anyway.
- Dropping this roadmap's supply of 1.8(b) is not this package's decision: SmallSectionsOnAmbientAbelianVarietiesPartIII chooses its suppliers.

The review's own repair is to keep the general span/discriminant theorem in EllipticCurveTorsorPointsPartIII, as the triage of SmallSectionsOnAmbientAbelianVarietiesPartIII requests, and have that roadmap cite it. It edits EllipticCurveTorsorPointsPartIII's design and the future design of SmallSectionsOnAmbientAbelianVarietiesPartIII, both outside this folder. The numerical bound used here is unchanged either way.

## Checks

- `lake env lean packages/EllipticCurveTorsorPointsPartIV/Suggested.lean`, run from the content checkout: exit 0, no output. `Suggested.lean` is unchanged: no declarations, so there is no `#check` comparison to make, and the new sections are tools, not headlines.
- Dependency check: `depcheck: 177 roadmaps, 1059 edges, 0 problem(s)`, exit 0. No UPWARD, CYCLE or moved line.
- Section check, exit 0:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 6b15a733f7ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Full gate, on a shared scratch clone of content with the three files committed: all counters 0, `OK`, including depcheck, gaps, readme-ids-missing, layer-ids, target-ids, section-needs and section-check.
- `sources check sources.toml`: 0 problem(s). `signs README.md --own EllipticCurveTorsorPointsPartIV`: 0 problem(s).
- No source was fetched, and no `needs-references.toml` was written: the collection's files were already in the cache.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23(a) representatives | ℚ(i) at 2, 3, 5; ℚ at any p | representative pads 1, 1, 2 against 2 ring maps each; ℚ: 1 | one per prime above p | none |
| 0.23(c), one pad per ring map (wrong variant) | ℚ(i), p = 3, targets i and −i, n_3 = 1 | needs \|e(2i)\| ≤ 1/3; actual \|2i\| = 1 | variant fails; Check added | Check |
| 0.23(c) degree of Δ | [K : ℚ] = 2, S = {5}, n_5 = 1 | (2(A + log 5) − 2·log 5)/2 = A = adelicCost K | equality allowed by statement 1 | none |
| 0.23(c) via LocalDifferentsThroughEmbeddings §3.8(f) | ℚ; ℚ(i) | 100 ≥ log 2 ≈ 0.693; 287.37 ≥ 3·log 2 ≈ 2.079 | cost threshold met | none |
| 0.23(c) S = ∅ | any K | z = 0 meets all three bounds | consistent | none |
| 0.24(a) | trivial action on a point | constant ζ equivariant over K iff g(ζ) = ζ for all g fixing K iff ζ ∈ K | no multiplicativity needed for the iff | none |
| 0.24(b) wrong basis | constant √2 over ℚ | 1 = (1/√2)·√2, coordinate 1/√2 ∉ ℚ | equivariant basis needed; Check | Check |
| 0.24(c) dim D = 0, 1, J | 0; 1; J | factors exp(A + Σ), exp(A + Σ), J·exp(A + Σ) = exp(log J + A + Σ) | matches 1.4(d) | none |
| 0.25(a) induction | N = 0, 0 → 1, 3 | 2.5 ≤ e ≈ 2.718; (10+0)/4 = 2.5 ≤ 2.5; 13/4 = 3.25 ≤ 4 | holds | none |
| 0.25(b) | ℚ, p = 2, target 1/3, ε = 1/8 | z = 3: \|8/3\|₂ = 1/8 (not < 1/8); z = 11: \|32/3\|₂ = 1/32 < 1/8 | strict bound attainable | none |
| 0.25(c) strict count | ℚ, p = 2, k = 1, Ξ = {0, 1} | #Ξ = 2 = 2^1; \|0 − 1\| = 1 > 1/2 | strictness needed; Check | Check |
| 0.25(d) instance | ℚ, p = 2, k = 3, μ = 4 | 16 > 8 classes; z = ±8, \|z\|₂ = 1/8, 8 ≤ 32·e^101 | holds; Check | Check |
| 0.25(d) at equality | ℚ, p = 2, k = μ = 4 | 16 values in 16 classes, all distinct: the box gives nothing | hypothesis k·#ι < μ·#Λ used | none |
| 0.25(d) degenerate | Λ = ∅ or μ = 0 | k·#ι < 0 impossible | vacuous | none |
| 3.11(b) via 0.25(d) | k = 2, #ι = 2, μ = 3, d = 3 | 2·(2·2) = 8 < 9 | applies; house bound identical | none |
| 1.8(a) enlargement | ℚ(i) at 5 → ℚ(i, √2) | #s′ = 2·1 = 2 = (1/2)·4 | fraction kept; Check | Check |
| 1.8(b) ι empty | φ false, θ > 0 | hypothesis 0 ≤ 0 holds; Often needs θ·[K : ℚ] ≤ 0 | ι nonempty needed; Check | Check |
| 1.8(b) ι = {1}, g = 1, θ = 1 | φ true at every pad | s = all [K : ℚ] ring maps | holds | none |
| 4.17 via 0.24(c) | Sects(M, 1) | log dim = log M² = 2·log M | matches the written cost | none |

Context: `Suggested.lean` has no declaration, so no `variable` block applies. The README's generality is the collection's: any map act in 0.24, any finite S in 0.23(c) and 0.24(c), any finite index sets in 0.25.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | LocalDifferentsThroughEmbeddings §§1.2, 2.3, 3.5, 3.7, 3.8, 3.9 | content PR #9539 | yes: 1.2(b) pads restrict onto ring maps; 2.3(d) transport, padMap; 2.3(f) density; 3.5(b), (e) psum, count; 3.7(a)–(b) divisors; 3.8(b) statement 1, (f), (g); 3.9(b) | |
| 0.24 | LocalDifferentsThroughEmbeddings §1.1 | content PR #9539 | yes: (a) extension of embeddings, (d) fixed fields | |
| 0.25 | LocalDifferentsThroughEmbeddings §§2.3, 3.5, 3.7, 3.8 | content PR #9539 | yes: density; integrality, \|p\| = 1/p; arch and covering; approximation | |
| 0.25 | PressureLawsAndTaggedPacketsPartIII §3.6 | content PR #8415, head 2c122f3 | yes: (c) the integral form of weak approximation | earlier in the merge order |
| 1.8 | LocalDifferentsThroughEmbeddings §§1.2, 4.11 | content PR #9539 | yes: 1.2(a)–(b); 4.11(c) [K′ : K] extensions and averages | |
| 1.8 | EllipticCurveTorsorPoints §3.13 | board package PR #47660 | yes: (c) Often | unchanged |

## Ownership against open work

I searched for representative pads, PadIso, approximation of sections, Siegel's lemma with congruences, fractions of embeddings and the covering criterion:
- with `roadmaps grep` over main and the open roadmap pull-request heads: only unrelated covering criteria (Riemannian, étale);
- in the board packages' READMEs, designs and triage briefs: only triage briefs that assign them to LocalDifferentsThroughEmbeddingsPartIII, and this roadmap's design.

No other owner states them. No declaration of `Suggested.lean` exists, so no name can collide.

## For the maintainer

- **EllipticCurveTorsorPointsPartIII's design** (#47505, head 6ffc722) cites LocalDifferentsThroughEmbeddingsPartIII §§1.1, 1.2, 1.4, 1.5 and 1.6 as well. Its package will meet the same rule. EllipticCurveTorsorPointsPartIII is earlier than this roadmap. If its package states representative pads, PadIso or equivariant functions, this roadmap's 0.23(a)–(b) and 0.24(a)–(b) should then cite it, and those parts leave here.
- **F02** needs a decision on the owner of the general span/discriminant theorem, between EllipticCurveTorsorPointsPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII.
- **Ids other roadmaps cite.** None changed. EllipticCurveTorsorPointsPartV cites §1.8(a) and §5.21, AbelianTorsorPointsPartVI cites §8 (1.8), and the triage of SmallSectionsOnAmbientAbelianVarietiesPartIII cites 1.8(b); all keep their ids. The new ids are 0.23–0.25.

## Filed text

| filed section | in the roadmap | status |
| --- | --- | --- |
| Preamble: notation (representative pads, PadIso, equivariance, Often from LocalDifferentsThroughEmbeddingsPartIII §§1(a), 1(d), 5(a), 8) | Conventions; 0.23, 0.24, 1.8 | corrected: F01 (cited to 0.23–0.24 and 1.8, owner named in "belongs with" sentences) |
| Preamble: class arguments and deep terms (routes through LocalDifferentsThroughEmbeddingsPartIII §§5(c), 7(d)) | Conventions | corrected: F01 (0.23(c), 0.24(c), 0.25(a), (d)) |
| §4 | 1.4 | corrected: F01 (citations of LocalDifferentsThroughEmbeddingsPartIII §§1, 5 → 0.23, 0.24; statements unchanged) |
| §6 | 1.6 | corrected: F01 (§§1(d), 5 → 0.23(b), 0.24(a)) |
| §8 | 1.8 | corrected: F01 (filed "use LocalDifferentsThroughEmbeddingsPartIII §8 … Status: (a), (b) cited" → the same statements stated here, T1, proved in the collection) |
| §9 | 2.9 | corrected: F01 (§§1(d), 8(b) → 0.23(b), 1.8(b)) |
| §11 | 3.11 | corrected: F01 (§§1(d), 5(a)–(b), 7(d) → 0.23(b), 0.24(b), 0.25(d); status "(b) T1 given the addition used in LocalDifferentsThroughEmbeddingsPartIII §7(d)" → "(b) T1, through Siegel's lemma with congruences (0.25(d))") |
| §12 | 3.12 | corrected: F01 (§5 → 0.24(a)) |
| §16 | 4.16 | corrected: F01 (§1(d) → 0.23(b)) |
| §17 | 4.17 | corrected: F01 (§§1, 5 → 0.23, 0.24) |

No other filed section was touched.

## Beyond the filed text

Layer 0, with these parts:
- 0.23, representative pads, isometries of pads and approximation at finitely many places, with the correspondence of representative pads with the primes of O_K (argued here);
- 0.24, equivariant functions and the approximation of sections;
- 0.25, small spanning integers, integral approximation, collision and Siegel's lemma with congruences.

These are the filed text of LocalDifferentsThroughEmbeddingsPartIII §§1, 2, 5, 7, restated with their routes, Checks and a layer guide line. Also beyond it:
- the routes of 1.8(a)–(b) and its two new Checks;
- PressureLawsAndTaggedPacketsPartIII §3.6(c) as a supplier;
- the Mathlib declarations listed above;
- the OAI26lib locator and `cited_for` entries for the Adelic files, Pad/Iso and Often.

## Doubts about the filed text

None new. All the statements moved down hold at the generality the collection proves them in, checked against its files.
