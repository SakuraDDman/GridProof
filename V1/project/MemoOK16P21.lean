import MemoWords
import MemoDB16P21
namespace RectangleAudit.Double.Rapid.DB16
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok8595 : complete 16 x8595 := fromValid x8595 (by decide +kernel)
theorem ok8600 : complete 16 x8600 := fromValid x8600 (by decide +kernel)
theorem ok8602 : complete 16 x8602 := fromValid x8602 (by decide +kernel)
private theorem quick8603 : headOK 16 x8603 := by
  unfold x8603
  rw [headOK]
  apply words_ok 720937 4351082437154956147944355084508650039915118440185223333197983257436625079649466568114598461222343123882369162316672864456202932251566983619200757327557909405793725714628095734879403114496
  · decide
  · decide
  · decide +kernel
theorem ok8603 : complete 16 x8603 := fuse x8603 ok8602 (by exact True.intro) quick8603
theorem ok8601 : complete 16 x8601 := fuse x8601 ok8600 ok8603 (centerOK x8601 (by decide +kernel))
theorem ok8598 : complete 16 x8598 := fuse x8598 ok8595 ok8601 (centerOK x8598 (by decide +kernel))
theorem ok8608 : complete 16 x8608 := fromValid x8608 (by decide +kernel)
private theorem quick8612 : headOK 16 x8612 := by
  unfold x8612
  rw [headOK]
  apply words_ok 262161 10603670543550352438920073037925379492689053392617309658089336146552160256
  · decide
  · decide
  · decide +kernel
theorem ok8612 : complete 16 x8612 := fuse x8612 (by exact True.intro) (by exact True.intro) quick8612
theorem ok8613 : complete 16 x8613 := fuse x8613 ok8612 (by exact True.intro) (centerOK x8613 (by decide +kernel))
private theorem quick8615 : headOK 16 x8615 := by
  unfold x8615
  rw [headOK]
  apply words_ok 458777 770321967149817298747749635746902544979223972686597739088003067746623096187750298160442116352415153933217108656128
  · decide
  · decide
  · decide +kernel
theorem ok8615 : complete 16 x8615 := fuse x8615 (by exact True.intro) (by exact True.intro) quick8615
theorem ok8616 : complete 16 x8616 := fuse x8616 ok8615 (by exact True.intro) (centerOK x8616 (by decide +kernel))
private theorem quick8614 : headOK 16 x8614 := by
  unfold x8614
  rw [headOK]
  apply words_ok 720931 10803544396542884417226227822354858867059839995798103048863777834358043817012960606390119782833278600877787910592570308666154752466516622017708384853422413474430976
  · decide
  · decide
  · decide +kernel
theorem ok8614 : complete 16 x8614 := fuse x8614 ok8613 ok8616 quick8614
theorem ok8611 : complete 16 x8611 := fuse x8611 ok8608 ok8614 (centerOK x8611 (by decide +kernel))
theorem ok8604 : complete 16 x8604 := fuse x8604 ok8598 ok8611 (centerOK x8604 (by decide +kernel))
theorem ok8621 : complete 16 x8621 := fromValid x8621 (by decide +kernel)
theorem ok8627 : complete 16 x8627 := fromValid x8627 (by decide +kernel)
theorem ok8624 : complete 16 x8624 := fuse x8624 ok8621 ok8627 (centerOK x8624 (by decide +kernel))
theorem ok8631 : complete 16 x8631 := fromValid x8631 (by decide +kernel)
private theorem quick8633 : headOK 16 x8633 := by
  unfold x8633
  rw [headOK]
  apply words_ok 1048637 6098396051977312902458145842312595460706015795965035836189209084024996526585679073399476711959144961508528533413885309919848855120926719193381969091275821551846599525694214976734185618366232010403517216102503210847159995639125469504135964540045303824992231557932451773221699584
  · decide
  · decide
  · decide +kernel
theorem ok8633 : complete 16 x8633 := fuse x8633 (by exact True.intro) (by exact True.intro) quick8633
theorem ok8632 : complete 16 x8632 := fuse x8632 ok8631 ok8633 (centerOK x8632 (by decide +kernel))
theorem ok8636 : complete 16 x8636 := fromValid x8636 (by decide +kernel)
theorem ok8634 : complete 16 x8634 := fuse x8634 ok8632 ok8636 (centerOK x8634 (by decide +kernel))
theorem ok8640 : complete 16 x8640 := fromValid x8640 (by decide +kernel)
theorem ok8637 : complete 16 x8637 := fuse x8637 ok8634 ok8640 (centerOK x8637 (by decide +kernel))
private theorem quick8630 : headOK 16 x8630 := by
  unfold x8630
  rw [headOK]
  apply words_ok 458781 4079544451769122423832390021466914652880696325237691935440662116845477849977963572266795008
  · decide
  · decide
  · decide +kernel
theorem ok8630 : complete 16 x8630 := fuse x8630 ok8624 ok8637 quick8630
theorem ok8617 : complete 16 x8617 := fuse x8617 ok8604 ok8630 (centerOK x8617 (by decide +kernel))
theorem ok8647 : complete 16 x8647 := fromValid x8647 (by decide +kernel)
private theorem quick8651 : headOK 16 x8651 := by
  unfold x8651
  rw [headOK]
  apply words_ok 458775 25646450998016551013344933143088019304030601205891121714792812684479479937999383116657714180128770
  · decide
  · decide
  · decide +kernel
theorem ok8651 : complete 16 x8651 := fuse x8651 (by exact True.intro) (by exact True.intro) quick8651
theorem ok8652 : complete 16 x8652 := fuse x8652 ok8651 (by exact True.intro) (centerOK x8652 (by decide +kernel))
theorem ok8655 : complete 16 x8655 := fromValid x8655 (by decide +kernel)
theorem ok8653 : complete 16 x8653 := fuse x8653 ok8652 ok8655 (centerOK x8653 (by decide +kernel))
theorem ok8650 : complete 16 x8650 := fuse x8650 ok8647 ok8653 (centerOK x8650 (by decide +kernel))
theorem ok8658 : complete 16 x8658 := fromValid x8658 (by decide +kernel)
theorem ok8662 : complete 16 x8662 := fromValid x8662 (by decide +kernel)
private theorem quick8660 : headOK 16 x8660 := by
  unfold x8660
  rw [headOK]
  apply words_ok 458777 141347812375341451125791232948559039378263326784510941673919594970501611520
  · decide
  · decide
  · decide +kernel
theorem ok8660 : complete 16 x8660 := fuse x8660 ok8658 ok8662 quick8660
theorem ok8666 : complete 16 x8666 := fromValid x8666 (by decide +kernel)
theorem ok8663 : complete 16 x8663 := fuse x8663 ok8660 ok8666 (centerOK x8663 (by decide +kernel))
theorem ok8656 : complete 16 x8656 := fuse x8656 ok8650 ok8663 (centerOK x8656 (by decide +kernel))
theorem ok8673 : complete 16 x8673 := fromValid x8673 (by decide +kernel)
private theorem quick8677 : headOK 16 x8677 := by
  unfold x8677
  rw [headOK]
  apply words_ok 458777 526293857787141755269179395633260168931670508087407740934298286835383908288004560708193453816137188314198310912
  · decide
  · decide
  · decide +kernel
