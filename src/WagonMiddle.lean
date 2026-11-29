import WagonStrip
import PhasePairs
namespace WagonMiddle
open WagonGeom WagonMask WagonStrip WagonProfiles

def idx (r j : ℕ) := 7*r + j%7
theorem idx_next (r j : ℕ) : next (idx r j) = idx r (j+1) := by unfold next idx; omega
theorem idx_sc {r : ℕ} (j : ℕ) : sc (idx r j) = (if r<6 then 3 else 1) := by
  unfold sc idx; split_ifs <;> omega

def phi (lab : ℕ × ℕ → ℕ) (d : ℕ × ℕ → ℤ) (r j : ℕ) (s : ℕ × ℕ) : ℤ :=
  v (lab s) (idx r j) + (if r<6 then 3 else 1)*d s

/-- Lower-bound every length from x=6 by a stationary seven-phase certificate.
The edge premise is the sole physical lookup theorem needed from K.phase-edge.
No recurrence collision or intermediate unrolled time layer is assumed. -/
theorem all_middle {n : ℕ} {D : Finset Pt} (hd : Dominates n D)
    (lab : ℕ × ℕ → ℕ) (d : ℕ × ℕ → ℤ)
    (lookup : ∀ j, j+8≤n → let s := st D j; let t := st D (j+1)
      lab s<310 ∧ lab t<310 ∧ (A251Phase.g (lab s) (lab t) : ℤ) ≤ Q 8 s.1 + d s - d t)
    {r : ℕ} (hr : r<18) (price : ℤ) (k : ℕ) (hk : k+14≤n)
    (seed : phi lab d r 6 (st D 6) ≤ (if r<6 then 3 else 1)*prefixCost n D 6 + price) :
    phi lab d r (6+k) (st D (6+k)) ≤ (if r<6 then 3 else 1)*prefixCost n D (6+k) + price := by
  induction k with
  | zero => simpa using seed
  | succ k ih =>
    have ii := ih (by omega)
    let j := 6+k
    have hn : j+8<n := by dsimp [j]; omega
    have le := lookup j (le_of_lt hn)
    have he := all_profile_steps le.1 le.2.1 (i:=idx r j) (by unfold idx; omega)
    rw [idx_next,idx_sc] at he
    have ad := prefix_add hd.1 hn
    change phi lab d r (j+1) (st D (j+1)) ≤ _
    change phi lab d r j (st D j) ≤ _ at ii
    unfold phi at *; dsimp only at le
    have el := le.2.2
    change _ ≤ (if r<6 then 3 else 1)*prefixCost n D (j+1) + price
    change _ ≤ (if r<6 then 3 else 1)*prefixCost n D j + price at ii
    rw [ad]; by_cases h : r<6 <;> simp only [h,if_true,if_false,Nat.cast_ofNat,Nat.cast_one] at * <;> linarith
#print axioms all_middle
end WagonMiddle
