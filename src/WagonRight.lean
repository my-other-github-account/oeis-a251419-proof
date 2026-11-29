import WagonTailCuts
namespace WagonRight
open WagonTail WagonTailProof WagonTailCuts WagonGeom WagonEnd WagonMask WagonStrip WagonBoundary WagonCore WagonMiddle WagonPrices Finset

def accum (m : ℕ → ℕ) : ℕ → ℕ
 | 0 => 0
 | k+1 => push (8-k) (m k) (accum m k)

theorem tag_bound (m : ℕ → ℕ) {k : ℕ} (hk : k≤8) : accum m k < count (8-k) := by
  induction k with
  | zero => change 0<1; decide
  | succ k ih =>
    have hi := ih (by omega); have h : 1≤8-k ∧ 8-k≤8 := by omega
    have kl : k≤7 := by omega
    have eq : count (8-k) * 2^width (8-k) = count (8-(k+1)) := by interval_cases k <;> decide
    rw [←eq,accum,push]
    calc
      _ < (accum m k+1)*2^width (8-k) := by rw [Nat.succ_mul]; exact Nat.add_lt_add_left (Nat.mod_lt _ (Nat.two_pow_pos _)) _
      _ ≤ _ := Nat.mul_le_mul_right _ hi

def bit (b i : ℕ) := if b.testBit i then 1 else 0
def obsVal (h b : ℕ) := match h with
 | 0 => bit b 0
 | 1 => bit b 0 + 2*bit b 1
 | 2 => bit b 1 + 2*bit b 2
 | 3 => bit b 2 + 2*bit b 3
 | 4 => bit b 3
 | 5 => bit b 5
 | _ => 0

theorem pushed (h b z : ℕ) (hh : h≤8) (hb : b<512) : push h b z = z*2^width h + obsVal h b := by
  have e : ∀ i : Fin 9, ∀ a : Fin 512, (a.val >>> offset i.val)%2^width i.val = obsVal i.val a.val := by decide +kernel
  exact congrArg (_ + ·) (e ⟨h,by omega⟩ ⟨b,hb⟩)

set_option maxHeartbeats 2000000 in
theorem decoded {m : ℕ → ℕ} (hb : ∀ k≤8, m k<512) {x : ℕ} (hx : 5≤x) :
    push 0 (m 8) (accum m 8) = finish x m := by
  have hu (i : Fin 9) : U i≤x := by
    have le : U i≤5 := by fin_cases i <;> decide
    omega
  simp only [finish,sig,hu,true_and]
  simp [accum,pushed _ _ _ (by decide : 0≤8) (hb 8 (by decide)),Fin.sum_univ_succ,U,V,Matrix.cons_val_zero,Matrix.cons_val_succ]
  -- reduce each of the eight remaining fixed height pushes without evaluating m.
  simp only [pushed _ _ _ (by decide : 1≤8) (hb 7 (by decide)),pushed _ _ _ (by decide : 2≤8) (hb 6 (by decide)),
    pushed _ _ _ (by decide : 3≤8) (hb 5 (by decide)),pushed _ _ _ (by decide : 4≤8) (hb 4 (by decide)),
    pushed _ _ _ (by decide : 5≤8) (hb 3 (by decide)),pushed _ _ _ (by decide : 6≤8) (hb 2 (by decide)),
    pushed _ _ _ (by decide : 7≤8) (hb 1 (by decide)),pushed _ _ _ (by decide : 8≤8) (hb 0 (by decide))]
  norm_num [width,obsVal]
  have wk (p : Prop) [Decidable p] (q : ℕ) : (if p then q else 0) = (if p then 1 else 0)*q := by split <;> simp
  unfold bit
  simp only [Nat.testBit_zero,decide_eq_true_eq]
  rw [wk _ 2, wk _ 4, wk _ 8, wk _ 16, wk _ 32, wk _ 64, wk _ 128, wk _ 256]
  ring

/-- All numeric taper blocks are finite; this theorem composes them on the
actual physical run including its last uncharged assisting mask. -/
theorem right_from_blocks (blocks : ∀ h, 1≤h → h≤8 → Rect h 0 (2^(h+1)))
    {n r : ℕ} {D : Finset Pt} (hd : Dominates n D) (hn : 22≤n) (hr : r<18) (residue : n%7=res r) :
    target r ≤ phi lab base r (cut n) (st D (cut n)) + scale r*tailCost (tm n D) + right r (finish (cut n) (tm n D)) := by
  let m := tm n D
  have bnd (k : ℕ) (hk : k≤8) := tm_lt D (show 19≤n by omega) hk
  have sml (k : ℕ) (hk : k≤8) : m k<512 := by
    have le := bnd k hk; apply lt_of_lt_of_le le; change 2^_ ≤ 2^9; apply Nat.pow_le_pow_right (by decide); omega
  let w := fun k => table (8-k) (m k) (need (8-k) (prev n D k) (m k)) (accum m k) r
  have trace (k : ℕ) (hk : k≤8) : w 0 ≤ scale r * (∑ j ∈ range k, unitCost j (m j) (m (j+1))) + w k := by
    induction k with
    | zero => simp
    | succ k ih =>
      have hh : k<8 := by omega
      have hh1 : 1≤8-k ∧ 8-k≤8 := by omega
      have hc := bnd (k+1) hk; rw [show 8-(k+1)+1=8-k by omega] at hc
      have t := step hh1 (bnd k (by omega)) hc (tag_bound m (show k≤8 by omega)) hr (end_edge hd (by omega) hh).1 (blocks _ hh1.1 hh1.2)
      have aux : w k ≤ scale r * unitCost k (m k) (m (k+1)) + w (k+1) := by
        simpa only [w,unitCost,accum,prev_succ,show 8-k-1=7-k by omega,show 8-(k+1)=7-k by omega,m] using t
      rw [sum_range_succ,mul_add]; linarith [ih (by omega)]
  have footok := foot (bnd 8 (by decide)) (tag_bound m (show 8≤8 by decide)) hr
  have foot' : w 8 ≤ right r (finish (cut n) m) := by
    rw [←decoded sml (show 5≤cut n by unfold cut; omega)]
    simpa only [w,show 8-8=0 by decide,show ∀ x y, need 0 x y = 0 from fun x y => by simp [need]] using footok
  let b := m 0; let a := prev n D 0
  have hm := (Bool.and_eq_true_iff.mp (blocks 8 (by decide) (by decide) b (a%512) (by omega) (by simpa [b] using sml 0 (by decide)) (Nat.mod_lt _ (by decide)))).1
  have ht : need 8 a b ∈ ts 8 b := by
    have ht := List.contains_iff_mem.mp hm; change need 8 (a%2^(8+1)) b ∈ _ at ht; rwa [truncate_need] at ht
  have ct := cutTable (sml 0 (by decide)) ht hr
  have ph : phi lab base r (cut n) (st D (cut n)) = phi lab base r (j0 r) (b,need 8 a b) := by
    have ej : cut n%7 = j0 r%7 := by unfold cut j0; omega
    simp only [phi,idx,ej,b,a,m,tm_full (n:=n) D (by omega),prev_full (n:=n) D (by omega),st]
  rw [ph]; change target r ≤ _ + scale r*(L 8 b+_) + _
  change target r ≤ phi lab base r (j0 r) (b,need 8 a b) + scale r*(lVal 8 b:ℤ) + w 0 at ct
  rw [(cost_values (h:=8) (by decide) (sml 0 (by decide))).2] at ct
  rw [mul_add]; linarith [trace 8 (by decide)]
#print axioms right_from_blocks
end WagonRight
