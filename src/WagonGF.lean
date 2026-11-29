import WagonGeom
import Mathlib.RingTheory.PowerSeries.Basic
namespace WagonGF
set_option maxHeartbeats 2000000
open WagonGeom PowerSeries
open scoped PowerSeries

def value (n : ℕ) : ℤ := if n<14 then ([0,1,1,2,3,3,5,6,7,9,10,13,15,17] : List ℤ)[n]! else claimed n

theorem rec7 {n : ℕ} (hn : 14≤n) : value (n+7) = value n + n + 7 := by
  have pos : 23≤n*n+7*n := by nlinarith
  have E : (n+7)*(n+7)+7*(n+7)-23 = n*n+7*n-23+14*(n+7) := by
    have H : (n+7)*(n+7)+7*(n+7) = n*n+7*n+14*(n+7) := by ring
    rw [H]; omega
  simp [value,show ¬n+7<14 by omega,show ¬n<14 by omega,claimed,E,Nat.add_mul_div_left,add_assoc]

def delay (n k : ℕ) := if k≤n then value (n-k) else 0
def coeffD (n : ℕ) : ℤ := delay n 9 - 2*delay n 8 + delay n 7 - delay n 2 + 2*delay n 1 - value n
noncomputable def numerator (X : ℤ⟦X⟧) := X^22-X^21-X^19+X^18+X^18-X^17-X^14+X^13+X^13-X^11-X^11+X^10+X^10-X^9-X^9+X^8+X^7-X^6-X^6+X^5-X^3+X^2-X^1

private theorem zeroCoeff {n : ℕ} (hn : 23≤n) : coeffD n=0 := by
  have shift (k : ℕ) (hk : k+21≤n) : value (n-k) = value (n-(k+7)) + (↑(n-k) : ℤ) := by
    have h := rec7 (n:=n-(k+7)) (by omega); rw [show n-(k+7)+7=n-k by omega] at h; omega
  have h0 := shift 0 (by omega); have h1 := shift 1 (by omega); have h2 := shift 2 (by omega)
  norm_num at h0 h1 h2; unfold coeffD delay; simp only [if_pos (by omega : 9≤n),if_pos (by omega : 8≤n),if_pos (by omega : 7≤n),if_pos (by omega : 2≤n),if_pos (by omega : 1≤n)]; omega

/-- Exact numerator/denominator identity in the formal series ring over ℤ.
The series starts at x¹; both denominator factors have unit constant term. -/
theorem generating_function : ((X:ℤ⟦X⟧)-1)^2*(X^7-1)*mk value = numerator X := by
  let x : ℤ⟦X⟧ := X; let f : ℤ⟦X⟧ := mk value
  change (x-1)^2*(x^7-1)*f = numerator x
  have ex : (x-1)^2*(x^7-1)*f = x^9*f - x^8*f - x^8*f + x^7*f - x^2*f + x^1*f + x^1*f - f := by ring
  rw [ex]; apply PowerSeries.ext; intro n
  have sh (k : ℕ) : coeff n (x^k*f) = delay n k := by simp only [x,f,coeff_X_pow_mul',coeff_mk,delay]
  simp only [map_add,map_sub,sh,f,coeff_mk,numerator,x,coeff_X_pow]
  have e : delay n 9 - delay n 8 - delay n 8 + delay n 7 - delay n 2 + delay n 1 + delay n 1 - value n = coeffD n := by unfold coeffD; ring
  rw [e]
  by_cases h : n≤22
  · interval_cases n <;> decide
  · rw [zeroCoeff (by omega)]; simp only [if_neg (by omega : n≠22), if_neg (by omega : n≠21), if_neg (by omega : n≠19), if_neg (by omega : n≠18), if_neg (by omega : n≠17), if_neg (by omega : n≠14), if_neg (by omega : n≠13), if_neg (by omega : n≠11), if_neg (by omega : n≠10), if_neg (by omega : n≠9), if_neg (by omega : n≠8), if_neg (by omega : n≠7), if_neg (by omega : n≠6), if_neg (by omega : n≠5), if_neg (by omega : n≠3), if_neg (by omega : n≠2), if_neg (by omega : n≠1)]; norm_num
#print axioms generating_function
end WagonGF