theorem ok8677 : complete 16 x8677 := fuse x8677 (by exact True.intro) (by exact True.intro) quick8677
theorem ok8678 : complete 16 x8678 := fuse x8678 ok8677 (by exact True.intro) (centerOK x8678 (by decide +kernel))
theorem ok8681 : complete 16 x8681 := fromValid x8681 (by decide +kernel)
theorem ok8679 : complete 16 x8679 := fuse x8679 ok8678 ok8681 (centerOK x8679 (by decide +kernel))
theorem ok8676 : complete 16 x8676 := fuse x8676 ok8673 ok8679 (centerOK x8676 (by decide +kernel))
private theorem quick8683 : headOK 16 x8683 := by
  unfold x8683
  rw [headOK]
  apply words_ok 458775 125434471652752455206194916880914999450400283705782352636953951160889114812831829958318390026600806678528
  · decide
  · decide
  · decide +kernel
theorem ok8683 : complete 16 x8683 := fuse x8683 (by exact True.intro) (by exact True.intro) quick8683
theorem ok8684 : complete 16 x8684 := fuse x8684 ok8683 (by exact True.intro) (centerOK x8684 (by decide +kernel))
private theorem quick8686 : headOK 16 x8686 := by
  unfold x8686
  rw [headOK]
  apply words_ok 327699 1660690426537119252470385828167284277208505135764241141153547749959402739283787778
  · decide
  · decide
  · decide +kernel
theorem ok8686 : complete 16 x8686 := fuse x8686 (by exact True.intro) (by exact True.intro) quick8686
theorem ok8687 : complete 16 x8687 := fuse x8687 ok8686 (by exact True.intro) (centerOK x8687 (by decide +kernel))
theorem ok8685 : complete 16 x8685 := fuse x8685 ok8684 ok8687 (centerOK x8685 (by decide +kernel))
theorem ok8690 : complete 16 x8690 := fromValid x8690 (by decide +kernel)
theorem ok8692 : complete 16 x8692 := fromValid x8692 (by decide +kernel)
private theorem quick8693 : headOK 16 x8693 := by
  unfold x8693
  rw [headOK]
  apply words_ok 524317 16835529224738185486972883604586611826085924298473575649520785387203950520864389023235822483120479224671951126528
  · decide
  · decide
  · decide +kernel
theorem ok8693 : complete 16 x8693 := fuse x8693 ok8692 (by exact True.intro) quick8693
private theorem quick8691 : headOK 16 x8691 := by
  unfold x8691
  rw [headOK]
  apply words_ok 1048641 58086606858298491771132198362315048127871547292720860964961961274737750533416635511153832400978494469493781362986070374068317895835846826651794449068894823235175557139940424686787510679512931517167505981417775054704721641782399068707510092704263254908057434518907445942832985786548224
  · decide
  · decide
  · decide +kernel
theorem ok8691 : complete 16 x8691 := fuse x8691 ok8690 ok8693 quick8691
theorem ok8688 : complete 16 x8688 := fuse x8688 ok8685 ok8691 (centerOK x8688 (by decide +kernel))
private theorem quick8682 : headOK 16 x8682 := by
  unfold x8682
  rw [headOK]
  apply words_ok 458777 110087977312537936368686707345449739453198393769187413988941023453473307213402431257049438839011812212473860
  · decide
  · decide
  · decide +kernel
theorem ok8682 : complete 16 x8682 := fuse x8682 ok8676 ok8688 quick8682
theorem ok8669 : complete 16 x8669 := fuse x8669 ok8656 ok8682 (centerOK x8669 (by decide +kernel))
theorem ok8643 : complete 16 x8643 := fuse x8643 ok8617 ok8669 (centerOK x8643 (by decide +kernel))
private theorem quick8695 : headOK 16 x8695 := by
  unfold x8695
  rw [headOK]
  apply words_ok 262161 1685202354766580137921971760221066316760457342850868070574671003648
  · decide
  · decide
  · decide +kernel
theorem ok8695 : complete 16 x8695 := fuse x8695 (by exact True.intro) (by exact True.intro) quick8695
theorem ok8697 : complete 16 x8697 := fromValid x8697 (by decide +kernel)
private theorem quick8696 : headOK 16 x8696 := by
  unfold x8696
  rw [headOK]
  apply words_ok 327699 53952803430160894120620500873949285891065341283894914368864344080386
  · decide
  · decide
  · decide +kernel
theorem ok8696 : complete 16 x8696 := fuse x8696 ok8695 ok8697 quick8696
theorem ok8700 : complete 16 x8700 := fromValid x8700 (by decide +kernel)
theorem ok8698 : complete 16 x8698 := fuse x8698 ok8696 ok8700 (centerOK x8698 (by decide +kernel))
theorem ok8702 : complete 16 x8702 := fromValid x8702 (by decide +kernel)
private theorem quick8703 : headOK 16 x8703 := by
  unfold x8703
  rw [headOK]
  apply words_ok 1114177 7485010838268700929364457942901265125292499513402054591903961061178447120951743725253521788177691183824670876728184298465759301134104034669936479022948554378159942250506453992185463158903325850825330137340206195552510738886261380915648689536084523916329655215744191729382973497736999741816833
  · decide
  · decide
  · decide +kernel
theorem ok8703 : complete 16 x8703 := fuse x8703 ok8702 (by exact True.intro) quick8703
theorem ok8706 : complete 16 x8706 := fromValid x8706 (by decide +kernel)
theorem ok8704 : complete 16 x8704 := fuse x8704 ok8703 ok8706 (centerOK x8704 (by decide +kernel))
theorem ok8701 : complete 16 x8701 := fuse x8701 ok8698 ok8704 (centerOK x8701 (by decide +kernel))
theorem ok8711 : complete 16 x8711 := fromValid x8711 (by decide +kernel)
private theorem quick8715 : headOK 16 x8715 := by
  unfold x8715
  rw [headOK]
  apply words_ok 524317 24059645064841890432163092010683976760460717601214624042717937542833989406824266320241485897080532113386207772672
  · decide
  · decide
  · decide +kernel
theorem ok8715 : complete 16 x8715 := fuse x8715 (by exact True.intro) (by exact True.intro) quick8715
theorem ok8716 : complete 16 x8716 := fuse x8716 ok8715 (by exact True.intro) (centerOK x8716 (by decide +kernel))
theorem ok8719 : complete 16 x8719 := fromValid x8719 (by decide +kernel)
theorem ok8717 : complete 16 x8717 := fuse x8717 ok8716 ok8719 (centerOK x8717 (by decide +kernel))
theorem ok8714 : complete 16 x8714 := fuse x8714 ok8711 ok8717 (centerOK x8714 (by decide +kernel))
theorem ok8707 : complete 16 x8707 := fuse x8707 ok8701 ok8714 (centerOK x8707 (by decide +kernel))
theorem ok8721 : complete 16 x8721 := fromValid x8721 (by decide +kernel)
private theorem quick8723 : headOK 16 x8723 := by
  unfold x8723
  rw [headOK]
  apply words_ok 524319 744282853678701455922546998128442166473162494649574878265881365443928706830856513035595852750162807777921444463138199891686230894936326144
  · decide
  · decide
  · decide +kernel
