import WagonUpperProof
namespace WagonConstruct
set_option maxHeartbeats 2000000
open WagonCount WagonUpper WagonUpperProof WagonGeom Finset

theorem dominates {n : ℕ} (hn : 21≤n) : Dominates n (D n) := by
  rw [dominates_iff]; refine ⟨filter_subset _ _,?_⟩
  rintro ⟨a,b⟩ hv; rw [mem_board] at hv
  let x := a.toNat; let y := b.toNat; let z := ((n:ℤ)-1-a-b).toNat
  have H : x+y+z+1=n := by dsimp [x,y,z]; omega
  have cov := cover_all x y z (by omega)
  simp only [covers,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at cov
  have witness (i j k : ℕ) (h : i+j+k+1=n) (s : sel i j k=true) (w : near (i,j) (a,b)) : ∃ u∈D n, near u (a,b) := by
    refine ⟨(i,j),mem_filter.mpr ⟨mem_board.mpr ⟨by positivity,by positivity,by omega⟩,?_⟩,w⟩
    simp only [Int.toNat_natCast]; convert s using 2 <;> omega
  rcases cov with ((s|⟨hx,s|s⟩)|⟨hy,s|s⟩)|⟨hz,s|s⟩
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega
  · apply witness _ _ _ (by omega) s; simp only [near,Prod.mk.injEq]; dsimp only [x,y,z] at *; omega

theorem upper {n : ℕ} (hn : 21≤n) : ∃ S : Finset Pt, Dominates n S ∧ S.card=claimed n := by
  refine ⟨D n,dominates hn,?_⟩
  exact_mod_cast ((selected_card n).symm.trans (count_all hn))
#print axioms upper
end WagonConstruct
