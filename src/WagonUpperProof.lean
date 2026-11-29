import WagonCount
namespace WagonUpperProof
open WagonCount WagonUpper WagonGeom WagonGF Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 40000

theorem count_all {n : ℕ} (hn : 21≤n) : I n selected = (claimed n:ℤ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n≤46
    · interval_cases n <;> decide +kernel
    · have H := third (n-21) (by omega)
      rw [show n-21+21=n by omega,show n-21+14=n-7 by omega,show n-21+7=n-14 by omega] at H
      rw [ih (n-7) (by omega) (by omega),ih (n-14) (by omega) (by omega),ih (n-21) (by omega) (by omega)] at H
      have shift (k : ℕ) (hk : k+21≤n) : (claimed (n-k):ℤ) = claimed (n-(k+7)) + ((n-k:ℕ):ℤ) := by
        have h := rec7 (n:=n-(k+7)) (by omega); rw [show n-(k+7)+7=n-k by omega] at h
        simp only [value,if_neg (by omega : ¬n-k<14),if_neg (by omega : ¬n-(k+7)<14)] at h; omega
      have h0 := shift 0 (by omega); have h7 := shift 7 (by omega); have h14 := shift 14 (by omega)
      norm_num at h0 h7 h14; omega
#print axioms count_all
end WagonUpperProof
