import PhaseProfiles
import WagonLanes
namespace WagonProfiles
open PhaseProfiles WagonLanes
def next (i : ℕ) := 7*(i/7)+(i+1)%7
def sc (i : ℕ) := if i<42 then 3 else 1
def v (a i : ℕ) : ℤ := (digit (src a) i : ℤ)-6

def atDigit (a i : ℕ) : Bool := decide (
  digit (src a) i ≤ 15 ∧ digit (compNext a) i ≤ 128 ∧
  digit (compNext a) i + digit (src a) (next i) = 128 ∧ digit coef i = sc i ∧
  flags.testBit (8*i+7) = true)
def rect (f : ℕ → ℕ → Bool) (lo n w : ℕ) :=
  (List.range n).all fun j => (List.range w).all (f (lo+j))
theorem of_rect {f : ℕ → ℕ → Bool} {lo n w a i : ℕ}
  (e : rect f lo n w = true) (ha : lo≤a) (hb : a<lo+n) (hi : i<w) : f a i = true := by
  simp only [rect,List.all_eq_true,List.mem_range] at e
  have h := e (a-lo) (by omega) i hi
  simpa [show lo+(a-lo)=a by omega] using h

def pairOK (g : ℕ → ℕ → ℕ) (a b : ℕ) := decide ((src a + coef * g a b + compNext b) &&& flags = flags)

theorem profile_step (g : ℕ → ℕ → ℕ) (a b j : ℕ) (hj : j<126) (bound : g a b ≤ 31)
    (da : ∀ i<126, atDigit a i=true) (db : ∀ i<126, atDigit b i=true)
    (pair : pairOK g a b=true) : v b (next j) ≤ v a j + (sc j:ℤ)*g a b := by
  simp only [atDigit,decide_eq_true_eq] at da db
  have he := lanes_sound (of_decide_eq_true pair) (da j hj).2.2.2.2 (j:=j) (dest:=digit (src b) (next j))
  have sm (i : ℕ) (hi : i≤j) : digit (src a) i + digit coef i*g a b + digit (compNext b) i < 256 := by
    have hh : i<126 := by omega
    have h1 := (da i hh).1; have h2 := (db i hh).2.1
    rw [(da i hh).2.2.2.1]; unfold sc; split <;> omega
  have zz := he sm (db j hj).2.2.1
  rw [(da j hj).2.2.2.1] at zz
  have zz' : (digit (src b) (next j) : ℤ) ≤ (digit (src a) j : ℤ) + (sc j:ℤ)*g a b := by exact_mod_cast zz
  unfold v; omega
end WagonProfiles
