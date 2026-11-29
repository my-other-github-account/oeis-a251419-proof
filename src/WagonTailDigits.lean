import WagonTailBase
import WagonKilo
import WagonBoundary
namespace WagonTailProof
open WagonTail WagonGeom WagonEnd WagonMask WagonBoundary WagonCore WagonMiddle WagonKilo WagonPrices
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table (h b t z r : ℕ) : ℤ := (digit (word (ix h b t z)) r : ℤ) - 32

def All (k : ℕ) (p : ℕ → Prop) [DecidablePred p] := (List.range k).all fun x => decide (p x)
theorem get {k x : ℕ} {p : ℕ → Prop} [DecidablePred p] (h : All k p =true) (hx : x<k) : p x := of_decide_eq_true (List.all_eq_true.mp h x (List.mem_range.mpr hx))

@[reducible] def dataDigit (i r : ℕ) := digit (word i) r ≤ 200 ∧ digit (comp i) r ≤ 512 ∧
  digit (comp i) r + digit (word i) r + digit coef r * 16 = 512 ∧ digit coef r = (if r<6 then 3 else 1) ∧ flags.testBit (10*r+9) = true
theorem adata (i r : ℕ) (hi : i<nWords) (hr : r<18) : dataDigit i r := by
  have h : All nWords (fun i => All 18 (dataDigit i)=true)=true := by decide +kernel
  exact get (get h hi) hr

theorem alu {i j q r : ℕ} (hi : i<nWords) (hj : j<nWords) (hq : q≤64) (hr : r<18)
    (gate : (word j + coef*q + comp i) &&& flags = flags) :
    (digit (word i) r : ℤ) ≤ (digit (word j) r:ℤ)+scale r *((q:ℤ)-16) := by
  have a := adata i r hi hr; have b := adata j r hj hr
  obtain ⟨_,_,cm,cc,fl⟩ := a
  have sm (k : ℕ) (hk : k≤r) : digit (word j) k + digit coef k*q + digit (comp i) k < 1024 := by
    have h := adata i k hi (by omega); have h' := adata j k hj (by omega)
    obtain ⟨_,hc,_,co,_⟩ := h; have hw := h'.1; rw [co]; split <;> omega
  have ans := lanes_sound gate fl sm (digit (word i) r + digit coef r*16) (by omega)
  rw [cc] at ans; unfold scale; split_ifs at * <;> omega

@[reducible] def costOK (h b : ℕ) := (aVal h b:ℤ) = B h b + R (h-1) b + 16 ∧ (lVal h b:ℤ) = L h b

theorem cost_values {h b : ℕ} (hh : 1≤h ∧ h≤8) (hb : b<2^(h+1)) : costOK h b := by
  have e : All 8 (fun j => All (2^(j+2)) (costOK (j+1))=true)=true := by decide +kernel
  have h1 := get e (x:=h-1) (by omega)
  rw [show h-1+1=h by omega,show h-1+2=h+1 by omega] at h1
  exact get h1 hb

theorem bound_ix (h b t z : ℕ) : ix h b t z<nWords := Nat.mod_lt _ (by decide)

end WagonTailProof
