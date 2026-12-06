/-!
# Defining the natural numbers

We build our own natural numbers, `MyNat`, from two rules (Peano):

1. `0` is a natural number.
2. If `n` is a natural number, then `succ n` (the number after `n`) is a natural number.

Nothing else is a natural number: every `MyNat` is made by applying rule 2
some finite number of times to rule 1.

We use the name `MyNat` so it does not clash with Lean's built-in `Nat`.
-/

namespace LearnLean

/-- The natural numbers, defined by the two Peano rules. -/
inductive MyNat where
  /-- Rule 1: `zero` is a natural number. -/
  | zero : MyNat
  /-- Rule 2: if `n` is a natural number, so is `succ n`. -/
  | succ (n : MyNat) : MyNat
  deriving Repr

namespace MyNat

/-! ## The two rules, checked by Lean -/

-- Rule 1: 0 is a natural number.
example : MyNat := zero

-- Rule 2: if `n` is a natural number, then `succ n` is a natural number.
example (n : MyNat) : MyNat := succ n

/-! ## The first few numbers, built from the rules -/

def one : MyNat := succ zero
def two : MyNat := succ one
def three : MyNat := succ two

/-- `three` is `succ` applied three times to `zero`. -/
theorem three_eq : three = succ (succ (succ zero)) := rfl

end MyNat

end LearnLean
