import WagonTailAll
import WagonCycle
namespace WagonLarge
open WagonTail WagonCycle WagonGeom WagonBoundary WagonPrices WagonStrip WagonFrame WagonEnd WagonRight WagonMiddle WagonCore

theorem blocks : Blocks := by
  intro h h1 h2; interval_cases h
  · exact b_1_0_4
  · exact b_2_0_8
  · exact b_3_0_16
  · exact b_4_0_32
  · exact b_5_0_64
  · exact b_6_0_128
  · exact b_7_0_256
  · exact b_8_0_512

theorem actual_right {n r : ℕ} {D : Finset Pt} (hd : Dominates n D) (hn : 22≤n) (hr : r<18) (he : n%7=res r) :
    target r ≤ phi lab base r (cut n) (st D (cut n)) + scale r*tailCost (tm n D) + right r (finish (cut n) (tm n D)) := right_from_blocks blocks hd hn hr he

theorem large_lower (sd : ∀ r<18, Seed r) {n : ℕ} {D : Finset Pt} (hd : Dominates n D) (hn : 22≤n) : claimed n ≤ D.card := lower blocks sd hd hn

theorem uniform_lower {r : ℕ} (hr : r<6) (sd : Seed r) {n : ℕ} {D : Finset Pt} (hn : 22≤n) (hd : Dominates n D) (hnr : n%7=r+1) : claimed n≤D.card := by
  let E := turned n D; let F := turned n E; have he := dominates_turned hd; have hf := dominates_turned he
  have e : n%7=res r := by simpa only [res,hr,if_true] using hnr
  have a := side_record blocks hd hn (by omega) e sd; have b := side_record blocks he hn (by omega) e sd; have c := side_record blocks hf hn (by omega) e sd
  rw [turned_three] at c
  have hval : target r = budget n + 1 := by
    have h := budget_value hn; rw [hnr] at h; interval_cases r <;> norm_num [target] at h ⊢ <;> omega
  simp only [scale,left,right,hr,if_true,hval] at a b c
  by_contra! bad; have z := counterexample_budget hd bad
  have castsub : ((n-8:ℕ):ℤ) = (n:ℤ)-8 := by omega
  simp only [side,side_turn0,side_turn1,castsub] at a b c; linarith
#print axioms actual_right
#print axioms large_lower
#print axioms uniform_lower
end WagonLarge
