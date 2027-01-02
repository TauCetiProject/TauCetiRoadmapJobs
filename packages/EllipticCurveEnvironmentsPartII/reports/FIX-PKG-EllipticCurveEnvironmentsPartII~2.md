# FIX-PKG-EllipticCurveEnvironmentsPartII~2: report

One review, REV-PKG-EllipticCurveEnvironmentsPartII, with one finding (F01) and no small corrections or format notes.

## F01 (P2) — applied

The finding is right. In `packages/EllipticCurveEnvironmentsPartII/Suggested.lean`, the docstring of `exists_addSubgroup_carrier_discFunction_le` described the ball for `r = |π|^k` with no bound on `k`. At `k = 0` the radius is 1 and the ball is the whole group, since ρ ≤ 1 everywhere. The old description leaves out every affine point with `|x(P)| < 1`. Example: over ℚ₅, on y² = x³ − x, the point P = (0, 0) has ρ(P) = max(1, 0)^(−1/2) = 1 ≤ 1, but |x(P)| = 0 < 1 = |5|^0.

Old → new: "for complete discretely valued `K` and `r = |π|^k` it is …" → "for complete discretely valued `K` with uniformiser `π`, `k ≥ 1` and `r = |π|^k` it is …".

The formal statement is unchanged. The README already writes k ≥ 1 in the Compare paragraph of 2.7a, and its Check uses k = 1.

Pattern search: `grep` over `README.md`, `Suggested.lean` and `additions/` for `|π|^`, `^k` and `^(−2k)` finds only:
- README 2.7a Compare: already has k ≥ 1.
- README 2.7a Check: uses k = 1.
- The docstring fixed here.

No other occurrence needed a change.

## Adversarial pass on the changed statement

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| {ρ ≤ \|π\|^k} = {0} ∪ {\|x(P)\| ≥ \|π\|^(−2k)}, complete discretely valued K, integral short equation | k = 0, ℚ₅, y² = x³ − x, P = (0, 0) | ρ(P) = 1 ≤ 1 = r, so P is in the ball; \|x(P)\| = 0 < 1, so P is not in the set | fails at k = 0 | `k ≥ 1` added |
| same | k = 1, same P | ρ(P) = 1 > 1/5, so P is not in the ball; \|x(P)\| = 0 < 25, so P is not in the set | agree | none |
| same | k = 1 and k = 2, ℚ₅, y² = x³ − x, P = (1/25, y) with y² = −624/5⁶ (−624 ≡ 1 mod 5, a 5-adic unit square, so \|y\| = 125) | ρ(P) = 25^(−1/2) = 1/5. At k = 1: 1/5 ≤ 1/5 and \|x\| = 25 ≥ 25, so P is in both. At k = 2: 1/5 > 1/25 and 25 < 625, so P is in neither. Also ρ³·max(1, \|y\|) = 125/125 = 1, as 2.7a(ii) says | agree | none |
| general form behind the restriction | any k ≥ 1, so r = \|π\|^k < 1 | ρ(P) ≤ r ⟺ max(1, \|x\|) ≥ r^(−2) > 1 ⟺ \|x\| ≥ \|π\|^(−2k) | agree for every k ≥ 1; k = 0 is the "r ≥ 1" clause already in the docstring | none |
| point at infinity | any k ≥ 0 | ρ(0) = 0 ≤ r, and 0 is listed in the set | agree | none |

## Checks

**Elaboration.** I ran `lake env lean packages/EllipticCurveEnvironmentsPartII/Suggested.lean` from the content checkout. It exited 0 with two `sorry` warnings (lines 63 and 74) and nothing else.

**`#check @name`.** I ran `#check @name` in one scratch file for all three declarations: `discFunction`, `discFunction_add_le_max` and `exists_addSubgroup_carrier_discFunction_le`. The elaborated types are the same as before this round and still carry every hypothesis the README 2.7a statement has:
- `Field K` and `DecidableEq K`
- `IsNonarchimedean v`
- `[W.IsShortNF]`
- `v W.a₄ ≤ 1` and `v W.a₆ ≤ 1`
- `0 ≤ r` (on the ball theorem)

Only a docstring changed.

**Dependency check:**

```text
depcheck: 174 roadmaps, 1012 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against a3f4a5780503 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures.** The brief listed none.

## For the maintainer

- No Lean name changed, and no README section, id or citation changed.
- `README.md`, `additions.json`, `additions/`, `design/plan.json`, `sources.toml` and `metadata.toml` are untouched.
- Nothing changes for other roadmaps.

## Filed text

None touched. The change is to the docstring of 2.7a, the disc law over every nonarchimedean field, which goes beyond the filed text. Filed §7 is carried by 2.7, and 2.7 is unchanged.

## Beyond the filed text

Nothing new this round. The added restriction `k ≥ 1` sits inside 2.7a, which was already beyond the filed text.
