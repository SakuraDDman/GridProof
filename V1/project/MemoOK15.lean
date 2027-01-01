import MemoOK15P0
import MemoOK15P1
import MemoOK15P2
import MemoOK15P3
import MemoOK15P4
import MemoOK15P5
import MemoOK15P6
import MemoOK15P7
import MemoOK15P8
import MemoOK15P9
import MemoOK15P10
import MemoOK15P11
import MemoOK15P12
import MemoOK15P13
import MemoOK15P14
import MemoOK15P15
import MemoWords
import MemoDB15
namespace RectangleAudit.Double.Rapid.DB15
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok503 : complete 15 x503 := fuse x503 ok251 ok755 (centerOK x503 (by decide +kernel))
theorem ok1511 : complete 15 x1511 := fuse x1511 ok1259 ok1763 (centerOK x1511 (by decide +kernel))
theorem ok1007 : complete 15 x1007 := fuse x1007 ok503 ok1511 (centerOK x1007 (by decide +kernel))
private theorem quick2519 : headOK 15 x2519 := by
  unfold x2519
  rw [headOK]
  apply words_ok 720937 2447484843822366575834766836578753053235869904955923057967564910365412623794365832389033461830946186499678510735456199869598660205042441590880823924437919547696587301540038241222652329989
  · decide
  · decide
  · decide +kernel
theorem ok2519 : complete 15 x2519 := fuse x2519 ok2267 ok2771 quick2519
theorem ok3527 : complete 15 x3527 := fuse x3527 ok3275 ok3779 (centerOK x3527 (by decide +kernel))
theorem ok3023 : complete 15 x3023 := fuse x3023 ok2519 ok3527 (centerOK x3023 (by decide +kernel))
theorem ok2015 : complete 15 x2015 := fuse x2015 ok1007 ok3023 (centerOK x2015 (by decide +kernel))
theorem ok4534 : complete 15 x4534 := fuse x4534 ok4282 ok4786 (centerOK x4534 (by decide +kernel))
theorem ok5542 : complete 15 x5542 := fuse x5542 ok5290 ok5794 (centerOK x5542 (by decide +kernel))
theorem ok5038 : complete 15 x5038 := fuse x5038 ok4534 ok5542 (centerOK x5038 (by decide +kernel))
private theorem quick6549 : headOK 15 x6549 := by
  unfold x6549
  rw [headOK]
  apply words_ok 524317 2799681662130793598920396508192655550922262031196532586137782810552433628142651243123680220295160987648
  · decide
  · decide
  · decide +kernel
theorem ok6549 : complete 15 x6549 := fuse x6549 ok6297 ok6801 quick6549
private theorem quick7557 : headOK 15 x7557 := by
  unfold x7557
  rw [headOK]
  apply words_ok 720937 123665244962677953261739068318486400986795071283824736973129904188488593069538188840059359160755516136761991205748557710024082753004087196864091591715384044586125739889328128
  · decide
  · decide
  · decide +kernel
theorem ok7557 : complete 15 x7557 := fuse x7557 ok7305 ok7809 quick7557
theorem ok7053 : complete 15 x7053 := fuse x7053 ok6549 ok7557 (centerOK x7053 (by decide +kernel))
theorem ok6045 : complete 15 x6045 := fuse x6045 ok5038 ok7053 (centerOK x6045 (by decide +kernel))
theorem ok4030 : complete 15 x4030 := fuse x4030 ok2015 ok6045 (centerOK x4030 (by decide +kernel))
theorem certified : complete 15 bank := ok4030
#print axioms certified
end
end RectangleAudit.Double.Rapid.DB15
