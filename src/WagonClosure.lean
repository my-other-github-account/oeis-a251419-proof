import WagonTriangle
namespace WagonClosure
open WagonGeom WagonBoundary WagonGF WagonRoot WagonTriangle
open PowerSeries
open scoped PowerSeries
/-- The sole remaining premise is a fixed table statement, not a graph assumption. -/
theorem value_of_left (seeds : ∀ r<18, Seed r) (n : ℕ) : (gamma n:ℤ)=value n :=
  from_lower WagonPrefix.small seeds n

theorem formula_of_left (seeds : ∀ r<18, Seed r) (n : ℕ) (hn : 14≤n) :
    gamma n=(n^2+7*n-23)/14 := by
  have z := value_of_left seeds n; rw [value,if_neg (by omega),claimed] at z; simpa [pow_two] using (Int.ofNat_inj.mp z)

theorem graph_of_left (seeds : ∀ r<18, Seed r) {n : ℕ} (hn : 14≤n) :
  (∃ S : Finset (Cell n), Ordinary S ∧ S.card=(n^2+7*n-23)/14) ∧
    ∀ S : Finset (Cell n), Ordinary S → (n^2+7*n-23)/14 ≤ S.card :=
  formula_of_left seeds n hn ▸ minimum n

theorem series_of_left (seeds : ∀ r<18, Seed r) :
    mk (fun n => (gamma n:ℤ))=num X * invOfUnit (den X) (-1) := quotient (value_of_left seeds)
#print axioms value_of_left
#print axioms graph_of_left
#print axioms series_of_left
end WagonClosure
