import WagonLP01
import WagonLP02
import WagonLP03
import WagonLP04
import WagonLP05
import WagonLP06
import WagonLP07
import WagonLP08
import WagonLP09
import WagonLP10
import WagonLP11
import WagonLP12
import WagonLP13
import WagonLP14
import WagonLP15
import WagonLP16
import WagonLP17
import WagonLP18
import WagonLP19
import WagonLP20
import WagonLP21
import WagonRoot
namespace WagonPrefix
open WagonGeom WagonGF WagonRoot
/-- Lower bound for every genuinely dominating finite set on each small board. -/
theorem small (n : ℕ) (hn : 1≤n) (hx : n≤21) (S : Finset Pt) (hd : Dominates n S) : value n ≤ (S.card:ℤ) := by
  interval_cases n
  · have h := WagonLP01.lower S hd; rw [show value 1 = 1 by decide]; exact_mod_cast h
  · have h := WagonLP02.lower S hd; rw [show value 2 = 1 by decide]; exact_mod_cast h
  · have h := WagonLP03.lower S hd; rw [show value 3 = 2 by decide]; exact_mod_cast h
  · have h := WagonLP04.lower S hd; rw [show value 4 = 3 by decide]; exact_mod_cast h
  · have h := WagonLP05.lower S hd; rw [show value 5 = 3 by decide]; exact_mod_cast h
  · have h := WagonLP06.lower S hd; rw [show value 6 = 5 by decide]; exact_mod_cast h
  · have h := WagonLP07.lower S hd; rw [show value 7 = 6 by decide]; exact_mod_cast h
  · have h := WagonLP08.lower S hd; rw [show value 8 = 7 by decide]; exact_mod_cast h
  · have h := WagonLP09.lower S hd; rw [show value 9 = 9 by decide]; exact_mod_cast h
  · have h := WagonLP10.lower S hd; rw [show value 10 = 10 by decide]; exact_mod_cast h
  · have h := WagonLP11.lower S hd; rw [show value 11 = 13 by decide]; exact_mod_cast h
  · have h := WagonLP12.lower S hd; rw [show value 12 = 15 by decide]; exact_mod_cast h
  · have h := WagonLP13.lower S hd; rw [show value 13 = 17 by decide]; exact_mod_cast h
  · have h := WagonLP14.lower S hd; rw [show value 14 = 19 by decide]; exact_mod_cast h
  · have h := WagonLP15.lower S hd; rw [show value 15 = 21 by decide]; exact_mod_cast h
  · have h := WagonLP16.lower S hd; rw [show value 16 = 24 by decide]; exact_mod_cast h
  · have h := WagonLP17.lower S hd; rw [show value 17 = 27 by decide]; exact_mod_cast h
  · have h := WagonLP18.lower S hd; rw [show value 18 = 30 by decide]; exact_mod_cast h
  · have h := WagonLP19.lower S hd; rw [show value 19 = 33 by decide]; exact_mod_cast h
  · have h := WagonLP20.lower S hd; rw [show value 20 = 36 by decide]; exact_mod_cast h
  · have h := WagonLP21.lower S hd; rw [show value 21 = 40 by decide]; exact_mod_cast h

theorem exact_small {n : ℕ} (hn : 1≤n) (hx : n≤21) : (gamma n:ℤ)=value n := by
  obtain ⟨S,hd,eq⟩ := attained n
  obtain ⟨U,hu,cu⟩ := WagonPrimal.all_upper hn
  have lo := small n hn hx S hd
  have hi := le_card hu
  omega
#print axioms exact_small
end WagonPrefix
