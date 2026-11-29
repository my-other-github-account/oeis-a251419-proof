import WagonLP16B000
namespace WagonLP16
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 16 23 (∅) (insert (4, 8) (∅)) := branch (6, 6) p0 p1
theorem p4 : Dead 16 23 (∅) (∅) := branch (4, 8) p2 p3
theorem lower (S : Finset Pt) (hd : Dominates 16 S) : 24 ≤ S.card := by
 by_contra! h; exact p4 S hd (by omega) (empty_subset _) (by simp)
end WagonLP16
