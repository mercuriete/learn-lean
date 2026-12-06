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

/-- Add `a` and `b` by moving one from `b` to `a` until `b` is `0`.

Lean cannot see on its own that this stops, so we prove it: at every step
`b ≠ 0`, and `pred b` is strictly smaller than `b`. -/
def add (a b : MyNat) : MyNat :=
  match _h : b with
  | zero => a
  | succ _ => add (succ a) (pred b)
termination_by b
decreasing_by
  subst _h
  simp [pred] <;> omega

/-- When `b` is `0`, we are done. -/
theorem add_zero (a : MyNat) : add a 0 = a := by
  unfold add
  rfl

/-- One step, written with `succ`: `add a (succ n) = add (succ a) n`. -/
theorem add_succ (a n : MyNat) : add a (succ n) = add (succ a) n := by
  conv => lhs; unfold add
  -- The goal is now `add (succ a) (pred (succ n)) = add (succ a) n`,
  -- and `pred (succ n)` is `n` by definition.
  rfl

/-- When `b ≠ 0`, move one from `b` to `a`. -/
theorem add_step (a : MyNat) {b : MyNat} (h : b ≠ 0) :
    add a b = add (succ a) (pred b) := by
  cases b with
  | zero => exact absurd rfl h
  | succ n => exact add_succ a n

/-! ## Examples, one step at a time -/

example : add 2 3 = 5 :=
  calc add 2 3
    _ = add 3 2 := add_succ 2 2
    _ = add 4 1 := add_succ 3 1
    _ = add 5 0 := add_succ 4 0
    _ = 5 := add_zero 5

example : add 0 0 = 0 := add_zero 0
example : add 9 0 = 9 := add_zero 9

end MyNat
end LearnLean
