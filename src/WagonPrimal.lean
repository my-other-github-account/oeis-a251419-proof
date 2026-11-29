import WagonPrimalData
namespace WagonPrimal
open WagonGeom WagonSmall WagonGF Finset
set_option maxRecDepth 25000
set_option maxHeartbeats 1000000

def choiceSet (n : ℕ) := (pts n).toFinset

theorem small_upper {n : ℕ} (hn : 1≤n) (hx : n≤20) : Dominates n (choiceSet n) ∧ ((choiceSet n).card:ℤ) = value n := by
  have e : (choiceSet n ⊆ board n ∧ ∀ v∈board n, ∃ p∈choiceSet n, v∈ball p) ∧ ((choiceSet n).card:ℤ)=value n := by interval_cases n <;> decide +kernel
  refine ⟨dominates_iff.mpr ⟨e.1.1,?_⟩,e.2⟩
  intro v hv; obtain ⟨p,hp,hb⟩ := e.1.2 v hv; exact ⟨p,hp,(in_ball _ _).mp hb⟩

theorem all_upper {n : ℕ} (hn : 1≤n) : ∃ D : Finset Pt, Dominates n D ∧ (D.card:ℤ)=value n := by
  by_cases h : n≤20
  · exact ⟨_,small_upper hn h⟩
  · obtain ⟨D,hd,eq⟩ := WagonConstruct.upper (n:=n) (by omega)
    exact ⟨D,hd,by simp [eq,value,show ¬n<14 by omega]⟩
#print axioms all_upper
end WagonPrimal
