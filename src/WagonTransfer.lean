import Std
/- A251419: proof rules for subtracting shared endpoint charges. All inequalities
are for actual strips, not for jointly realizable minimizers. -/
namespace WagonTransfer
/-- Uniform certificate. P is an integer price at the real matched corner. -/
theorem pricedCycle {S : Type} (P : S → Int) (s t u : S) (a b c B : Int)
    (h₀ : B+1 ≤ 3*a + P s-P t) (h₁ : B+1 ≤ 3*b + P t-P u)
    (h₂ : B+1 ≤ 3*c + P u-P s) : B < a+b+c := by omega
/-- Exceptional residue: one anchor color, two intermediate prices. No equality
of the first and last signature is required beyond belonging to that color. -/
theorem anchoredCycle {S C : Type} (color : S → C) (P Q : C → S → Int)
    (s t u v : S) (a b c B : Int) (same : color s = color v)
    (h₀ : P (color s) t ≤ a) (h₁ : Q (color s) u ≤ b+P (color s) t)
    (h₂ : B+1 ≤ c+Q (color v) u) : B < a+b+c := by rw [←same] at h₂; omega
/-- Kernel induction rule for middle flat-column lower certificates. A potential
is only a lower bound: equalities/minimizing paths do not need formalization. -/
theorem scalarPath {S : Type} (legal : S → S → Prop) (cost : S → Int)
    (phi : Nat → S → Int) (st : Nat → S) (prefixCost : Nat → Int)
    (seed : phi 0 (st 0) ≤ prefixCost 0) (k : Nat)
    (edges : ∀ j < k, legal (st j) (st (j+1)))
    (cert : ∀ j < k, ∀ s t, legal s t → phi (j+1) t ≤ phi j s + cost s)
    (add : ∀ j < k, prefixCost (j+1) = prefixCost j + cost (st j)) :
    phi k (st k) ≤ prefixCost k := by
  induction k with
  | zero => exact seed
  | succ k ih =>
    have pre := ih (fun j h => edges j (by omega)) (fun j h => cert j (by omega))
        (fun j h => add j (by omega))
    have step := cert k (by omega) _ _ (edges k (by omega))
    rw [add k (by omega)]; omega
#print axioms pricedCycle
#print axioms anchoredCycle
#print axioms scalarPath
end WagonTransfer
