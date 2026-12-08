import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.IsPrimePow
import Mathlib.Data.Finset.Range
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.NumberTheory.Padics.PadicVal.Defs

/-- The largest prime power at most n, with prime base p and positive exponent e. -/
def chungMaxPrimePower (n P p e : ℕ) : Prop :=
  p.Prime ∧ 0 < e ∧ P = p ^ e ∧ P ≤ n ∧
    ∀ q f : ℕ, q.Prime → 0 < f → q ^ f ≤ n → q ^ f ≤ P

/-- Chung's central band with lower indices coprime to n. -/
def chungB1 (n P : ℕ) : Finset ℕ :=
  ((Finset.range (n + 1)).filter fun k =>
    n - P < k ∧ k < P ∧ n.Coprime k).image (Nat.choose n)

/-- The extra q-adic valuation above n * p on the domain of the question. -/
def chungExtraValuation (n P p q : ℕ) : ℕ :=
  padicValNat q ((chungB1 n P).gcd id) - padicValNat q (n * p)

/-- Chung, arXiv:2612.11603v1, §5, page 11, Problem, third clause. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n → n ≠ 6 → Even n → ¬ IsPrimePow n →
    ∀ P p e : ℕ, chungMaxPrimePower n P p e →
      (chungB1 n P).gcd id ≠ n * p →
      ∀ q : ℕ, q.Prime → chungExtraValuation n P p q ≤ 2
