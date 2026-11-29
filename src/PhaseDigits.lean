import WagonProfiles
namespace WagonProfiles
set_option maxRecDepth 10000
set_option maxHeartbeats 0
private theorem allDigits : rect atDigit 0 310 126 = true := by decide +kernel
theorem class_digits {a i : ℕ} (ha : a < 310) (hi : i < 126) : atDigit a i = true :=
  of_rect allDigits (Nat.zero_le _) ha hi
#print axioms class_digits
end WagonProfiles
