# Proof: barcount

## Specification

`run(Ds, bars(F, R, Cs))`: F = ⌊ΣDs/16⌋ and R = ΣDs mod 16. Cs lists the indices i whose note spans the sixteenths [t_i, t_i + d_i − 1] in more than one bar, where t_i is the note's onset.

## Proof

**Correctness.** F and R come from the division algorithm, so ΣDs = 16F + R with 0 ≤ R < 16. `crossing/4` keeps the onset T as an invariant (the sum of the earlier durations). A note crosses a bar line exactly when its first and last sixteenth lie in different bars, which is when ⌊T/16⌋ ≠ ⌊(T+D−1)/16⌋.

**Lemmas.** A note of length 1 occupies a single sixteenth and can never cross, so every crossing note has D ≥ 2. Notes do not overlap, so each interior bar line is crossed by at most one note. There are F interior bar lines if R > 0, and F − 1 otherwise, which bounds |Cs|.

**Determinism.** If-then-else, and the heads are disjoint.

## Lemmas (machine-checked on all 200 pairs)

- `division_identity`
- `unit_notes_never_cross`
- `crossings_bounded`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
