import PackReader
open Lean Elab Term
namespace RectangleAudit.Matrix
abbrev Page := List (List (List Nat))
def atPage (p : Page) (i : Nat) : Nat :=
  (((p.getD (i/256) []).getD (i/16%16) []).getD (i%16) 0)
def row (pages : List Page) (i : Nat) := atPage (pages.getD (i/1024) []) (i%1024)

elab "matrixPage " path:str " width " w:num " page " k:num : term => do
  let bytes ← IO.FS.readBinFile path.getString
  let n := 2*w.getNat
  if n == 0 || bytes.size % n != 0 then throwError "invalid row width"
  let mut xs := #[]
  for j in [:1024] do
    let a := n*(1024*k.getNat+j)
    let mut b := a+n
    if b > bytes.size then b := a
    while b > a && bytes[b-1]! == 0 do b := b-1
    xs := xs.push (mkRawNatLit (PackedReader.readNat bytes a (b-a)))
  let mut ty := Lean.mkConst ``Nat
  for _ in [:2] do
    let mut ys := #[]
    for j in [:xs.size/16] do
      ys := ys.push (PackedReader.mkList ty (xs.extract (j*16) (j*16+16)))
    ty := mkApp (mkConst ``List [.zero]) ty
    xs := ys
  return PackedReader.mkList ty xs
end RectangleAudit.Matrix
