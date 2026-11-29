import WagonMiddle
import PhaseLabelBound
namespace WagonCore
open WagonGeom WagonMask WagonStrip WagonMiddle

def lab (s : ℕ × ℕ) := A251Phase.label s.1 s.2
def base (s : ℕ × ℕ) := A251Phase.d s.1 s.2

theorem need_eq (a b : ℕ) : A251Phase.need a b = need 8 a b := by
  apply Nat.eq_of_testBit_eq
  intro i
  change (A251Phase.need a b).testBit i = (255 ^^^ (255 &&& (a ||| (a >>> 1) ||| b ||| (b <<< 1) ||| (b >>> 1)))).testBit i
  simp only [A251Phase.need,A251Phase.openBits,Nat.testBit_and,Nat.testBit_xor,Nat.testBit_or]
  cases (255:Nat).testBit i <;> cases a.testBit i <;> cases (a >>> 1).testBit i <;> cases b.testBit i <;> cases (b <<< 1).testBit i <;> cases (b >>> 1).testBit i <;> rfl

theorem pop_eq (b : ℕ) : pop 8 b = (A251Phase.pop8 b : ℤ) := by
  unfold pop val A251Phase.pop8
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.toNat_testBit,Nat.shiftRight_eq_div_pow,Nat.cast_add]; norm_num

theorem q_eq (b : ℕ) : A251Phase.Q8 b = Q 8 b := by
  unfold A251Phase.Q8 Q B L R
  rw [pop_eq,pop_eq,pop_eq]; simp only [val,Nat.toNat_testBit,pow_zero,Nat.div_one]; push_cast; ring

theorem lookup {n : ℕ} {D : Finset Pt} (hd : Dominates n D) (j : ℕ) (hj : j+8≤n) :
    let s := st D j; let t := st D (j+1)
    lab s<310 ∧ lab t<310 ∧ (A251Phase.g (lab s) (lab t) : ℤ) ≤ Q 8 s.1 + base s - base t := by
  let a : Fin 512 := ⟨full D ((j:ℤ)-1), mask_lt _ _ 9⟩
  let b : Fin 512 := ⟨full D j, mask_lt _ _ 9⟩
  let c : Fin 512 := ⟨full D (j+1:ℕ), mask_lt _ _ 9⟩
  have step := path_edges hd hj
  have hl : A251Phase.need a b &&& A251Phase.cover c = A251Phase.need a b := by
    rw [need_eq]; exact step.2.2.2
  have h := A251Phase.actualEdge a b c hl
  have hb := A251Phase.label_lt a b
  have hc := A251Phase.label_lt b c
  simp only [need_eq,q_eq] at h hb hc
  dsimp only; unfold lab base; rw [step.2.2.1]; exact ⟨hb,hc,h⟩

theorem actual_middle {n : ℕ} {D : Finset Pt} (hd : Dominates n D) {r : ℕ} (hr : r<18)
    (p : ℤ) (k : ℕ) (hk : k+14≤n)
    (seed : phi lab base r 6 (st D 6) ≤ (if r<6 then 3 else 1)*prefixCost n D 6 + p) :
    phi lab base r (6+k) (st D (6+k)) ≤ (if r<6 then 3 else 1)*prefixCost n D (6+k) + p :=
  all_middle hd lab base (lookup hd) hr p k hk seed
/-- No seed or oracle: actual change-of-price bound across the physical interval. -/
 theorem middle_gain {n : ℕ} {D : Finset Pt} (hd : Dominates n D) {r : ℕ} (hr : r<18)
    (k : ℕ) (hk : k+14≤n) :
    phi lab base r (6+k) (st D (6+k)) - phi lab base r 6 (st D 6) ≤
      (if r<6 then 3 else 1)*(prefixCost n D (6+k)-prefixCost n D 6) := by
  have h := actual_middle hd hr (phi lab base r 6 (st D 6) - (if r<6 then 3 else 1)*prefixCost n D 6) k hk (by simp)
  rw [mul_sub]; linarith only [h]
#print axioms middle_gain
#print axioms actual_middle
end WagonCore
