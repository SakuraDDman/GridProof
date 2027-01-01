import Lean
/- This elaborator supplies closed Nat literals only. The kernel subsequently
checks every theorem against those values. The input files have no authority
to create declarations, change options or introduce proof terms. -/
open Lean Elab Term
namespace PackedReader

def readSmall (a : ByteArray) (i n : Nat) : Nat := Id.run do
  let mut k := 0
  for j in [:n] do
    k := k * 256 + a[i+(n-1-j)]!.toNat
  return k

def readNat (a : ByteArray) (i n : Nat) : Nat :=
  if _h : n ≤ 7 then readSmall a i n
  else let m := n / 2
       (readNat a (i+m) (n-m) <<< (m*8)) + readNat a i m

termination_by n
decreasing_by all_goals simp_wf <;> omega

elab "natBytes " path:str " from " i:num " size " n:num : term => do
  let bytes ← IO.FS.readBinFile path.getString
  if i.getNat + n.getNat > bytes.size then throwError "truncated file"
  return mkRawNatLit (readNat bytes i.getNat n.getNat)

elab "natBlocks " path:str " from " i:num " size " n:num " count " count:num : term => do
  let bytes ← IO.FS.readBinFile path.getString
  if i.getNat + n.getNat*count.getNat > bytes.size then throwError "truncated file"
  let mut xs := #[]
  for j in [:count.getNat] do
    xs := xs.push (mkRawNatLit (readNat bytes (i.getNat+n.getNat*j) n.getNat))
  return xs.foldr (fun a b => mkApp3 (mkConst ``List.cons [.zero]) (mkConst ``Nat) a b) (mkApp (mkConst ``List.nil [.zero]) (mkConst ``Nat))




def mkList (ty : Expr) (xs : Array Expr) :=
  xs.foldr (fun a b => mkApp3 (mkConst ``List.cons [.zero]) ty a b)
    (mkApp (mkConst ``List.nil [.zero]) ty)

elab "packedLayer " path:str : term => do
  let bytes ← IO.FS.readBinFile path.getString
  if bytes.size != 20155392 then throwError "expected 6^9 unsigned 16-bit entries"
  let mut xs := #[]
  for j in [:1296] do
    xs := xs.push (mkRawNatLit (readNat bytes (15552*j) 15552))
  let mut ty := Lean.mkConst ``Nat
  for _ in [:4] do
    let mut ys := #[]
    for j in [:xs.size/6] do
      ys := ys.push (mkList ty (xs.extract (j*6) (j*6+6)))
    ty := mkApp (mkConst ``List [.zero]) ty
    xs := ys
  return xs[0]!
end PackedReader

