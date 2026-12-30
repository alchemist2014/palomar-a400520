# OEIS A400520: the conjecture a(n) > 0 holds

Formal verification overview: https://alchemist2014.github.io/verification.html (no manuscript page yet)

A Lean 4 proof of the conjecture in OEIS sequence A400520 (A. Ratushnyak, Nov 2026):
a(n) is the least multiplier k such that either n*k or n*k+1 is a square, and either
n*k or n*k+1 is a triangular number; the entry conjectures a(n) > 0.

The file `Solution.lean` proves: for every natural number n there is k >= 1 such that
n*k or n*k+1 is a square and n*k or n*k+1 is a triangular number. The proof uses the
Pell pairs x^2 - 8 r^2 = 1 (so r^2 is triangular) and the invertible step map modulo n,
whose orbit of (1, 0) returns to (1, 0).

## Files

- `Challenge.lean` — the statement (with a deliberate `sorry`), for Comparator.
- `Solution.lean` — the proof of `A400520.conjecture`.
- `comparator.json` — the Comparator configuration.
- `formalization.yaml` — provenance, authorship, automation, limits (v0.4 format).
- `lean-toolchain`, `lakefile.toml`, `lake-manifest.json` — the pinned build.

## How to check

```
lake build Challenge Solution
```

`#print axioms A400520.conjecture` reports only `propext`, `Classical.choice`, `Quot.sound`.

## Authorship and disclosure

The proof and its Lean formalization were produced by Claude Opus 5.5 (`claude-opus-5-5`)
running in Claude Code, directed by Jamar Johnson (GitHub alchemist2014), on 2026-11-29.
The author directed the work; the Lean build and the axioms were checked by automated tools. Correctness rests on the Lean kernel check, not on the model.

License: Apache-2.0.
