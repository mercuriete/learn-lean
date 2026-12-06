import LearnLean.Naturals.Basic

/-!
# The predecessor

`pred n` is the number just before `n`. `0` has no number before it, so we choose
`pred 0 = 0`.

`pred` undoes `succ` always, but `succ` undoes `pred` only when `n ≠ 0`:

* `pred (succ n) = n` for every `n`.
* `succ (pred n) = n` only for `n ≠ 0`, because `succ (pred 0) = succ 0 = 1`.

So for `n ≠ 0`: `n = succ (pred n) = pred (succ n)`.
-/

namespace LearnLean
namespace MyNat

/-- The number just before `n`, with `pred 0 = 0`. -/
def pred : MyNat → MyNat
  | zero => zero
  | succ n => n

theorem pred_zero : pred 0 = 0 := rfl

/-- `pred` undoes `succ`, for every `n`. -/
theorem pred_succ (n : MyNat) : pred (succ n) = n := rfl

/-- `succ` undoes `pred`, as long as `n` is not `0`. -/
theorem succ_pred {n : MyNat} (h : n ≠ 0) : succ (pred n) = n := by
  cases n with
  | zero => exact absurd rfl h
  | succ m => rfl

/-- Why `n ≠ 0` is needed: `succ (pred 0)` is `1`, not `0`. -/
theorem succ_pred_zero : succ (pred 0) = 1 := rfl

/-- For `n ≠ 0`: `n = succ (pred n) = pred (succ n)`. -/
theorem eq_succ_pred_and_pred_succ {n : MyNat} (h : n ≠ 0) :
    n = succ (pred n) ∧ succ (pred n) = pred (succ n) :=
  ⟨(succ_pred h).symm, by rw [succ_pred h, pred_succ]⟩

-- Examples with numerals.
example : pred 7 = 6 := rfl
example : succ (pred 7) = 7 := rfl
example : pred (succ 7) = 7 := rfl

end MyNat
end LearnLean
