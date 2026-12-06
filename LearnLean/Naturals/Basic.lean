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

/-! ## Numerals 0 to 9

Each numeral is an alias: writing `(5 : MyNat)` means `succ` applied 5 times to `zero`.
-/

instance instOfNat0 : OfNat MyNat 0 := ⟨zero⟩
instance instOfNat1 : OfNat MyNat 1 := ⟨succ zero⟩
instance instOfNat2 : OfNat MyNat 2 := ⟨succ (succ zero)⟩
instance instOfNat3 : OfNat MyNat 3 := ⟨succ (succ (succ zero))⟩
instance instOfNat4 : OfNat MyNat 4 := ⟨succ (succ (succ (succ zero)))⟩
instance instOfNat5 : OfNat MyNat 5 := ⟨succ (succ (succ (succ (succ zero))))⟩
instance instOfNat6 : OfNat MyNat 6 := ⟨succ (succ (succ (succ (succ (succ zero)))))⟩
instance instOfNat7 : OfNat MyNat 7 := ⟨succ (succ (succ (succ (succ (succ (succ zero))))))⟩
instance instOfNat8 : OfNat MyNat 8 := ⟨succ (succ (succ (succ (succ (succ (succ (succ zero)))))))⟩
instance instOfNat9 : OfNat MyNat 9 := ⟨succ (succ (succ (succ (succ (succ (succ (succ (succ zero))))))))⟩

/-- `0` is an alias of `zero`. -/
theorem zero_eq : (0 : MyNat) = zero := rfl

/-! Each numeral is `succ` of the one before it. -/

theorem succ_0_eq_1 : succ 0 = (1 : MyNat) := rfl
theorem succ_1_eq_2 : succ 1 = (2 : MyNat) := rfl
theorem succ_2_eq_3 : succ 2 = (3 : MyNat) := rfl
theorem succ_3_eq_4 : succ 3 = (4 : MyNat) := rfl
theorem succ_4_eq_5 : succ 4 = (5 : MyNat) := rfl
theorem succ_5_eq_6 : succ 5 = (6 : MyNat) := rfl
theorem succ_6_eq_7 : succ 6 = (7 : MyNat) := rfl
theorem succ_7_eq_8 : succ 7 = (8 : MyNat) := rfl
theorem succ_8_eq_9 : succ 8 = (9 : MyNat) := rfl

end MyNat

end LearnLean
