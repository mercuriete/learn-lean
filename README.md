# learn-lean

Learning Lean 4 by proving facts about the natural numbers.

## Layout

- `LearnLean.lean`: library root; imports every proof file.
- `LearnLean/Naturals/Zero.lean`: 0 is a natural number.
- `LearnLean/Naturals/Basic.lean`: our own natural numbers `MyNat` (0 is a natural, and if `n` is, so is `succ n`), with numerals `0` to `9`.
- `LearnLean/Naturals/Pred.lean`: the predecessor `pred` (`pred 0 = 0`), and `n = succ (pred n) = pred (succ n)` for `n ≠ 0`.
- `LearnLean/Naturals/Add.lean`: `add a b` moves one from `b` to `a` until `b` is `0`.

## Build

Install [elan](https://github.com/leanprover/elan), then run:

```sh
lake build
```

A successful build means every proof checks.

CI (`.github/workflows/lean.yml`) runs `lake build --wfail` on every push to `main` and every pull request, so an incomplete proof (`sorry`) or any other warning fails the check.
