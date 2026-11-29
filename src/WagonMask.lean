import WagonGeom
import WagonTransfer

/- Private physical strip semantics. Positions and loss are the unrestricted
   board of WagonGeom, not positions in an independently generated mask graph. -/
namespace WagonMask
open WagonGeom Finset
set_option linter.unusedSimpArgs false

def occ (D : Finset Pt) (x y : ℤ) : Bool := decide ((x,y) ∈ D)
def val (b : Bool) : ℤ := (b.toNat : ℕ)
def mask (D : Finset Pt) (x : ℤ) : ℕ → ℕ
  | 0 => 0
  | k+1 => mask D x k ||| (if occ D x k then 2^k else 0)

theorem bit_mask (D : Finset Pt) (x : ℤ) (d k : ℕ) :
    (mask D x d).testBit k = (decide (k<d) && occ D x k) := by
  induction d with
  | zero => simp [mask]
  | succ d ih =>
    simp only [mask, Nat.testBit_or, ih]
    by_cases e : k=d
    · subst k; cases h : occ D x d <;> simp [h, Nat.testBit_two_pow]
    · have ne : d≠k := Ne.symm e
      have he : (k<d+1) ↔ k<d := by omega
      cases h : occ D x d <;> simp [h,Nat.testBit_two_pow,ne,he]

theorem mask_lt (D : Finset Pt) (x : ℤ) (d : ℕ) : mask D x d < 2^d := by
  apply Nat.lt_pow_two_of_testBit; intro k hk; simp [bit_mask, Nat.not_lt_of_ge hk]

private theorem sum_shift (D : Finset Pt) (x y dx dy : ℤ) :
    (∑ u ∈ D, hit (x,y) (u.1+dx,u.2+dy)) = val (occ D (x-dx) (y-dy)) := by
  classical
  calc
    _ = ∑ u ∈ D, (if u=(x-dx,y-dy) then (1:ℤ) else 0) := by
      apply sum_congr rfl; rintro ⟨a,b⟩ _; unfold hit
      have e : ((x,y)=(a+dx,b+dy)) ↔ ((a,b)=(x-dx,y-dy)) := by
        simp only [Prod.mk.injEq]; omega
      exact if_congr e rfl rfl
    _ = _ := by simp [occ,val]; split <;> simp_all

theorem mult_as_rows (D : Finset Pt) (x y : ℤ) : mult D (x,y) =
    val (occ D (x-1) y) + val (occ D (x-1) (y+1)) +
    val (occ D x y) + val (occ D x (y-1)) + val (occ D x (y+1)) +
    val (occ D (x+1) y) + val (occ D (x+1) (y-1)) := by
  classical
  let T := fun (a b : ℤ) => ∑ u ∈ D, hit (x,y) (u.1+a,u.2+b)
  have eq : mult D (x,y) = T 0 0 + T 1 0 + T (-1) 0 + T 0 1 + T 0 (-1) + T 1 (-1) + T (-1) 1 := by
    simp [T,mult,slots,sub_eq_add_neg,sum_add_distrib]
  simp only [eq,T,sum_shift,sub_zero,sub_neg_eq_add]; ring

