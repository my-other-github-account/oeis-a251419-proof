import WagonStrip
namespace WagonFrame
open WagonGeom WagonMask WagonStrip Finset

def turn (n : ℕ) (v : Pt) : Pt := (v.2,(n:ℤ)-1-v.1-v.2)
def back (n : ℕ) (v : Pt) : Pt := ((n:ℤ)-1-v.1-v.2,v.1)
@[simp] theorem back_turn (n : ℕ) (v : Pt) : back n (turn n v)=v := by
  rcases v with ⟨x,y⟩; simp [turn,back]
@[simp] theorem turn_back (n : ℕ) (v : Pt) : turn n (back n v)=v := by
  rcases v with ⟨x,y⟩; simp [turn,back]; ring

def emb (n : ℕ) : Pt ↪ Pt := ⟨turn n, fun a b e => by simpa using congrArg (back n) e⟩
def turned (n : ℕ) (D : Finset Pt) := D.map (emb n)
@[simp] theorem mem_turned (n : ℕ) (D : Finset Pt) (v : Pt) : v ∈ turned n D ↔ back n v ∈ D := by
  simp only [turned,mem_map]; constructor
  · rintro ⟨u,hu,e⟩; change turn n u = v at e; subst v; simpa using hu
  · intro h; exact ⟨back n v,h,turn_back _ _⟩
@[simp] theorem board_back (n : ℕ) (v : Pt) : back n v ∈ board n ↔ v ∈ board n := by
  rcases v with ⟨x,y⟩; simp [back]; omega
@[simp] theorem board_turned (n : ℕ) : turned n (board n)=board n := by ext; simp

theorem occ_turned (n : ℕ) (D : Finset Pt) (x y : ℤ) :
    occ (turned n D) x y = occ D ((n:ℤ)-1-x-y) x := by simp [occ,back]

theorem mult_turned (n : ℕ) (D : Finset Pt) (v : Pt) :
    mult (turned n D) v = mult D (back n v) := by
  rcases v with ⟨x,y⟩; simp only [back,mult_as_rows,occ_turned]; ring_nf

theorem dominates_turned {n : ℕ} {D : Finset Pt} (hd : Dominates n D) : Dominates n (turned n D) := by
  constructor
  · intro v hv; exact (board_back _ _).mp (hd.1 ((mem_turned _ _ _).mp hv))
  · intro v hv; rw [mult_turned]; exact hd.2 _ ((board_back _ _).mpr hv)

theorem loss_turned (n : ℕ) (D : Finset Pt) (v : Pt) : loss n (turned n D) v = loss n D (back n v) := by
  rw [loss,loss,mult_turned,if_congr (mem_turned _ _ _) rfl rfl]
  have me : missing n v = missing n (back n v) := by
    rcases v with ⟨x,y⟩; simp only [missing,back]; split_ifs <;> omega
  rw [me]

private theorem sum_turn (n : ℕ) (f : Pt → ℤ) : (∑ v ∈ board n, f v) = ∑ v ∈ board n, f (turn n v) := by
  conv_lhs => rw [←board_turned n]; unfold turned; rw [sum_map]
  rfl

theorem side_turn0 (n : ℕ) (D : Finset Pt) : stripCharge n (turned n D) 0 = stripCharge n D 1 := by
  unfold stripCharge; rw [sum_turn]; apply sum_congr rfl; rintro ⟨x,y⟩ _
  simp only [loss_turned,back_turn]; simp [turn]

theorem side_turn1 (n : ℕ) (D : Finset Pt) : stripCharge n (turned n D) 1 = stripCharge n D 2 := by
  unfold stripCharge; rw [sum_turn]; apply sum_congr rfl; rintro ⟨x,y⟩ _
  simp only [loss_turned,back_turn]; simp [turn]

theorem turned_three (n : ℕ) (D : Finset Pt) : turned n (turned n (turned n D))=D := by
  ext v; simp only [mem_turned]; rcases v with ⟨x,y⟩; simp [back]; ring_nf

/-- A projected corner bit in the incoming frame and the outgoing frame
is the same physical center, including the last uncharged assisting column. -/
theorem matched_bit (n u v : ℕ) (D : Finset Pt) (hn : 19≤n) (hu : u≤5) (obs : u≤n-16)
    (hv : v=7 ∨ v=8) :
    (masks n (turned n D) u).testBit v = (masks n D ((n:ℤ)-1-u-v)).testBit u := by
  have l : v < height n (u:ℤ).toNat + 1 := by unfold height; omega
  have r : u < height n ((n:ℤ)-1-u-v).toNat + 1 := by unfold height; omega
  simp only [masks,bit_mask,l,r,decide_true,Bool.true_and,occ_turned]

#print axioms dominates_turned
#print axioms side_turn0
#print axioms side_turn1
#print axioms turned_three
#print axioms matched_bit
end WagonFrame
