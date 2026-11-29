import WagonLP12B000
namespace WagonLP12
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 12 14 (∅) (∅) := branch (2, 8) p0 p1
theorem lower (S : Finset Pt) (hd : Dominates 12 S) : 15 ≤ S.card := by
 by_contra! h; exact p2 S hd (by omega) (empty_subset _) (by simp)
end WagonLP12
