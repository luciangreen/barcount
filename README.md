# barcount

Bar-line accountant for 4/4 rhythms

Takes note durations in sixteenth notes and counts the complete 4/4 bars, the leftover sixteenths, and which notes (1-based) are tied across a bar line.

Based on: Music, DanceStudio

## Usage

```prolog
?- consult('barcount.pl').

?- run([], Out).
Out = bars(0,0,[]).

?- run([16], Out).
Out = bars(1,0,[]).

?- run([12,8], Out).
Out = bars(1,4,[2]).

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `barcount.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
