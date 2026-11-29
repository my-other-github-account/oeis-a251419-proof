import WagonCore
import WagonFrame
namespace WagonEnd
open WagonGeom WagonMask WagonStrip WagonFrame Finset

-- Tail indexed by distance forward from the cut, including assisting mask 8.
def cut (n : ℕ) := n-16
def tm (n : ℕ) (D : Finset Pt) (k : ℕ) := masks n D ((cut n:ℤ)+k)
def prev (n : ℕ) (D : Finset Pt) (k : ℕ) := masks n D ((cut n:ℤ)+k-1)
def unitCost (k b c : ℕ) : ℤ := B (8-k) b + L (8-k) c + R (7-k) b
def tailCost (m : ℕ → ℕ) := L 8 (m 0) + ∑ k ∈ range 8, unitCost k (m k) (m (k+1))

theorem height_end {n k : ℕ} (hn : 19≤n) (hk : k≤8) : height n (cut n+k) = 8-k := by
  unfold height cut; omega

theorem tm_lt {n k : ℕ} (D : Finset Pt) (hn : 19≤n) (hk : k≤8) : tm n D k < 2^(8-k+1) := by
  unfold tm masks
  rw [show ((cut n:ℤ)+(k:ℤ)).toNat = cut n+k by omega,height_end hn hk]; exact mask_lt _ _ _

theorem tm_full {n : ℕ} (D : Finset Pt) (hn : 19≤n) : tm n D 0 = full D (cut n) := by
  simp [tm,masks,height,full,cut]; congr 1; omega

theorem prev_full {n : ℕ} (D : Finset Pt) (hn : 19≤n) : prev n D 0 = full D ((cut n:ℤ)-1) := by
  unfold prev masks full; simp only [Nat.cast_zero,add_zero]
  congr 1; unfold height cut; omega

theorem end_edge {n : ℕ} {D : Finset Pt} (hd : Dominates n D) (hn : 19≤n) {k : ℕ} (hk : k<8) :
    let h := 8-k; let a := prev n D k; let b := tm n D k; let c := tm n D (k+1)
    need h a b &&& cover c = need h a b ∧
    column n D (cut n+k:ℕ) h = B h b + R h a + L h c := by
  have hj : cut n+k<n-8 := by unfold cut; omega
  have hz : cut n+k≠0 := by unfold cut; omega
  simpa only [height_end hn (le_of_lt hk),hz,if_false,add_zero,tm,prev,
    Nat.cast_add,Nat.cast_one,add_assoc] using side_column hd hj

theorem prev_succ (n k : ℕ) (D : Finset Pt) : prev n D (k+1) = tm n D k := by
  unfold prev tm; congr 1; omega

private theorem before_cut {n : ℕ} (D : Finset Pt) (hn : 19≤n) :
    (∑ j ∈ range (cut n), column n D j (height n j)) + R 8 (prev n D 0) =
    prefixCost n D (cut n) + L 8 (tm n D 0) := by
  have h : ∀ j∈range (cut n), height n j = 8 := by
    intro j hj; have := mem_range.mp hj; unfold height cut at *; omega
  rw [sum_congr rfl (fun (j : ℕ) hj => congrArg (column n D j) (h j hj)),prefixCost,tm_full D hn,prev_full D hn,sum_sub_distrib]
  simp [show 0<cut n by unfold cut; omega]

theorem cut_identity {n : ℕ} {D : Finset Pt} (hd : Dominates n D) (hn : 19≤n) :
    stripCharge n D 0 - (n-8 : ℕ) = prefixCost n D (cut n) + tailCost (tm n D) := by
  have eq (k : ℕ) (hk : k≤8) :
      (∑ j ∈ range (cut n+k), column n D j (height n j)) + R (8-k) (prev n D k) =
      prefixCost n D (cut n) + L 8 (tm n D 0) + ∑ j ∈ range k, unitCost j (tm n D j) (tm n D (j+1)) := by
    induction k with
    | zero => simpa using before_cut D hn
    | succ k ih =>
      have hh : k<8 := by omega
      have step := (end_edge hd hn hh).2
      have IH := ih (by omega)
      rw [←Nat.add_assoc,sum_range_succ,sum_range_succ,height_end hn (le_of_lt hh),step,prev_succ]
      unfold unitCost at IH ⊢; rw [show 8-(k+1)=7-k by omega]; linarith
  have hh := eq 8 (by decide)
  have e : cut n+8=n-8 := by unfold cut; omega
  rw [strip_columns,←e]
  simpa only [Nat.sub_self,R,pop,range_zero,sum_empty,zero_add,add_zero,tailCost,add_assoc] using hh

#print axioms cut_identity
end WagonEnd