theorem ok8723 : complete 16 x8723 := fuse x8723 (by exact True.intro) (by exact True.intro) quick8723
theorem ok8722 : complete 16 x8722 := fuse x8722 ok8721 ok8723 (centerOK x8722 (by decide +kernel))
theorem ok8726 : complete 16 x8726 := fromValid x8726 (by decide +kernel)
theorem ok8724 : complete 16 x8724 := fuse x8724 ok8722 ok8726 (centerOK x8724 (by decide +kernel))
theorem ok8730 : complete 16 x8730 := fromValid x8730 (by decide +kernel)
theorem ok8727 : complete 16 x8727 := fuse x8727 ok8724 ok8730 (centerOK x8727 (by decide +kernel))
theorem ok8734 : complete 16 x8734 := fromValid x8734 (by decide +kernel)
private theorem quick8735 : headOK 16 x8735 := by
  unfold x8735
  rw [headOK]
  apply words_ok 458777 300686860468741639008792475517588258067611966554773855398220408352902309933738822697537868417510973142334439425
  · decide
  · decide
  · decide +kernel
theorem ok8735 : complete 16 x8735 := fuse x8735 ok8734 (by exact True.intro) quick8735
theorem ok8737 : complete 16 x8737 := fromValid x8737 (by decide +kernel)
private theorem quick8738 : headOK 16 x8738 := by
  unfold x8738
  rw [headOK]
  apply words_ok 917545 8498212443862233531296183162950402608402831278853424316192576960401259840346050231305985663887456562304229267891847744736132934853822739764176836751813720937239074636905384248453627906
  · decide
  · decide
  · decide +kernel
theorem ok8738 : complete 16 x8738 := fuse x8738 ok8737 (by exact True.intro) quick8738
private theorem quick8736 : headOK 16 x8736 := by
  unfold x8736
  rw [headOK]
  apply words_ok 458777 300723574364555413403562253578423831328442166705358051939989218746407867107275567617981649846067107062578413569
  · decide
  · decide
  · decide +kernel
theorem ok8736 : complete 16 x8736 := fuse x8736 ok8735 ok8738 quick8736
private theorem quick8740 : headOK 16 x8740 := by
  unfold x8740
  rw [headOK]
  apply words_ok 262161 1685202354766580137921957823616446702646291411944151140257262206976
  · decide
  · decide
  · decide +kernel
theorem ok8740 : complete 16 x8740 := fuse x8740 (by exact True.intro) (by exact True.intro) quick8740
theorem ok8741 : complete 16 x8741 := fuse x8741 ok8740 (by exact True.intro) (centerOK x8741 (by decide +kernel))
private theorem quick8743 : headOK 16 x8743 := by
  unfold x8743
  rw [headOK]
  apply words_ok 262161 1766850013522551049184525042447700465577454265445059247312092985382928386
  · decide
  · decide
  · decide +kernel
theorem ok8743 : complete 16 x8743 := fuse x8743 (by exact True.intro) (by exact True.intro) quick8743
theorem ok8744 : complete 16 x8744 := fuse x8744 ok8743 (by exact True.intro) (centerOK x8744 (by decide +kernel))
theorem ok8742 : complete 16 x8742 := fuse x8742 ok8741 ok8744 (centerOK x8742 (by decide +kernel))
theorem ok8739 : complete 16 x8739 := fuse x8739 ok8736 ok8742 (centerOK x8739 (by decide +kernel))
private theorem quick8733 : headOK 16 x8733 := by
  unfold x8733
  rw [headOK]
  apply words_ok 2687137 2268462859600018423783896657558490447732482088758077975080716504418387218889391284131133425012990200321033037463560925537754623824139918040689375724146278736916465948428748236903724052800931286659223755556942990421924804116535895971110235608680992913285558625785336491921718361324622333460649723131514785888930012133253330836285225843026881786983132667962855617655952192312599484312754043000003681560139473578363566362039942242421254524144049617988449027833616706374589259427623475686021265646322758078778800557898275236227912704605747298690754180780736867780979466012334684967744327187945797282066630403162796150740955779428267389272391379164334322726986608610299893279018335879522492329599453626370
  · decide
  · decide
  · decide +kernel
theorem ok8733 : complete 16 x8733 := fuse x8733 ok8727 ok8739 quick8733
theorem ok8720 : complete 16 x8720 := fuse x8720 ok8707 ok8733 (centerOK x8720 (by decide +kernel))
theorem ok8746 : complete 16 x8746 := fromValid x8746 (by decide +kernel)
theorem ok8748 : complete 16 x8748 := fromValid x8748 (by decide +kernel)
private theorem quick8747 : headOK 16 x8747 := by
  unfold x8747
  rw [headOK]
  apply words_ok 262161 617666909009439162426028444177841618831091786455134548982300674
  · decide
  · decide
  · decide +kernel
theorem ok8747 : complete 16 x8747 := fuse x8747 ok8746 ok8748 quick8747
theorem ok8751 : complete 16 x8751 := fromValid x8751 (by decide +kernel)
private theorem quick8749 : headOK 16 x8749 := by
  unfold x8749
  rw [headOK]
  apply words_ok 655401 3066344470250000695637711841250262407076896632870716996640611511991928707432766941852523381659483827561035482494333440218186243313603468300229735087965526872587111563264
  · decide
  · decide
  · decide +kernel
theorem ok8749 : complete 16 x8749 := fuse x8749 ok8747 ok8751 quick8749
theorem ok8754 : complete 16 x8754 := fromValid x8754 (by decide +kernel)
theorem ok8756 : complete 16 x8756 := fromValid x8756 (by decide +kernel)
private theorem quick8757 : headOK 16 x8757 := by
  unfold x8757
  rw [headOK]
  apply words_ok 327699 1458424522362038193529587925066075641837021394449459557236231002214703676485015699457
  · decide
  · decide
  · decide +kernel
theorem ok8757 : complete 16 x8757 := fuse x8757 ok8756 (by exact True.intro) quick8757
private theorem quick8755 : headOK 16 x8755 := by
  unfold x8755
  rw [headOK]
  apply words_ok 458775 89659807344238637243176088335505471278679153222800692480835593909412021122444472253422978081380347543552
  · decide
  · decide
  · decide +kernel
theorem ok8755 : complete 16 x8755 := fuse x8755 ok8754 ok8757 quick8755
theorem ok8752 : complete 16 x8752 := fuse x8752 ok8749 ok8755 (centerOK x8752 (by decide +kernel))
theorem ok8760 : complete 16 x8760 := fromValid x8760 (by decide +kernel)
theorem ok8763 : complete 16 x8763 := fromValid x8763 (by decide +kernel)
private theorem quick8764 : headOK 16 x8764 := by
  unfold x8764
  rw [headOK]
  apply words_ok 1048631 35534319129197134443701111763662405115109850828929463907564553365630812582717916293408783844649204485771347307666132085862211881217218270713151195788203319929937210809928804442371968017779300574844003273446598904991007260016640
  · decide
  · decide
  · decide +kernel
