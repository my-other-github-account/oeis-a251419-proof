import WagonTailDigits
namespace WagonTailProof
open WagonTail WagonGeom WagonEnd WagonMask WagonBoundary WagonCore WagonMiddle WagonKilo WagonPrices
theorem step {h b a c z r : ℕ} (hh : 1≤h ∧ h≤8) (hb : b<2^(h+1)) (hc : c<2^h)
    (hz : z<count h) (hr : r<18) (legal : need h a b &&& cover c = need h a b)
    (rect : Rect h 0 (2^(h+1))) :
    table h b (need h a b) z r ≤ scale r*(B h b+L h c+R (h-1) b) +
      table (h-1) c (need (h-1) b c) (push h b z) r := by
  have ha := Nat.mod_lt a (Nat.two_pow_pos (h+1))
  have h2 : c<2^(h+1) := by rw [pow_succ]; omega
  have e1 := (Bool.and_eq_true_iff.mp (rect b (a%2^(h+1)) (by omega) (by omega) ha)).1
  have e2 := (Bool.and_eq_true_iff.mp (rect b c (by omega) (by omega) h2)).2
  have hl : need h a b ∈ ts h b := by
    have hm := List.contains_iff_mem.mp e1
    change need h (a%2^(h+1)) b ∈ _ at hm; rwa [WagonStrip.truncate_need] at hm
  simp only [Nat.not_le.mpr hc,decide_false,Bool.false_or,Bool.and_eq_true] at e2
  have et := List.all_eq_true.mp e2.2 _ hl
  change ((need h a b &&& cover c != need h a b) || _) = true at et
  simp only [legal,bne_self_eq_false,Bool.false_or] at et
  have eg := List.all_eq_true.mp et z (List.mem_range.mpr hz)
  have el := alu (bound_ix _ _ _ _) (bound_ix _ _ _ _) (of_decide_eq_true e2.1) hr (eq_of_beq eg)
  have ab := (cost_values hh hb).1; have lc := (cost_values hh h2).2
  simp only [show T = need from rfl] at el
  unfold table; push_cast at el; rw [ab,lc] at el
  unfold scale at *; split_ifs at * <;> linarith
end WagonTailProof
