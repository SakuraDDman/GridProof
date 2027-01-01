import ConeOrdinary
import ConeSides
namespace RectangleAudit.Cone
open EarlyScan Pruning.ReplayStep Pruning.ReplayData
noncomputable section
set_option maxHeartbeats 2000000
def FoundEnd (os : Ends) (n : Nat) (s : Key) (p : Int) :=
  ∃ q ∈ os, q.a=s.1 ∧ q.b=s.2.1 ∧ q.top=s.2.2.take n ∧
    q.bot=s.2.2.reverse.take n ∧ q.price ≤ p

theorem one_end {s t : Key} {p : Int} {n u v e : Nat} {dest : Ends} {q : End}
    {rel : ArcRel} (full : Complete rel)
    (check : testEnd n dest q = true)
    (qa : q.a=s.1) (qb : q.b=s.2.1)
    (qt : q.top=s.2.2.take (n+1)) (qr : q.bot=s.2.2.reverse.take (n+1)) (qp : q.price ≤ p)
    (top : rel s.1 (left s.2.2 0) t.1 u)
    (bot : rel s.2.1 (left s.2.2.reverse 0) t.2.1 v)
    (central : Center (b9 s.2.1) (b9 s.1) s.2.2 t.2.2 e)
    (len : s.2.2.length=t.2.2.length) (hlen : 2*n < s.2.2.length)
    (cap : p+(u:Int)+v+17*e ≤ -43) :
    FoundEnd dest n t (p+(u:Int)+v+17*e) := by
  have key : ∀ w : Word, left (w.take (n+1)) 0 = left w 0 := by
    intro w; cases w <;> rfl
  simp only [testEnd,arcEntry,qa,qb,qt,qr,key,Bool.and_eq_true,decide_eq_true_eq,
    List.take_take, min_eq_left (Nat.le_succ n),List.getElem?_take_of_succ] at check
  obtain ⟨⟨a,b,l,r⟩,tests⟩ := check
  have hl := full _ _ _ _ top (by omega)
  have hr := full _ _ _ _ bot (by omega)
  have pass := List.all_eq_true.mp (List.all_eq_true.mp tests _ hl) _ hr
  dsimp only at pass
  rw [if_pos (by omega)] at pass
  obtain ⟨x,y,xy,tx,byy⟩ := sides central a b n hlen len
  have first := go_sound tx (by omega : q.price + (u:Int) + v + 17*x ≤ -43) pass
  have second := go_sound byy (by omega : q.price + (u:Int) + v + 17*x + 17*y ≤ -43) first
  simp only [List.any_eq_true,decide_eq_true_eq] at second
  obtain ⟨z,m,i,j,h,k,c⟩ := second
  exact ⟨z,m,i,j,h,k,by omega⟩
#print axioms one_end
end
end RectangleAudit.Cone