theorem ok8764 : complete 16 x8764 := fuse x8764 ok8763 (by exact True.intro) quick8764
theorem ok8762 : complete 16 x8762 := fuse x8762 ok8760 ok8764 (centerOK x8762 (by decide +kernel))
theorem ok8767 : complete 16 x8767 := fromValid x8767 (by decide +kernel)
private theorem quick8769 : headOK 16 x8769 := by
  unfold x8769
  rw [headOK]
  apply words_ok 458777 183533721902588036712165409095755880843985627370391852968630163863616362083140209170167814012596212233142272
  · decide
  · decide
  · decide +kernel
theorem ok8769 : complete 16 x8769 := fuse x8769 (by exact True.intro) (by exact True.intro) quick8769
theorem ok8770 : complete 16 x8770 := fuse x8770 ok8769 (by exact True.intro) (centerOK x8770 (by decide +kernel))
theorem ok8768 : complete 16 x8768 := fuse x8768 ok8767 ok8770 (centerOK x8768 (by decide +kernel))
theorem ok8765 : complete 16 x8765 := fuse x8765 ok8762 ok8768 (centerOK x8765 (by decide +kernel))
theorem ok8758 : complete 16 x8758 := fuse x8758 ok8752 ok8765 (centerOK x8758 (by decide +kernel))
theorem ok8773 : complete 16 x8773 := fromValid x8773 (by decide +kernel)
private theorem quick8776 : headOK 16 x8776 := by
  unfold x8776
  rw [headOK]
  apply words_ok 327699 1457950238077407217454691607557370999322292782722043945000370689652054077205473394688
  · decide
  · decide
  · decide +kernel
theorem ok8776 : complete 16 x8776 := fuse x8776 (by exact True.intro) (by exact True.intro) quick8776
theorem ok8777 : complete 16 x8777 := fuse x8777 ok8776 (by exact True.intro) (centerOK x8777 (by decide +kernel))
theorem ok8775 : complete 16 x8775 := fuse x8775 ok8773 ok8777 (centerOK x8775 (by decide +kernel))
private theorem quick8779 : headOK 16 x8779 := by
  unfold x8779
  rw [headOK]
  apply words_ok 458777 307828173409401882228993416373052726873670288629756664454925043949011531769513789925773812059213075179648562757632
  · decide
  · decide
  · decide +kernel
theorem ok8779 : complete 16 x8779 := fuse x8779 (by exact True.intro) (by exact True.intro) quick8779
private theorem quick8780 : headOK 16 x8780 := by
  unfold x8780
  rw [headOK]
  apply words_ok 458777 923484520371339287125065759190072913673110472307736139746290646243547045609744295702673102906334527636565536014336
  · decide
  · decide
  · decide +kernel
theorem ok8780 : complete 16 x8780 := fuse x8780 ok8779 (by exact True.intro) quick8780
theorem ok8782 : complete 16 x8782 := fromValid x8782 (by decide +kernel)
private theorem quick8783 : headOK 16 x8783 := by
  unfold x8783
  rw [headOK]
  apply words_ok 458775 8770362769491258498386555709936997579608481973150766183672241453766941392365021244733906067780534273
  · decide
  · decide
  · decide +kernel
theorem ok8783 : complete 16 x8783 := fuse x8783 ok8782 (by exact True.intro) quick8783
theorem ok8781 : complete 16 x8781 := fuse x8781 ok8780 ok8783 (centerOK x8781 (by decide +kernel))
theorem ok8778 : complete 16 x8778 := fuse x8778 ok8775 ok8781 (centerOK x8778 (by decide +kernel))
theorem ok8786 : complete 16 x8786 := fromValid x8786 (by decide +kernel)
private theorem quick8788 : headOK 16 x8788 := by
  unfold x8788
  rw [headOK]
  apply words_ok 655397 1887788092737238634972366712769959050740074107709167997869568526826735007755711485026792945075084557238013822923759215357163842462718159012901209552850639041012248346624
  · decide
  · decide
  · decide +kernel
theorem ok8788 : complete 16 x8788 := fuse x8788 (by exact True.intro) (by exact True.intro) quick8788
theorem ok8789 : complete 16 x8789 := fuse x8789 ok8788 (by exact True.intro) (centerOK x8789 (by decide +kernel))
theorem ok8787 : complete 16 x8787 := fuse x8787 ok8786 ok8789 (centerOK x8787 (by decide +kernel))
theorem ok8791 : complete 16 x8791 := fromValid x8791 (by decide +kernel)
private theorem quick8792 : headOK 16 x8792 := by
  unfold x8792
  rw [headOK]
  apply words_ok 524317 87069003761301223465154669051612339197878837648122710118611321486540476115553052386682619868887228281845783309513783869148495872
  · decide
  · decide
  · decide +kernel
theorem ok8792 : complete 16 x8792 := fuse x8792 ok8791 (by exact True.intro) quick8792
private theorem quick8794 : headOK 16 x8794 := by
  unfold x8794
  rw [headOK]
  apply words_ok 458775 26268368567755352436602278140600497949590548162694209577208920776967233692879496841977705971188760577
  · decide
  · decide
  · decide +kernel
theorem ok8794 : complete 16 x8794 := fuse x8794 (by exact True.intro) (by exact True.intro) quick8794
private theorem quick8795 : headOK 16 x8795 := by
  unfold x8795
  rw [headOK]
  apply words_ok 720937 271942652733804375180683396626737469336725341211419625773217062739495619271298296739398550636847993184483272854875867131853579697360439132527409095722626194000661950454507425667578068992
  · decide
  · decide
  · decide +kernel
theorem ok8795 : complete 16 x8795 := fuse x8795 ok8794 (by exact True.intro) quick8795
private theorem quick8793 : headOK 16 x8793 := by
  unfold x8793
  rw [headOK]
  apply words_ok 720939 83446945698840182138960418669848301413208420815651844303895145540067167436810382049655661987086109881506917939376285313870849622730483433472
  · decide
  · decide
  · decide +kernel
theorem ok8793 : complete 16 x8793 := fuse x8793 ok8792 ok8795 quick8793
theorem ok8790 : complete 16 x8790 := fuse x8790 ok8787 ok8793 (centerOK x8790 (by decide +kernel))
theorem ok8784 : complete 16 x8784 := fuse x8784 ok8778 ok8790 (centerOK x8784 (by decide +kernel))
theorem ok8771 : complete 16 x8771 := fuse x8771 ok8758 ok8784 (centerOK x8771 (by decide +kernel))
private theorem quick8745 : headOK 16 x8745 := by
  unfold x8745
  rw [headOK]
  apply words_ok 458777 1231387920391931949729300838054853839860399979533703103287114020111311299164174174843077874422700015266655010816000
  · decide
  · decide
  · decide +kernel
theorem ok8745 : complete 16 x8745 := fuse x8745 ok8720 ok8771 quick8745
private theorem quick8694 : headOK 16 x8694 := by
  unfold x8694
  rw [headOK]
  apply words_ok 524317 19239262558207203795717767003171173842507851455279515327278654965800673118120703461031012666598327284217088573440
  · decide
  · decide
  · decide +kernel
