import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

/- Private formalization of the incidence and disjoint-strip argument for A251419.
Vertices have planar coordinates (x,y); third coordinate n-1-x-y is implicit. -/
namespace WagonGeom
noncomputable section
open Finset
abbrev Pt := ℤ × ℤ
def board (n : ℕ) : Finset Pt :=
  (((Ico (0:ℤ) n) ×ˢ (Ico (0:ℤ) n)).filter (fun v => v.1+v.2<n))
@[simp] theorem mem_board {n : ℕ} {x y : ℤ} :
    (x,y) ∈ board n ↔ 0 ≤ x ∧ 0 ≤ y ∧ x+y<n := by
  simp [board]; omega

def hit (v w : Pt) : ℤ := if v=w then 1 else 0
/-- Seven directed slots of a center, including its own vertex. -/
def slots (u v : Pt) : ℤ :=
  hit v u + hit v (u.1+1,u.2) + hit v (u.1-1,u.2) +
  hit v (u.1,u.2+1) + hit v (u.1,u.2-1) +
  hit v (u.1+1,u.2-1) + hit v (u.1-1,u.2+1)
def mult (D : Finset Pt) (v : Pt) : ℤ := ∑ u ∈ D, slots u v
def Dominates (n : ℕ) (D : Finset Pt) : Prop :=
  D ⊆ board n ∧ ∀ v ∈ board n, 1 ≤ mult D v

def missing (n : ℕ) (u : Pt) : ℤ :=
  (if u.1=0 then 2 else 0)+(if u.2=0 then 2 else 0)+
  (if u.1+u.2+1=n then 2 else 0)
private theorem sum_hit (A : Finset Pt) (u : Pt) :
    ∑ v ∈ A, hit v u = if u ∈ A then 1 else 0 := by classical simp [hit]

theorem slots_conserve {n : ℕ} {u : Pt} (hu : u ∈ board n) :
    (∑ v ∈ board n, slots u v) + missing n u = 7 := by
  rcases u with ⟨x,y⟩
  rw [mem_board] at hu
  simp only [slots, sum_add_distrib, sum_hit, mem_board, missing]
  split_ifs <;> omega


/-- Adding one point on each side adjoins exactly one diagonal of n+1 vertices. -/
theorem board_step (n : ℕ) : (board (n+1)).card = (board n).card + (n+1) := by
  classical
  let f : ℤ ↪ Pt := ⟨fun x => (x,(n:ℤ)-x), fun x y h => congrArg Prod.fst h⟩
  let diag := (Ico (0:ℤ) ((n:ℤ)+1)).map f
  have dm (x y : ℤ) : (x,y) ∈ diag ↔ 0 ≤ x ∧ x ≤ n ∧ x+y=n := by
    simp only [diag, mem_map, mem_Ico]
    change (∃ a : ℤ, (0 ≤ a ∧ a < (n:ℤ)+1) ∧ (a,(n:ℤ)-a)=(x,y)) ↔ _
    simp only [Prod.mk.injEq]
    constructor
    · rintro ⟨a,ha,hx,hy⟩; omega
    · intro h; exact ⟨x,by omega,rfl,by omega⟩
  have union_eq : board (n+1) = board n ∪ diag := by
    ext ⟨x,y⟩; simp only [mem_union,mem_board,dm,Nat.cast_add,Nat.cast_one]; omega
  have dj : Disjoint (board n) diag := by
    rw [Finset.disjoint_left]; rintro ⟨x,y⟩ h k
    rw [mem_board] at h; rw [dm] at k; omega
  rw [union_eq, card_union_of_disjoint dj]
  simp [diag]

theorem twice_board_card (n : ℕ) : 2*(board n).card = n*(n+1) := by
  induction n with
  | zero => have he : board 0 = ∅ := by ext ⟨x,y⟩; simp; omega
            simp [he]
  | succ n ih => rw [board_step]; nlinarith

/-- Includes each missing direction exactly once even at a corner. -/
def loss (n : ℕ) (D : Finset Pt) (v : Pt) : ℤ :=
  mult D v - 1 + if v ∈ D then missing n v else 0

theorem loss_identity {n : ℕ} {D : Finset Pt} (hD : D ⊆ board n) :
    (∑ v ∈ board n, loss n D v) = 7 * D.card - (board n).card := by
  classical
  have wall : (∑ v ∈ board n, (if v ∈ D then missing n v else 0)) =
      ∑ v ∈ D, missing n v := by
    rw [← sum_filter]; congr 1; ext v; simp only [mem_filter]; exact and_iff_right_of_imp (fun h => hD h)
  simp only [loss, sum_add_distrib, sum_sub_distrib, sum_const, nsmul_eq_mul, mul_one, wall, mult]
  rw [sum_comm]
  have eq := calc
    (∑ u ∈ D, ∑ v ∈ board n, slots u v) + ∑ u ∈ D, missing n u =
        ∑ u ∈ D, ((∑ v ∈ board n, slots u v) + missing n u) := sum_add_distrib.symm
    _ = ∑ _u ∈ D, (7:ℤ) := sum_congr rfl (fun u hu => slots_conserve (hD hu))
    _ = (D.card:ℤ)*7 := by simp
  omega

