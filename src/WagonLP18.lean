import WagonLP18B000
import WagonLP18B001
import WagonLP18B002
import WagonLP18B003
import WagonLP18B004
namespace WagonLP18
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 18 29 (∅) (insert (6, 0) (insert (4, 0) (insert (0, 1) (insert (3, 11) (∅))))) := branch (6, 8) p0 p1
theorem p5 : Dead 18 29 (insert (6, 0) (∅)) (insert (4, 0) (insert (0, 1) (insert (3, 11) (∅)))) := branch (8, 8) p3 p4
theorem p6 : Dead 18 29 (∅) (insert (4, 0) (insert (0, 1) (insert (3, 11) (∅)))) := branch (6, 0) p2 p5
theorem p9 : Dead 18 29 (insert (4, 0) (∅)) (insert (7, 0) (insert (0, 1) (insert (3, 11) (∅)))) := branch (11, 3) p7 p8
theorem p11 : Dead 18 29 (insert (4, 0) (∅)) (insert (0, 1) (insert (3, 11) (∅))) := branch (7, 0) p9 p10
theorem p12 : Dead 18 29 (∅) (insert (0, 1) (insert (3, 11) (∅))) := branch (4, 0) p6 p11
theorem p15 : Dead 18 29 (insert (0, 1) (∅)) (insert (6, 0) (insert (3, 9) (insert (3, 3) (insert (3, 11) (∅))))) := branch (1, 5) p13 p14
theorem p17 : Dead 18 29 (insert (0, 1) (∅)) (insert (3, 9) (insert (3, 3) (insert (3, 11) (∅)))) := branch (6, 0) p15 p16
theorem p20 : Dead 18 29 (insert (3, 9) (insert (0, 1) (∅))) (insert (3, 3) (insert (3, 11) (∅))) := branch (1, 13) p18 p19
theorem p21 : Dead 18 29 (insert (0, 1) (∅)) (insert (3, 3) (insert (3, 11) (∅))) := branch (3, 9) p17 p20
theorem p24 : Dead 18 29 (insert (3, 3) (insert (0, 1) (∅))) (insert (6, 8) (insert (3, 11) (∅))) := branch (3, 8) p22 p23
theorem p26 : Dead 18 29 (insert (3, 3) (insert (0, 1) (∅))) (insert (3, 11) (∅)) := branch (6, 8) p24 p25
theorem p27 : Dead 18 29 (insert (0, 1) (∅)) (insert (3, 11) (∅)) := branch (3, 3) p21 p26
theorem p28 : Dead 18 29 (∅) (insert (3, 11) (∅)) := branch (0, 1) p12 p27
theorem p31 : Dead 18 29 (insert (3, 11) (∅)) (insert (8, 6) (insert (6, 3) (insert (1, 16) (∅)))) := branch (3, 6) p29 p30
theorem p33 : Dead 18 29 (insert (3, 11) (∅)) (insert (6, 3) (insert (1, 16) (∅))) := branch (8, 6) p31 p32
theorem p36 : Dead 18 29 (insert (6, 3) (insert (3, 11) (∅))) (insert (1, 16) (∅)) := branch (1, 8) p34 p35
theorem p37 : Dead 18 29 (insert (3, 11) (∅)) (insert (1, 16) (∅)) := branch (6, 3) p33 p36
theorem p40 : Dead 18 29 (insert (1, 16) (insert (3, 11) (∅))) (insert (3, 6) (insert (8, 3) (∅))) := branch (8, 6) p38 p39
theorem p42 : Dead 18 29 (insert (1, 16) (insert (3, 11) (∅))) (insert (8, 3) (∅)) := branch (3, 6) p40 p41
theorem p45 : Dead 18 29 (insert (8, 3) (insert (1, 16) (insert (3, 11) (∅)))) (∅) := branch (8, 8) p43 p44
theorem p46 : Dead 18 29 (insert (1, 16) (insert (3, 11) (∅))) (∅) := branch (8, 3) p42 p45
theorem p47 : Dead 18 29 (insert (3, 11) (∅)) (∅) := branch (1, 16) p37 p46
theorem p48 : Dead 18 29 (∅) (∅) := branch (3, 11) p28 p47
theorem lower (S : Finset Pt) (hd : Dominates 18 S) : 30 ≤ S.card := by
 by_contra! h; exact p48 S hd (by omega) (empty_subset _) (by simp)
end WagonLP18
