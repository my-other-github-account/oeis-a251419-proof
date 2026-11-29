import A251PhaseData
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def openBits (b : Nat) := 255 ^^^ (255 &&& (b ||| (b <<< 1) ||| (b >>> 1)))
def need (a b : Nat) := openBits b &&& (255 ^^^ (255 &&& (a ||| (a >>> 1))))
def cover (c : Nat) := c ||| (c <<< 1)
def pop8 (n : Nat) := ((n >>> 0) % 2) + ((n >>> 1) % 2) + ((n >>> 2) % 2) + ((n >>> 3) % 2) + ((n >>> 4) % 2) + ((n >>> 5) % 2) + ((n >>> 6) % 2) + ((n >>> 7) % 2)
def Q8 (b : Nat) : Int := 3*(pop8 b : Int) + 2*(pop8 (b <<< 1) : Int) + 2*(pop8 (b >>> 1) : Int) + 2*(b%2 : Nat) - 9
def edge (b t c : Nat) : Bool := (t &&& cover c != t) || decide ((g (label b t) (label c (need b c)) : Int) ≤ Q8 b + d b t - d c (need b c))
def ok (b c : Nat) := (ts b).contains (need c b) && (ts b).all (fun t => edge b t c)
def Rect (b n c m : Nat) := ∀ i j, b ≤ i → i < b+n → c ≤ j → j < c+m → ok i j = true
def block (b n c m : Nat) := (List.range n).all fun i => (List.range m).all fun j => ok (b+i) (c+j)
theorem rectOfBlock {b n c m} (h : block b n c m = true) : Rect b n c m := by
 intro i j hi hn hj hm
 have r := List.all_eq_true.mp h (i-b) (List.mem_range.mpr (by omega))
 have s := List.all_eq_true.mp r (j-c) (List.mem_range.mpr (by omega))
 simpa [Nat.add_sub_of_le hi, Nat.add_sub_of_le hj] using s
theorem mergeB {b n c m} (l : Rect b n c m) (r : Rect (b+n) n c m) : Rect b (n+n) c m := by
 intro i j hi hn hj hm; by_cases h : i < b+n
 · exact l i j hi h hj hm
 · exact r i j (by omega) (by omega) hj hm
theorem mergeC {b n c m} (l : Rect b n c m) (r : Rect b n (c+m) m) : Rect b n c (m+m) := by
 intro i j hi hn hj hm; by_cases h : j < c+m
 · exact l i j hi hn hj h
 · exact r i j hi hn (by omega) (by omega)
end A251Phase
