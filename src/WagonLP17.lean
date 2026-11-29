import WagonLP17B000
namespace WagonLP17
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 17 26 (∅) (insert (0, 9) (∅)) := branch (1, 12) p0 p1
theorem p4 : Dead 17 26 (∅) (∅) := branch (0, 9) p2 p3
theorem lower (S : Finset Pt) (hd : Dominates 17 S) : 27 ≤ S.card := by
 by_contra! h; exact p4 S hd (by omega) (empty_subset _) (by simp)
end WagonLP17
