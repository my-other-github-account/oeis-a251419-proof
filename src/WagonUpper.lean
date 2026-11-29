import Std
/- Private final all-residue covering witness, all n≥21. -/
namespace WagonUpper
set_option maxRecDepth 30000
set_option maxHeartbeats 8000000
def key (x : Nat) := if x < 9 then x else 9 + (x-9)%7
def rep (x : Nat) := if x < 10 then x else 10 + (x-10)%7
def row : Nat → Nat
  | 0 => 0x48806e000000bb420000122200020000ffff00000000ffff00000000ffff0000
  | 1 => 0x10079000d224400350000eddc000100000000000000000000000000000000
  | 2 => 0x244200000000dda0000000000000244000000000ffff00000000ffff0000
  | 3 => 0x50000dbb4000000000001448800040000dbb6000000000000000000000000
  | 4 => 0xbb750000000400034891000d0000bb74000100000000489100000000ffff0000
  | 5 => 0x891000000000b768000000000000891200000002b76e000000000000
  | 6 => 0x91220001000076ed00000002000091220000000076ed000000000000ffff0000
  | 7 => 0x6edd0000000100001224000100006edc0003000000021220000200000000
  | 8 => 0x224400000000eddb000100000000224400000000edda00010000
  | 9 => 0x244800010000ddbb000000000000244800010000ddba000200020000fe42
  | 10 => 0xdbb7000000000000448900000000dbb60002000000004488000000da
  | 11 => 0xbb76000100000000489100000000bb7600010000000048900002001abb408802
  | 12 => 0x891200000000b76e000100000000891200000002b76a000000010088
  | 13 => 0x91220000000076ed00010000000091220000000076ed0000000000109100001a
  | 14 => 0x6edd0001000000001224000000006edc0003000000021220000200016ed0
  | 15 => 0x100000000224400010000eddb000100000000224400000000edda00010010
  | _ => 0
def selectedKey (a b c : Nat) := (row a).testBit (16*b+c)
def sel (a b c : Nat) := selectedKey (key a) (key b) (key c)
def covers (a b c : Nat) := sel a b c ||
 (decide (0<a) && (sel (a-1) (b+1) c || sel (a-1) b (c+1))) ||
 (decide (0<b) && (sel (a+1) (b-1) c || sel a (b-1) (c+1))) ||
 (decide (0<c) && (sel (a+1) b (c-1) || sel a (b+1) (c-1)))
private theorem rep_lt (x : Nat) : rep x < 17 := by unfold rep; split <;> omega
private theorem hzero (x : Nat) : 0 < rep x ↔ 0 < x := by unfold rep; split <;> omega
private theorem hmod (x : Nat) : x%7 = (rep x)%7 := by unfold rep; split <;> omega
private theorem big (x : Nat) (h : ¬ x < 10) : 10 ≤ rep x := by simp [rep,h]
private theorem h0 (x : Nat) : key (rep x) = key x := by
 by_cases h : x < 10
 · simp [rep,h]
 · have H := big x h
   have M := hmod x
   have A : ¬ (rep x) < 9 := by omega
   have B : ¬ x < 9 := by omega
   simp only [key,if_neg A,if_neg B]
   omega
private theorem hneg (x : Nat) : key (rep x - 1) = key (x-1) := by
 by_cases h : x < 10
 · simp [rep,h]
 · have H := big x h
   have M := hmod x
   have A : ¬ (rep x - 1) < 9 := by omega
   have B : ¬ (x-1) < 9 := by omega
   simp only [key,if_neg A,if_neg B]
   omega
private theorem hpos (x : Nat) : key (rep x + 1) = key (x+1) := by
 by_cases h : x < 10
 · simp [rep,h]
 · have H := big x h
   have M := hmod x
   have A : ¬ (rep x + 1) < 9 := by omega
   have B : ¬ (x+1) < 9 := by omega
   simp only [key,if_neg A,if_neg B]
   omega
private theorem small (x : Nat) (h : rep x < 10) : rep x = x := by
 by_cases H : x<10
 · simp [rep,H]
 · have := big x H; omega

private theorem finite_cover : ∀ a b c : Fin 17, (10≤a.val ∨ 10≤b.val ∨ 10≤c.val ∨ 21≤a.val+b.val+c.val+1) → covers a b c=true := by decide +kernel
theorem cover_all (a b c : Nat) (hn : 21≤a+b+c+1) : covers a b c = true := by
 have hsize : 10 ≤ rep a ∨ 10 ≤ rep b ∨ 10 ≤ rep c ∨ 21 ≤ rep a+rep b+rep c+1 := by
  by_cases ha : rep a < 10 <;> by_cases hb : rep b < 10 <;> by_cases hc : rep c < 10
  all_goals first | omega | rw [small a ha, small b hb, small c hc]; omega
 have hv := finite_cover ⟨rep a,rep_lt a⟩ ⟨rep b,rep_lt b⟩ ⟨rep c,rep_lt c⟩ hsize
 simpa only [covers,sel,hzero,hpos,hneg,h0] using hv
#print axioms cover_all
end WagonUpper
