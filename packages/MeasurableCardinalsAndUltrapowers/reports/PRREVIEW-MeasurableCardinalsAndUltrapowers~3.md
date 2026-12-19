# Review of MeasurableCardinalsAndUltrapowers (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `7bd4391`. I checked every changed passage by computation: §1.1, the attribution in §1.4, §2.1, the Check of §2.2, §4.1, the new paragraph of §4.2, §4.3, §5.1, the rewritten route of §5.2 and §6.3. I also checked their citations of TransitiveModelsAndAbsoluteness at `main` and at this head. Each correction makes a false statement true: §4.1 at `θ = 1`, §4.1 past the ordinals of a set model, §2.1's set equality and §6.3's improper filter. The new route for the last item of §5.2 is sound. There are no findings. There are three small corrections and two format notes, none blocking; two of the remarks concern untouched text. The cited sources could not be read legally, so a human may want to confirm a copy of Kanamori–Magidor (last section).

## C01 — The description names only the four blocking corrections for this folder, and leaves out a new statement, a rewritten route and two dropped credits

A reader of the description expects only corrections in this folder. The description's sentence for it reads "4.1 false for an iteration of length 1 and for set-sized models past their ordinals; 6.3 missing "proper"; a false equality in 2.1". The head also does four other things:

- it adds a statement to §4.2, the representation of the iterates when `U` is not normal (README lines 556–560);
- it rewrites the route to the last item of §5.2, so that it no longer uses TransitiveModelsAndAbsoluteness §§5.2–5.4;
- it rewords the last item of §1.1 so that it no longer cites §1.2;
- it drops two attributions: to Silver in §1.4 and to the proof of Galvin and Prikry in §5.1.

A sentence would cover these: "Also: §4.2 states the representation for a non-normal `U`; the route to the last item of §5.2 is proved from TransitiveModelsAndAbsoluteness §5.1 alone; §1.1 no longer cites §1.2; the attributions to Silver (§1.4) and to Galvin and Prikry (§5.1) are removed."

## C02 — The new non-normal representation in §4.2 has no locator of its own

The section's locators are introduced for the normal case (the section opens "Assume `U` is normal"). So a reader cannot tell which source states the form with `d_α`, the class of the identity in the ultrapower of `M_α` by `U_α`. That is the paragraph at README lines 556–560.

The statement is true. The proof is an induction on `β` as for the first item, using three facts:

- `κ_α ≤ d_α`, because `U_α` contains no bounded set;
- `d_α < j_{α,α+1} κ_α = κ_{α+1}`;
- `j_{α+1,β}` fixes `d_α`, because its critical point is `κ_{α+1}`.

Give a locator for the non-normal form, or add that one-line route.

## C03 — Untouched text: `Suggested.lean`, line 160: the ultrapower embedding `embedding` is a `def` whose body is `sorry`

This is data whose value is unspecified, and the theorems at lines 162–198 that mention it inherit that. One repair keeps every statement:

- define the underlying map with a real body, `fun x ↦ ⟨mk U fun _ ↦ x, Set.mem_range_self _⟩`;
- state as a theorem that some `e : ZFSet ↪ₑ[Language.set] ultrapowerClass U` has `(e x : ZFSet) = mk U fun _ ↦ x`;
- state `exists_embedding_ne_iff` and `embedding_measure` through `mk U fun _ ↦ x`.

This is not part of the change, so it belongs in a separate pull request.

## N01 — Two items the change now uses are missing from the lists of what the sections use

- The rewritten Check of §2.2 (lines 316–318) uses the map of §1.1, which the `*Needs:*` line of §2.2 (lines 310–311) does not list. Adding §1.1 there creates no cycle.
- The corrected §6.3 (lines 797–799) uses Mathlib's `Filter.cardinalGenerate` and `Filter.NeBot`, which neither its `*Needs:*` line (line 807) nor the `From Mathlib` contracts (lines 859–860) name.

## N02 — Untouched text: `Suggested.lean`, line 5, imports `TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested`

That is another roadmap's module, and roadmap files import only Mathlib and individual `TauCeti.*` modules. This is for a separate pull request.

## Questions for the author

