import WagonBoundary
namespace WagonLeft
open WagonBoundary WagonMask WagonCore WagonMiddle WagonProfiles

theorem gain {r j : ℕ} (hr : r<18) {m : ℕ → ℕ} (hm : Admissible 6 m) (hj : j<6) :
    phi lab base r (j+1) (state m (j+1)) ≤ phi lab base r j (state m j) + WagonPrices.scale r * Q 8 (m j) := by
  have ha : incoming m j < 512 := by cases j <;> simp [incoming]; apply hm.1; omega
  let a : Fin 512 := ⟨_,ha⟩
  let b : Fin 512 := ⟨_,hm.1 j (by omega)⟩
  let c : Fin 512 := ⟨_,hm.1 (j+1) (by omega)⟩
  have hl : A251Phase.need a b &&& A251Phase.cover c = A251Phase.need a b := by rw [need_eq]; exact hm.2 j hj
  have h := A251Phase.actualEdge a b c hl
  have he := all_profile_steps (A251Phase.label_lt a b) (A251Phase.label_lt b c) (i:=idx r j) (by unfold idx; omega)
  rw [idx_next,idx_sc] at he
  simp only [need_eq,q_eq] at h he
  change phi lab base r (j+1) (c,need 8 b c) ≤ phi lab base r j (b,need 8 a b) + WagonPrices.scale r * Q 8 b
  unfold phi lab base WagonPrices.scale
  by_cases hh : r<6 <;> simp only [hh,if_true,if_false,Nat.cast_one,Nat.cast_ofNat] at * <;> linarith

def bits (j b : ℕ) := if j<4 then ((b/128)%4)*4^j else if j=5 then ((b/128)%2)*256 else 0
def tag (m : ℕ → ℕ) : ℕ → ℕ | 0 => bits 0 (m 0) | j+1 => tag m j + bits (j+1) (m (j+1))
def width (j : ℕ) := if j<4 then 4^(j+1) else if j<5 then 256 else 512

theorem bitTerm (b : Bool) (w : ℕ) : (if b then w else 0) = b.toNat*w := by cases b <;> simp

theorem tagEnd (m : ℕ → ℕ) : start 6 m = tag m 6 := by
  simp [start,sig,Fin.sum_univ_succ,U,V,tag,bits,bitTerm,Nat.toNat_testBit] ; omega

theorem tagMod {m : ℕ → ℕ} {j : ℕ} (hj : j≤6) : tag m j = start 6 m % width j := by
  rw [tagEnd]; interval_cases j <;> simp [tag,bits,width] <;> omega

def wall (b : ℕ) : ℤ := (A251Phase.pop8 b : ℤ) - A251Phase.pop8 (b <<< 1)
theorem wall_eq (m : ℕ → ℕ) : wall (m 0) = front m 0 := by simp [wall,front,L,pop_eq]; ring

def paid (r j : ℕ) (m : ℕ → ℕ) := phi lab base r j (state m j) ≤ WagonPrices.scale r * front m j + WagonPrices.left r (start 6 m)
theorem payEnd {r j : ℕ} (hr : r<18) {m : ℕ → ℕ} (hm : Admissible 6 m) (hj : j≤6) (p : paid r j m) : paid r 6 m := by
  suffices ∀ k, j+k≤6 → paid r (j+k) m from (by simpa [show j+(6-j)=6 by omega] using this (6-j) (by omega))
  intro k; induction k with
  | zero => simp [p]
  | succ k ih => intro hk; have hh := gain hr hm (j:=j+k) (by omega); have pp := ih (by omega); unfold paid at *; simp only [Nat.add_succ]; unfold front at *; rw [Finset.sum_range_succ]; linarith only [hh,pp]
structure Cert where
  size : ℕ → ℕ
  word : ℕ → ℕ
  prices : ℕ → ℕ

