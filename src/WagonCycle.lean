import WagonRight
namespace WagonCycle
open WagonTail WagonRight WagonTailCuts WagonGeom WagonEnd WagonMask WagonStrip WagonFrame WagonBoundary WagonCore WagonMiddle WagonPrices

def sign (n : ℕ) (D : Finset Pt) := start (cut n) (fm D)
noncomputable def side (n : ℕ) (D : Finset Pt) := stripCharge n D 0 - (n-8 : ℕ)
def Blocks := ∀ h, 1≤h → h≤8 → Rect h 0 (2^(h+1))
theorem side_record (bl : Blocks) {n r : ℕ} {D : Finset Pt} (hd : Dominates n D)
    (hn : 22≤n) (hr : r<18) (residue : n%7=res r) (sd : Seed r) :
    target r ≤ scale r*side n D + left r (sign n D) + right r (sign n (turned n D)) := by
  have h6 : 6≤cut n := by unfold cut; omega
  have eq : start (cut n) (fm D) = start 6 (fm D) := by
    unfold start sig; apply Finset.sum_congr rfl; intro i _; have h : U i≤5 := by fin_cases i <;> decide
    simp [show U i≤cut n by omega,show U i≤6 by omega]
  have init := sd (fm D) (real_start hd (by omega)); rw [same_front hd.1 (by omega),same_state hd.1] at init
  have gain := middle_gain hd hr (cut n-6) (by unfold cut; omega)
  rw [show 6+(cut n-6)=cut n by omega] at gain
  have final := right_from_blocks bl hd hn hr residue
  rw [same_corner D (by omega)] at final
  unfold side; rw [cut_identity hd (by omega),mul_add]
  unfold sign; rw [eq]; unfold scale at *; split_ifs at * <;> linarith

theorem period {n : ℕ} (hn : 14≤n) : budget (n+7) = budget n := by
  have pos : 23≤n*n+7*n := by nlinarith
  have E : (n+7)*(n+7)+7*(n+7)-23 = n*n+7*n-23+14*(n+7) := by
    have H : (n+7)*(n+7)+7*(n+7) = n*n+7*n+14*(n+7) := by ring
    rw [H]; omega
  have N : (n+7)*(n+7+1) = n*(n+1)+2*(7*n+28) := by ring
  simp only [budget,claimed,E,N,Nat.add_mul_div_left,show 0<14 by decide,show 0<2 by decide,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]; ring

theorem budget_value {n : ℕ} (hn : 22≤n) : budget n+1 = ([4,0,2,3,3,2,0] : List ℤ)[n%7]! := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n<29
    · interval_cases n <;> decide
    · have he : n-7+7=n := by omega
      have p := period (n:=n-7) (by omega); rw [he] at p; rw [p,ih (n-7) (by omega) (by omega)]
      congr 1; omega

private theorem zeroGlue (h s t u : ℕ) (hc : h<4) (he : color s=h) (X Y Z : ℤ)
    (a : target (6+3*h) ≤ scale (6+3*h)*X + left (6+3*h) s + right (6+3*h) t)
    (b : target (7+3*h) ≤ scale (7+3*h)*Y + left (7+3*h) t + right (7+3*h) u)
    (c : target (8+3*h) ≤ scale (8+3*h)*Z + left (8+3*h) u + right (8+3*h) s) : 4 ≤ X+Y+Z := by
  interval_cases h <;> norm_num [target,scale,left,right,anchor,he] at a b c <;> linarith

private theorem uniformTarget (q : ℕ) (hq : q<7) (hz : q≠0) : target (q-1)=([4,0,2,3,3,2,0]:List ℤ)[q]! := by interval_cases q <;> first | contradiction | decide
/-- Every residual premise is a fixed finite endpoint check, independent of n. -/
theorem lower {n : ℕ} {D : Finset Pt} (bl : Blocks) (sd : ∀ r<18, Seed r) (hd : Dominates n D) (hn : 22≤n) : claimed n ≤ D.card := by
  let E := turned n D; let F := turned n E
  have he := dominates_turned hd; have hf := dominates_turned he
  have endF : turned n F=D := turned_three n D
  have edge {r : ℕ} (hr : r<18) (residue : n%7=res r) := side_record bl hd hn hr residue (sd r hr)
  have edgeE {r : ℕ} (hr : r<18) (residue : n%7=res r) := side_record bl he hn hr residue (sd r hr)
  have edgeF {r : ℕ} (hr : r<18) (residue : n%7=res r) := side_record bl hf hn hr residue (sd r hr)
  by_contra! small
  have budget' : side n D + side n E + side n F ≤ budget n := by
    have z := counterexample_budget hd small
    simp only [side,F,E,side_turn0,side_turn1]; have e : ((n-8:ℕ):ℤ) = (n:ℤ)-8 := by omega
    rw [e]; linarith
  have val := budget_value hn
  let s := sign n D; let t := sign n E; let u := sign n F
  have cyc (r : ℕ) (hr : r<18) (residue : n%7=res r) :
      target r ≤ scale r*side n D + left r s + right r t ∧
      target r ≤ scale r*side n E + left r t + right r u ∧
      target r ≤ scale r*side n F + left r u + right r s := by
    have f := edgeF hr residue
    change target r ≤ scale r*side n F + left r u + right r (sign n (turned n F)) at f
    rw [endF] at f; exact ⟨edge hr residue,edgeE hr residue,f⟩
  let rem := n%7; have hrm : rem<7 := Nat.mod_lt _ (by decide)
  by_cases zero : rem=0
  · let col := color s; have hc : col<4 := Nat.mod_lt _ (by decide)
    have er (q : ℕ) (hq : 6≤q) : n%7=res q := by simpa only [res,if_neg (by omega : ¬q<6)] using zero
    have r0 := (cyc (6+3*col) (by omega) (er _ (by omega))).1
    have r1 := (cyc (7+3*col) (by omega) (er _ (by omega))).2.1
    have r2 := (cyc (8+3*col) (by omega) (er _ (by omega))).2.2
    have g := zeroGlue col s t u hc rfl _ _ _ r0 r1 r2
    change n%7=0 at zero; rw [zero] at val; norm_num at val; omega
  · have h : target (rem-1)=budget n+1 := (uniformTarget rem hrm zero).trans val.symm
    have e := cyc (rem-1) (by omega) (by change rem=res (rem-1); simp [res,show rem-1<6 by omega]; omega)
    obtain ⟨a,b,c⟩ := e; rw [h] at a b c
    simp only [left,right,scale,show rem-1<6 by omega,if_true] at a b c; linarith
#print axioms lower
end WagonCycle