- Kanamori–Magidor §6 (p. 127) and §17 (p. 201) are the sources for the two attributions that were removed. Do those pages credit Silver and Galvin–Prikry? If they do, the credits would stay. I could not read the text legally (see below).

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.1 last item (new) | `U` nonprincipal on `ℕ`; `U` countably complete nonprincipal on `I` | On `ℕ`: completeness `ℵ₀`, excluded by countable completeness. Otherwise: completeness `> ℵ₀`, and the second item gives a nonprincipal complete image on `κ.ord.ToType` | true; no forward citation |
| §2.1 set-like item: old set equality | `g i = {{∅}}`, `f ≡ ∅` | `f i ∈ insert ∅ (g i)` for every `i`, but `[f] ∈ [g]` needs `∅ ∈ g i` almost everywhere: false. So the old equality was false | the correction is needed |
| §2.1 set-like item: new inclusion | `[f] ∈ [g]`; `g ≡ ∅` | Redefine `f` as `∅` off `{i \| f i ∈ g i}` to get the same class; the type is `Π i, insert ∅ (g i)`, which is `Small.{u}`. For `g ≡ ∅` it is a singleton | true |
| §2.2 Check (new wording) | completeness `κ` on an arbitrary `I` | `f : I → α` with `α < κ.ord` is constant almost everywhere, so `j_U α = α`. Also `j_U κ = k (j_W κ) ≥ j_W κ > κ` for `W = map f U` | true |
| §4.1 inaccessibility, at `θ = 1` | `(Set.univ, ω, U)`, `U ∈ V` nonprincipal on `ω` | A measured model (completeness trivial for finite `γ`; `U ∈ M` gives weak amenability). `IsInaccessibleIn univ ω` is false, since the definition requires `ω < α` | old statement false; new hypothesis `1 < θ` is needed |
| §4.1 inaccessibility, at `θ ≥ 2` | `κ = ω` | `Ult` is ill-founded: `[id]` lies in `j ω = ω` and differs from every `j n`. So `κ > ω`; §3.1 applies at `M_0`, then elementarity | true |
| §4.1 `M_β ⊆ M_α` | `M` countable transitive, `U ∈ M`, `β = o(M)` | `κ_β ≥ β = o(M)` and `κ_β ∈ M_β \ M`, so `M_β ⊄ M_0` | old false; with all ordinals in `M`, `M_β = (M_β)^M ⊆ M_α` |
| §4.1 `M_β ≠ M_α`, `U_α ∉ M_β` | set-sized `M` with `U ∈ M` | `U_α = j_{0α} U ∈ M_α`. If `U_α ∈ M_β`, then `κ_{α+1}` is an image of `(2^{κ_α})^{M_β} < κ_{α+1}` in `M_β`: a contradiction | true without the ordinal hypothesis |
| §4.2 non-normal representation (new) | `β = 1`; the square `W` of a normal `U`, coded on `κ` | At `β = 1`, `[f] = (j f)(d_0)` by Łoś. For `W`, `κ_1 ∉ {(j_W f) κ}`, the range of `j_{12}`; `d_0` works | true; normality is needed for the `κ_α` form |
| §4.3 Gaifman (`c` now bound) | `U₀` a measure on `c` | `{X.toZFSet \| X ∈ U₀}` is a weakly amenable, countably complete `Set.univ`-ultrafilter on `c.ord` (§3.1 comparison) | true; no other change |
| §5.1 Erdős–Hajnal (attribution only) | `A` finite; `A = ℕ` with `F = sInf` | Finite `A`: `[A]^ω` is empty, so the conclusion fails. `F = sInf`, `B` = even numbers: no odd value | true; the Checks hold |
| §5.2 route: Pairing fails in `V_(δ+2)` | `δ = 0`; `x = V_(δ+1)` | `{x}` has rank `δ+2`, so `{x} ∉ V_(δ+2)`. In `V_2`, `{{∅}} ∉ V_2` | true; TransitiveModelsAndAbsoluteness §§5.2–5.4 indeed need ZF or the universe |
| §5.2 route: chain characterization | `δ = ω` (`ν = ω`, `n = 2`); `x = ω` | `{ω}` has rank `ω+1` and `{{ω}}` rank `ω+2`, so there is no 2-chain and `ω ∉ V_ω`. Hereditarily finite `x`: a chain exists | true for every `k ≤ n` |
| §5.2 route: critical sequence | `j(β+1)`, `j(δ+1)` | `j(β+1) = jβ+1`, so `κ` is a limit. `δ+1` is the largest ordinal, so `jδ = δ`, `κ_n < δ`, the sequence lies in `V_λ` and `jλ = λ` | true |
| §6.3, fourth condition | `g = {∅}`; `g = ∅` with `I` empty | `g = {∅}`: generated filter `⊥`, in no ultrafilter, so old false for every `κ, μ`. `I` empty: `⊤ = ⊥`, excluded by `NeBot` | corrected; written against the pin and elaborates |
| §6.3 consequence and Check `κ = ℵ₀` | the Lean `isStronglyCompact_iff_exists_ultrafilter` | Lean has `[F.NeBot]`, which the README now matches. At `ℵ₀`: `Ultrafilter.of`, and `Filter.cardinalInterFilter_aleph0` | true; README and Lean agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TransitiveModelsAndAbsoluteness §4.1 | yes, main and head | yes: collapse of a set-like well-founded relation | set-likeness is its hypothesis |
| 2.2 | TransitiveModelsAndAbsoluteness §2.4 | yes | yes: inner models | — |
| 2.2 | TransitiveModelsAndAbsoluteness §4.1 | yes | yes: carrier not small, any universe | — |
| 2.2 | TransitiveModelsAndAbsoluteness §5.1 | yes | yes: ordinals preserved, `α ≤ j α` | — |
| 4.1 | TransitiveModelsAndAbsoluteness §5.2 | yes | yes: critical point when the domain satisfies ZFC | `M_α ⊨ ZFC` |
| 4.1 | TransitiveModelsAndAbsoluteness §5.3 | yes | yes: `IsRegularIn`, `j κ > κ` with ZF in the domain | — |
| 4.1 | TransitiveModelsAndAbsoluteness §5.5 | yes | yes: direct limits at limit stages | — |
| 4.3 | TransitiveModelsAndAbsoluteness §§3.3, 4.2, 5.5 | yes | yes: `H_θ` substructures, collapses of classes, limits | — |
| 5.2 | TransitiveModelsAndAbsoluteness §5.1 | yes | yes: `j ∅`, unions, monotone on ordinals, `(j f)(j x)` | the head adds a condition on domain and range, which the sequence meets |
| 5.2 | TransitiveModelsAndAbsoluteness §§5.2–5.4 | yes | yes, for the first three items | the route correctly says they do not cover `V_(δ+2)` |
| 6.3 | TransitiveModelsAndAbsoluteness §§5.2–5.4 | yes | yes: critical point of an embedding of the universe | — |

