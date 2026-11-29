import WagonConstruct
namespace WagonSmall
open WagonGeom Finset

def ball (v : Pt) : Finset Pt := let (a,b):=v; {(a,b),(a+1,b),(a-1,b),(a,b+1),(a,b-1),(a+1,b-1),(a-1,b+1)}
theorem in_ball (u v : Pt) : v ∈ ball u ↔ near u v := by rcases u with ⟨a,b⟩; simp [ball,near]

def cost (w : Pt → ℕ) (p : Pt) := ∑ v ∈ ball p, w v

theorem weak_dual {n : ℕ} {S : Finset Pt} (hd : Dominates n S) (w : Pt→ℕ) :
    ∑ v∈board n, w v ≤ ∑ p∈S, cost w p := by
  have cov := (dominates_iff.mp hd).2
  calc
    _ ≤ ∑ v∈board n, ∑ p∈S, if v∈ball p then w v else 0 := by
      apply sum_le_sum; intro v hv; obtain ⟨p,hp,hm⟩ := cov v hv
      have le := single_le_sum (f:=fun p => if v∈ball p then w v else 0) (fun p _ => Nat.zero_le _) hp
      simpa only [if_pos (in_ball p v |>.2 hm)] using le
    _ = ∑ p∈S, ∑ v∈(board n).filter (·∈ball p), w v := by rw [sum_comm]; simp only [sum_filter]
    _ ≤ _ := by apply sum_le_sum; intro p _; apply sum_le_sum_of_subset_of_nonneg; exact fun v h => (mem_filter.mp h).2; intros; omega

def Dead (n k : ℕ) (Y N : Finset Pt) := ∀ S, Dominates n S → S.card≤k → Y⊆S → Disjoint N S → False

theorem branch {n k : ℕ} {Y N : Finset Pt} (p : Pt) (l : Dead n k Y (insert p N)) (r : Dead n k (insert p Y) N) : Dead n k Y N := by
  intro S hd sm hy hn; by_cases h : p∈S
  · exact r S hd sm (insert_subset h hy) hn
  · exact l S hd sm hy (disjoint_insert_left.mpr ⟨h,hn⟩)

def weight (n width word : ℕ) (p : Pt) : ℕ := if 0≤p.1 ∧ 0≤p.2 ∧ p.1+p.2<n then
 (word >>> (width*(n*p.1.toNat+p.2.toNat)))%2^width else 0

noncomputable def leafOK (n k : ℕ) (Y N : Finset Pt) (M width word : ℕ) :=
 let w := weight n width word
 decide (M*(k-Y.card) < ∑ v∈board n, w v) && decide (∀ d∈board n, d∈N ∨ cost w d ≤ if d∈Y then 0 else M)

theorem leaf {n k : ℕ} {Y N : Finset Pt} (M width word : ℕ) (h : leafOK n k Y N M width word = true) : Dead n k Y N := by
  intro S hd sm hy hn; let w := weight n width word
  obtain ⟨total,caps⟩ := Bool.and_eq_true_iff.mp h
  have total' := of_decide_eq_true total
  have upper (p : Pt) (hp : p∈S) : cost w p ≤ if p∈Y then 0 else M := by
    have H := (of_decide_eq_true caps) p (hd.1 hp)
    exact H.resolve_left (fun h => Finset.disjoint_left.mp hn h hp)
  have le := (weak_dual hd w).trans (sum_le_sum upper)
  have eq : (∑ p∈S, if p∈Y then 0 else M) = (S.card-Y.card)*M := by
    have e : S.filter (fun p => p∉Y) = S\Y := by ext; simp
    rw [←card_sdiff_of_subset hy,←e]; simp [←Finset.sum_boole,ite_not,Finset.sum_ite]
  rw [eq] at le; have h' := Nat.mul_le_mul_left M (Nat.sub_le_sub_right sm Y.card)
  rw [Nat.mul_comm] at le; exact (Nat.not_lt_of_ge (le.trans h')) total'
end WagonSmall