theorem neg_row {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (x : ℤ) : occ D x (-1) = false := by
  by_contra! h
  have hm : (x,-1) ∈ D := by simpa [occ] using h
  have := mem_board.mp (hd hm); omega

/-- Bit k in the mask shifted left, including k=0 where physical row −1 is absent. -/
theorem bit_up {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (x : ℤ) {k d : ℕ} (hk : k<d) :
    ((mask D x d) <<< 1).testBit k = occ D x ((k:ℤ)-1) := by
  cases k with
  | zero => simp [Nat.testBit_shiftLeft,neg_row hd]
  | succ k => simp [Nat.testBit_shiftLeft,bit_mask,show k<d by omega]

theorem bit_down (D : Finset Pt) (x : ℤ) {k d : ℕ} (hk : k+1<d) :
    ((mask D x d) >>> 1).testBit k = occ D x ((k:ℤ)+1) := by
  simp [Nat.testBit_shiftRight,bit_mask,Nat.add_comm 1 k,hk]

def rowCount (a b c k : ℕ) : ℤ := val (a.testBit k) + val ((a >>> 1).testBit k) +
    val (b.testBit k) + val ((b <<< 1).testBit k) + val ((b >>> 1).testBit k) +
    val (c.testBit k) + val ((c <<< 1).testBit k)

theorem physical_row {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (x : ℤ)
    {k da db dc : ℕ} (ha : k+1<da) (hb : k+1<db) (hc : k<dc) :
    rowCount (mask D (x-1) da) (mask D x db) (mask D (x+1) dc) k = mult D (x,k) := by
  simp [rowCount, bit_down _ _ ha, bit_down _ _ hb, bit_up hd _ (show k<db by omega),
    bit_up hd _ hc, bit_mask,show k<da by omega,show k<db by omega,hc,mult_as_rows]

def need (h a b : ℕ) := let l := 2^h-1; l ^^^ (l &&& (a ||| (a >>> 1) ||| b ||| (b <<< 1) ||| (b >>> 1)))
def cover (c : ℕ) := c ||| (c <<< 1)

theorem legal_of_rows {h a b c : ℕ} (hr : ∀ k<h, 1 ≤ rowCount a b c k) :
    need h a b &&& cover c = need h a b := by
  apply Nat.eq_of_testBit_eq; intro k
  simp only [need,cover,Nat.testBit_and,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_two_pow_sub_one]
  by_cases hk : k<h
  · have HH := hr k hk
    simp only [hk,decide_true,Bool.true_and] at *
    unfold rowCount at HH
    generalize a.testBit k = A at HH ⊢
    generalize (a >>> 1).testBit k = E at HH ⊢
    generalize b.testBit k = F at HH ⊢
    generalize (b <<< 1).testBit k = G at HH ⊢
    generalize (b >>> 1).testBit k = H at HH ⊢
    generalize c.testBit k = I at HH ⊢
    generalize (c <<< 1).testBit k = J at HH ⊢
    revert HH; decide +revert
  · simp [hk]

theorem physical_legal {n : ℕ} {D : Finset Pt} (hd : Dominates n D) (x : ℤ)
    {h da db dc : ℕ} (hx : 0≤x) (hboard : x+h≤n) (ha : h<da) (hb : h<db) (hc : h≤dc) :
    let a := mask D (x-1) da; let b := mask D x db; let c := mask D (x+1) dc
    need h a b &&& cover c = need h a b := by
  apply legal_of_rows; intro k hk
  rw [physical_row hd.1 x (by omega) (by omega) (by omega)]
  exact hd.2 _ (mem_board.mpr ⟨hx,by positivity,by omega⟩)


/-- Truncated populations use bit tests, so high bits of an incoming mask
can remain present across a taper step. -/
def pop (h b : ℕ) : ℤ := ∑ k ∈ range h, val (b.testBit k)
def L (h b : ℕ) := pop h b + pop h (b <<< 1)
def R (h b : ℕ) := pop h b + pop h (b >>> 1)
def B (h b : ℕ) := pop h b + pop h (b <<< 1) + pop h (b >>> 1) + 2*val (b.testBit 0) - h - 1
def Q (h b : ℕ) := B h b + L h b + R h b

def column (n : ℕ) (D : Finset Pt) (x : ℤ) (h : ℕ) : ℤ :=
  (∑ k ∈ range h, loss n D (x,k)) - 1

private theorem wall_at {n : ℕ} (D : Finset Pt) (x : ℤ) (k : ℕ) (hz : x+k+1≠n) :
    (if (x,(k:ℤ))∈D then missing n (x,k) else 0) =
    (if x=0 then 2*val (occ D x k) else 0) + (if k=0 then 2*val (occ D x 0) else 0) := by
  by_cases hk : k=0
  · subst k; simp [missing,hz,occ,val] at *; split_ifs <;> simp_all
  · have hk' : (k:ℤ)≠0 := by exact_mod_cast hk
    simp [missing,hz,hk,hk',val,occ]; split_ifs <;> simp_all

theorem column_exact {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (x : ℤ)
    {h da db dc : ℕ} (hh : 0<h) (hz : x+h<n) (ha : h<da) (hb : h<db) (hc : h≤dc) :
    let a := mask D (x-1) da; let b := mask D x db; let c := mask D (x+1) dc
    column n D x h = B h b + R h a + L h c + (if x=0 then 2*pop h b else 0) := by
  classical
  let a := mask D (x-1) da; let b := mask D x db; let c := mask D (x+1) dc
  change column n D x h = B h b + R h a + L h c + _
  have cell (k : ℕ) (hk : k<h) : loss n D (x,k) = rowCount a b c k - 1 +
      (if x=0 then 2*val (b.testBit k) else 0) + (if k=0 then 2*val (b.testBit 0) else 0) := by
    rw [physical_row hd x (by omega) (by omega) (by omega)]
    simp only [loss,wall_at (n:=n) D x k (by omega),b,bit_mask,show k<db by omega,
      show 0<db by omega,decide_true,Bool.true_and,Nat.cast_zero]; ring
  unfold column
  rw [sum_congr rfl (fun k hk => cell k (mem_range.mp hk))]
  simp only [rowCount,sum_add_distrib,sum_sub_distrib,sum_const,nsmul_eq_mul,mul_one,
    card_range,sum_ite_eq',mem_range,hh,if_true]
  unfold B R L pop
  change _ = _ + (if x=0 then 2*(∑ k ∈ range h, val (b.testBit k)) else 0)
  by_cases hx : x=0 <;> simp only [hx,if_true,if_false,sum_const_zero,←mul_sum] <;> ring

/-- Flat-step conservation law. The wall is already charged in the initialization,
so one advances by Q even for the first column, exactly as in the scalar transfer. -/
theorem flat_step {n : ℕ} {D : Finset Pt} (hd : D ⊆ board n) (x : ℤ) (hz : x+8<n) :
    let a := mask D (x-1) 9; let b := mask D x 9; let c := mask D (x+1) 9
    column n D x 8 + R 8 b - L 8 c - (if x=0 then 2*pop 8 b else 0) =
      R 8 a - L 8 b + Q 8 b := by
  dsimp only
  rw [column_exact hd x (by decide) hz (da:=9) (db:=9) (dc:=9) (by decide) (by decide) (by decide)]
  unfold Q; ring

#print axioms physical_legal
#print axioms column_exact
#print axioms flat_step
end WagonMask
