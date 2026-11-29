import PhaseDigits
import A251PhaseCost
namespace WagonProfiles
set_option maxRecDepth 10000
set_option maxHeartbeats 0
private theorem first : rect (pairOK A251Phase.g) 0 155 310 = true := by decide +kernel
private theorem second : rect (pairOK A251Phase.g) 155 155 310 = true := by decide +kernel
/-- All 18 records, all seven phases, every ordered class pair including absent edges. -/
theorem all_profile_steps {a b i : ℕ} (ha : a<310) (hb : b<310) (hi : i<126) :
    v b (next i) ≤ v a i + (sc i:ℤ)*A251Phase.g a b := by
  apply profile_step _ _ _ _ hi (by unfold A251Phase.g; omega) (fun _ => class_digits ha) (fun _ => class_digits hb)
  by_cases h : a<155
  · exact of_rect first (Nat.zero_le _) h hb
  · exact of_rect second (by omega) ha hb
#print axioms all_profile_steps
end WagonProfiles
