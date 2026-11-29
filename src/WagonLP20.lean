import WagonLP20B000
import WagonLP20B001
import WagonLP20B002
namespace WagonLP20
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 20 35 (∅) (insert (13, 6) (insert (3, 10) (insert (0, 1) (insert (1, 18) (∅))))) := branch (5, 6) p0 p1
theorem p4 : Dead 20 35 (∅) (insert (3, 10) (insert (0, 1) (insert (1, 18) (∅)))) := branch (13, 6) p2 p3
theorem p7 : Dead 20 35 (insert (3, 10) (∅)) (insert (0, 1) (insert (1, 18) (∅))) := branch (13, 6) p5 p6
theorem p8 : Dead 20 35 (∅) (insert (0, 1) (insert (1, 18) (∅))) := branch (3, 10) p4 p7
theorem p11 : Dead 20 35 (insert (0, 1) (∅)) (insert (18, 0) (insert (1, 18) (∅))) := branch (1, 3) p9 p10
theorem p14 : Dead 20 35 (insert (18, 0) (insert (0, 1) (∅))) (insert (1, 18) (∅)) := branch (1, 15) p12 p13
theorem p15 : Dead 20 35 (insert (0, 1) (∅)) (insert (1, 18) (∅)) := branch (18, 0) p11 p14
theorem p16 : Dead 20 35 (∅) (insert (1, 18) (∅)) := branch (0, 1) p8 p15
theorem p19 : Dead 20 35 (insert (1, 18) (∅)) (insert (0, 1) (insert (18, 0) (∅))) := branch (1, 16) p17 p18
theorem p22 : Dead 20 35 (insert (0, 1) (insert (1, 18) (∅))) (insert (18, 0) (∅)) := branch (15, 3) p20 p21
theorem p23 : Dead 20 35 (insert (1, 18) (∅)) (insert (18, 0) (∅)) := branch (0, 1) p19 p22
theorem p26 : Dead 20 35 (insert (18, 0) (insert (1, 18) (∅))) (insert (15, 0) (insert (6, 10) (∅))) := branch (8, 6) p24 p25
theorem p28 : Dead 20 35 (insert (18, 0) (insert (1, 18) (∅))) (insert (6, 10) (∅)) := branch (15, 0) p26 p27
theorem p31 : Dead 20 35 (insert (6, 10) (insert (18, 0) (insert (1, 18) (∅)))) (∅) := branch (0, 6) p29 p30
theorem p32 : Dead 20 35 (insert (18, 0) (insert (1, 18) (∅))) (∅) := branch (6, 10) p28 p31
theorem p33 : Dead 20 35 (insert (1, 18) (∅)) (∅) := branch (18, 0) p23 p32
theorem p34 : Dead 20 35 (∅) (∅) := branch (1, 18) p16 p33
theorem lower (S : Finset Pt) (hd : Dominates 20 S) : 36 ≤ S.card := by
 by_contra! h; exact p34 S hd (by omega) (empty_subset _) (by simp)
end WagonLP20
