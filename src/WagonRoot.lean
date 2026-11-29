import WagonLarge
import WagonPrimal
namespace WagonRoot
open WagonGeom WagonGF WagonBoundary WagonLarge WagonPrimal
noncomputable section
private theorem exists_dom (n : ℕ) : ∃ k : ℕ, ∃ S : Finset Pt, Dominates n S ∧ S.card=k := by
  cases n with
  | zero => refine ⟨0,∅,?_,by simp⟩; apply dominates_iff.mpr; simp [board]
  | succ n => obtain ⟨S,hd,_⟩ := all_upper (n:=n+1) (by omega); exact ⟨S.card,S,hd,rfl⟩
/-- Ordinary domination number of the board with a+b+c=n-1, including the
empty convention at n=0 for generating functions. -/
noncomputable def gamma (n : ℕ) : ℕ := by classical exact Nat.find (exists_dom n)
theorem attained (n : ℕ) : ∃ S : Finset Pt, Dominates n S ∧ S.card=gamma n := by
  classical
  exact Nat.find_spec (exists_dom n)
theorem le_card {n : ℕ} {S : Finset Pt} (hd : Dominates n S) : gamma n≤S.card := by
  classical
  exact Nat.find_min' (exists_dom n) ⟨S,hd,rfl⟩

theorem from_lower (small : ∀ n, 1≤n → n≤21 → ∀ S : Finset Pt, Dominates n S → value n ≤ (S.card:ℤ))
    (lefts : ∀ r<18, Seed r) (n : ℕ) : (gamma n:ℤ)=value n := by
  by_cases hz : n=0
  · subst n; have hd : Dominates 0 ∅ := by apply dominates_iff.mpr; simp [board]
    have le := le_card hd; simp at le; rw [le]; decide
  obtain ⟨S,hd,eq⟩ := attained n
  obtain ⟨U,hu,cu⟩ := all_upper (n:=n) (by omega); have le := le_card hu
  by_cases h : n≤21
  · have lo := small n (by omega) h S hd; omega
  · have lo := large_lower lefts hd (by omega); simp only [value,if_neg (by omega : ¬n<14)] at *; omega

theorem series_of_values (h : ∀ n, (gamma n:ℤ)=value n) :
    ((PowerSeries.X:PowerSeries ℤ)-1)^2*(PowerSeries.X^7-1)*PowerSeries.mk (fun n => (gamma n:ℤ)) = numerator PowerSeries.X := by
  rw [funext h]; exact generating_function
#print axioms from_lower
#print axioms series_of_values
end
end WagonRoot
