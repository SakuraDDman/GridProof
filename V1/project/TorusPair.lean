import Torus
namespace RectangleAudit.Torus
open Finset
abbrev Line := F ⊕ F
def delta (a b : Line) : Int := if b=a then 1 else 0

theorem extract (v : Line → Int) (n : Int) (hn : 0 ≤ n)
    (nn : ∀ i, 0 ≤ v i) (tot : ∑ i, v i = n+1) :
    ∃ a, (∀ i, 0 ≤ v i - delta a i) ∧ ∑ i, (v i - delta a i) = n := by
  have ex : ∃ i, 0 < v i := by
    by_contra! h
    have z : ∑ i, v i = 0 := sum_eq_zero fun i _ => (nn i).antisymm (h i) |>.symm
    omega
  obtain ⟨a,ha⟩ := ex
  refine ⟨a,?_,?_⟩
  · intro i; unfold delta; have := nn i
    split
    · subst i; omega
    omega
  · rw [sum_sub_distrib,tot]
    simp [delta]

theorem pair (v : Line → Int) (nn : ∀ i, 0 ≤ v i) (tot : ∑ i, v i = 2) :
    ∃ a b, ∀ i, v i = delta a i + delta b i := by
  obtain ⟨a,na,sa⟩ := extract v 1 (by decide) nn tot
  obtain ⟨b,nb,sb⟩ := extract _ 0 (by decide) na sa
  refine ⟨a,b,?_⟩
  intro i
  have h := (sum_eq_zero_iff_of_nonneg (fun i _ => nb i)).mp sb i (mem_univ i)

  omega

def point (a : Line) (i j : F) := delta a (.inl i) + delta a (.inr j)
def diagram (a b : Line) : Pattern := fun i j => point a i j + point b i j

theorem classify {f : Pattern} (h : Balanced f) (nn : ∀ u v, 0 ≤ f u v) :
    ∃ a b, f = diagram a b := by
  obtain ⟨A,B,u,v,eq,t⟩ := split_pattern h nn
  let c : Line → Int := Sum.elim A B
  have nc : ∀ i, 0 ≤ c i := by
    intro i; cases i with
    | inl i => exact u i
    | inr j => exact v j
  have tc : ∑ i, c i = 2 := by rw [Fintype.sum_sum_type]; exact t
  obtain ⟨a,b,q⟩ := pair c nc tc
  refine ⟨a,b,?_⟩
  funext i j
  rw [eq]
  change c (.inl i) + c (.inr j) = _
  rw [q,q]
  unfold diagram point
  omega
#print axioms classify
end RectangleAudit.Torus

