import SmallCursor
open Pack RectangleAudit.Matrix StripGeneral.Rectangle
namespace RectangleAudit.Half
variable {m k : Nat}

def amount (b : Col m) (n : Nat) := ((List.range n).map (value b)).sum
theorem amount_next (b : Col m) (n : Nat) :
    amount b (n+1) = amount b n + value b n := by
  simp [amount,List.range_succ,List.sum_append]

theorem from_top {s : State m} {b : Col m} (e : Edge s (appendCol s b))
    (U : Nat → Rows) (h : ∀ a, a<k → Verified true k a (k-a) (U a) (U (a+1)))
    (a : Nat) (ha : a≤k) :
    small (U 0 (up s k)) (lo s k) ≤
      small (U a (cursor true s b 0 a k)) (lo s k) + 320*amount b a := by
  induction a with
  | zero =>
    simp [amount,cursor,position,build,up,topLine]
  | succ a ih =>
    have q := one_step (i:=0) (n:=k) e (by omega : a<k)
      (by rfl : (if true then (0:Nat)=0 else 0<a)) (low s k) (h a (by omega))
    rw [Nat.zero_add] at q
    have p := ih (by omega)
    rw [amount_next]
    omega

theorem meet {s : State m} {b : Col m} {A B : Rows} (e : Edge s (appendCol s b))
    (hk : 0<k) (hm : k+6=m) (h : Verified false k 0 6 A B) :
    small (A (lo s k)) (rank (build s b 0 k 0)) ≤
      small (B (cursor false s b k 1 6)) (up (appendCol s b) k) + 320*value b k := by
  have w := h [] (rest s k 6) rfl (rest_len _ _ _) trivial (bot_good _ _)
  have p := built_good s b 0 k 0
  have l := built_len s b 0 k 0
  have q := build_head s b 0 k (Or.inl rfl)
  have z := trim_build s b 0 k (value b k)
  have u := built_correct s b 0 k (by omega)
  rw [Nat.zero_add] at q u
  rw [u] at z
  cases t : build s b 0 k 0 with
  | nil => rw [t] at l; simp at l;omega
  | cons c cs =>
    rw [t] at p l q z
    change c.b = prev b k at q
    have v := crossing (d:=down s k) (r:=rest s (k+1) 5) w (val_le b k)
      (edge_cost s b e k) p l
    rw [q,z] at v
    simpa only [position,List.isEmpty_cons,Bool.false_and,Bool.not_false,Bool.true_and,
      Bool.false_eq_true,if_false,rank,addr,Nat.zero_mul,Nat.zero_add,push,trim,
      val_down,rest,up,topLine,lo,botLine,cursor,build,Nat.add_zero,Nat.sub_zero,
      show 6-1=5 by decide] using v

structure Transfer (k : Nat) where
  H : Rows
  U : Nat → Rows
  L : Nat → Rows
  firstSwap : segment 8192 1 8192 H (L 6)
  midSwap : segment 8192 1 8192 (U k) (L 0)
  upper : ∀ a, a<k → Verified true k a (k-a) (U a) (U (a+1))
  lower : ∀ a, a<6 → Verified false k a (6-a) (L a) (L (a+1))

theorem transfer (T : Transfer k) (hk : k=5 ∨ k=6) (hm : k+6=m)
    {s : State m} {b : Col m} (e : Edge s (appendCol s b)) :
    small (T.U 0 (up s k)) (lo s k) ≤
      small (T.H (up (appendCol s b) k)) (lo (appendCol s b) k) + 320*weight b := by
  let t := appendCol s b
  have lim : count k 0 2 ≤ 8192 := by rcases hk with rfl|rfl <;> decide +kernel
  have lo1 := low s k
  have lo2 := low t k
  have hi := high t k (by omega)
  have m1 := from_top e T.U T.upper k (Nat.le_refl _)
  have a : cursor true s b 0 k k = rank (build s b 0 k 0) := by
    unfold cursor
    rw [Nat.sub_self,rest]
    cases k with
    | zero => omega
    | succ k => simp [position,build,count,rank,addr]
  have h1 := bounded (Nat.le_refl 2) (built_good s b 0 k 0)
  rw [built_len] at h1
  rw [a,transposed T.midSwap _ _ (by unfold rank; omega) (by omega)] at m1
  have m2 := meet e (by omega : 0<k) hm (T.lower 0 (by decide))
  have run (a : Nat) (al : 1≤a) (au : a≤6) :
      small (T.U 0 (up s k)) (lo s k) ≤
        small (T.L a (cursor false s b k a 6)) (up t k) + 320*amount b (k+a) := by
    induction a with
    | zero => omega
    | succ a ih =>
      rw [← Nat.add_assoc,amount_next]
      cases Nat.eq_zero_or_pos a with
      | inl ha =>
        subst a
        simp only [Nat.add_zero,Nat.zero_add] at m2 ⊢
        unfold t
        omega
      | inr ha =>
        have z := ih ha (by omega)
        have r := one_step (i:=k) (n:=6) e (by omega : a<6) (by exact ha) hi (T.lower a (by omega))
        omega
  have endp := run 6 (by decide) (by decide)
  have z : cursor false s b k 6 6 = lo t k := by
    have d := built_correct s b k 6 (by omega)
    rw [show value b (k+6)=0 by rw [hm,boundary]] at d
    simp [cursor,d,position,rest,t,lo,botLine]
  rw [z,← transposed T.firstSwap _ _ (by omega) (by omega),hm] at endp
  exact endp

#print axioms transfer
end RectangleAudit.Half

