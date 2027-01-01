import MemoCharge
import MemoTail
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000

inductive Tree where
  | nil
  | node (key limit baseA baseB : Nat) (xs : List Nat) (l r : Tree)

def key (w : Nat) := w % 400000000
def winA (w : Nat) := w / 400000000 % 65536
def winB (w : Nat) := w / 26214400000000 % 65536
def price (w : Nat) := w / 1717986918400000000

def fetch (k b : Nat) (f : Nat → Nat → List Nat → Bool) : Tree → Bool
 | .nil => false
 | .node j n a d xs l r =>
    if k = j then decide (b ≤ n) && f a d xs
    else if k < j then fetch k b f l else fetch k b f r

def walk (b : Nat) (ok : Nat → Bool) : List Nat → Bool
 | [] => true
 | w::ws => if b < price w then true else ok w && walk b ok ws

def listed (m b k : Nat) (t : State 9) : List Nat → Bool
 | [] => false
 | w::ws =>
    if b < price w then false
    else if key w = k then
      decide ((winA w : Int) ≤ creditA m t + 32768) &&
      decide ((winB w : Int) ≤ creditB m t + 32768)
    else listed m b k t ws

def safe (m k n a d : Nat) (xs : List Nat) :=
  let s := recover k
  (tag s == k) && decide ((a:Int) ≤ feeA m s + 32768) &&
    decide ((d:Int) ≤ feeB m s + 32768) &&
    checkExits s n (fun u =>
      let t := unpack s u
      listed m (compactBook t + 72*(z s t:Int) - Weighted.V s).toNat (tag t) t xs)

def valid (m : Nat) : Tree → Bool
 | .nil => true
 | .node k n a d xs l r => safe m k n a d xs && valid m l && valid m r

def test (m L k j base : Nat) (dst : Catalog) (a b : Nat) :=
  if compatible m k j (key a) (key b) then
    let tot := base + winA a + winB b
    let charge := 600*m + 131672
    decide (L+1+charge ≤ tot) ||
      decide ((dst.lookup (key a * 400000000 + key b)).getD (L+1) + charge ≤ tot)
  else true

def check (I : Tree) (m L : Nat) (dst : Catalog) (x v : Nat) :=
  let k := x / 400000000
  let j := x % 400000000
  let budget := L-v
  decide (v ≤ L) && seam m k j &&
    fetch k budget (fun fa _ xs =>
      fetch j budget (fun _ fb ys =>
        walk budget (fun a => walk (budget-price a) (test m L k j (v+fa+fb) dst a) ys) xs) I) I

def pass (I : Tree) (m L : Nat) (src dst : Catalog) := src.check (check I m L dst)
theorem split3 {I : Tree} {m L : Nat} {t : Catalog} (c : Catalog)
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
end RectangleAudit.Double.Rapid
