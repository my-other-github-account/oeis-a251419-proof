import WagonUpper
import WagonGF
namespace WagonCount
set_option linter.unusedSimpArgs false
open WagonGeom WagonUpper Finset
abbrev Fn := ℤ → ℤ → ℤ → ℤ
noncomputable def I (n : ℕ) (f : Fn) : ℤ := ∑ v∈board n, f v.1 v.2 ((n:ℤ)-1-v.1-v.2)
def shift (dx dy dz : ℤ) (f : Fn) : Fn := fun a b c =>
  if dx≤a ∧ dy≤b ∧ dz≤c then f (a-dx) (b-dy) (c-dz) else 0
def delta (dx dy dz : ℤ) (f : Fn) : Fn := fun a b c => f a b c - shift dx dy dz f a b c

theorem shift_sum (n : ℕ) (f : Fn) {x y z : ℤ} (hx : 0≤x) (hy : 0≤y) (hz : 0≤z) (s : x+y+z=7) : I (n+7) (shift x y z f) = I n f := by
  unfold I shift; rw [←sum_filter]; apply sum_bij (fun v _ => (v.1-x,v.2-y))
  · rintro ⟨a,b⟩ h; simp only [mem_filter,mem_board,Nat.cast_add,Nat.cast_ofNat] at h; rw [mem_board]; omega
  · rintro ⟨a,b⟩ _ ⟨u,v⟩ _ h; simp at h; obtain ⟨rfl,rfl⟩ := h; rfl
  · rintro ⟨a,b⟩ h; rw [mem_board] at h; refine ⟨(a+x,b+y),?_,?_⟩
    · simp only [mem_filter,mem_board,Nat.cast_add,Nat.cast_ofNat]; omega
    · simp
  · rintro ⟨a,b⟩ _; simp only [Nat.cast_add,Nat.cast_ofNat]; congr 1; omega

theorem delta_sum (n : ℕ) (f : Fn) {x y z : ℤ} (hx : 0≤x) (hy : 0≤y) (hz : 0≤z) (s : x+y+z=7) : I (n+7) (delta x y z f) = I (n+7) f - I n f := by
  rw [←shift_sum n f hx hy hz s]; unfold I delta; rw [sum_sub_distrib]

def selected : Fn := fun a b c => if sel a.toNat b.toNat c.toNat then 1 else 0
noncomputable def D (n : ℕ) := (board n).filter fun v => sel v.1.toNat v.2.toNat ((n:ℤ)-1-v.1-v.2).toNat

theorem selected_card (n : ℕ) : I n selected = (D n).card := by
  unfold I selected D; simp [sum_boole]

theorem key_shift (a : ℤ) (h : 16≤a) : key (a-7).toNat = key a.toNat := by unfold key; split_ifs <;> omega

private theorem dp (a b c : ℤ) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hg : 46≤a+b+c) :
    delta 7 0 0 (delta 0 7 0 (delta 0 0 7 selected)) a b c=0 := by
  unfold delta shift; simp only [ha,hb,hc,true_and,and_true,sub_zero]
  by_cases A : 7≤a <;> by_cases B' : 7≤b <;> by_cases C : 7≤c
  all_goals simp only [A,B',C,if_pos,if_false,if_true,not_false_eq_true,and_true,true_and,false_and,and_false]
  all_goals try simp only [show 0≤a-7 ↔ 7≤a by omega,show 0≤b-7 ↔ 7≤b by omega,A,B',true_and,false_and,and_true,and_false,if_false,if_true]
  all_goals have or : 16≤a ∨ 16≤b ∨ 16≤c := by omega
  all_goals rcases or with H|H|H <;> first | omega | (unfold selected sel; simp only [key_shift _ H]; ring)

/-- Mixed seventh-step difference vanishes beyond the finite boundary cube. -/
theorem third (n : ℕ) (hn : 47≤n+21) : I (n+21) selected - 3*I (n+14) selected + 3*I (n+7) selected - I n selected = 0 := by
  let A := delta 0 0 7 selected; let B := delta 0 7 0 A
  have h : I (n+21) (delta 7 0 0 B)=0 := by
    unfold I; apply sum_eq_zero; rintro ⟨a,b⟩ hv; rw [mem_board] at hv
    apply dp <;> push_cast at * <;> omega
  have H1 := delta_sum (n+14) B (x:=7) (y:=0) (z:=0) (by decide) (by decide) (by decide) (by decide)
  have H2 (i : ℕ) := delta_sum i A (x:=0) (y:=7) (z:=0) (by decide) (by decide) (by decide) (by decide)
  have H3 (i : ℕ) := delta_sum i selected (x:=0) (y:=0) (z:=7) (by decide) (by decide) (by decide) (by decide)
  change I (n+21) (delta 7 0 0 B) = I (n+21) B-I (n+14) B at H1
  rw [H1] at h; dsimp only [B] at h; rw [H2 (n+14),H2 (n+7)] at h
  dsimp only [A] at h; rw [H3 (n+14),H3 (n+7),H3 n] at h; linarith
end WagonCount