theorem ok8694 : complete 16 x8694 := fuse x8694 ok8643 ok8745 quick8694
private theorem quick8797 : headOK 16 x8797 := by
  unfold x8797
  rw [headOK]
  apply words_ok 327699 1942669471582114641936293767692111660514617697750238275787496967110455799720223899648
  · decide
  · decide
  · decide +kernel
theorem ok8797 : complete 16 x8797 := fuse x8797 (by exact True.intro) (by exact True.intro) quick8797
theorem ok8799 : complete 16 x8799 := fromValid x8799 (by decide +kernel)
private theorem quick8798 : headOK 16 x8798 := by
  unfold x8798
  rw [headOK]
  apply words_ok 458781 7746750557745245996963364053807186116196380725577987196160577831547288358051132571961555283290498250488789044564166967296
  · decide
  · decide
  · decide +kernel
theorem ok8798 : complete 16 x8798 := fuse x8798 ok8797 ok8799 quick8798
theorem ok8801 : complete 16 x8801 := fromValid x8801 (by decide +kernel)
private theorem quick8802 : headOK 16 x8802 := by
  unfold x8802
  rw [headOK]
  apply words_ok 458775 220175893382055567603869162966399640010830556534822888945733543783858650610500776074452045177044211481968641
  · decide
  · decide
  · decide +kernel
theorem ok8802 : complete 16 x8802 := fuse x8802 ok8801 (by exact True.intro) quick8802
theorem ok8800 : complete 16 x8800 := fuse x8800 ok8798 ok8802 (centerOK x8800 (by decide +kernel))
theorem ok8805 : complete 16 x8805 := fromValid x8805 (by decide +kernel)
theorem ok8808 : complete 16 x8808 := fromValid x8808 (by decide +kernel)
private theorem quick8806 : headOK 16 x8806 := by
  unfold x8806
  rw [headOK]
  apply words_ok 524317 1367365516339868460438487591305375105596793210620517116887574201702141579894798920468666802413502464
  · decide
  · decide
  · decide +kernel
theorem ok8806 : complete 16 x8806 := fuse x8806 ok8805 ok8808 quick8806
theorem ok8803 : complete 16 x8803 := fuse x8803 ok8800 ok8806 (centerOK x8803 (by decide +kernel))
theorem ok8811 : complete 16 x8811 := fromValid x8811 (by decide +kernel)
theorem ok8815 : complete 16 x8815 := fromValid x8815 (by decide +kernel)
private theorem quick8813 : headOK 16 x8813 := by
  unfold x8813
  rw [headOK]
  apply words_ok 524319 141216792623361314311501273579953173348601880485760551787798625200668140467141376035016593321516653025226868831717163008
  · decide
  · decide
  · decide +kernel
theorem ok8813 : complete 16 x8813 := fuse x8813 ok8811 ok8815 quick8813
theorem ok8818 : complete 16 x8818 := fromValid x8818 (by decide +kernel)
private theorem quick8820 : headOK 16 x8820 := by
  unfold x8820
  rw [headOK]
  apply words_ok 524317 143229130039890918361932632924947130116636177496704667895403370839803449156788173638991872
  · decide
  · decide
  · decide +kernel
theorem ok8820 : complete 16 x8820 := fuse x8820 (by exact True.intro) (by exact True.intro) quick8820
theorem ok8821 : complete 16 x8821 := fuse x8821 ok8820 (by exact True.intro) (centerOK x8821 (by decide +kernel))
theorem ok8819 : complete 16 x8819 := fuse x8819 ok8818 ok8821 (centerOK x8819 (by decide +kernel))
theorem ok8816 : complete 16 x8816 := fuse x8816 ok8813 ok8819 (centerOK x8816 (by decide +kernel))
theorem ok8809 : complete 16 x8809 := fuse x8809 ok8803 ok8816 (centerOK x8809 (by decide +kernel))
theorem ok8824 : complete 16 x8824 := fromValid x8824 (by decide +kernel)
theorem ok8827 : complete 16 x8827 := fromValid x8827 (by decide +kernel)
private theorem quick8828 : headOK 16 x8828 := by
  unfold x8828
  rw [headOK]
  apply words_ok 524317 100869135862769866783434342656367651341007846022645475463221647713568829218775628482739254938379491145506356291564470272
  · decide
  · decide
  · decide +kernel
theorem ok8828 : complete 16 x8828 := fuse x8828 ok8827 (by exact True.intro) quick8828
theorem ok8826 : complete 16 x8826 := fuse x8826 ok8824 ok8828 (centerOK x8826 (by decide +kernel))
theorem ok8831 : complete 16 x8831 := fromValid x8831 (by decide +kernel)
theorem ok8833 : complete 16 x8833 := fromValid x8833 (by decide +kernel)
private theorem quick8834 : headOK 16 x8834 := by
  unfold x8834
  rw [headOK]
  apply words_ok 720939 19394831126272630902902769394106132880995895956882602580019202395492971223504542158203471078262182548840494384607378965294721229477291123927128242983045378294955395536290768990323114366436769793
  · decide
  · decide
  · decide +kernel
theorem ok8834 : complete 16 x8834 := fuse x8834 ok8833 (by exact True.intro) quick8834
private theorem quick8832 : headOK 16 x8832 := by
  unfold x8832
  rw [headOK]
  apply words_ok 458777 308128823609658683328303915859835275879070564549564719306198503119997046627921176485385058969794285067817889824769
  · decide
  · decide
  · decide +kernel
theorem ok8832 : complete 16 x8832 := fuse x8832 ok8831 ok8834 quick8832
private theorem quick8829 : headOK 16 x8829 := by
  unfold x8829
  rw [headOK]
  apply words_ok 458777 924236200638420937719781350110465126589707473921346341730275914939691748863981263208691280486750301046625760444417
  · decide
  · decide
  · decide +kernel
theorem ok8829 : complete 16 x8829 := fuse x8829 ok8826 ok8832 quick8829
private theorem quick8836 : headOK 16 x8836 := by
  unfold x8836
  rw [headOK]
  apply words_ok 2228339 2001373629783103762741666308245030848015568433208776038561392732170417093321457469196369685280513722736107732212864995414989278695291965496447335569500152409984522827086474863051406732058161293689071700812739477033125144255885364952572696078894609986444121133696827411205821354641899880675011134719230733025694493479745458627540366280569590779760878255338671179315094984413224063005316210935134919635441897268090449734831418636432766271503461650102009525560955111179752336184464965632
  · decide
  · decide
  · decide +kernel
theorem ok8836 : complete 16 x8836 := fuse x8836 (by exact True.intro) (by exact True.intro) quick8836
theorem ok8837 : complete 16 x8837 := fuse x8837 ok8836 (by exact True.intro) (centerOK x8837 (by decide +kernel))
theorem ok8840 : complete 16 x8840 := fromValid x8840 (by decide +kernel)
theorem ok8838 : complete 16 x8838 := fuse x8838 ok8837 ok8840 (centerOK x8838 (by decide +kernel))
theorem ok8842 : complete 16 x8842 := fromValid x8842 (by decide +kernel)
private theorem quick8843 : headOK 16 x8843 := by
  unfold x8843
  rw [headOK]
  apply words_ok 262161 2949361733096735580894055374927204086716119363686810797035101356032
  · decide
  · decide
  · decide +kernel
