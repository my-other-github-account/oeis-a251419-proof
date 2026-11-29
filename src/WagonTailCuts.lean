import WagonTailProof
namespace WagonTailCuts
open WagonTail WagonTailProof WagonGeom WagonEnd WagonMask WagonBoundary WagonCore WagonMiddle WagonPrices
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def j0 (r : ℕ) := (res r+5)%7 -- (n-16) mod 7
@[reducible] def cutOK (b t r : ℕ) := target r ≤ phi lab base r (j0 r) (b,t) + scale r*(lVal 8 b:ℤ) + table 8 b t 0 r

def cutBlock (lo k : ℕ) := (List.range k).all fun i => (ts 8 (lo+i)).all fun t => All 18 (cutOK (lo+i) t)
theorem cutTable {b t r : ℕ} (hb : b<512) (ht : t∈ts 8 b) (hr : r<18) : cutOK b t r := by
  have read {lo k : ℕ} (e : cutBlock lo k=true) (h1 : lo≤b) (h2 : b<lo+k) : cutOK b t r := by
    have i := List.all_eq_true.mp e (b-lo) (List.mem_range.mpr (by omega)); rw [Nat.add_sub_of_le h1] at i
    exact get (List.all_eq_true.mp i t ht) hr
  by_cases h0 : b<32
  · exact read (lo:=0) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h1 : b<64
  · exact read (lo:=32) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h2 : b<96
  · exact read (lo:=64) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h3 : b<128
  · exact read (lo:=96) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h4 : b<160
  · exact read (lo:=128) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h5 : b<192
  · exact read (lo:=160) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h6 : b<224
  · exact read (lo:=192) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h7 : b<256
  · exact read (lo:=224) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h8 : b<288
  · exact read (lo:=256) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h9 : b<320
  · exact read (lo:=288) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h10 : b<352
  · exact read (lo:=320) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h11 : b<384
  · exact read (lo:=352) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h12 : b<416
  · exact read (lo:=384) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h13 : b<448
  · exact read (lo:=416) (k:=32) (by decide +kernel) (by omega) (by omega)
  by_cases h14 : b<480
  · exact read (lo:=448) (k:=32) (by decide +kernel) (by omega) (by omega)
  exact read (lo:=480) (k:=32) (by decide +kernel) (by omega) (by omega)

@[reducible] def footOK (b z r : ℕ) := table 0 b 0 z r ≤ right r (push 0 b z)
theorem foot {b z r : ℕ} (hb : b<2) (hz : z<count 0) (hr : r<18) : footOK b z r := by
  have e : All 2 (fun b => All (count 0) (fun z => All 18 (footOK b z)=true)=true)=true := by decide +kernel
  exact get (get (get e hb) hz) hr
#print axioms cutTable
#print axioms foot
end WagonTailCuts
