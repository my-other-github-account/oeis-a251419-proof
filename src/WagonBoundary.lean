import WagonEnd
import WagonPrices
namespace WagonBoundary
open WagonGeom WagonMask WagonStrip WagonFrame WagonCore WagonMiddle WagonEnd Finset

def U : Fin 9 → ℕ := ![0,0,1,1,2,2,3,3,5]
def V : Fin 9 → ℕ := ![7,8,7,8,7,8,7,8,7]
def sig (x : ℕ) (f : Fin 9 → Bool) := ∑ i : Fin 9, if U i≤x ∧ f i then 2^i.val else 0
def start (x : ℕ) (m : ℕ → ℕ) := sig x fun i => (m (U i)).testBit (V i)
def finish (x : ℕ) (m : ℕ → ℕ) := sig x fun i => (m (15-U i-V i)).testBit (U i)
def fm (D : Finset Pt) (j : ℕ) := full D j
def incoming (m : ℕ → ℕ) (j : ℕ) := if j=0 then 0 else m (j-1)
def state (m : ℕ → ℕ) (j : ℕ) := (m j,need 8 (incoming m j) (m j))
def front (m : ℕ → ℕ) (x : ℕ) : ℤ := 2*pop 8 (m 0)-L 8 (m 0) + ∑ j ∈ range x, Q 8 (m j)
def Admissible (x : ℕ) (m : ℕ → ℕ) : Prop := (∀ j≤x, m j<512) ∧
  ∀ j<x, (state m j).2 &&& cover (m (j+1)) = (state m j).2

theorem neg_mask {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) : full D (-1)=0 := by
  apply Nat.eq_of_testBit_eq; intro i
  have em : ((-1:ℤ),(i:ℤ)) ∉ D := fun h => (by have := mem_board.mp (hd h); omega)
  simp [full,bit_mask,occ,em]

theorem same_state {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (j : ℕ) : state (fm D) j = st D j := by
  cases j with
  | zero => simp [state,incoming,fm,st,neg_mask hd]
  | succ j => simp [state,incoming,fm,st]

theorem same_front {n x : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (hx : x+8≤n) :
    front (fm D) x = prefixCost n D x := by
  induction x with
  | zero => simp [front,fm,prefixCost,leftWall,neg_mask hd,R,pop,WagonMask.val]
  | succ x ih => rw [prefix_add hd (by omega),←ih (by omega)]; unfold front; rw [sum_range_succ]; simp [fm,st]; ring

theorem real_start {n x : ℕ} {D : Finset Pt} (hd : Dominates n D) (hx : x+8≤n) : Admissible x (fm D) := by
  refine ⟨fun _ _ => mask_lt _ _ 9,?_⟩
  intro j hj; rw [same_state hd.1]; exact (path_edges hd (by omega)).2.2.2

theorem same_corner {n : ℕ} (D : Finset Pt) (hn : 19≤n) :
    finish (cut n) (tm n D) = start (cut n) (fm (turned n D)) := by
  unfold finish start sig; apply sum_congr rfl; intro i _
  by_cases obs : U i ≤ cut n
  · have hu : U i ≤ 5 := by fin_cases i <;> decide
    have hv : V i=7 ∨ V i=8 := by fin_cases i <;> decide
    have hs : U i+V i≤15 := by omega
    have h := matched_bit n (U i) (V i) D hn hu obs hv
    have e : (cut n:ℤ)+((15-U i-V i:ℕ):ℤ)=(n:ℤ)-1-U i-V i := by unfold cut; omega
    have eq : masks n (turned n D) (U i) = fm (turned n D) (U i) := by
      unfold masks fm full; simp only [Int.toNat_natCast]; congr 1; unfold height cut at *; omega
    rw [eq] at h; simp only [tm,e,h,obs,true_and]
  · simp [obs]

def Seed (r : ℕ) := ∀ m, Admissible 6 m →
  phi lab base r 6 (state m 6) ≤ WagonPrices.scale r * front m 6 + WagonPrices.left r (start 6 m)

#print axioms same_corner
#print axioms same_front
end WagonBoundary