- Record: no layer, section, heading or item of the merge-base README is removed or retitled. The change corrects statements in place, keeps every id, and changes no line of `Suggested.lean`.
- Library declarations opened at the pin: `Filter.cardinalGenerate` (`Mathlib/Order/Filter/CardinalInter.lean`, which needs `2 < c`), `Filter.cardinal_sInter_mem`, `Filter.cardinalInterFilter_aleph0`, `Filter.cardinalInterFilter_aleph_one_iff`. Also `IsInaccessibleIn` in TransitiveModelsAndAbsoluteness's `Suggested.lean` (`ω < α ∧ …`).
- Cross-roadmap citations resolved: 13 rows above, against TransitiveModelsAndAbsoluteness at main and at this head. Consumers in the open roadmaps ConstructibleUniverse and ZeroSharpAndTheCoveringLemma cite §§1.2–1.4, 2.2–2.3 and 3.1, which the change does not alter in substance.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates, exit 0, with 37 `sorry` warnings only. A separate `#check` of `small_ultrapowerMem`, `isStronglyCompact_iff_exists_ultrafilter` and `exists_isMeasurable_of_countableInterFilter` matches the README as changed. The corrected fourth condition of §6.3 also elaborates when written against the pin.
- Headline theorems are unchanged by this change, and so is `Suggested.lean`. Downstream use was not re-run (this is a review of a change).
- `metadata.toml`: `topic = "math.LO"`, `core = true`, which is correct for logic.

Overlap check: read ZeroSharpAndTheCoveringLemma, ConstructibleUniverse, FineStructureOfL (open), TransitiveModelsAndAbsoluteness, HanfNumbers, Forcing (main). Nothing shared: the open ones consume this roadmap, and TransitiveModelsAndAbsoluteness assigns ultrapowers and iterations here.

Source independence: changed passages only; 0 passages compared, as no cited text was legally readable. The largest share is Kanamori–Magidor, 20 of about 54 locators in the layers. Arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4 is Kunen's (1970) theory of iterated ultrapowers of `M`-ultrafilters, the base of `L[U]` and the inner-model theory that the open ZeroSharpAndTheCoveringLemma roadmap consumes. Layer 5 is Kunen's (1971) bound on elementary embeddings, which caps the large-cardinal hierarchy. This rests on the README and its references.

Scope: mainstream mathematics — the headlines are in Kanamori–Magidor (Springer LNM 669, 1978), Kunen (Ann. Math. Logic 1, 1970), Kunen (J. Symbolic Logic 36, 1971), Jech (Springer, 2003) and Kanamori (Springer, 2009). The article venues were verified by DOI resolution. The change adds one statement, a repair (§4.2); the PR author is not among the sources' authors.

## Not verifiable

- Kanamori–Magidor 1978 (all locators of §§1.4, 4.1–4.3, 5.1–5.2, 6.3): the publisher copy is paywalled, and the copy on a Boston University host was refused as not shown to be the authors' page.
- Kunen 1970 (§§4.1–4.3): Elsevier, paywalled.
- Kunen 1971 (§5.2): the landing page is on a host in no licence class.
- Jech, Kanamori and Schindler (all chapter and section locators): Springer books with no legal copy.

## Source issues

- none

## For the human reviewers

- Not tested: Kanamori–Magidor, which has the largest share of the locators (20 of about 54), could not be read legally. Wording and the locators of the changed passages were not checked against it.
- Licence: a copy of Kanamori–Magidor at math.bu.edu/people/aki/e.pdf is linked as Kanamori's own. The sources service could not classify the host as an author page; if a human confirms it, the locators can be checked.
