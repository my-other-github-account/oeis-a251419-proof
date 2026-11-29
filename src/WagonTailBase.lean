import WagonTailData
namespace WagonTail
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false

def T (h a b : Nat) := let l := 2^h-1; l ^^^ (l &&& (a ||| (a >>> 1) ||| b ||| (b <<< 1) ||| (b >>> 1)))
def cov (c : Nat) := c ||| (c <<< 1)
def ix (h b t z : Nat) := id h b t z % nWords
def edgeTest (h b t c z : Nat) :=
  let v := ix (h-1) c (T (h-1) b c) (push h b z)
  let u := ix h b t z
  (word v + coef*(aVal h b + lVal h c) + comp u) &&& flags == flags

def cell (h b c : Nat) :=
  (ts h b).contains (T h c b) && (decide (2^h≤c) ||
  (decide (aVal h b + lVal h c ≤ 64) &&
  (ts h b).all (fun t => (t &&& cov c != t) || (List.range (count h)).all (edgeTest h b t c))))
def block (h start len : Nat) := (List.range len).all fun i => (List.range (2^(h+1))).all (cell h (start+i))
def Rect (h start len : Nat) := ∀ b c, start≤b → b<start+len → c<2^(h+1) → cell h b c=true
theorem ofBlock {h start len : Nat} (e : block h start len=true) : Rect h start len := by
 intro b c h1 h2 h3
 have t := List.all_eq_true.mp e (b-start) (List.mem_range.mpr (by omega))
 simpa only [Nat.add_sub_of_le h1] using List.all_eq_true.mp t c (List.mem_range.mpr h3)
theorem merge {h lo i j : Nat} (a : Rect h lo i) (b : Rect h (lo+i) j) : Rect h lo (i+j) := by
 intro x c h1 h2 hc; by_cases v : x<lo+i
 · exact a x c h1 v hc
 · exact b x c (by omega) (by omega) hc
end WagonTail
