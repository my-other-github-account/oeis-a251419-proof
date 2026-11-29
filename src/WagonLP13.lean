import WagonLP13B000
import WagonLP13B001
namespace WagonLP13
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 13 16 (∅) (insert (4, 8) (insert (0, 6) (insert (6, 6) (∅)))) := branch (1, 5) p0 p1
theorem p4 : Dead 13 16 (∅) (insert (0, 6) (insert (6, 6) (∅))) := branch (4, 8) p2 p3
theorem p7 : Dead 13 16 (insert (0, 6) (∅)) (insert (6, 6) (∅)) := branch (1, 3) p5 p6
theorem p8 : Dead 13 16 (∅) (insert (6, 6) (∅)) := branch (0, 6) p4 p7
theorem p11 : Dead 13 16 (insert (6, 6) (∅)) (insert (6, 0) (∅)) := branch (3, 4) p9 p10
theorem p13 : Dead 13 16 (insert (6, 6) (∅)) (∅) := branch (6, 0) p11 p12
theorem p14 : Dead 13 16 (∅) (∅) := branch (6, 6) p8 p13
theorem lower (S : Finset Pt) (hd : Dominates 13 S) : 17 ≤ S.card := by
 by_contra! h; exact p14 S hd (by omega) (empty_subset _) (by simp)
end WagonLP13
