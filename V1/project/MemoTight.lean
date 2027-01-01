import MemoFastProof
namespace RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def rightTip (m k : Nat) := if m = 17 then digit k 8 else if m = 16 then digit k 7 else digit k 6
def canPair (m k j a : Nat) :=
  decide (need8 k - digit a 8 ≤ digit j (m-10)) &&
  decide (need8 j - rightTip m a ≤ digit k (m-10))
theorem compatible_eq (m k j a b : Nat) :
    compatible m k j a b = (canPair m k j a && seam m a b) := by
  by_cases e : seam m a b = true
  · have t : rightTip m a = digit b 8 := by
      unfold seam at e
      unfold rightTip
      split at e
      next h =>
        rw [if_pos h]
        exact beq_iff_eq.mp e
      next h =>
        rw [if_neg h]
        split at e
        next u =>
          rw [if_pos u]
          simp only [Bool.and_eq_true,beq_iff_eq] at e
          exact e.1
        next u =>
          rw [if_neg u]
          simp only [Bool.and_eq_true,beq_iff_eq] at e
          exact e.1.1
    simp only [compatible,canPair,e,t,Bool.true_and,Bool.and_true]
  simp [compatible,Bool.eq_false_iff.mpr e]

def targetOK (m L base : Nat) (dst : Catalog) (a b : Nat) :=
  if seam m (key a) (key b) then
    let tot := base + winA a + winB b
    let charge := 600*m + 131672
    decide (L+1+charge ≤ tot) ||
      decide ((dst.lookup (key a * 400000000 + key b)).getD (L+1) + charge ≤ tot)
  else true

def strip (m L k j base budget : Nat) (dst : Catalog) (ys : List Nat) (a : Nat) :=
  if canPair m k j (key a) then
    walk (budget-price a) (targetOK m L base dst a) ys
  else true

theorem walkTrue (b : Nat) (xs : List Nat) : walk b (fun _ => true) xs = true := by
  induction xs with
  | nil => rfl
  | cons w ws ih => simp [walk,ih]

theorem strip_eq (m L k j base budget : Nat) (dst : Catalog) (ys : List Nat) (a : Nat) :
    strip m L k j base budget dst ys a =
      walk (budget-price a) (test m L k j base dst a) ys := by
  unfold strip
  split
  next h =>
    have e : test m L k j base dst a = targetOK m L base dst a := by
      funext b
      simp only [test,compatible_eq,h,Bool.true_and,targetOK]
    rw [e]
  next h =>
    have e : test m L k j base dst a = fun _ => true := by
      funext b
      simp only [test,compatible_eq,Bool.eq_false_iff.mpr h,Bool.false_and,Bool.false_eq_true,if_false]
    rw [e,walkTrue]

def narrow (I : Tree) (m L : Nat) (dst : Catalog) (x v : Nat) :=
  let k := x / 400000000
  let j := x % 400000000
  let budget := L-v
  decide (v ≤ L) && seam m k j &&
    fetch k budget (fun fa _ xs =>
      fetch j budget (fun _ fb ys =>
        walk budget (strip m L k j (v+fa+fb) budget dst ys) xs) I) I
def tight (I : Tree) (m L : Nat) (src dst : Catalog) := src.check (narrow I m L dst)

theorem tight_ok {I : Tree} {m L : Nat} {src dst : Catalog}
    (h : tight I m L src dst = true) : pass I m L src dst = true := by
  have e (k j b x : Nat) (ys : List Nat) : strip m L k j x b dst ys =
      fun a => walk (b-price a) (test m L k j x dst a) ys :=
    funext (strip_eq _ _ _ _ _ _ _ _)
  have z : narrow I m L dst = check I m L dst := by
    funext x v
    simp only [narrow,check,e]
  unfold tight at h
  rw [z] at h
  exact h
#print axioms tight_ok
end
end RectangleAudit.Double.Rapid
