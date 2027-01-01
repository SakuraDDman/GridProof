import BoardCount
import Meeting
namespace RectangleAudit
open Meeting

def target (m n : ℕ) := (2*m*n+2*m+2*n)/5 -
    (if m%5 = 4 ∧ n%5 = 4 then 1 else 0)

structure HalfCertificate (m n w : ℕ) where
  left : ℤ
  right : ℤ
  budget : left + right ≤ 17*(5*(w:ℤ)-↑(2*m*n+2*m+2*n : ℕ))
  empty : m%5 ≠ 4 → -43 < left ∧ -43 < right
  floor4 : m%5 = 4 → -69 ≤ left ∧ -69 ≤ right
  cover : m%5 = 4 → left ≤ -67 → right ≤ -67 →
    ∃ p ∈ phases, ∃ q ∈ phases, ∃ a ∈ p.2, ∃ b ∈ q.2,
      match6 a b = true ∧ n%5 = (31+p.1+q.1)%5

theorem exact_of_certificate (m n : ℕ)
    (upper : ∃ x : Board m n, Legal x ∧ wt x = target m n)
    (lower : ∀ x : Board m n, Legal x → wt x < target m n →
      Nonempty (HalfCertificate m n (wt x))) :
    G m n = target m n := by
  refine (weight_iff _).mpr ⟨?_,upper⟩
  intro x hx
  by_contra h
  obtain ⟨c⟩ := lower x hx (Nat.lt_of_not_le h)
  apply h
  apply Closure.exclude m n (wt x) _ rfl c.left c.right c.budget c.empty c.floor4
  intro hm hl hr
  obtain ⟨p,hp,q,hq,a,ha,b,hb,e,r⟩ := c.cover hm hl hr
  exact r.trans (residue p q a b hp hq ha hb e)

#print axioms exact_of_certificate
#print axioms root_of_bounds
end RectangleAudit
