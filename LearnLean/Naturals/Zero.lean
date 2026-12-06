/-!
# 0 is a natural number

In Lean the natural numbers are the inductive type
```
inductive Nat where
  | zero : Nat
  | succ (n : Nat) : Nat
```
so `0` is a natural number by construction: it is the constructor `Nat.zero`.
-/

namespace LearnLean

/-- `0` has type `Nat`: the type checker accepts this definition. -/
def zero : Nat := 0

/-- The literal `0` is exactly the first constructor of `Nat`. -/
theorem zero_eq_nat_zero : (0 : Nat) = Nat.zero := rfl

/-- 0 is a natural number: there is some `n : Nat` equal to `0`. -/
theorem zero_is_natural : ∃ n : Nat, n = 0 := ⟨0, rfl⟩

end LearnLean
