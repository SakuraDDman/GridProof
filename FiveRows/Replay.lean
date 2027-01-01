import Newton

/-!
Independent executable check of the finite input to FiveRows.exactOnset.
Build Newton.olean, put this directory in LEAN_PATH, then run
    lean --run Replay.lean
This is a runtime verification, not a kernel theorem. It does not read
Python data or consult the Newton table until after computing the DP.
Columns are five base-three digits, most significant digit at the top.
No reflection quotient and no marked cycle are used.
-/
namespace Replay

def codeCount := 243
def keyCount := codeCount * codeCount

def digits (b : Nat) : Array Nat :=
  #[0, b/81%3, b/27%3, b/9%3, b/3%3, b%3, 0]

def need (a b : Array Nat) : Nat := Id.run do
  let mut d := 0
  for i in [1:6] do
    let supplied := a[i]! + b[i-1]! + b[i]! + b[i+1]!
    d := 3*d + (2 - supplied)
  return d

def covers (c d : Array Nat) : Bool := Id.run do
  for i in [1:6] do
    if c[i]! < d[i]! then return false
  return true

structure Vertex where
  weight : Nat
  accepting : Bool
  initial : Bool
  incoming : Array Nat
  deriving Inhabited

def ensure (cond : Bool) (msg : String) : IO Unit :=
  unless cond do throw (IO.userError msg)

def graph : IO (Array Vertex) := do
  let columns := (Array.range codeCount).map digits
  let mut keys : Array Nat := #[]
  let mut index := Array.replicate keyCount keyCount
  -- pair[a*243+b] stores the state id of (b,need(a,b)).
  let mut pair : Array Nat := #[]
  for a in columns do
    for b in [:codeCount] do
      let key := b*codeCount + need a columns[b]!
      if index[key]! == keyCount then
        index := index.set! key keys.size
        keys := keys.push key
      pair := pair.push index[key]!
  ensure (keys.size == 1595 && pair.size == keyCount) "state count"
  let mut adj : Array (Array Nat) := Array.replicate keys.size #[]
  let mut edges := 0
  for u in [:keys.size] do
    let b := keys[u]! / codeCount
    let d := columns[keys[u]! % codeCount]!
    for c in [:codeCount] do
      if covers columns[c]! d then
        let v := pair[b*codeCount+c]!
        adj := adj.modify v (fun row => row.push u)
        edges := edges+1
  ensure (edges == 161572 && adj.foldl (fun n row => n+row.size) 0 == edges) "edge count"
  let mut vertices := #[]
  for u in [:keys.size] do
    let b := keys[u]! / codeCount
    let w := columns[b]!.foldl Nat.add 0
    -- pair[b] corresponds to the zero left column.
    vertices := vertices.push (Vertex.mk w (keys[u]! % codeCount == 0) (pair[b]! == u) adj[u]!)
  ensure ((vertices.filter (·.initial)).size == codeCount) "initial count"
  IO.println s!"Unreflected deficit graph: {vertices.size} states, {edges} edges."
  return vertices

-- Zero multiplicity denotes an unreachable vertex. No finite sentinel.
abbrev Value := Nat × Nat
abbrev Layer := Array Value

@[inline] def merge (x y : Value) : Value :=
  if y.2 == 0 then x
  else if x.2 == 0 || y.1 < x.1 then y
  else if y.1 == x.1 then (x.1, x.2+y.2)
  else x

def step (g : Array Vertex) (f : Layer) : Layer := Id.run do
  let mut out : Layer := Array.emptyWithCapacity g.size
  for v in g do
    let mut z : Value := (0,0)
    for i in v.incoming do
      z := merge z f[i]!
    out := out.push (if z.2 == 0 then (0,0) else (z.1+v.weight,z.2))
  return out

def readout (g : Array Vertex) (f : Layer) : Value := Id.run do
  let mut z : Value := (0,0)
  for i in [:g.size] do
    if g[i]!.accepting then z := merge z f[i]!
  return z

def run : IO Unit := do
  let g ← graph
  let mut layers : Array Layer := #[#[]]
  let mut f : Layer := g.map (fun v => if v.initial then (v.weight,1) else (0,0))
  for n in [1:119] do
    if n > 1 then f := step g f
    layers := layers.push f
  ensure (layers.size == 119) "missing layer"
  for n in [1:119] do
    let row := layers[n]!
    ensure (row.size == g.size) s!"incomplete layer {n}"
    if n >= 30 then
      ensure (row.all (fun x => x.2 > 0)) s!"unreachable state at {n}"
    let (w,a) := readout g row
    let exceptions : List Nat := [2,3,5,6,8,9,12,15,18]
    let expected := (23*n+26)/10 - (if exceptions.contains n then 1 else 0)
    ensure (w == expected) s!"cost mismatch at width {n}"
    if n <= 117 then
      ensure (Int.ofNat a == StripNewton.sample n) s!"sample mismatch at width {n}"
    if n >= 49 then
      ensure (Int.ofNat a == StripNewton.byWidth n) s!"formula mismatch at width {n}"
    if n == 48 || n == 118 then IO.println s!"Width {n}: weight {w}, count {a}."
  for i in [:g.size] do
    ensure (layers[40]![i]!.1 == layers[30]![i]!.1 + 23) s!"cost shift at {i}"
    let val := fun (n : Nat) => Int.ofNat (layers[n]![i]!.2)
    let diff := val 118 - 5*val 108 + 10*val 98 - 10*val 88 + 5*val 78 - val 68
    ensure (diff == 0) s!"fifth difference at {i}"
  IO.println "All costs 1..118, sample 1..117 and formula 49..118 checked."
  IO.println "Verified V40 = V30 + 23 and Delta_10^5 F68 = 0 on all unreflected states."

end Replay

def main : IO Unit := Replay.run
