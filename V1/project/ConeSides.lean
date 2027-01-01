import ConeWindow
namespace RectangleAudit.Cone
open Pruning.ReplayStep
variable {xs ys : Word} {a d e : Nat}

theorem rev_add (z : Center d a xs ys e) (hd : d < 3) (b c f : Nat)
    (hb : b%3=d) (hc : c ≤ 2) (hn : Nat)
    (eq : left xs.reverse a + b/3 + b%3 + hn%3 + c = 2+f)
    (ha : a < 3) :
    Center hn a (xs++[b]) (ys++[3*(b%3)+c]) (f+e) := by
  induction z with
  | nil =>
    rw [Nat.add_zero]
    refine Center.cons hc ?_ Center.nil
    simp only [cross,left,List.reverse_nil,List.headD_nil,Nat.mod_eq_of_lt ha] at eq ⊢
    exact eq
  | @cons up x y u t l r hy h z ih =>
    rw [List.cons_append,List.cons_append,show f+(u+t)=u+(f+t) by omega]
    refine Center.cons hy ?_ (ih ?_ (by omega))
    · cases l <;> simp [cross,left,hb,Nat.mod_eq_of_lt hd] at h ⊢ <;> omega
    · cases l with
      | nil => simpa [left] using eq
      | cons i l =>
        simp only [List.reverse_cons,List.append_assoc] at eq ⊢
        cases hrev : l.reverse <;> simp only [hrev,List.nil_append,List.cons_append,left,List.headD_cons] at eq ⊢ <;> exact eq

theorem rev_center (z : Center d a xs ys e) (ha : a < 3) (hd : d < 3) :
    Center a d xs.reverse ys.reverse e := by
  induction z with
  | nil => exact Center.nil
  | @cons up b c f t xs ys hc eq z ih =>
    rw [List.reverse_cons,List.reverse_cons]
    apply rev_add (ih (by omega)) (by omega) b c f rfl hc up _ hd
    rw [List.reverse_reverse,Nat.mod_eq_of_lt ha]
    unfold cross at eq
    omega

theorem split_center (z : Center d a xs ys e) (n : Nat) (h : n < xs.length) (ha : a < 3) :
    ∃ u v b, e = u+v ∧ Center (xs[n]?.getD 0) a (xs.take n) (ys.take n) u ∧
      Center d b (xs.drop n) (ys.drop n) v ∧ b < 3 := by
  induction n generalizing xs ys a e with
  | zero => exact ⟨0,e,a,by omega,Center.nil,z,ha⟩
  | succ n ih =>
    cases z with
    | nil => simp at h
    | @cons up x y f t l r hy eq z =>
      simp only [List.length_cons] at h
      obtain ⟨u,v,b,et,pre,post,small⟩ := ih z (by omega) (by omega)
      simp only [List.take_succ_cons,List.drop_succ_cons,List.getElem?_cons_succ]
      have hq : cross a x (l.take n) (l[n]?.getD 0) = cross a x l d := by
        cases l with
        | nil => simp at h
        | cons i l => cases n <;> simp [cross,left]
      exact ⟨f+u,v,b,by omega,Center.cons hy (by rw [hq]; exact eq) pre,post,small⟩

theorem sides (z : Center d a xs ys e) (ha : a < 3) (hd : d < 3)
    (n : Nat) (h : 2*n < xs.length) (len : xs.length=ys.length) :
    ∃ u v, u+v ≤ e ∧ Center (xs[n]?.getD 0) a (xs.take n) (ys.take n) u ∧
      Center (xs.reverse[n]?.getD 0) d (xs.reverse.take n) (ys.reverse.take n) v := by
  obtain ⟨u,t,b,eq,top,tail,hb⟩ := split_center z n (by omega) ha
  obtain ⟨v,s,c,et,bot,_,_⟩ := split_center (rev_center tail hb hd) n
    (by simp; omega) hd
  rw [List.reverse_drop,List.reverse_drop,List.take_take,List.take_take,
    min_eq_left (by omega : n ≤ xs.length-n),min_eq_left (by omega : n ≤ ys.length-n),
    List.getElem?_take_of_lt (by omega : n < xs.length-n)] at bot
  exact ⟨u,v,by omega,top,bot⟩
#print axioms sides
end RectangleAudit.Cone


