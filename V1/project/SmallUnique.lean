import SmallIndex
namespace RectangleAudit.Half

theorem prior {x y : Cell} (h : key x < key y) (n p : Nat) (l : Line) :
    before n p x l ≤ before n p y l := by
  unfold key at h
  induction l with
  | nil => simp [before]
  | cons a as ih =>
    unfold before at *
    simp only [List.filter_cons,decide_eq_true_eq]
    split <;> split <;> (try simp only [List.map_cons,List.sum_cons]) <;> omega

theorem gap {x y : Cell} (h : key x < key y) (n p : Nat) (l : Line) (hx : x ∈ l) :
    before n p x l + count n x.b (cap p x) ≤ before n p y l := by
  induction l with
  | nil => simp at hx
  | cons a as ih =>
    rcases List.mem_cons.mp hx with rfl|q
    · have z := prior h n p as
      unfold key at h
      unfold before at *
      simp only [List.filter_cons,decide_eq_true_eq,if_neg (Nat.lt_irrefl _),if_pos h,
        List.map_cons,List.sum_cons]
      omega
    have z := ih q
    unfold key at h
    unfold before at *
    simp only [List.filter_cons,decide_eq_true_eq]
    split <;> split <;> (try simp only [List.map_cons,List.sum_cons]) <;> omega

theorem separate {x y : Cell} {xs ys : Line} {p r : Nat}
    (hr : r≤2) (a : Good p r (x::xs)) (e : xs.length=ys.length) (h : key x < key y) :
    addr p (x::xs) < addr p (y::ys) := by
  rw [Good] at a
  have u := bounded (limit (p:=p) x) a.2
  have v := gap h xs.length p (opts p 2) (available (Nat.le_refl 2)
    (show legal p 2 x from ⟨Nat.le_trans a.1.1 hr,a.1.2⟩))
  rw [addr,addr,← e]
  omega

theorem unique {p r : Nat} {xs ys : Line} (hr : r≤2) (a : Good p r xs)
    (b : Good p r ys) (e : xs.length=ys.length) (h : addr p xs = addr p ys) : xs=ys := by
  induction xs generalizing p r ys with
  | nil => symm; exact List.eq_nil_of_length_eq_zero e.symm
  | cons x xs ih =>
    cases ys with
    | nil => simp at e
    | cons y ys =>
      simp only [List.length_cons,Nat.succ.injEq] at e
      have u : key x = key y := by
        rcases Nat.lt_trichotomy (key x) (key y) with g|g|g
        · exact False.elim ((Nat.ne_of_lt (separate hr a e g)) h)
        · exact g
        exact False.elim ((Nat.ne_of_lt (separate hr b e.symm g)) h.symm)
      rw [Good] at a b
      have same : x=y := by
        have q := a.1.2
        have w := b.1.2
        unfold key at u
        have j : x.b=y.b := by omega
        have k : x.d=y.d := by omega
        cases x; cases y; simp_all
      subst y
      rw [addr,addr,← e] at h
      exact congrArg (x::·) (ih (limit (p:=p) x) a.2 b.2 e (Nat.add_left_cancel h))

#print axioms unique
end RectangleAudit.Half
