import WagonLP11B000
namespace WagonLP11
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 11 12 (∅) (insert (3, 3) (insert (4, 3) (∅))) := branch (2, 4) p0 p1
theorem p4 : Dead 11 12 (∅) (insert (4, 3) (∅)) := branch (3, 3) p2 p3
theorem p6 : Dead 11 12 (∅) (∅) := branch (4, 3) p4 p5
theorem lower (S : Finset Pt) (hd : Dominates 11 S) : 13 ≤ S.card := by
 by_contra! h; exact p6 S hd (by omega) (empty_subset _) (by simp)
end WagonLP11
