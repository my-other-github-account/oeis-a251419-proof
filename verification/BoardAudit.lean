import WagonTheorem
namespace A251Review
open PowerSeries
open scoped PowerSeries
abbrev V (n : ℕ) := {p : ℕ × ℕ × ℕ // p.1+p.2.1+p.2.2+1=n}
/-- Use the intersection with the closed cube of radius one, no project predicate. -/
def touches {n : ℕ} (u v : V n) : Prop :=
  |(v.1.1:ℤ)-u.1.1| ≤ 1 ∧ |(v.1.2.1:ℤ)-u.1.2.1| ≤ 1 ∧ |(v.1.2.2:ℤ)-u.1.2.2| ≤ 1
private theorem geom {n : ℕ} (u v : V n) : touches u v ↔ u=v ∨ (WagonTriangle.triangle n).Adj u v := by
  rw [← WagonTriangle.near_eq]
  rcases u with ⟨⟨a,b,c⟩,h⟩; rcases v with ⟨⟨x,y,z⟩,k⟩
  change a+b+c+1=n at h; change x+y+z+1=n at k
  change (|(x:ℤ)-a|≤1 ∧ |(y:ℤ)-b|≤1 ∧ |(z:ℤ)-c|≤1) ↔ WagonGeom.near ((a:ℤ),(b:ℤ)) ((x:ℤ),(y:ℤ))
  simp only [abs_le, WagonGeom.near, Prod.mk.injEq]; omega

def sizes (n : ℕ) : Set ℕ := {k | ∃ S : Finset (V n), S.card=k ∧ ∀ v, ∃ u ∈ S, touches u v}
def a (n : ℕ) : ℕ := if n<14 then ([0,1,1,2,3,3,5,6,7,9,10,13,15,17] : List ℕ)[n]! else (n^2+7*n-23)/14
private theorem ag (n : ℕ) : a n = WagonRoot.gamma n := by
  by_cases h : n<14
  · have he := WagonTheorem.all_values n
    simp only [WagonGF.value,if_pos h] at he
    unfold a; rw [if_pos h]
    interval_cases n <;> norm_num at * <;> omega
  · exact (if_neg h).trans (WagonTheorem.formula n (by omega)).symm
/-- For each n, both membership (= actual attainment) and universal minimality. -/
theorem all_boards (n : ℕ) : IsLeast (sizes n) (a n) := by
  rw [ag]; obtain ⟨⟨S,h,eq⟩,lo⟩ := WagonTriangle.minimum n
  refine ⟨⟨S,eq,?_⟩,?_⟩
  · intro v; obtain ⟨u,hu,t⟩ := h v; exact ⟨u,hu,(geom u v).mpr t⟩
  · intro k ⟨T,eq,hT⟩; rw [←eq]; apply lo T; intro v
    obtain ⟨u,hu,t⟩ := hT v; exact ⟨u,hu,(geom u v).mp t⟩
/-- z=0 side has exactly n places, including the two corners when n≥2. -/
def side (n : ℕ) : {v : V n // v.1.2.2=0} ≃ Fin n where
  toFun := fun ⟨⟨⟨a,b,c⟩,h⟩,z⟩ => ⟨a,by change a+b+c+1=n at h; omega⟩
  invFun := fun ⟨i,h⟩ => ⟨⟨(i,n-1-i,0),by dsimp; omega⟩,rfl⟩
  left_inv := by
    rintro ⟨⟨⟨i,j,k⟩,h⟩,z⟩
    change i+j+k+1=n at h
    change k=0 at z
    have e : n-1-i=j := by omega
    apply Subtype.ext; apply Subtype.ext
    change (i,n-1-i,0)=(i,j,k)
    rw [e,z]
  right_inv := by rintro ⟨i,h⟩; rfl
/-- The literal %F, now for the independently written all-board function. -/
theorem gf : mk (fun n => (a n:ℤ)) = (let x : ℤ⟦X⟧ := X;
   (x^22 - x^21 - x^19 + 2*x^18 - x^17 - x^14 + 2*x^13 - 2*x^11 + 2*x^10 - 2*x^9 + x^8 + x^7 - 2*x^6 + x^5 - x^3 + x^2 - x) *
   invOfUnit (x^9 - 2*x^8 + x^7 - x^2 + 2*x - 1) (-1)) := by
  simpa only [ag,WagonTriangle.num,WagonTriangle.den] using WagonTheorem.generating_function
theorem threshold : a 0=0 ∧ a 13=17 ∧ (13^2+7*13-23)/14 ≠ a 13 ∧ a 14=19 ∧ a 28=68 := by decide
#check @WagonTheorem.ordinary
#check @WagonTheorem.formula
#check @WagonTheorem.all_values
#check @WagonTheorem.generating_function
#print axioms WagonLeft.all_records
#print axioms WagonTriangle.minimum
#print axioms all_boards
#print axioms side
#print axioms gf
#print axioms threshold
end A251Review
