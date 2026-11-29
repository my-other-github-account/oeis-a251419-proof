import WagonPrefix
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
/-! Source-facing formulation independent of the numerical certificates. -/
namespace WagonTriangle
open WagonGeom WagonGF WagonRoot
noncomputable section
/-- The triangular board with n vertices on each outside edge. -/
abbrev Cell (n : ℕ) := {v : ℕ × ℕ × ℕ // v.1+v.2.1+v.2.2+1=n}
def distance {n : ℕ} (u v : Cell n) : ℤ :=
  |(u.1.1:ℤ)-v.1.1| + |(u.1.2.1:ℤ)-v.1.2.1| + |(u.1.2.2:ℤ)-v.1.2.2|
/-- Adjacency transfers precisely one unit between two coordinates. -/
def triangle (n : ℕ) : SimpleGraph (Cell n) where
  Adj u v := distance u v = 2
  symm := ⟨fun u v h => by unfold distance at *; simpa only [abs_sub_comm (u.1.1:ℤ) (v.1.1:ℤ),abs_sub_comm (u.1.2.1:ℤ) (v.1.2.1:ℤ),abs_sub_comm (u.1.2.2:ℤ) (v.1.2.2:ℤ)] using h⟩
  loopless := ⟨fun u => by simp [distance]⟩

def Ordinary {n : ℕ} (S : Finset (Cell n)) := ∀ v : Cell n, ∃ u ∈ S, u=v ∨ (triangle n).Adj u v

def point {n : ℕ} : Cell n ↪ Pt where
  toFun v := (v.1.1,v.1.2.1)
  inj' := by rintro ⟨⟨a,b,c⟩,h⟩ ⟨⟨x,y,z⟩,g⟩ e; change a+b+c+1=n at h; change x+y+z+1=n at g; change ((a:ℤ),(b:ℤ))=((x:ℤ),(y:ℤ)) at e; simp at e ⊢; omega

theorem point_on {n : ℕ} (v : Cell n) : point v ∈ board n := by
  rcases v with ⟨⟨a,b,c⟩,h⟩; change a+b+c+1=n at h; apply mem_board.mpr; change 0≤(a:ℤ) ∧ 0≤(b:ℤ) ∧ (a:ℤ)+b<n; omega

def triple {n : ℕ} (p : Pt) (hp : p∈board n) : Cell n :=
  ⟨(p.1.toNat,p.2.toNat,n-1-p.1.toNat-p.2.toNat),by rcases p with ⟨x,y⟩; rw [mem_board] at hp; simp; omega⟩
@[simp] theorem point_triple {n : ℕ} (p : Pt) (hp : p∈board n) : point (triple p hp) = p := by
  rcases p with ⟨x,y⟩; have H := mem_board.mp hp; change ((x.toNat:ℤ),(y.toNat:ℤ))=(x,y); rw [Int.toNat_of_nonneg H.1,Int.toNat_of_nonneg H.2.1]

private theorem hex (x y z : ℤ) (s : x+y+z=0) :
 (x=0 ∧ y=0 ∨ x=1 ∧ y=0 ∨ x=(-1) ∧ y=0 ∨ x=0 ∧ y=1 ∨ x=0 ∧ y=(-1) ∨ x=1 ∧ y=(-1) ∨ x=(-1) ∧ y=1) ↔ x=0 ∧ y=0 ∨ |x|+|y|+|z|=2 := by
  have Z : z= -x-y := by omega
  subst z
  constructor
  · rintro (h|h|h|h|h|h|h) <;> obtain ⟨rfl,rfl⟩ := h <;> norm_num
  · rintro (h|h)
    · exact Or.inl h
    · have A : |x| ≤ 2 := by linarith [abs_nonneg y,abs_nonneg (-x-y)]
      have B : |y| ≤ 2 := by linarith [abs_nonneg x,abs_nonneg (-x-y)]
      obtain ⟨_,_⟩ := abs_le.mp A; obtain ⟨_,_⟩ := abs_le.mp B
      interval_cases x <;> interval_cases y <;> norm_num at *

theorem near_eq {n : ℕ} (u v : Cell n) : near (point u) (point v) ↔ u=v ∨ (triangle n).Adj u v := by
  rcases u with ⟨⟨a,b,c⟩,h⟩; rcases v with ⟨⟨x,y,z⟩,g⟩
  change near _ _ ↔ _ ∨ distance _ _ = 2
  change a+b+c+1=n at h; change x+y+z+1=n at g
  have v := hex ((a:ℤ)-x) ((b:ℤ)-y) ((c:ℤ)-z) (by omega)
  change near ((a:ℤ),(b:ℤ)) ((x:ℤ),(y:ℤ)) ↔ _ ∨ |(a:ℤ)-x|+|(b:ℤ)-y|+|(c:ℤ)-z|=2
  have same : (⟨(a,b,c),h⟩:Cell n)=⟨(x,y,z),g⟩ ↔ (a:ℤ)-x=0 ∧ (b:ℤ)-y=0 := by simp only [Subtype.ext_iff, Prod.mk.injEq]; omega
  rw [same,←v]; simp only [near,Prod.mk.injEq]; apply or_congr <;> omega

theorem projected {n : ℕ} (S : Finset (Cell n)) : Dominates n (S.map point) ↔ Ordinary S := by
  rw [dominates_iff]; constructor
  · intro hd v; obtain ⟨_,hu,hv⟩ := hd.2 _ (point_on v); obtain ⟨u,us,rfl⟩ := Finset.mem_map.mp hu; exact ⟨u,us,(near_eq u v).mp hv⟩
  · intro hd; refine ⟨?_,?_⟩
    · intro p hp; obtain ⟨u,_,rfl⟩ := Finset.mem_map.mp hp; exact point_on u
    · intro v hv; obtain ⟨u,hu,h⟩ := hd (triple v hv); exact ⟨point u,Finset.mem_map.mpr ⟨u,hu,rfl⟩,by simpa only [point_triple] using (near_eq _ _).mpr h⟩

theorem lift_placement {n : ℕ} {D : Finset Pt} (hd : Dominates n D) : ∃ S : Finset (Cell n), Ordinary S ∧ S.card=D.card := by
  let e : ↥D ↪ Cell n := ⟨fun u => triple u.1 (hd.1 u.2),by intro a b h; apply Subtype.ext; simpa only [point_triple] using congrArg point h⟩
  let S := D.attach.map e; refine ⟨S,(projected S).mp ?_,by simp [S]⟩
  have E : S.map point = D := by
    ext p; constructor
    · intro h; obtain ⟨v,hv,rfl⟩ := Finset.mem_map.mp h; obtain ⟨u,_,rfl⟩ := Finset.mem_map.mp hv
      change point (triple u.1 (hd.1 u.2)) ∈ D; simpa only [point_triple] using u.2
    · intro hp; let u : ↥D := ⟨p,hp⟩; refine Finset.mem_map.mpr ⟨e u,Finset.mem_map.mpr ⟨u,Finset.mem_attach _ _,rfl⟩,?_⟩; exact point_triple u.1 (hd.1 u.2)
  rw [E]; exact hd

/-- gamma is characterized on the genuine, undirected simple graph, with no
coverage-multiplicity convention or restricted pattern of vertices. -/
theorem minimum (n : ℕ) : (∃ S : Finset (Cell n), Ordinary S ∧ S.card=gamma n) ∧ (∀ S : Finset (Cell n), Ordinary S → gamma n≤S.card) := by
  obtain ⟨D,hd,eq⟩ := attained n; obtain ⟨S,hs,c⟩ := lift_placement hd
  exact ⟨⟨S,hs,c.trans eq⟩,fun T h => by simpa using le_card ((projected T).mpr h)⟩

open PowerSeries
open scoped PowerSeries
noncomputable def num (x : ℤ⟦X⟧) := x^22-x^21-x^19+2*x^18-x^17-x^14+2*x^13-2*x^11+2*x^10-2*x^9+x^8+x^7-2*x^6+x^5-x^3+x^2-x
noncomputable def den (x : ℤ⟦X⟧) := x^9-2*x^8+x^7-x^2+2*x-1
/-- Literal OEIS quotient, in integer formal series; denominator unit at 0. -/
theorem quotient (h : ∀ n, (gamma n:ℤ)=value n) :
    mk (fun n => (gamma n:ℤ)) = num X * invOfUnit (den X) (-1) := by
  have h0 : constantCoeff (den (X:ℤ⟦X⟧)) = ((-1:ℤˣ):ℤ) := by simp [den]
  have den_id : den (X:ℤ⟦X⟧)=(X-1)^2*(X^7-1) := by unfold den; ring
  have num_id : num (X:ℤ⟦X⟧)=numerator X := by unfold num numerator; ring
  have f := series_of_values h; rw [←den_id,←num_id] at f
  rw [←f,mul_comm (den X),mul_assoc,mul_invOfUnit _ _ h0,mul_one]
#print axioms minimum
#print axioms quotient
end
end WagonTriangle
