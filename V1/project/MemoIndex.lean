import SharedStart
namespace RectangleAudit.Double.Memo
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
inductive Index where
 | nil
 | node (key budget : Nat) (xs : List Nat) (l r : Index)

def price (w : Nat) := w / 400000000
def state (w : Nat) := recover (w % 400000000)

def entries (b : Nat) (ok : Nat → Bool) : List Nat → Bool
 | [] => true
 | w::ws => if b < price w then true else ok w && entries b ok ws

def listed (b k : Nat) : List Nat → Bool
 | [] => false
 | w::ws => if b < price w then false else w % 400000000 == k || listed b k ws

def query (k b : Nat) (ok : Nat → Bool) : Index → Bool
 | .nil => false
 | .node j t xs l r =>
   if k = j then decide (b ≤ t) && entries b ok xs
   else if k < j then query k b ok l else query k b ok r

def fit (s : State 9) (xs : List Nat) (d : Pack.Digits) :=
  let t := unpack s d
  listed (toll s t).toNat (tag t) xs

def safe (k b : Nat) (xs : List Nat) :=
  let s := recover k
  (tag s == k) && xs.all (fun w => tag (state w) == w%400000000) &&
    checkExits s b (fit s xs)
def valid : Index → Bool
 | .nil => true
 | .node k b xs l r => safe k b xs && valid l && valid r

def test (m L v : Nat) (dst : Catalog) (p q : Duo) :=
  if joins m p q then decide (atPrice L dst q ≤ (v:Int) + (shortFare m p - compact m p + compact m q))
  else true
def node (I : Index) (m L : Nat) (dst : Catalog) (k v : Nat) :=
  let p := recoverPair k
  decide (v ≤ L) && (keyOf p == k) && aligned m p &&
    query (tag p.1) (L-v) (fun a =>
      query (tag p.2) (L-v-price a) (fun b => test m L v dst p (state a,state b)) I) I
def pass (I : Index) (m L : Nat) (src dst : Catalog) :=
  src.check (node I m L dst)

theorem split3 {I : Index} {m L : Nat} {t : Catalog} (c : Catalog)
    (a : pass I m L (lhsC c) t = true) (b : pass I m L (rhsC c) t = true)
    (d : pass I m L (rootC c) t = true) : pass I m L c t = true := by
  unfold pass at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [lhsC] at a
    simp only [rhsC] at b
    simp only [rootC,Catalog.check,Bool.and_true] at d
    simp only [Catalog.check,d,a,b,Bool.and_true]
end
end RectangleAudit.Double.Memo