theorem ok8843 : complete 16 x8843 := fuse x8843 ok8842 (by exact True.intro) quick8843
theorem ok8846 : complete 16 x8846 := fromValid x8846 (by decide +kernel)
theorem ok8844 : complete 16 x8844 := fuse x8844 ok8843 ok8846 (centerOK x8844 (by decide +kernel))
theorem ok8841 : complete 16 x8841 := fuse x8841 ok8838 ok8844 (centerOK x8841 (by decide +kernel))
private theorem quick8835 : headOK 16 x8835 := by
  unfold x8835
  rw [headOK]
  apply words_ok 1048637 8863314101954436820072648438652601322252337191393040870449798739814085942443105818588913171759973716144467069126860933130145634358164716859404166888922091385212537455678112091327231206330500933370118963155431282719259673529489100582907476661966658010472058532978118046330716160
  · decide
  · decide
  · decide +kernel
theorem ok8835 : complete 16 x8835 := fuse x8835 ok8829 ok8841 quick8835
private theorem quick8822 : headOK 16 x8822 := by
  unfold x8822
  rw [headOK]
  apply words_ok 458777 307903473555953319253966546353139799216085398906729913323522604130530555131998298585752207186892713591185663721474
  · decide
  · decide
  · decide +kernel
theorem ok8822 : complete 16 x8822 := fuse x8822 ok8809 ok8835 quick8822
theorem ok8851 : complete 16 x8851 := fromValid x8851 (by decide +kernel)
theorem ok8857 : complete 16 x8857 := fromValid x8857 (by decide +kernel)
theorem ok8854 : complete 16 x8854 := fuse x8854 ok8851 ok8857 (centerOK x8854 (by decide +kernel))
private theorem quick8861 : headOK 16 x8861 := by
  unfold x8861
  rw [headOK]
  apply words_ok 262161 12367929453654980978610611353127247048045054272472846419505081060780146688
  · decide
  · decide
  · decide +kernel
theorem ok8861 : complete 16 x8861 := fuse x8861 (by exact True.intro) (by exact True.intro) quick8861
theorem ok8863 : complete 16 x8863 := fromValid x8863 (by decide +kernel)
theorem ok8862 : complete 16 x8862 := fuse x8862 ok8861 ok8863 (centerOK x8862 (by decide +kernel))
theorem ok8866 : complete 16 x8866 := fromValid x8866 (by decide +kernel)
theorem ok8864 : complete 16 x8864 := fuse x8864 ok8862 ok8866 (centerOK x8864 (by decide +kernel))
theorem ok8870 : complete 16 x8870 := fromValid x8870 (by decide +kernel)
theorem ok8867 : complete 16 x8867 := fuse x8867 ok8864 ok8870 (centerOK x8867 (by decide +kernel))
theorem ok8860 : complete 16 x8860 := fuse x8860 ok8854 ok8867 (centerOK x8860 (by decide +kernel))
theorem ok8875 : complete 16 x8875 := fromValid x8875 (by decide +kernel)
theorem ok8878 : complete 16 x8878 := fromValid x8878 (by decide +kernel)
private theorem quick8879 : headOK 16 x8879 := by
  unfold x8879
  rw [headOK]
  apply words_ok 720937 4624220149960978553017824465824286997363447585247949743647147292910295074679916133274766061058067057831010702343886131070533531949696929655625814927492902540084247373255546308713624109056
  · decide
  · decide
  · decide +kernel
theorem ok8879 : complete 16 x8879 := fuse x8879 ok8878 (by exact True.intro) quick8879
theorem ok8877 : complete 16 x8877 := fuse x8877 ok8875 ok8879 (centerOK x8877 (by decide +kernel))
theorem ok8881 : complete 16 x8881 := fromValid x8881 (by decide +kernel)
private theorem quick8882 : headOK 16 x8882 := by
  unfold x8882
  rw [headOK]
  apply words_ok 458777 20862306937511727008877556223861558197309599713532402040764347438159593360189147829058396028931
  · decide
  · decide
  · decide +kernel
theorem ok8882 : complete 16 x8882 := fuse x8882 ok8881 (by exact True.intro) quick8882
theorem ok8885 : complete 16 x8885 := fromValid x8885 (by decide +kernel)
theorem ok8883 : complete 16 x8883 := fuse x8883 ok8882 ok8885 (centerOK x8883 (by decide +kernel))
theorem ok8880 : complete 16 x8880 := fuse x8880 ok8877 ok8883 (centerOK x8880 (by decide +kernel))
theorem ok8889 : complete 16 x8889 := fromValid x8889 (by decide +kernel)
theorem ok8895 : complete 16 x8895 := fromValid x8895 (by decide +kernel)
theorem ok8892 : complete 16 x8892 := fuse x8892 ok8889 ok8895 (centerOK x8892 (by decide +kernel))
theorem ok8886 : complete 16 x8886 := fuse x8886 ok8880 ok8892 (centerOK x8886 (by decide +kernel))
private theorem quick8873 : headOK 16 x8873 := by
  unfold x8873
  rw [headOK]
  apply words_ok 524317 22786034106980975978444948958222557499411836060686236796202874059012727589915066372
  · decide
  · decide
  · decide +kernel
theorem ok8873 : complete 16 x8873 := fuse x8873 ok8860 ok8886 quick8873
theorem ok8847 : complete 16 x8847 := fuse x8847 ok8822 ok8873 (centerOK x8847 (by decide +kernel))
theorem ok8902 : complete 16 x8902 := fromValid x8902 (by decide +kernel)
theorem ok8907 : complete 16 x8907 := fromValid x8907 (by decide +kernel)
private theorem quick8909 : headOK 16 x8909 := by
  unfold x8909
  rw [headOK]
  apply words_ok 524317 85477444231172737174225911960947061404135656000818466920435306666832251546992373661697
  · decide
  · decide
  · decide +kernel
theorem ok8909 : complete 16 x8909 := fuse x8909 (by exact True.intro) (by exact True.intro) quick8909
theorem ok8910 : complete 16 x8910 := fuse x8910 ok8909 (by exact True.intro) (centerOK x8910 (by decide +kernel))
theorem ok8908 : complete 16 x8908 := fuse x8908 ok8907 ok8910 (centerOK x8908 (by decide +kernel))
theorem ok8905 : complete 16 x8905 := fuse x8905 ok8902 ok8908 (centerOK x8905 (by decide +kernel))
theorem ok8913 : complete 16 x8913 := fromValid x8913 (by decide +kernel)
theorem ok8916 : complete 16 x8916 := fromValid x8916 (by decide +kernel)
private theorem quick8917 : headOK 16 x8917 := by
  unfold x8917
  rw [headOK]
  apply words_ok 458777 367103157230738349240569102932342163141147233248157768566371365901636785234219928171270957108653301631549440
  · decide
  · decide
  · decide +kernel
