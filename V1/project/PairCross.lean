import JoinedAll
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m : Nat} {p q : Duo}
def alignedCol (s : State 9) (f : Nat → Int) := ∀ i, i<9 → f i = value s.last i
theorem topCol (m : Nat) (p : Duo) : alignedCol p.1 (readPair m p) := by
  intro i h
  simp [readPair,h]
theorem bottomCol (lo : 14 ≤ m) (hp : matched m p) :
    alignedCol p.2 (fun i => readPair m p (m-1-i)) := by
  intro i hi
  have eq : m-1-(m-1-i)=i := by omega
  dsimp only [readPair]
  split
  next h =>
    have a := hp ⟨m-1-i,h⟩ (by simp; omega)
    change (p.1.last ⟨m-1-i,h⟩).val = value p.2.last (m-1-(m-1-i)) at a
    rw [eq] at a
    simp only [value,dif_pos h] at *
    exact_mod_cast a
  rw [eq]

theorem stripCross {s t : State 9} {f g : Nat → Int}
    (a : alignedCol s f) (b : alignedCol t g) (h : adjacent s t)
    (zok : (z s t:Int) ≤ f 9) (i : Fin 9) (pos : 0 < i.val) :
    2 ≤ (prior s i:Int) + f i + g i + f (i.val-1) + f (i.val+1) ∧
    (prior t i:Int) ≤ f i := by
  have u : f i = (s.last i).val := by rw [a i i.isLt]; simp [value]
  have v : g i = (t.last i).val := by rw [b i i.isLt]; simp [value]
  rw [u,v,a _ (by omega)]
  constructor
  · unfold prior cap
    rw [if_neg (by omega : i.val≠0)]
    by_cases e : i.val < 8
    · rw [a _ (by omega)]
      have := h.1 i e
      omega
    have e8 : i=8 := Fin.ext (by change i.val=8; omega)
    subst i
    have zero : value s.last 9 = 0 := by simp [value]
    unfold z at zok
    change 2 ≤ ((2 - ((s.last 8).val + value s.last 7 + value s.last 9) - s.need 8 : Nat):Int)
      + (s.last 8).val + (t.last 8).val + value s.last 7 + f 9
    omega
  have d : t.need i = cap t.last i - (s.last i).val := congrArg (fun w : State 9 => w.need i) h.2
  unfold prior
  omega

theorem pairCross (lo : 14 ≤ m) (hi : m ≤ 17) (hp : matched m p) (h : hop m p q)
    (i : Nat) (l : 5 ≤ i) (r : i < 12) :
    2 ≤ assumed m p.1 p.2 i + readPair m p i + readPair m q i +
      readPair m p (i-1) + readPair m p (i+1) ∧
    assumed m q.1 q.2 i ≤ readPair m p i := by
  unfold assumed
  by_cases u : i<9
  · rw [dif_pos u,dif_pos u]
    apply stripCross (topCol m p) (topCol m q) h.2.1 _ ⟨i,u⟩ (by simp; omega)
    simpa [readPair,show m-1-9=m-10 by omega] using (Int.ofNat_le.mpr h.2.2.2.1)
  have v : m-1-i<9 := by omega
  rw [dif_neg u,dif_neg u,dif_pos v,dif_pos v]
  have a := stripCross (bottomCol lo hp) (bottomCol lo h.1) h.2.2.1
    (by rw [show m-1-9=m-10 by omega,topCol m p _ (by omega)]; exact Int.ofNat_le.mpr h.2.2.2.2)
    ⟨m-1-i,v⟩ (by simp; omega)
  dsimp only at a
  rw [show m-1-(m-1-i)=i by omega,show m-1-(m-1-i-1)=i+1 by omega,
    show m-1-(m-1-i+1)=i-1 by omega] at a
  omega
#print axioms pairCross
end
end RectangleAudit.Double

