import Rigidity
namespace RectangleAudit.Rigidity
open Ledger
set_option maxHeartbeats 2000000
def Strip (x : Plane) (m a : Nat) :=
  ∀ i j, 9 ≤ i → i+9 < m → a ≤ j → j ≤ a+12 → excess x i j = 0
def Period (x : Plane) (a i d : Nat) :=
  ∀ j, a+d ≤ j → j+5+d ≤ a+12 → x i j = x i (j+5)
def Borders (x : Plane) (m a : Nat) :=
  ∀ i, i=8 ∨ i=9 ∨ i+9=m ∨ i+10=m → Period x a i 0

variable {x : Plane} {m a i d : Nat}
theorem shrink {e : Nat} (p : Period x a i d) (h : d ≤ e) : Period x a i e :=
  fun j l r => p j (by omega) (by omega)

theorem neighbors (s : Strip x m a) (l : 9 ≤ i) (r : i+9 < m)
    (p : Period x a i d) :
    ∀ j, a+(d+1) ≤ j → j+5+(d+1) ≤ a+12 →
    x (i-1) j + x (i+1) j = x (i-1) (j+5) + x (i+1) (j+5) := by
  intro j u v
  have b := s i j l r (by omega) (by omega)
  have c := s i (j+5) l r (by omega) (by omega)
  unfold excess at b c
  rw [p j (by omega) (by omega),p (j-1) (by omega) (by omega),
    p (j+1) (by omega) (by omega),show j-1+5=j+5-1 by omega,
    show j+1+5=j+5+1 by omega] at b
  omega

theorem forward (s : Strip x m a) (l : 9 ≤ i) (r : i+9 < m)
    (p : Period x a i d) (q : Period x a (i-1) d) : Period x a (i+1) (d+1) := by
  intro j u v
  have b := neighbors s l r p j u v
  rw [q j (by omega) (by omega)] at b
  omega

theorem backward (s : Strip x m a) (l : 9 ≤ i) (r : i+9 < m)
    (p : Period x a i d) (q : Period x a (i+1) d) : Period x a (i-1) (d+1) := by
  intro j u v
  have b := neighbors s l r p j u v
  rw [q j (by omega) (by omega)] at b
  omega

theorem inner (nn : ∀ i j, 0 ≤ x i j) (s : Strip x m a) (ha : 1 ≤ a)
    (l : 12 ≤ i) (r : i+12 < m) : Period x a i 1 := by
  intro j u v
  have z := repeat_five (i:=i) (j:=j+2) nn (by omega) (by omega)
    (by intro k t h; exact s k t (by omega) (by omega) (by omega) (by omega))
    (by intro k t h; exact s k t (by omega) (by omega) (by omega) (by omega))
  simpa only [Nat.add_sub_cancel,Nat.add_assoc] using z

theorem horizontal (nn : ∀ i j, 0 ≤ x i j) (s : Strip x m a) (ha : 1 ≤ a)
    (b : Borders x m a) (l : 8 ≤ i) (r : i+8 < m) : Period x a i 2 := by
  by_cases edge : i=8 ∨ i=9 ∨ i+9=m ∨ i+10=m
  · exact shrink (b i edge) (by decide)
  by_cases top : i ≤ 11
  · have p := forward (i:=9) s (by omega) (by omega) (b _ (by omega)) (b _ (by omega))
    rcases (show i=10 ∨ i=11 by omega) with rfl|rfl
    · exact shrink p (by decide)
    · exact forward (i:=10) s (by omega) (by omega) p (shrink (b _ (by omega)) (by decide))
  by_cases bot : m ≤ i+12
  · have p := backward (i:=m-10) s (by omega) (by omega) (b _ (by omega)) (b _ (by omega))
    by_cases e : i=m-10-1
    · rw [e]; exact shrink p (by decide)
    rw [show i=m-10-1-1 by omega]
    exact backward (i:=m-10-1) s (by omega) (by omega) p (shrink (b _ (by omega)) (by decide))
  exact shrink (inner nn s ha (by omega) (by omega)) (by decide)
#print axioms horizontal
end RectangleAudit.Rigidity