theorem ok8917 : complete 16 x8917 := fuse x8917 ok8916 (by exact True.intro) quick8917
theorem ok8915 : complete 16 x8915 := fuse x8915 ok8913 ok8917 (centerOK x8915 (by decide +kernel))
theorem ok8921 : complete 16 x8921 := fromValid x8921 (by decide +kernel)
theorem ok8918 : complete 16 x8918 := fuse x8918 ok8915 ok8921 (centerOK x8918 (by decide +kernel))
theorem ok8911 : complete 16 x8911 := fuse x8911 ok8905 ok8918 (centerOK x8911 (by decide +kernel))
theorem ok8928 : complete 16 x8928 := fromValid x8928 (by decide +kernel)
theorem ok8932 : complete 16 x8932 := fromValid x8932 (by decide +kernel)
private theorem quick8933 : headOK 16 x8933 := by
  unfold x8933
  rw [headOK]
  apply words_ok 655397 3302908436059802677125533882738172576739694632697886969500583383181335419046650076110080494823735071679935555935052078936205739625603914571883541246078923550721193279488
  · decide
  · decide
  · decide +kernel
theorem ok8933 : complete 16 x8933 := fuse x8933 ok8932 (by exact True.intro) quick8933
theorem ok8936 : complete 16 x8936 := fromValid x8936 (by decide +kernel)
theorem ok8934 : complete 16 x8934 := fuse x8934 ok8933 ok8936 (centerOK x8934 (by decide +kernel))
theorem ok8931 : complete 16 x8931 := fuse x8931 ok8928 ok8934 (centerOK x8931 (by decide +kernel))
theorem ok8939 : complete 16 x8939 := fromValid x8939 (by decide +kernel)
private theorem quick8941 : headOK 16 x8941 := by
  unfold x8941
  rw [headOK]
  apply words_ok 458777 1385227073909842503544535885848840991528829764909185981739578412063552527561026733690419500681734966799028847640576
  · decide
  · decide
  · decide +kernel
theorem ok8941 : complete 16 x8941 := fuse x8941 (by exact True.intro) (by exact True.intro) quick8941
theorem ok8942 : complete 16 x8942 := fuse x8942 ok8941 (by exact True.intro) (centerOK x8942 (by decide +kernel))
theorem ok8940 : complete 16 x8940 := fuse x8940 ok8939 ok8942 (centerOK x8940 (by decide +kernel))
private theorem quick8944 : headOK 16 x8944 := by
  unfold x8944
  rw [headOK]
  apply words_ok 524319 744282853678701497288984555134101794319316061631615228355328229840042331300192585147338928374348727556203325571342144702127063059604176896
  · decide
  · decide
  · decide +kernel
theorem ok8944 : complete 16 x8944 := fuse x8944 (by exact True.intro) (by exact True.intro) quick8944
theorem ok8945 : complete 16 x8945 := fuse x8945 ok8944 (by exact True.intro) (centerOK x8945 (by decide +kernel))
theorem ok8948 : complete 16 x8948 := fromValid x8948 (by decide +kernel)
private theorem quick8946 : headOK 16 x8946 := by
  unfold x8946
  rw [headOK]
  apply words_ok 2818221 13176104120241056166316399865327776260431133955382566564884928164553671409532251420859545830382796737268559107417620133222922535468452964767715303395793459098712801191226569815135004302947684005207279815937634683540491209776847188520366787669404039717778572514780032693084313694696962117345075749210193497825795074983498451149757663094213902621329263766867882361624573049454308957051563082447962704232310732304597576068797938074568244824981602461885654227429313693383001819044842800845878409009961992489250969638756574205659537901900305428350382278738962908166801433179790148194136701309795079229905234518594622544444869038475419009727382698465169709373006103222647998692064533431357870938722224693975573124823484265337571912107614094701037076053496756379655336163505183918129153
  · decide
  · decide
  · decide +kernel
theorem ok8946 : complete 16 x8946 := fuse x8946 ok8945 ok8948 quick8946
theorem ok8943 : complete 16 x8943 := fuse x8943 ok8940 ok8946 (centerOK x8943 (by decide +kernel))
theorem ok8937 : complete 16 x8937 := fuse x8937 ok8931 ok8943 (centerOK x8937 (by decide +kernel))
theorem ok8924 : complete 16 x8924 := fuse x8924 ok8911 ok8937 (centerOK x8924 (by decide +kernel))
theorem ok8953 : complete 16 x8953 := fromValid x8953 (by decide +kernel)
theorem ok8959 : complete 16 x8959 := fromValid x8959 (by decide +kernel)
theorem ok8956 : complete 16 x8956 := fuse x8956 ok8953 ok8959 (centerOK x8956 (by decide +kernel))
private theorem quick8963 : headOK 16 x8963 := by
  unfold x8963
  rw [headOK]
  apply words_ok 2424981 6045613732717282242907744758732315591934222931284750307174597550608461023157220596257178743409736121221696437856328285927127678803293874762021212169811487351399227222931528456994072249488500404204950311812814977011325087758599220578417553805016302218943641388251505410007840540243884164335940257632982930558854034346841080985705657911899351725199676510223999084092491878393655713699491179084016916831864892907649888315467231604865556842157632855493533380329593510098243245440638076561845067619568240223711241308247348119058599197899545934380792004476774333536277230904242765496558543910138375921518547706133059981959429875432736211268148611982285722274111610721140737
  · decide
  · decide
  · decide +kernel
theorem ok8963 : complete 16 x8963 := fuse x8963 (by exact True.intro) (by exact True.intro) quick8963
private theorem quick8965 : headOK 16 x8965 := by
  unfold x8965
  rw [headOK]
  apply words_ok 655391 190415106029830844953227099552254295077209868206324827821477624245043993066645330139860696466510716834425551644075173651415040
  · decide
  · decide
  · decide +kernel
theorem ok8965 : complete 16 x8965 := fuse x8965 (by exact True.intro) (by exact True.intro) quick8965
theorem ok8964 : complete 16 x8964 := fuse x8964 ok8963 ok8965 (centerOK x8964 (by decide +kernel))
theorem ok8967 : complete 16 x8967 := fromValid x8967 (by decide +kernel)
private theorem quick8968 : headOK 16 x8968 := by
  unfold x8968
  rw [headOK]
  apply words_ok 524317 433229784322457432324278258011195066388011869304397336757416220873278583443374079768077813842438671322117410650047297156076797952
  · decide
  · decide
  · decide +kernel
theorem ok8968 : complete 16 x8968 := fuse x8968 ok8967 (by exact True.intro) quick8968
private theorem quick8966 : headOK 16 x8966 := by
  unfold x8966
  rw [headOK]
  apply words_ok 720937 4351082437154956185709777914539115121143307773809650723303374523627583471663738885263717329067850069906881661462870520971626463912347991009278177858337958362834514275230901042932319518723
  · decide
  · decide
  · decide +kernel
theorem ok8966 : complete 16 x8966 := fuse x8966 ok8964 ok8968 quick8966
theorem ok8970 : complete 16 x8970 := fromValid x8970 (by decide +kernel)
private theorem quick8971 : headOK 16 x8971 := by
  unfold x8971
  rw [headOK]
  apply words_ok 458777 923484520227995606537797135951619010536151465954501324281307463280538615791510209590900275931752830799638551330816
  · decide
  · decide
  · decide +kernel
