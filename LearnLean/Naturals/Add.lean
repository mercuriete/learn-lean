import LearnLean.Naturals.Pred

/-!
# Addition

To add `a` and `b`, move one unit at a time from `b` to `a` until `b` is `0`:

* `add a 0 = a`
* `add a b = add (succ a) (pred b)` when `b ≠ 0`

For example:

```
add 2 3 = add 3 2 = add 4 1 = add 5 0 = 5
```

Each step makes `b` smaller, so this always stops.
-/

namespace LearnLean
namespace MyNat

/-- Add `a` and `b` by moving one from `b` to `a` until `b` is `0`. -/
def add (a : MyNat) : MyNat → MyNat
  | zero => a
  | b@(succ _) => add (succ a) (pred b)

/-- When `b` is `0`, we are done. -/
theorem add_zero (a : MyNat) : add a 0 = a := rfl

/-- When `b ≠ 0`, move one from `b` to `a`. -/
theorem add_step (a : MyNat) {b : MyNat} (h : b ≠ 0) :
    add a b = add (succ a) (pred b) := by
  cases b with
  | zero => exact absurd rfl h
  | succ m => rfl

-- Lean computes these by following the definition, step by step.
example : add 2 3 = 5 := rfl
example : add 0 0 = 0 := rfl
example : add 0 9 = 9 := rfl
example : add 9 0 = 9 := rfl
example : add 4 5 = 9 := rfl

end MyNat
end LearnLean
