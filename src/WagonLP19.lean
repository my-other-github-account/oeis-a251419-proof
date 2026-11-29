import WagonLP19B000
import WagonLP19B001
import WagonLP19B002
import WagonLP19B003
import WagonLP19B004
namespace WagonLP19
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 19 32 (∅) (insert (6, 0) (insert (2, 4) (insert (1, 2) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅))))))) := branch (9, 9) p0 p1
theorem p4 : Dead 19 32 (∅) (insert (2, 4) (insert (1, 2) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅)))))) := branch (6, 0) p2 p3
theorem p6 : Dead 19 32 (∅) (insert (1, 2) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅))))) := branch (2, 4) p4 p5
theorem p9 : Dead 19 32 (insert (1, 2) (∅)) (insert (9, 0) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅))))) := branch (6, 3) p7 p8
theorem p11 : Dead 19 32 (insert (1, 2) (∅)) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅)))) := branch (9, 0) p9 p10
theorem p12 : Dead 19 32 (∅) (insert (1, 9) (insert (0, 1) (insert (6, 6) (∅)))) := branch (1, 2) p6 p11
theorem p15 : Dead 19 32 (insert (1, 9) (∅)) (insert (1, 4) (insert (0, 1) (insert (6, 6) (∅)))) := branch (12, 6) p13 p14
theorem p17 : Dead 19 32 (insert (1, 9) (∅)) (insert (0, 1) (insert (6, 6) (∅))) := branch (1, 4) p15 p16
theorem p18 : Dead 19 32 (∅) (insert (0, 1) (insert (6, 6) (∅))) := branch (1, 9) p12 p17
theorem p21 : Dead 19 32 (insert (0, 1) (∅)) (insert (9, 3) (insert (6, 12) (insert (2, 1) (insert (9, 1) (insert (6, 6) (∅)))))) := branch (6, 0) p19 p20
theorem p23 : Dead 19 32 (insert (0, 1) (∅)) (insert (6, 12) (insert (2, 1) (insert (9, 1) (insert (6, 6) (∅))))) := branch (9, 3) p21 p22
theorem p25 : Dead 19 32 (insert (0, 1) (∅)) (insert (2, 1) (insert (9, 1) (insert (6, 6) (∅)))) := branch (6, 12) p23 p24
theorem p28 : Dead 19 32 (insert (2, 1) (insert (0, 1) (∅))) (insert (0, 9) (insert (9, 1) (insert (6, 6) (∅)))) := branch (3, 6) p26 p27
theorem p30 : Dead 19 32 (insert (2, 1) (insert (0, 1) (∅))) (insert (9, 1) (insert (6, 6) (∅))) := branch (0, 9) p28 p29
theorem p31 : Dead 19 32 (insert (0, 1) (∅)) (insert (9, 1) (insert (6, 6) (∅))) := branch (2, 1) p25 p30
theorem p34 : Dead 19 32 (insert (9, 1) (insert (0, 1) (∅))) (insert (4, 1) (insert (6, 6) (∅))) := branch (6, 12) p32 p33
theorem p36 : Dead 19 32 (insert (9, 1) (insert (0, 1) (∅))) (insert (6, 6) (∅)) := branch (4, 1) p34 p35
theorem p37 : Dead 19 32 (insert (0, 1) (∅)) (insert (6, 6) (∅)) := branch (9, 1) p31 p36
theorem p38 : Dead 19 32 (∅) (insert (6, 6) (∅)) := branch (0, 1) p18 p37
theorem p41 : Dead 19 32 (insert (6, 6) (∅)) (insert (12, 3) (insert (11, 6) (∅))) := branch (6, 9) p39 p40
theorem p43 : Dead 19 32 (insert (6, 6) (∅)) (insert (11, 6) (∅)) := branch (12, 3) p41 p42
theorem p47 : Dead 19 32 (insert (11, 1) (insert (11, 6) (insert (6, 6) (∅)))) (∅) := branch (17, 0) p45 p46
theorem p48 : Dead 19 32 (insert (11, 6) (insert (6, 6) (∅))) (∅) := branch (11, 1) p44 p47
theorem p49 : Dead 19 32 (insert (6, 6) (∅)) (∅) := branch (11, 6) p43 p48
theorem p50 : Dead 19 32 (∅) (∅) := branch (6, 6) p38 p49
theorem lower (S : Finset Pt) (hd : Dominates 19 S) : 33 ≤ S.card := by
 by_contra! h; exact p50 S hd (by omega) (empty_subset _) (by simp)
end WagonLP19