theorem loss_nonneg {n : ℕ} {D : Finset Pt} (hd : Dominates n D)
    {v : Pt} (hv : v ∈ board n) : 0 ≤ loss n D v := by
  have h := hd.2 v hv
  have w : 0 ≤ missing n v := by unfold missing; split_ifs <;> decide
  unfold loss; split <;> omega

/-- Three oriented, disjoint charged sectors; use all neighboring centers in mult. -/
def stripCharge (n : ℕ) (D : Finset Pt) (i : Fin 3) : ℤ :=
  ∑ v ∈ board n,
    let x := v.1; let y := v.2; let z := (n:ℤ)-1-x-y
    match i.val with
    | 0 => if y < 8 ∧ 8 ≤ z then loss n D v else 0
    | 1 => if z < 8 ∧ 8 ≤ x then loss n D v else 0
    | _ => if x < 8 ∧ 8 ≤ y then loss n D v else 0

theorem three_strip_bound {n : ℕ} {D : Finset Pt} (hd : Dominates n D) :
    stripCharge n D 0 + stripCharge n D 1 + stripCharge n D 2 ≤
    7 * D.card - (board n).card := by
  rw [← loss_identity hd.1]
  unfold stripCharge
  rw [← sum_add_distrib, ← sum_add_distrib]
  apply sum_le_sum
  intro v hv
  have := loss_nonneg hd hv
  let z := (n:ℤ)-1-v.1-v.2
  change (if v.2<8 ∧ 8≤z then loss n D v else 0) + (if z<8 ∧ 8≤v.1 then loss n D v else 0) + (if v.1<8 ∧ 8≤v.2 then loss n D v else 0) ≤ _
  split_ifs <;> omega

/-- Ordinary closed-neighborhood incidence, with no multiplicity in the definition. -/
def near (u v : Pt) : Prop :=
  v=u ∨ v=(u.1+1,u.2) ∨ v=(u.1-1,u.2) ∨ v=(u.1,u.2+1) ∨
  v=(u.1,u.2-1) ∨ v=(u.1+1,u.2-1) ∨ v=(u.1-1,u.2+1)
private theorem slots_nonneg (u v : Pt) : 0 ≤ slots u v := by
  simp only [slots,hit]; split_ifs <;> decide
private theorem near_iff (u v : Pt) : near u v ↔ 1 ≤ slots u v := by
  simp only [near,slots,hit]; split_ifs <;> simp_all

theorem dominates_iff {n : ℕ} {D : Finset Pt} : Dominates n D ↔
    D ⊆ board n ∧ ∀ v ∈ board n, ∃ u ∈ D, near u v := by
  classical
  refine and_congr_right (fun _ => ?_)
  constructor
  · intro h v hv
    by_contra! bad
    have z : mult D v = 0 := by
      apply sum_eq_zero; intro u hu
      have hn := slots_nonneg u v
      have hb := bad u hu; rw [near_iff] at hb; omega
    have := h v hv; omega
  · rintro h v hv
    obtain ⟨u,hu,hituv⟩ := h v hv
    exact (near_iff u v).mp hituv |>.trans (single_le_sum (fun w _ => slots_nonneg w v) hu)

def claimed (n : ℕ) : ℕ := (n*n+7*n-23)/14
def budget (n : ℕ) : ℤ := 7*((claimed n:ℤ)-1) - ((n*(n+1)/2:ℕ):ℤ) - 3*((n:ℤ)-8)
/-- The precise comparison used by the unrestricted lower-bound transfer. -/
theorem counterexample_budget {n : ℕ} {D : Finset Pt} (hd : Dominates n D)
    (hsmall : D.card < claimed n) :
    stripCharge n D 0 + stripCharge n D 1 + stripCharge n D 2 - 3*((n:ℤ)-8) ≤ budget n := by
  have hc := twice_board_card n
  have hc' : n*(n+1)/2 = (board n).card := by omega
  have h := three_strip_bound hd
  rw [budget,hc']; omega

#print axioms dominates_iff
#print axioms twice_board_card
#print axioms counterexample_budget

#print axioms slots_conserve
#print axioms loss_identity
#print axioms three_strip_bound
end
end WagonGeom