theorem ok8971 : complete 16 x8971 := fuse x8971 ok8970 (by exact True.intro) quick8971
theorem ok8974 : complete 16 x8974 := fromValid x8974 (by decide +kernel)
theorem ok8972 : complete 16 x8972 := fuse x8972 ok8971 ok8974 (centerOK x8972 (by decide +kernel))
theorem ok8969 : complete 16 x8969 := fuse x8969 ok8966 ok8972 (centerOK x8969 (by decide +kernel))
private theorem quick8962 : headOK 16 x8962 := by
  unfold x8962
  rw [headOK]
  apply words_ok 720937 3807197716036213437296621051033632474643859243784698426835985230107476148260270442226362663407775275573799564482488052033991447362293064102487211651156240758414611119196040773848568692736
  · decide
  · decide
  · decide +kernel
theorem ok8962 : complete 16 x8962 := fuse x8962 ok8956 ok8969 quick8962
theorem ok8976 : complete 16 x8976 := fromValid x8976 (by decide +kernel)
private theorem quick8978 : headOK 16 x8978 := by
  unfold x8978
  rw [headOK]
  apply words_ok 327699 949263547567518183256120868313969125244224073268723756326052545605274848320290816
  · decide
  · decide
  · decide +kernel
theorem ok8978 : complete 16 x8978 := fuse x8978 (by exact True.intro) (by exact True.intro) quick8978
theorem ok8977 : complete 16 x8977 := fuse x8977 ok8976 ok8978 (centerOK x8977 (by decide +kernel))
theorem ok8981 : complete 16 x8981 := fromValid x8981 (by decide +kernel)
theorem ok8979 : complete 16 x8979 := fuse x8979 ok8977 ok8981 (centerOK x8979 (by decide +kernel))
private theorem quick8983 : headOK 16 x8983 := by
  unfold x8983
  rw [headOK]
  apply words_ok 458781 8132313755869985873419461916939298279358614323743608657514466682321655549289505432394554442195120776727388591083473667285450753
  · decide
  · decide
  · decide +kernel
theorem ok8983 : complete 16 x8983 := fuse x8983 (by exact True.intro) (by exact True.intro) quick8983
private theorem quick8984 : headOK 16 x8984 := by
  unfold x8984
  rw [headOK]
  apply words_ok 1114177 18522957322724459501508900918670601043108192746817987141485142175570908406040003264473774466987001905811126772105289176819493234683289693800683196491109572159972356210450933553662212203917098823088026484037516066695917449584069371002095665100221665658156617444759488510050723637939319351089299459
  · decide
  · decide
  · decide +kernel
theorem ok8984 : complete 16 x8984 := fuse x8984 ok8983 (by exact True.intro) quick8984
theorem ok8987 : complete 16 x8987 := fromValid x8987 (by decide +kernel)
theorem ok8985 : complete 16 x8985 := fuse x8985 ok8984 ok8987 (centerOK x8985 (by decide +kernel))
theorem ok8982 : complete 16 x8982 := fuse x8982 ok8979 ok8985 (centerOK x8982 (by decide +kernel))
theorem ok8990 : complete 16 x8990 := fromValid x8990 (by decide +kernel)
private theorem quick8992 : headOK 16 x8992 := by
  unfold x8992
  rw [headOK]
  apply words_ok 458777 107507747624537662138331168449730911773170473279739304137033454884441992072571051822825413492574125031424
  · decide
  · decide
  · decide +kernel
theorem ok8992 : complete 16 x8992 := fuse x8992 (by exact True.intro) (by exact True.intro) quick8992
private theorem quick8993 : headOK 16 x8993 := by
  unfold x8993
  rw [headOK]
  apply words_ok 458777 330317554576382567012534180884766877269685366378439907027785333671678123923606032881552737440613335455236096
  · decide
  · decide
  · decide +kernel
theorem ok8993 : complete 16 x8993 := fuse x8993 ok8992 (by exact True.intro) quick8993
theorem ok8991 : complete 16 x8991 := fuse x8991 ok8990 ok8993 (centerOK x8991 (by decide +kernel))
theorem ok8995 : complete 16 x8995 := fromValid x8995 (by decide +kernel)
private theorem quick8996 : headOK 16 x8996 := by
  unfold x8996
  rw [headOK]
  apply words_ok 2031741 4368133477602356791536423434223105448891889479881551036893215811910197297862761630898173497721439390424509909154859811195549437243089580145383183370347312240060018758456244615424484705730133119833259823268373694633129199083950872853828031970626996358035555591626167272638855643556792636349877113139204116587841216088870696368105230576246506152823334360371057959866680381132349949071659977078650477994793665860966608509503453960424309711819529373420233415934099833659257506591295949745092037513438455581865682775392786194454754865016282350253928633917585748852738
  · decide
  · decide
  · decide +kernel
theorem ok8996 : complete 16 x8996 := fuse x8996 ok8995 (by exact True.intro) quick8996
private theorem quick8998 : headOK 16 x8998 := by
  unfold x8998
  rw [headOK]
  apply words_ok 262161 2949978295186631989381043388907424175526457467350793589771009523712
  · decide
  · decide
  · decide +kernel
theorem ok8998 : complete 16 x8998 := fuse x8998 (by exact True.intro) (by exact True.intro) quick8998
private theorem quick8999 : headOK 16 x8999 := by
  unfold x8999
  rw [headOK]
  apply words_ok 327699 486852934050222385590761766338781454327907422252869799199267592714689117114427506688
  · decide
  · decide
  · decide +kernel
theorem ok8999 : complete 16 x8999 := fuse x8999 ok8998 (by exact True.intro) quick8999
theorem ok8997 : complete 16 x8997 := fuse x8997 ok8996 ok8999 (centerOK x8997 (by decide +kernel))
theorem ok8994 : complete 16 x8994 := fuse x8994 ok8991 ok8997 (centerOK x8994 (by decide +kernel))
theorem ok8988 : complete 16 x8988 := fuse x8988 ok8982 ok8994 (centerOK x8988 (by decide +kernel))
private theorem quick8975 : headOK 16 x8975 := by
  unfold x8975
  rw [headOK]
  apply words_ok 720939 129925844385996514822079251504937418040605540558361531645770179402668563742404452624920462978304696723455229105339706862573417225409466024188689704910684274867977660881167062204417
  · decide
  · decide
  · decide +kernel
theorem ok8975 : complete 16 x8975 := fuse x8975 ok8962 ok8988 quick8975
theorem ok8949 : complete 16 x8949 := fuse x8949 ok8924 ok8975 (centerOK x8949 (by decide +kernel))
theorem ok8898 : complete 16 x8898 := fuse x8898 ok8847 ok8949 (centerOK x8898 (by decide +kernel))
private theorem quick8796 : headOK 16 x8796 := by
  unfold x8796
  rw [headOK]
  apply words_ok 655397 107367211939004128213261863733424611676404990421772981139380453393389652475264233977540835625857947260648796314167777653323698891774070080683606717640015872
  · decide
  · decide
  · decide +kernel
theorem ok8796 : complete 16 x8796 := fuse x8796 ok8694 ok8898 quick8796
#print axioms ok8796
end
end RectangleAudit.Double.Rapid.DB16
