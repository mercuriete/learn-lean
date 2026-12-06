# learn-lean

Learning Lean 4 by proving facts about the natural numbers.

## Layout

- `LearnLean.lean`: library root; imports every proof file.
- `LearnLean/Naturals/Zero.lean`: 0 is a natural number.

## Build

Install [elan](https://github.com/leanprover/elan), then run:

```sh
lake build
```

A successful build means every proof checks.
