import WagonClosure
import WagonAllLeft
namespace WagonTheorem
open WagonGeom WagonBoundary WagonGF WagonRoot WagonTriangle WagonClosure
open PowerSeries
open scoped PowerSeries
/-- Full minimum of the ordinary triangular honeycomb king graph. -/
theorem formula (n : ℕ) (hn : 14≤n) : gamma n=(n^2+7*n-23)/14 := formula_of_left WagonLeft.all_records n hn

theorem ordinary {n : ℕ} (hn : 14≤n) :
    (∃ S : Finset (Cell n), Ordinary S ∧ S.card=(n^2+7*n-23)/14) ∧
    ∀ S : Finset (Cell n), Ordinary S → (n^2+7*n-23)/14 ≤ S.card := graph_of_left WagonLeft.all_records hn

theorem all_values (n : ℕ) : (gamma n:ℤ)=value n := value_of_left WagonLeft.all_records n

theorem generating_function : mk (fun n => (gamma n:ℤ))=num X * invOfUnit (den X) (-1) := series_of_left WagonLeft.all_records
#print axioms formula
#print axioms ordinary
#print axioms all_values
#print axioms generating_function
end WagonTheorem
