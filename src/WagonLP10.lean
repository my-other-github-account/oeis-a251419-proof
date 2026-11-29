import WagonLP10B000
namespace WagonLP10
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem lower (S : Finset Pt) (hd : Dominates 10 S) : 10 ≤ S.card := by
 by_contra! h; exact p0 S hd (by omega) (empty_subset _) (by simp)
end WagonLP10
