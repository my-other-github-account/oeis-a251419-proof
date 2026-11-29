import WagonMask
namespace WagonStrip
open WagonGeom WagonMask Finset

def height (n j : ℕ) : ℕ := min 8 (n-8-j)
def masks (n : ℕ) (D : Finset Pt) (x : ℤ) := mask D x (height n x.toNat + 1)

/-- Reindex actual charged vertices, not an infinite rectangular super-strip. -/
theorem strip_columns (n : ℕ) (D : Finset Pt) :
    stripCharge n D 0 - (n-8 : ℕ) = ∑ j ∈ range (n-8), column n D j (height n j) := by
  classical
  let rect := (range (n-8)).sigma (fun j => range (height n j))
  let S := (board n).filter fun v => v.2<8 ∧ 8≤(n:ℤ)-1-v.1-v.2
  have e : (∑ p ∈ rect, loss n D ((p.1:ℕ),(p.2:ℕ))) = ∑ v ∈ S, loss n D v := by
    apply sum_bij (fun p _ => ((p.1:ℤ),(p.2:ℤ)))
    · rintro ⟨x,y⟩ hp; simp [rect,height] at hp; simp [S]; omega
    · rintro ⟨x,y⟩ _ ⟨x',y'⟩ _ he; simp at he; obtain ⟨rfl,rfl⟩ := he; rfl
    · rintro ⟨x,y⟩ hv; simp [S] at hv
      refine ⟨⟨x.toNat,y.toNat⟩,?_,?_⟩
      · simp [rect,height]; omega
      · simp; omega
    · intro p _; rfl
  have st : stripCharge n D 0 = ∑ v ∈ S, loss n D v := by
    simp only [S,sum_filter,stripCharge]; rfl
  rw [st,←e]; simp only [rect,sum_sigma,column,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]

private theorem sizes (n j : ℕ) :
    height n j < height n ((j:ℤ)-1).toNat + 1 ∧ height n j ≤ height n ((j:ℤ)+1).toNat + 1 := by
  unfold height; omega

theorem side_column {n : ℕ} {D : Finset Pt} (hd : Dominates n D) {j : ℕ} (hj : j<n-8) :
    let h := height n j; let a := masks n D (j-1:ℤ); let b := masks n D j; let c := masks n D (j+1:ℤ)
    (need h a b &&& cover c = need h a b) ∧
      column n D j h = B h b + R h a + L h c + (if j=0 then 2*pop h b else 0) := by
  dsimp only
  have he := sizes n j
  have hp : 0 < height n j := by unfold height; omega
  have hz : (j:ℤ)+height n j < n := by unfold height; omega
  constructor
  · simpa [masks] using physical_legal hd (j:ℤ) (h:=height n j) (db:=height n j+1)
      (by positivity) (le_of_lt hz) he.1 (by omega) he.2
  · simpa [masks] using column_exact hd.1 (j:ℤ) (h:=height n j) (db:=height n j+1)
      hp hz he.1 (by omega) he.2

-- The larger left mask inherited across a decreasing transition has no
-- spurious influence. The smaller state's incoming representative is in range.
theorem truncate_need (h a b : ℕ) : need h (a % (2^(h+1))) b = need h a b := by
  apply Nat.eq_of_testBit_eq; intro k
  simp only [need,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_or,Nat.testBit_two_pow_sub_one,
    Nat.testBit_shiftRight,Nat.testBit_mod_two_pow]
  by_cases hk : k<h
  · simp [hk,show k<h+1 by omega,show 1+k<h+1 by omega]
  · simp [hk]


/-- Uniform full-column masks only for the (constant-height) forward phase. -/
def full (D : Finset Pt) (x : ℤ) := mask D x 9
def st (D : Finset Pt) (j : ℕ) : ℕ × ℕ :=
  (full D j,need 8 (full D ((j:ℤ)-1)) (full D j))
def legal (s t : ℕ × ℕ) := s.1<512 ∧ t.1<512 ∧ t.2=need 8 s.1 t.1 ∧ s.2 &&& cover t.1 = s.2

theorem path_edges {n : ℕ} {D : Finset Pt} (hd : Dominates n D) {j : ℕ} (hj : j+8≤n) :
    legal (st D j) (st D (j+1)) := by
  have e : (((j+1:ℕ):ℤ)-1)=(j:ℤ) := by omega
  refine ⟨mask_lt _ _ 9,mask_lt _ _ 9,?_,?_⟩
  · simp only [st,e]
  · simpa only [st,full,Nat.cast_add,Nat.cast_one] using physical_legal hd (j:ℤ) (h:=8)
      (da:=9) (db:=9) (dc:=9) (by positivity) (by omega) (by decide) (by decide) (by decide)

def leftWall (D : Finset Pt) := 2*pop 8 (full D 0)
/-- The physical cost before the cut including the initial wall charge and the
left/right crossing correction. Unlike a Bellman value this is not a minimum. -/
def prefixCost (n : ℕ) (D : Finset Pt) (j : ℕ) : ℤ :=
  leftWall D + (∑ k ∈ range j, (column n D k 8 - if k=0 then leftWall D else 0)) +
    R 8 (full D ((j:ℤ)-1)) - L 8 (full D j)

theorem prefix_add {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) {j : ℕ} (hj : j+8<n) :
    prefixCost n D (j+1) = prefixCost n D j + Q 8 (st D j).1 := by
  have h := flat_step hd (j:ℤ) (by omega)
  simp only [prefixCost,sum_range_succ,st,full,Nat.cast_add,Nat.cast_one,add_sub_cancel_right]
  simp only [leftWall,full]
  by_cases e : j=0
  · subst j; norm_num at h ⊢; linarith
  · have e' : (j:ℤ)≠0 := by exact_mod_cast e
    simp only [e,e',if_false] at *; linarith

/-- This is scalarPath applied to an actual dominating set. The remaining
premises concern the numerical certificate only, not existence of mask paths. -/
theorem physical_scalarPath {n : ℕ} {D : Finset Pt} (hd : Dominates n D)
    (scale price : ℤ) (phi : ℕ → ℕ × ℕ → ℤ) (k : ℕ) (hk : k+8≤n)
    (seed : phi 0 (st D 0) ≤ scale * prefixCost n D 0 + price)
    (cert : ∀ j<k, ∀ s t, legal s t → phi (j+1) t ≤ phi j s + scale*Q 8 s.1) :
    phi k (st D k) ≤ scale * prefixCost n D k + price := by
  apply WagonTransfer.scalarPath legal (fun s => scale*Q 8 s.1) phi (st D)
      (fun j => scale*prefixCost n D j + price) seed k
  · intro j hj; exact path_edges hd (by omega)
  · exact cert
  · intro j hj; rw [prefix_add hd.1 (by omega)]; ring

#print axioms strip_columns
#print axioms side_column
#print axioms truncate_need
#print axioms physical_scalarPath
end WagonStrip
