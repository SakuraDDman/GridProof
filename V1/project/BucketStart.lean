import TableStep
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Pack
noncomputable section
def Catalog.interval (l u : Nat) (ok : Nat → Bool) : Catalog → Bool
  | .nil => true
  | .node k w a b =>
    (if l≤k ∧ k≤u then ok w else true) &&
    (if l<k then a.interval l u ok else true) &&
    (if k<u then b.interval l u ok else true)
theorem interval_ok {d : Catalog} {l u k w : Nat} {ok : Nat → Bool}
    (a : l≤k) (b : k≤u) (pass : d.interval l u ok = true)
    (e : d.lookup k = some w) : ok w = true := by
  induction d with
  | nil => simp [Catalog.lookup] at e
  | node j v left right il ir =>
    simp only [Catalog.interval,Bool.and_eq_true] at pass
    rw [Catalog.lookup] at e
    split at e
    next h =>
      subst j
      cases Option.some.inj e
      simpa [a,b] using pass.1.1
    next h =>
      split at e
      next g =>
        exact il (by simpa [show l<j by omega] using pass.1.2) e
      exact ir (by simpa [show j<u by omega] using pass.2) e

def profile (m : Nat) (b : Bool) (s : State 9) :=
  ((List.finRange 9).map fun i =>
    if m ≤ 9+i.val then
      if b then value s.last (m-1-i.val) else (s.last i).val
    else 0).foldl (fun k v => 3*k+v) 0

theorem same_profile {m : Nat} {p : Duo} (h : matched m p) :
    profile m false p.1 = profile m true p.2 := by
  unfold profile
  congr 1
  apply List.map_congr_left
  intro i _
  by_cases e : m ≤ 9+i.val
  · simpa [e] using h i e
  simp [e]

theorem book_agrees (s : State 9) : compactBook s = book s := by
  simp [compactBook,book,Weighted.D,Fin.sum_univ_succ,Wide.w]
  ring
def groupBase (m : Nat) (b : Bool) (s : State 9) := profile m b s * 10000000000000
def bucketKey (m : Nat) (s : State 9) :=
  groupBase m true s + (compactBook s).toNat * 400000000 + CutData.tag s
def stored (m : Nat) (d : Catalog) (s : State 9) :=
  match d.lookup (bucketKey m s) with
  | some w => CutData.tag (seedState w) == CutData.tag s
  | none => false

def startRow (m L : Nat) (d F : Catalog) (s : State 9) :=
  let l := groupBase m false s
  let rem := (L:Int) - compactBook s
  if rem<4478 then true else
    d.interval l (l+rem.toNat*400000000+399999999) (fun w =>
      let p := (s,seedState w)
      decide (atPrice L F p ≤ compact m p))
theorem row_sound {m L : Nat} {d F : Catalog} {p : Duo} (h : beginPair m p)
    (cheap : balance m p ≤ (L:Int)) (saved : stored m d p.2 = true)
    (pass : startRow m L d F p.1 = true) : atPrice L F p ≤ balance m p := by
  have a := initial_book h.2.2
  have b := start_pair_price h
  have c := tag_bound p.2
  have eq : groupBase m true p.2 = groupBase m false p.1 := by
    unfold groupBase
    rw [same_profile h.1]
  simp only [startRow,book_agrees,if_neg (by omega : ¬(L:Int)-book p.1<4478)] at pass
  unfold stored at saved
  split at saved
  next w e =>
    have t := interval_ok (k:=bucketKey m p.2)
      (by unfold bucketKey; rw [eq]; omega)
      (by unfold bucketKey; rw [eq,book_agrees]; omega) pass e
    have r := Label.tag_unique (beq_iff_eq.mp saved)
    simpa only [r,Prod.mk.eta,decide_eq_true_eq,compact_eq] using t
  exact Bool.noConfusion saved
#print axioms row_sound
end
end RectangleAudit.Double
