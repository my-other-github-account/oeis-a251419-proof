import Mathlib.Tactic
/- All 126 record/phase inequalities can be checked together with ordinary
natural-number addition. This semantic lemma rules out cross-digit carries. -/
namespace WagonKilo

def digit (x j : ℕ) : ℕ := (x >>> (10*j)) % 1024
@[simp] theorem digit_zero (x : ℕ) : digit x 0 = x%1024 := by simp [digit]
theorem digit_succ (x j : ℕ) : digit x (j+1) = digit (x/1024) j := by
  unfold digit; simp only [Nat.shiftRight_eq_div_pow, Nat.mul_add,Nat.mul_one,pow_add]
  rw [Nat.div_div_eq_div_mul]; congr 2; ring

private theorem decomp (a c b g : ℕ) : a+c*g+b =
  (a/1024 + (c/1024)*g + b/1024)*1024 + (a%1024+(c%1024)*g+b%1024) := by
  calc
    _ = (a%1024+1024*(a/1024)) + (c%1024+1024*(c/1024))*g + (b%1024+1024*(b/1024)) := by
      simp [Nat.mod_add_div]
    _ = _ := by ring

theorem digit_add_mul (a c b g j : ℕ)
    (small : ∀ i≤j, digit a i + digit c i*g + digit b i < 1024) :
    digit (a+c*g+b) j = digit a j + digit c j*g + digit b j := by
  induction j generalizing a c b with
  | zero =>
    have h := small 0 (by omega); simp only [digit_zero] at *
    rw [decomp a c b g]; omega
  | succ j ih =>
    have h := small 0 (by omega); simp only [digit_zero] at h
    have div : (a+c*g+b)/1024 = a/1024+(c/1024)*g+b/1024 := by
      rw [decomp a c b g]; omega
    simp only [digit_succ, div]; apply ih
    intro i hi; simpa only [←digit_succ] using small (i+1) (by omega)

theorem flag_iff (x j : ℕ) : x.testBit (10*j+9) = true ↔ 512 ≤ digit x j := by
  simp only [digit,Nat.shiftRight_eq_div_pow,Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq,
    pow_add,show 2^9=512 by decide]
  rw [←Nat.div_div_eq_div_mul]; omega

/-- The gate uses the SAME guard word for every class pair. K supplies 512
minus the target's shifted digit; C contains scale 1 or 3 in each digit. -/
theorem lanes_sound {S C K G M j : ℕ} (gate : (S+C*G+K) &&& M = M)
    (flag : M.testBit (10*j+9)=true)
    (small : ∀ i≤j, digit S i + digit C i*G + digit K i < 1024)
    (dest : ℕ) (comp : digit K j + dest = 512) : dest ≤ digit S j + digit C j*G := by
  have he := congrArg (fun x : ℕ => x.testBit (10*j+9)) gate
  simp only [Nat.testBit_and,flag,Bool.and_true] at he
  have h := (flag_iff _ _).mp he
  rw [digit_add_mul _ _ _ _ _ small] at h; omega
#print axioms lanes_sound
end WagonKilo