def mn (C : Cert) (j s : ℕ) : ℤ := ((C.prices j >>> (8*s)) % 256 : ℕ) - (64 : ℤ)
def key (b t s : ℕ) := (b*256+t)*512+s
def entry (C : Cert) (j i : ℕ) := (C.word j >>> (36*i)) % (2^36)
def valD (e : ℕ) : ℤ := (e % 256 : ℕ) - (64 : ℤ)
def seek (C : Cert) (j k : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, lo, _ => lo
  | fuel+1, lo, hi => if hi≤lo then lo else let mid := (lo+hi)/2
                       if entry C j mid /256 < k then seek C j k fuel (mid+1) hi else seek C j k fuel lo mid

def Hit (C : Cert) (j b t s : ℕ) (d : ℤ) := ∃ i, i<C.size j ∧
    let e := entry C j i
    e/256/512/256=b ∧ e/256/512%256=t ∧ e/256%512=s ∧ valD e ≤ d

def test (C : Cert) (r j b t s : ℕ) (d : ℤ) : Bool :=
  decide (phi lab base r j (b,t) ≤ WagonPrices.scale r * d + mn C j s) ||
    (let i := seek C j (key b t s) 12 0 (C.size j); let e := entry C j i
     decide (i<C.size j ∧ e/256/512/256=b ∧ e/256/512%256=t ∧ e/256%512=s ∧ valD e ≤ d))

def rowOK (C : Cert) (r j i c : ℕ) := let e := entry C j i
  let b := e/256/512/256; let t := e/256/512%256; let s := e/256%512
  (t &&& cover c != t) || test C r (j+1) c (A251Phase.need b c) (s+bits (j+1) c) (valD e + A251Phase.Q8 b)
def initOK (C : Cert) (r b : ℕ) := test C r 0 b (A251Phase.need 0 b) (bits 0 b) (wall b)
def priceOK (C : Cert) (r j s : ℕ) := decide (mn C j (s % width j) ≤ WagonPrices.left r s)

theorem start_lt (m : ℕ → ℕ) : start 6 m<512 := by rw [tagEnd]; simp [tag,bits]; omega

theorem sound {C : Cert} {r : ℕ} (hr : r<18) (last : C.size 6=0)
    (prices : ∀ j<7, ∀ s<512, priceOK C r j s=true)
    (initial : ∀ b<512, initOK C r b=true)
    (rows : ∀ j<6, ∀ i<C.size j, ∀ c<512, rowOK C r j i c=true) : Seed r := by
  intro m hm
  let H (j : ℕ) := Hit C j (m j) (state m j).2 (tag m j) (front m j)
  have advance {j : ℕ} (hj : j≤6) {d : ℤ} (hd : d ≤ front m j)
      (ht : test C r j (m j) (state m j).2 (tag m j) d = true) : paid r 6 m ∨ H j := by
    simp only [test,Bool.or_eq_true,decide_eq_true_eq] at ht
    rcases ht with h|⟨hi,hb,ht,hs,hd'⟩
    · left; apply payEnd hr hm hj; unfold paid
      have hp := of_decide_eq_true (prices j (by omega) _ (start_lt m))
      rw [←tagMod hj] at hp
      have hs : 0 ≤ WagonPrices.scale r := by unfold WagonPrices.scale; split <;> decide
      have hmul := mul_le_mul_of_nonneg_left hd hs
      exact le_trans h (add_le_add hmul hp)
    · right; exact ⟨_,hi,hb,ht,hs,hd'.trans hd⟩
  have inv (j : ℕ) (hj : j≤6) : paid r 6 m ∨ H j := by
    induction j with
    | zero =>
      have h := initial _ (hm.1 0 (by omega)); unfold initOK at h; rw [need_eq] at h
      exact advance hj (le_of_eq (wall_eq m)) h
    | succ j ih =>
      rcases ih (by omega) with h|⟨i,hi,hb,ht,hs,hd⟩
      · exact Or.inl h
      · have h := rows j (by omega) i hi _ (hm.1 (j+1) hj)
        simp [rowOK,hb,ht,hs,hm.2 j (by omega),need_eq,q_eq] at h
        apply advance hj _ h
        unfold front; rw [Finset.sum_range_succ]; unfold front at hd; linarith only [hd]
  rcases inv 6 (by omega) with h|⟨i,hi,_⟩
  · exact h
  · omega

end WagonLeft
