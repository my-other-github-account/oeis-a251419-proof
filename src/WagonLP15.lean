import WagonLP15B000
namespace WagonLP15
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem lower (S : Finset Pt) (hd : Dominates 15 S) : 21 ≤ S.card := by
 by_contra! h; exact p0 S hd (by omega) (empty_subset _) (by simp)
end WagonLP15
