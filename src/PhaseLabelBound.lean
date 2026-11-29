import A251PhaseFinal
namespace A251Phase
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem label_lt (a b : Fin 512) : label b (need a b) < 310 := by
 have tab : (List.range 512).all (fun i => (ts i).all (fun t => decide (label i t < 310))) = true := by decide +kernel
 have inRow := Bool.and_eq_true_iff.mp (H0 b a (Nat.zero_le _) b.isLt (Nat.zero_le _) a.isLt)
 have row := List.all_eq_true.mp tab b.val (List.mem_range.mpr b.isLt)
 exact of_decide_eq_true (List.all_eq_true.mp row (need a b) (List.contains_iff_mem.mp inRow.1))
#print axioms label_lt
end A251Phase
