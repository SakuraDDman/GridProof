import MemoWords
import MemoDB16P0
namespace RectangleAudit.Double.Rapid.DB16
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok3 : complete 16 x3 := fromValid x3 (by decide +kernel)
theorem ok9 : complete 16 x9 := fromValid x9 (by decide +kernel)
theorem ok6 : complete 16 x6 := fuse x6 ok3 ok9 (centerOK x6 (by decide +kernel))
theorem ok14 : complete 16 x14 := fromValid x14 (by decide +kernel)
private theorem quick17 : headOK 16 x17 := by
  unfold x17
  rw [headOK]
  apply words_ok 852017 430910333185270634156900363989291989981533559696680217282855330765654314054289502362108775277288102334452193254799543008924421488749090228837564138380310987137992301419228970500109800407421158727229278346940841525251
  · decide
  · decide
  · decide +kernel
theorem ok17 : complete 16 x17 := fuse x17 (by exact True.intro) (by exact True.intro) quick17
theorem ok18 : complete 16 x18 := fuse x18 ok17 (by exact True.intro) (centerOK x18 (by decide +kernel))
theorem ok16 : complete 16 x16 := fuse x16 ok14 ok18 (centerOK x16 (by decide +kernel))
private theorem quick20 : headOK 16 x20 := by
  unfold x20
  rw [headOK]
  apply words_ok 262161 843526773696855129896201221292921121286467907654196014355167903745
  · decide
  · decide
  · decide +kernel
theorem ok20 : complete 16 x20 := fuse x20 (by exact True.intro) (by exact True.intro) quick20
theorem ok21 : complete 16 x21 := fuse x21 ok20 (by exact True.intro) (centerOK x21 (by decide +kernel))
theorem ok24 : complete 16 x24 := fromValid x24 (by decide +kernel)
theorem ok22 : complete 16 x22 := fuse x22 ok21 ok24 (centerOK x22 (by decide +kernel))
theorem ok19 : complete 16 x19 := fuse x19 ok16 ok22 (centerOK x19 (by decide +kernel))
theorem ok12 : complete 16 x12 := fuse x12 ok6 ok19 (centerOK x12 (by decide +kernel))
theorem ok26 : complete 16 x26 := fromValid x26 (by decide +kernel)
private theorem quick28 : headOK 16 x28 := by
  unfold x28
  rw [headOK]
  apply words_ok 1245257 8293635126837520273999943810709524081438692507869690604584178269207799134023846373850315255193547202756401939941140480654881504756000873551349367451009106459753025218153332135002489321808454221755698003921769721889302913708223742545744617755667680239682634024074046914993354345174879105172685732074869447005803263088747601854465
  · decide
  · decide
  · decide +kernel
theorem ok28 : complete 16 x28 := fuse x28 (by exact True.intro) (by exact True.intro) quick28
theorem ok27 : complete 16 x27 := fuse x27 ok26 ok28 (centerOK x27 (by decide +kernel))
private theorem quick30 : headOK 16 x30 := by
  unfold x30
  rw [headOK]
  apply words_ok 458777 1077398717020665121867250975648386725644201515597178518124864999163715481591403099176848374920729327052815576596480
  · decide
  · decide
  · decide +kernel
theorem ok30 : complete 16 x30 := fuse x30 (by exact True.intro) (by exact True.intro) quick30
theorem ok31 : complete 16 x31 := fuse x31 ok30 (by exact True.intro) (centerOK x31 (by decide +kernel))
theorem ok29 : complete 16 x29 := fuse x29 ok27 ok31 (centerOK x29 (by decide +kernel))
private theorem quick33 : headOK 16 x33 := by
  unfold x33
  rw [headOK]
  apply words_ok 1114177 6238371625131601769901202725608358601120916065785672011611128861612873864663739330294467214744366856806962662649459701797227011795440683599834838019218113502247923864749760333325835795197176035964070528055777771396025939210640316974159841708302109546772239220832520199431280000452005382324224
  · decide
  · decide
  · decide +kernel
theorem ok33 : complete 16 x33 := fuse x33 (by exact True.intro) (by exact True.intro) quick33
private theorem quick34 : headOK 16 x34 := by
  unfold x34
  rw [headOK]
  apply words_ok 3604697 34079026047616497370012715639712034097686058345113121725651807630568884962470181564786051938835424045990514729448655082975324788681586703847899223256653276732791418631752637507755028020124261123827326581787489139796533760144571587770631189413646563697259824362553965676730381307465203104295372704915555472748970737645312588426247951672454281575667816400291635853794124229166770872004205713131132299444564160107999677450613939892169997821776659477691853381502138447131413802195541735645894727937782248718832439333640041152720325047490665071569453805148952039471773923404682408183297247876113406835919173253940209925812562625907666595785147226511597750411790688973976490505837937526844737829642167593335965762154316180408285194674844045822115037238953600330216398306868720048801321133666458131551199359232947495627073332189142844682806708220773821339401595632003718294195923836860492697837731392956207670630875580530311637015953383532032001662711618087157763
  · decide
  · decide
  · decide +kernel
theorem ok34 : complete 16 x34 := fuse x34 ok33 (by exact True.intro) quick34
theorem ok37 : complete 16 x37 := fromValid x37 (by decide +kernel)
theorem ok35 : complete 16 x35 := fuse x35 ok34 ok37 (centerOK x35 (by decide +kernel))
theorem ok32 : complete 16 x32 := fuse x32 ok29 ok35 (centerOK x32 (by decide +kernel))
theorem ok39 : complete 16 x39 := fromValid x39 (by decide +kernel)
private theorem quick41 : headOK 16 x41 := by
  unfold x41
  rw [headOK]
  apply words_ok 524319 507897594301630909456463713940053522877507696560136979950764694671522695242892272272576507975104226575207176097701578774937600
  · decide
  · decide
  · decide +kernel
theorem ok41 : complete 16 x41 := fuse x41 (by exact True.intro) (by exact True.intro) quick41
theorem ok40 : complete 16 x40 := fuse x40 ok39 ok41 (centerOK x40 (by decide +kernel))
theorem ok43 : complete 16 x43 := fromValid x43 (by decide +kernel)
private theorem quick44 : headOK 16 x44 := by
  unfold x44
  rw [headOK]
  apply words_ok 1114177 42263562490854901393045197680591022113717921307371080803499342439722850041128659162138710944258639611370127974375613584733444102374066374229649913969590964333830567466661520784000057875207860671170269769356867505925923030552554531606287283517919596070872932900444808675328
  · decide
  · decide
  · decide +kernel
theorem ok44 : complete 16 x44 := fuse x44 ok43 (by exact True.intro) quick44
theorem ok42 : complete 16 x42 := fuse x42 ok40 ok44 (centerOK x42 (by decide +kernel))
theorem ok48 : complete 16 x48 := fromValid x48 (by decide +kernel)
theorem ok45 : complete 16 x45 := fuse x45 ok42 ok48 (centerOK x45 (by decide +kernel))
theorem ok38 : complete 16 x38 := fuse x38 ok32 ok45 (centerOK x38 (by decide +kernel))
theorem ok25 : complete 16 x25 := fuse x25 ok12 ok38 (centerOK x25 (by decide +kernel))
theorem ok55 : complete 16 x55 := fromValid x55 (by decide +kernel)
theorem ok60 : complete 16 x60 := fromValid x60 (by decide +kernel)
theorem ok63 : complete 16 x63 := fromValid x63 (by decide +kernel)
private theorem quick61 : headOK 16 x61 := by
  unfold x61
  rw [headOK]
  apply words_ok 1114179 58973521206307659545412158431357790079079661554990998535264231084293110486663049630505895040840952906427344803086857104891490151056795915935039504924636123234123386724200087193085186304660786717369197511407977175863654059171551496561247793097737481669098221785341448828092878941403864625701058167242754
  · decide
  · decide
  · decide +kernel
theorem ok61 : complete 16 x61 := fuse x61 ok60 ok63 quick61
theorem ok58 : complete 16 x58 := fuse x58 ok55 ok61 (centerOK x58 (by decide +kernel))
theorem ok68 : complete 16 x68 := fromValid x68 (by decide +kernel)
theorem ok74 : complete 16 x74 := fromValid x74 (by decide +kernel)
theorem ok71 : complete 16 x71 := fuse x71 ok68 ok74 (centerOK x71 (by decide +kernel))
theorem ok64 : complete 16 x64 := fuse x64 ok58 ok71 (centerOK x64 (by decide +kernel))
theorem ok81 : complete 16 x81 := fromValid x81 (by decide +kernel)
private theorem quick85 : headOK 16 x85 := by
  unfold x85
  rw [headOK]
  apply words_ok 327699 1457001669169324491087740112723309459810501050119464044779133360516199142463362891776
  · decide
  · decide
  · decide +kernel
theorem ok85 : complete 16 x85 := fuse x85 (by exact True.intro) (by exact True.intro) quick85
theorem ok86 : complete 16 x86 := fuse x86 ok85 (by exact True.intro) (centerOK x86 (by decide +kernel))
theorem ok89 : complete 16 x89 := fromValid x89 (by decide +kernel)
theorem ok87 : complete 16 x87 := fuse x87 ok86 ok89 (centerOK x87 (by decide +kernel))
theorem ok84 : complete 16 x84 := fuse x84 ok81 ok87 (centerOK x84 (by decide +kernel))
private theorem quick91 : headOK 16 x91 := by
  unfold x91
  rw [headOK]
  apply words_ok 4784411 1465321017787692114308073491093852359529148203393172466318117569764336112287529083267296178202360151703342534564339301802833704777898458631333524895738418213448793586405149969971972570816345611923041531727795994408253608723406969378947874659508968419028509600808470378947193538144543833481809759336804058432853069403861906590598893577568234733406158731111869003142397581325083090370074621648712000593891329847530792864285652575906756499992151516241674711839732283112889578013031375678950233696638259839105086343148346042015297110826707674125413506058742602661841386584693101110936305175924347333837782486790558659452776127429741327583350412141850838200425015813388456341371897188043432230968423789127085839617946863448902548993045582946500741276192967726131070687667421947915203796486172682459049276530824436872008590506960545418477339087944353677223139351349602783830403575443316529649620992150826930408954921879817698001654021688573086411842058120000293873407106518669583900055920514500716981354637579669901400300648480259411115520239839720680803400296314986658552345363643667502404741071025102384451817571656636358604403616933705442114884291321593197168503577613431410268883910909137932183015625161134472670335931444681243721763024135986229971025176286979419299420767374084963106816
  · decide
  · decide
  · decide +kernel
theorem ok91 : complete 16 x91 := fuse x91 (by exact True.intro) (by exact True.intro) quick91
theorem ok92 : complete 16 x92 := fuse x92 ok91 (by exact True.intro) (centerOK x92 (by decide +kernel))
theorem ok95 : complete 16 x95 := fromValid x95 (by decide +kernel)
theorem ok93 : complete 16 x93 := fuse x93 ok92 ok95 (centerOK x93 (by decide +kernel))
theorem ok97 : complete 16 x97 := fromValid x97 (by decide +kernel)
private theorem quick98 : headOK 16 x98 := by
  unfold x98
  rw [headOK]
  apply words_ok 458777 770247070659013526972476658457922040803991098070443477945019875411456912602851346028432678896951577997461898133505
  · decide
  · decide
  · decide +kernel
theorem ok98 : complete 16 x98 := fuse x98 ok97 (by exact True.intro) quick98
private theorem quick100 : headOK 16 x100 := by
  unfold x100
  rw [headOK]
  apply words_ok 327699 972283015077651982878301564826224396738233086912184042022885431875561135192447975424
  · decide
  · decide
  · decide +kernel
theorem ok100 : complete 16 x100 := fuse x100 (by exact True.intro) (by exact True.intro) quick100
private theorem quick101 : headOK 16 x101 := by
  unfold x101
  rw [headOK]
  apply words_ok 458777 300796930484329858891805377901453301191780722126397258606598572151548154238233228160154501244108439235162406913
  · decide
  · decide
  · decide +kernel
theorem ok101 : complete 16 x101 := fuse x101 ok100 (by exact True.intro) quick101
theorem ok99 : complete 16 x99 := fuse x99 ok98 ok101 (centerOK x99 (by decide +kernel))
private theorem quick96 : headOK 16 x96 := by
  unfold x96
  rw [headOK]
  apply words_ok 720939 9134349192752191592963171157343089257814511891663958773085121937730842648334286619444717079701263540231618792443593447139341721545080034770443138044096027239817157938139828507048104749139230721
  · decide
  · decide
  · decide +kernel
theorem ok96 : complete 16 x96 := fuse x96 ok93 ok99 quick96
private theorem quick90 : headOK 16 x90 := by
  unfold x90
  rw [headOK]
  apply words_ok 327699 971334446112864575899650960419418742388862160509341619411175881258956676524127813633
  · decide
  · decide
  · decide +kernel
theorem ok90 : complete 16 x90 := fuse x90 ok84 ok96 quick90
theorem ok77 : complete 16 x77 := fuse x77 ok64 ok90 (centerOK x77 (by decide +kernel))
theorem ok51 : complete 16 x51 := fuse x51 ok25 ok77 (centerOK x51 (by decide +kernel))
theorem ok106 : complete 16 x106 := fromValid x106 (by decide +kernel)
theorem ok111 : complete 16 x111 := fromValid x111 (by decide +kernel)
private theorem quick113 : headOK 16 x113 := by
  unfold x113
  rw [headOK]
  apply words_ok 720931 3305602703990072671206113277930635865906380918278046990586427258978039749131483036866564524433170350080205080309475863429120
  · decide
  · decide
  · decide +kernel
theorem ok113 : complete 16 x113 := fuse x113 (by exact True.intro) (by exact True.intro) quick113
private theorem quick114 : headOK 16 x114 := by
  unfold x114
  rw [headOK]
  apply words_ok 3080371 13594970302977355310230948544301407331406062536065399743005724512985328094497929372055168988907109961764127498232787085871247062324050727707200783941462164945052515920166528987671129868518759090491568596393043560874822140521755709543102127112277102958709717241166839127233897107554262859419814427749550578147531896181238515607616668373859208805175021932424424415752003772951392666895896047651098726568003457781637769479140500956046679198671524896610869748420279949941301257806706325416684204109633228680970352020994648018434222535141195156602149137795951142199860315870613777710158433746009829382789452956623457153163479351244194213953458895393071278147721776681719027750887601463926761226959442122630296160548345808046676677580619855726710976766576598546514228325356911812307823302543599139826832561967602725879808
  · decide
  · decide
  · decide +kernel
theorem ok114 : complete 16 x114 := fuse x114 ok113 (by exact True.intro) quick114
theorem ok112 : complete 16 x112 := fuse x112 ok111 ok114 (centerOK x112 (by decide +kernel))
theorem ok109 : complete 16 x109 := fuse x109 ok106 ok112 (centerOK x109 (by decide +kernel))
theorem ok117 : complete 16 x117 := fromValid x117 (by decide +kernel)
private theorem quick120 : headOK 16 x120 := by
  unfold x120
  rw [headOK]
  apply words_ok 720939 10265491390313862302812840031828427134562072701234626411272036497930823044436255889256637459341573277101853142710312785855204342770233032153409401346150328329390212731519046139253081674788962304
  · decide
  · decide
  · decide +kernel
theorem ok120 : complete 16 x120 := fuse x120 (by exact True.intro) (by exact True.intro) quick120
theorem ok121 : complete 16 x121 := fuse x121 ok120 (by exact True.intro) (centerOK x121 (by decide +kernel))
theorem ok119 : complete 16 x119 := fuse x119 ok117 ok121 (centerOK x119 (by decide +kernel))
theorem ok125 : complete 16 x125 := fromValid x125 (by decide +kernel)
private theorem quick122 : headOK 16 x122 := by
  unfold x122
  rw [headOK]
  apply words_ok 458777 1231312877117243001598138328138252025602422527383628579873756062165126924574118262667225990603396012062297143902209
  · decide
  · decide
  · decide +kernel
theorem ok122 : complete 16 x122 := fuse x122 ok119 ok125 quick122
theorem ok115 : complete 16 x115 := fuse x115 ok109 ok122 (centerOK x115 (by decide +kernel))
private theorem quick129 : headOK 16 x129 := by
  unfold x129
  rw [headOK]
  apply words_ok 1114173 173111551962545120190520076118717726780391413557348058560539196300226495224928614945506693310930700746448501796181754399168286670900551065459485226507721928364530166198397449842538718585902122060932751727293052054392948490095155286016214539743964818305688167008599823196749824
  · decide
  · decide
  · decide +kernel
theorem ok129 : complete 16 x129 := fuse x129 (by exact True.intro) (by exact True.intro) quick129
theorem ok131 : complete 16 x131 := fromValid x131 (by decide +kernel)
theorem ok130 : complete 16 x130 := fuse x130 ok129 ok131 (centerOK x130 (by decide +kernel))
theorem ok133 : complete 16 x133 := fromValid x133 (by decide +kernel)
private theorem quick134 : headOK 16 x134 := by
  unfold x134
  rw [headOK]
  apply words_ok 327699 12855508187931247072488333851507502615079575647426693900075008
  · decide
  · decide
  · decide +kernel
theorem ok134 : complete 16 x134 := fuse x134 ok133 (by exact True.intro) quick134
private theorem quick132 : headOK 16 x132 := by
  unfold x132
  rw [headOK]
  apply words_ok 4653333 2258327675717929889918587210545264059269697140350891349084123987098721219983432421098835783143986482449941502511248333823509378391238531790706293093722500504207636581399962820701506330249344276431809336300819410795115926073775759488156539828759225570575346658444821731404334111404184563071453410639407733748475228869319509224926885777379549693178733796195299890025181144177977871776386321582748765785998080772725520588174188477540557755167071810855858078839235772893148860271512319511826169273066638992476355426628802521050613240041650379192018703564285515455780259209424203104879321129526251827102960402057706440665339061654853391686036099582862959644290892974731570516329239355633125531108480256798631583979083779711800862285121618555387730373868062369906941723394733706952775944610061526992244480938419308928037458099148950330318999547022819620313154569606437147571567333584017107993767274114301120751998349018108809142823978721675680974965904728565248108202739252332931564411291985757760153855258235467663982069047900614929967153956648284270973383964023051314786770389123921138950572036767368617029863844620449748207547458758019873667639775675010806128739016291203642157873020410755566386461395008684117395293038839933623535885604884074290661556224
  · decide
  · decide
  · decide +kernel
theorem ok132 : complete 16 x132 := fuse x132 ok130 ok134 quick132
theorem ok137 : complete 16 x137 := fromValid x137 (by decide +kernel)
theorem ok139 : complete 16 x139 := fromValid x139 (by decide +kernel)
private theorem quick140 : headOK 16 x140 := by
  unfold x140
  rw [headOK]
  apply words_ok 262161 10601082388670306124619403707053217631230349543603991116623526927110504450
  · decide
  · decide
  · decide +kernel
theorem ok140 : complete 16 x140 := fuse x140 ok139 (by exact True.intro) quick140
private theorem quick138 : headOK 16 x138 := by
  unfold x138
  rw [headOK]
  apply words_ok 327699 1897832512327358609870391605343228700649551092764410588426363043404130630928236544
  · decide
  · decide
  · decide +kernel
theorem ok138 : complete 16 x138 := fuse x138 ok137 ok140 quick138
theorem ok135 : complete 16 x135 := fuse x135 ok132 ok138 (centerOK x135 (by decide +kernel))
theorem ok144 : complete 16 x144 := fromValid x144 (by decide +kernel)
theorem ok149 : complete 16 x149 := fromValid x149 (by decide +kernel)
theorem ok151 : complete 16 x151 := fromValid x151 (by decide +kernel)
private theorem quick152 : headOK 16 x152 := by
  unfold x152
  rw [headOK]
  apply words_ok 720931 806953510353780778720701062635850734779239627483848462363821942756066328867507126738773136102903791802404738542579220480
  · decide
  · decide
  · decide +kernel
theorem ok152 : complete 16 x152 := fuse x152 ok151 (by exact True.intro) quick152
theorem ok150 : complete 16 x150 := fuse x150 ok149 ok152 (centerOK x150 (by decide +kernel))
theorem ok147 : complete 16 x147 := fuse x147 ok144 ok150 (centerOK x147 (by decide +kernel))
theorem ok141 : complete 16 x141 := fuse x141 ok135 ok147 (centerOK x141 (by decide +kernel))
private theorem quick128 : headOK 16 x128 := by
  unfold x128
  rw [headOK]
  apply words_ok 1900645 10354108593590753304221742775211050366269809930898077016791259834486017448887790222665619019062973812157804756334296179464159782004218055325868814482658953427507529622960086215073522287351649179153984795264360754201485751263005834738236413047648530852924563870889062931795811207248874033052219279891787313657619335205961119443028505468757647116800809586536853023683255046737266189371077483276082394120644778385112384285582302327836262648524645376696219202073974368152584192
  · decide
  · decide
  · decide +kernel
theorem ok128 : complete 16 x128 := fuse x128 ok115 ok141 quick128
theorem ok154 : complete 16 x154 := fromValid x154 (by decide +kernel)
private theorem quick156 : headOK 16 x156 := by
  unfold x156
  rw [headOK]
  apply words_ok 1245251 95516163099732516819827478101489925819719967844221153795477091646427648044412046603925844004573357229567840411883107307710861242723661238153528042435114174496079203339965692405489247354646036031030842172466916551574841556152929182391764501336619660830119753056104827577987153153759528500566132410341075714048
  · decide
  · decide
  · decide +kernel
theorem ok156 : complete 16 x156 := fuse x156 (by exact True.intro) (by exact True.intro) quick156
theorem ok155 : complete 16 x155 := fuse x155 ok154 ok156 (centerOK x155 (by decide +kernel))
private theorem quick158 : headOK 16 x158 := by
  unfold x158
  rw [headOK]
  apply words_ok 262161 5176309760293937383297092133646809272208145759824581078497248019480576
  · decide
  · decide
  · decide +kernel
theorem ok158 : complete 16 x158 := fuse x158 (by exact True.intro) (by exact True.intro) quick158
theorem ok159 : complete 16 x159 := fuse x159 ok158 (by exact True.intro) (centerOK x159 (by decide +kernel))
theorem ok157 : complete 16 x157 := fuse x157 ok155 ok159 (centerOK x157 (by decide +kernel))
theorem ok161 : complete 16 x161 := fromValid x161 (by decide +kernel)
private theorem quick162 : headOK 16 x162 := by
  unfold x162
  rw [headOK]
  apply words_ok 1114179 80363145538970049072039995983696218603111002943948150595159087340262414721616075524543823913294034696370090953475817964060665034923157282680447660803610868729948099022382899976226988971653867386052389833059772846766013173352850565293368612738675469226133801010805247410520824802588665690297132627656704
  · decide
  · decide
  · decide +kernel
theorem ok162 : complete 16 x162 := fuse x162 ok161 (by exact True.intro) quick162
theorem ok164 : complete 16 x164 := fromValid x164 (by decide +kernel)
private theorem quick165 : headOK 16 x165 := by
  unfold x165
  rw [headOK]
  apply words_ok 524317 177451072023616160966666550431668394403366531956608163977311256863802814712416120527223341392469787269854488181926710449326704885761
  · decide
  · decide
  · decide +kernel
theorem ok165 : complete 16 x165 := fuse x165 ok164 (by exact True.intro) quick165
private theorem quick163 : headOK 16 x163 := by
  unfold x163
  rw [headOK]
  apply words_ok 720937 2030763936675348739782355277625178542136979245544203828074585816631832533235984433871488690570195141737088798753578317252657152
  · decide
  · decide
  · decide +kernel
theorem ok163 : complete 16 x163 := fuse x163 ok162 ok165 quick163
theorem ok160 : complete 16 x160 := fuse x160 ok157 ok163 (centerOK x160 (by decide +kernel))
theorem ok170 : complete 16 x170 := fromValid x170 (by decide +kernel)
theorem ok176 : complete 16 x176 := fromValid x176 (by decide +kernel)
private theorem quick173 : headOK 16 x173 := by
  unfold x173
  rw [headOK]
  apply words_ok 1507417 9017967194670838535110102870812811243622677056889961936577826496985325378688223183108081209306658381741532672582485568061620034439776212426397053113127735833070521861417999525639275609508313201648929088315550336261755096938433403210971015590032958782299735620996502133943321610451377807726399161147590375392218405379809690425087992662309817688207982624791676740684505704521621430347474050066776695242754
  · decide
  · decide
  · decide +kernel
theorem ok173 : complete 16 x173 := fuse x173 ok170 ok176 quick173
theorem ok166 : complete 16 x166 := fuse x166 ok160 ok173 (centerOK x166 (by decide +kernel))
theorem ok183 : complete 16 x183 := fromValid x183 (by decide +kernel)
theorem ok188 : complete 16 x188 := fromValid x188 (by decide +kernel)
theorem ok191 : complete 16 x191 := fromValid x191 (by decide +kernel)
private theorem quick189 : headOK 16 x189 := by
  unfold x189
  rw [headOK]
  apply words_ok 458777 256979352742792861673719583723100421784675397510143547048233924835490317167904201597221978411852152317214721
  · decide
  · decide
  · decide +kernel
theorem ok189 : complete 16 x189 := fuse x189 ok188 ok191 quick189
theorem ok186 : complete 16 x186 := fuse x186 ok183 ok189 (centerOK x186 (by decide +kernel))
theorem ok195 : complete 16 x195 := fromValid x195 (by decide +kernel)
theorem ok200 : complete 16 x200 := fromValid x200 (by decide +kernel)
theorem ok202 : complete 16 x202 := fromValid x202 (by decide +kernel)
private theorem quick203 : headOK 16 x203 := by
  unfold x203
  rw [headOK]
  apply words_ok 524317 296153074018031372333898307290432481723116824736860868804439680859316512018278304314318417327920678482667544714672996092084224
  · decide
  · decide
  · decide +kernel
theorem ok203 : complete 16 x203 := fuse x203 ok202 (by exact True.intro) quick203
theorem ok201 : complete 16 x201 := fuse x201 ok200 ok203 (centerOK x201 (by decide +kernel))
theorem ok198 : complete 16 x198 := fuse x198 ok195 ok201 (centerOK x198 (by decide +kernel))
theorem ok192 : complete 16 x192 := fuse x192 ok186 ok198 (centerOK x192 (by decide +kernel))
theorem ok179 : complete 16 x179 := fuse x179 ok166 ok192 (centerOK x179 (by decide +kernel))
theorem ok153 : complete 16 x153 := fuse x153 ok128 ok179 (centerOK x153 (by decide +kernel))
theorem ok102 : complete 16 x102 := fuse x102 ok51 ok153 (centerOK x102 (by decide +kernel))
theorem ok206 : complete 16 x206 := fromValid x206 (by decide +kernel)
theorem ok209 : complete 16 x209 := fromValid x209 (by decide +kernel)
private theorem quick210 : headOK 16 x210 := by
  unfold x210
  rw [headOK]
  apply words_ok 327699 486379460197330999647922295863946937329590105250477910875794279394599615612179185664
  · decide
  · decide
  · decide +kernel
theorem ok210 : complete 16 x210 := fuse x210 ok209 (by exact True.intro) quick210
theorem ok208 : complete 16 x208 := fuse x208 ok206 ok210 (centerOK x208 (by decide +kernel))
theorem ok214 : complete 16 x214 := fromValid x214 (by decide +kernel)
private theorem quick211 : headOK 16 x211 := by
  unfold x211
  rw [headOK]
  apply words_ok 1245251 195611552825820900039005856498497018275289858892629169725549215748378935634925592802544405471050154650326485199003499473093827203064664666320192970615875453824958538800653845329005587671511704240187554041188446637209252887348730452493257358863501700390189598582126860848436099612552951017219107075930520891162624
  · decide
  · decide
  · decide +kernel
theorem ok211 : complete 16 x211 := fuse x211 ok208 ok214 quick211
theorem ok221 : complete 16 x221 := fromValid x221 (by decide +kernel)
private theorem quick225 : headOK 16 x225 := by
  unfold x225
  rw [headOK]
  apply words_ok 655397 147531733881033864040937545165458960906461059272148350883198052522157638743187947974870871585437744074429090898809446392763855929679863245333118014069932032
  · decide
  · decide
  · decide +kernel
theorem ok225 : complete 16 x225 := fuse x225 (by exact True.intro) (by exact True.intro) quick225
theorem ok226 : complete 16 x226 := fuse x226 ok225 (by exact True.intro) (centerOK x226 (by decide +kernel))
theorem ok229 : complete 16 x229 := fromValid x229 (by decide +kernel)
theorem ok227 : complete 16 x227 := fuse x227 ok226 ok229 (centerOK x227 (by decide +kernel))
theorem ok224 : complete 16 x224 := fuse x224 ok221 ok227 (centerOK x224 (by decide +kernel))
theorem ok217 : complete 16 x217 := fuse x217 ok211 ok224 (centerOK x217 (by decide +kernel))
private theorem quick231 : headOK 16 x231 := by
  unfold x231
  rw [headOK]
  apply words_ok 524317 28858891257124862704501572598831252381575194097808240968152561947133926417588807748615889841903060439629146619904
  · decide
  · decide
  · decide +kernel
theorem ok231 : complete 16 x231 := fuse x231 (by exact True.intro) (by exact True.intro) quick231
theorem ok233 : complete 16 x233 := fromValid x233 (by decide +kernel)
private theorem quick232 : headOK 16 x232 := by
  unfold x232
  rw [headOK]
  apply words_ok 327699 3885575621402751589324076310890277167993766040260392043198288006168167766909916282880
  · decide
  · decide
  · decide +kernel
theorem ok232 : complete 16 x232 := fuse x232 ok231 ok233 quick232
theorem ok236 : complete 16 x236 := fromValid x236 (by decide +kernel)
theorem ok234 : complete 16 x234 := fuse x234 ok232 ok236 (centerOK x234 (by decide +kernel))
private theorem quick238 : headOK 16 x238 := by
  unfold x238
  rw [headOK]
  apply words_ok 655395 134123906769501964132566820171498985381220338367564622926401882132020338567430565666072283438596089263744361155791599842444711793433249870699080865468645380
  · decide
  · decide
  · decide +kernel
theorem ok238 : complete 16 x238 := fuse x238 (by exact True.intro) (by exact True.intro) quick238
theorem ok239 : complete 16 x239 := fuse x239 ok238 (by exact True.intro) (centerOK x239 (by decide +kernel))
private theorem quick241 : headOK 16 x241 := by
  unfold x241
  rw [headOK]
  apply words_ok 655397 943720950619286034050870298654511447332093393273820856205263835467314304740628501882538738761611281728646333382236417997929052369446956909585062772365997914479552102400
  · decide
  · decide
  · decide +kernel
theorem ok241 : complete 16 x241 := fuse x241 (by exact True.intro) (by exact True.intro) quick241
theorem ok242 : complete 16 x242 := fuse x242 ok241 (by exact True.intro) (centerOK x242 (by decide +kernel))
theorem ok240 : complete 16 x240 := fuse x240 ok239 ok242 (centerOK x240 (by decide +kernel))
theorem ok237 : complete 16 x237 := fuse x237 ok234 ok240 (centerOK x237 (by decide +kernel))
private theorem quick244 : headOK 16 x244 := by
  unfold x244
  rw [headOK]
  apply words_ok 1704039 115704427865698617021230882999259454119517033007040925032907957728452362752481145376394854133065697014810420501202342909180134022988765678181497144224039861622210224697080761048528645820637393353349153281806318455161198617723819432318146793219317924129833384083410903526230826440575659111788553106732678614633950981352445228725765748076782767864824978799641310918454532522822567299678774683777242624550510842119677785099502467123475044528158101966829241493440561159
  · decide
  · decide
  · decide +kernel
theorem ok244 : complete 16 x244 := fuse x244 (by exact True.intro) (by exact True.intro) quick244
private theorem quick246 : headOK 16 x246 := by
  unfold x246
  rw [headOK]
  apply words_ok 524317 1951959464764384038400194760789943246170959297067392739988649845548929125073112911214127266254933740716618130441049763823759805906944
  · decide
  · decide
  · decide +kernel
theorem ok246 : complete 16 x246 := fuse x246 (by exact True.intro) (by exact True.intro) quick246
theorem ok245 : complete 16 x245 := fuse x245 ok244 ok246 (centerOK x245 (by decide +kernel))
theorem ok248 : complete 16 x248 := fromValid x248 (by decide +kernel)
private theorem quick249 : headOK 16 x249 := by
  unfold x249
  rw [headOK]
  apply words_ok 852011 1571892399257377001423677487021336439489354070163396370303602265482353550809358403344351943829383850227490439322543609142351611871466189738523302719127555
  · decide
  · decide
  · decide +kernel
theorem ok249 : complete 16 x249 := fuse x249 ok248 (by exact True.intro) quick249
theorem ok247 : complete 16 x247 := fuse x247 ok245 ok249 (centerOK x247 (by decide +kernel))
theorem ok253 : complete 16 x253 := fromValid x253 (by decide +kernel)
theorem ok250 : complete 16 x250 := fuse x250 ok247 ok253 (centerOK x250 (by decide +kernel))
theorem ok243 : complete 16 x243 := fuse x243 ok237 ok250 (centerOK x243 (by decide +kernel))
theorem ok230 : complete 16 x230 := fuse x230 ok217 ok243 (centerOK x230 (by decide +kernel))
private theorem quick257 : headOK 16 x257 := by
  unfold x257
  rw [headOK]
  apply words_ok 262161 4313591466744298598423385173600826687945366822930986831325325539934209
  · decide
  · decide
  · decide +kernel
theorem ok257 : complete 16 x257 := fuse x257 (by exact True.intro) (by exact True.intro) quick257
private theorem quick259 : headOK 16 x259 := by
  unfold x259
  rw [headOK]
  apply words_ok 458777 615656383514694087550398983604349194466090412835949409802940452526185456503536206531840728678469869763488624279552
  · decide
  · decide
  · decide +kernel
theorem ok259 : complete 16 x259 := fuse x259 (by exact True.intro) (by exact True.intro) quick259
private theorem quick258 : headOK 16 x258 := by
  unfold x258
  rw [headOK]
  apply words_ok 655397 806430682167575964988478650109296182488563770259557141326071587558740245670549181660683037244662918613391899764230350452719962850925402260525823211215795147235262469
  · decide
  · decide
  · decide +kernel
theorem ok258 : complete 16 x258 := fuse x258 ok257 ok259 quick258
theorem ok262 : complete 16 x262 := fromValid x262 (by decide +kernel)
theorem ok260 : complete 16 x260 := fuse x260 ok258 ok262 (centerOK x260 (by decide +kernel))
theorem ok266 : complete 16 x266 := fromValid x266 (by decide +kernel)
theorem ok263 : complete 16 x263 := fuse x263 ok260 ok266 (centerOK x263 (by decide +kernel))
theorem ok270 : complete 16 x270 := fromValid x270 (by decide +kernel)
theorem ok272 : complete 16 x272 := fromValid x272 (by decide +kernel)
private theorem quick271 : headOK 16 x271 := by
  unfold x271
  rw [headOK]
  apply words_ok 327699 1423432209588701973663970164810860361801660861626478603569260933770751054086012928
  · decide
  · decide
  · decide +kernel
theorem ok271 : complete 16 x271 := fuse x271 ok270 ok272 quick271
theorem ok275 : complete 16 x275 := fromValid x275 (by decide +kernel)
theorem ok273 : complete 16 x273 := fuse x273 ok271 ok275 (centerOK x273 (by decide +kernel))
theorem ok278 : complete 16 x278 := fromValid x278 (by decide +kernel)
theorem ok280 : complete 16 x280 := fromValid x280 (by decide +kernel)
private theorem quick281 : headOK 16 x281 := by
  unfold x281
  rw [headOK]
  apply words_ok 524319 3635258326682967150433594118387408649745949495639834153686126491016899613697330997603904285039009433064272210121550169399555991986503680
  · decide
  · decide
  · decide +kernel
theorem ok281 : complete 16 x281 := fuse x281 ok280 (by exact True.intro) quick281
theorem ok279 : complete 16 x279 := fuse x279 ok278 ok281 (centerOK x279 (by decide +kernel))
private theorem quick276 : headOK 16 x276 := by
  unfold x276
  rw [headOK]
  apply words_ok 458775 169686335682192807554973391944958216123197717879856156908426859054620475392
  · decide
  · decide
  · decide +kernel
theorem ok276 : complete 16 x276 := fuse x276 ok273 ok279 quick276
theorem ok269 : complete 16 x269 := fuse x269 ok263 ok276 (centerOK x269 (by decide +kernel))
theorem ok286 : complete 16 x286 := fromValid x286 (by decide +kernel)
theorem ok291 : complete 16 x291 := fromValid x291 (by decide +kernel)
theorem ok293 : complete 16 x293 := fromValid x293 (by decide +kernel)
private theorem quick294 : headOK 16 x294 := by
  unfold x294
  rw [headOK]
  apply words_ok 262161 2527495000045372527546649528725410605930688220248228517122733572096
  · decide
  · decide
  · decide +kernel
theorem ok294 : complete 16 x294 := fuse x294 ok293 (by exact True.intro) quick294
theorem ok292 : complete 16 x292 := fuse x292 ok291 ok294 (centerOK x292 (by decide +kernel))
theorem ok289 : complete 16 x289 := fuse x289 ok286 ok292 (centerOK x289 (by decide +kernel))
theorem ok298 : complete 16 x298 := fromValid x298 (by decide +kernel)
theorem ok304 : complete 16 x304 := fromValid x304 (by decide +kernel)
theorem ok301 : complete 16 x301 := fuse x301 ok298 ok304 (centerOK x301 (by decide +kernel))
theorem ok295 : complete 16 x295 := fuse x295 ok289 ok301 (centerOK x295 (by decide +kernel))
theorem ok282 : complete 16 x282 := fuse x282 ok269 ok295 (centerOK x282 (by decide +kernel))
theorem ok256 : complete 16 x256 := fuse x256 ok230 ok282 (centerOK x256 (by decide +kernel))
theorem ok311 : complete 16 x311 := fromValid x311 (by decide +kernel)
theorem ok317 : complete 16 x317 := fromValid x317 (by decide +kernel)
theorem ok314 : complete 16 x314 := fuse x314 ok311 ok317 (centerOK x314 (by decide +kernel))
theorem ok324 : complete 16 x324 := fromValid x324 (by decide +kernel)
theorem ok330 : complete 16 x330 := fromValid x330 (by decide +kernel)
theorem ok327 : complete 16 x327 := fuse x327 ok324 ok330 (centerOK x327 (by decide +kernel))
theorem ok320 : complete 16 x320 := fuse x320 ok314 ok327 (centerOK x320 (by decide +kernel))
theorem ok337 : complete 16 x337 := fromValid x337 (by decide +kernel)
theorem ok341 : complete 16 x341 := fromValid x341 (by decide +kernel)
private theorem quick342 : headOK 16 x342 := by
  unfold x342
  rw [headOK]
  apply words_ok 524319 2349119876981797281021537505509534085279412349883435778445371854839765532587986625003766716670035874369634304
  · decide
  · decide
  · decide +kernel
theorem ok342 : complete 16 x342 := fuse x342 ok341 (by exact True.intro) quick342
theorem ok345 : complete 16 x345 := fromValid x345 (by decide +kernel)
theorem ok343 : complete 16 x343 := fuse x343 ok342 ok345 (centerOK x343 (by decide +kernel))
theorem ok340 : complete 16 x340 := fuse x340 ok337 ok343 (centerOK x340 (by decide +kernel))
theorem ok349 : complete 16 x349 := fromValid x349 (by decide +kernel)
private theorem quick353 : headOK 16 x353 := by
  unfold x353
  rw [headOK]
  apply words_ok 327699 949495244907025950525495110120700989300251263251728257703047176796470370518433792
  · decide
  · decide
  · decide +kernel
theorem ok353 : complete 16 x353 := fuse x353 (by exact True.intro) (by exact True.intro) quick353
theorem ok354 : complete 16 x354 := fuse x354 ok353 (by exact True.intro) (centerOK x354 (by decide +kernel))
private theorem quick356 : headOK 16 x356 := by
  unfold x356
  rw [headOK]
  apply words_ok 327699 1660227314719289560316383061893440928728579524908359774200140775670729479949385728
  · decide
  · decide
  · decide +kernel
theorem ok356 : complete 16 x356 := fuse x356 (by exact True.intro) (by exact True.intro) quick356
theorem ok357 : complete 16 x357 := fuse x357 ok356 (by exact True.intro) (centerOK x357 (by decide +kernel))
private theorem quick355 : headOK 16 x355 := by
  unfold x355
  rw [headOK]
  apply words_ok 458777 1231763870720935975497798894139028954346553895520334128596649171832540657534897818407469023075131257743920358096896
  · decide
  · decide
  · decide +kernel
theorem ok355 : complete 16 x355 := fuse x355 ok354 ok357 quick355
theorem ok352 : complete 16 x352 := fuse x352 ok349 ok355 (centerOK x352 (by decide +kernel))
theorem ok346 : complete 16 x346 := fuse x346 ok340 ok352 (centerOK x346 (by decide +kernel))
theorem ok333 : complete 16 x333 := fuse x333 ok320 ok346 (centerOK x333 (by decide +kernel))
theorem ok360 : complete 16 x360 := fromValid x360 (by decide +kernel)
theorem ok363 : complete 16 x363 := fromValid x363 (by decide +kernel)
private theorem quick364 : headOK 16 x364 := by
  unfold x364
  rw [headOK]
  apply words_ok 458777 462418640377836667238527171586648301397499124901666009111368004910183785250334356900507759341271596455141256200192
  · decide
  · decide
  · decide +kernel
theorem ok364 : complete 16 x364 := fuse x364 ok363 (by exact True.intro) quick364
theorem ok362 : complete 16 x362 := fuse x362 ok360 ok364 (centerOK x362 (by decide +kernel))
theorem ok366 : complete 16 x366 := fromValid x366 (by decide +kernel)
private theorem quick367 : headOK 16 x367 := by
  unfold x367
  rw [headOK]
  apply words_ok 2031741 1713389796165555337789113060824686988058062595756080803639604865420365393955495233593976835420393544375541804636502726997580962022971045280843064277413536097383455281940852366749410798096881315189083474800868308254100378820072958350812612430920367419790544663809402710570572382017355678698007293623569033559909224476943910145339366205736167630331608241995559133107439163808223923695514537381352469635525950964068070781406606807893271200246275795216909773742618534801659419481542832161128780787643869769626127298802299563841421312
  · decide
  · decide
  · decide +kernel
theorem ok367 : complete 16 x367 := fuse x367 ok366 (by exact True.intro) quick367
private theorem quick369 : headOK 16 x369 := by
  unfold x369
  rw [headOK]
  apply words_ok 524317 519875815543680486933507471895589267670396726005488756141962199140912516409620206176986915592949224664873251005160660221015687170
  · decide
  · decide
  · decide +kernel
theorem ok369 : complete 16 x369 := fuse x369 (by exact True.intro) (by exact True.intro) quick369
theorem ok370 : complete 16 x370 := fuse x370 ok369 (by exact True.intro) (centerOK x370 (by decide +kernel))
private theorem quick368 : headOK 16 x368 := by
  unfold x368
  rw [headOK]
  apply words_ok 458777 924161083971811239742134422101637801876480554312199082208539616254920400514132984123793482429733875501196512329730
  · decide
  · decide
  · decide +kernel
theorem ok368 : complete 16 x368 := fuse x368 ok367 ok370 quick368
private theorem quick365 : headOK 16 x365 := by
  unfold x365
  rw [headOK]
  apply words_ok 262161 1766848749775051173761528047512868940750530775186050215685534964862943232
  · decide
  · decide
  · decide +kernel
theorem ok365 : complete 16 x365 := fuse x365 ok362 ok368 quick365
private theorem quick372 : headOK 16 x372 := by
  unfold x372
  rw [headOK]
  apply words_ok 327699 1942669008300513838600198823127831515449181741966869864926840212418451508243084607488
  · decide
  · decide
  · decide +kernel
theorem ok372 : complete 16 x372 := fuse x372 (by exact True.intro) (by exact True.intro) quick372
theorem ok374 : complete 16 x374 := fromValid x374 (by decide +kernel)
theorem ok373 : complete 16 x373 := fuse x373 ok372 ok374 (centerOK x373 (by decide +kernel))
theorem ok377 : complete 16 x377 := fromValid x377 (by decide +kernel)
private theorem quick375 : headOK 16 x375 := by
  unfold x375
  rw [headOK]
  apply words_ok 524317 606521516297381551379604747771890342157044645274447143680907777320309586252006039033356025746921282239191387263562874122643505152
  · decide
  · decide
  · decide +kernel
theorem ok375 : complete 16 x375 := fuse x375 ok373 ok377 quick375
theorem ok381 : complete 16 x381 := fromValid x381 (by decide +kernel)
theorem ok378 : complete 16 x378 := fuse x378 ok375 ok381 (centerOK x378 (by decide +kernel))
private theorem quick371 : headOK 16 x371 := by
  unfold x371
  rw [headOK]
  apply words_ok 1441865 4069750036099863707047425808366139459809811266760636540011321822965308508765099527765737646965942818297974421103236028033576009767200727565997627492759018878807044610390552631546567285112129018348962685833824233712128328769131671550898660666827466087874480020518761329321384230256642
  · decide
  · decide
  · decide +kernel
theorem ok371 : complete 16 x371 := fuse x371 ok365 ok378 quick371
theorem ok388 : complete 16 x388 := fromValid x388 (by decide +kernel)
theorem ok393 : complete 16 x393 := fromValid x393 (by decide +kernel)
theorem ok396 : complete 16 x396 := fromValid x396 (by decide +kernel)
private theorem quick394 : headOK 16 x394 := by
  unfold x394
  rw [headOK]
  apply words_ok 327699 1457001669282402676240693523767399548386831501463824487555034236123341946390692495360
  · decide
  · decide
  · decide +kernel
theorem ok394 : complete 16 x394 := fuse x394 ok393 ok396 quick394
theorem ok391 : complete 16 x391 := fuse x391 ok388 ok394 (centerOK x391 (by decide +kernel))
theorem ok400 : complete 16 x400 := fromValid x400 (by decide +kernel)
private theorem quick404 : headOK 16 x404 := by
  unfold x404
  rw [headOK]
  apply words_ok 262161 1768572501365081970530156189725220141390429595074896958613796110146207744
  · decide
  · decide
  · decide +kernel
theorem ok404 : complete 16 x404 := fuse x404 (by exact True.intro) (by exact True.intro) quick404
theorem ok405 : complete 16 x405 := fuse x405 ok404 (by exact True.intro) (centerOK x405 (by decide +kernel))
theorem ok408 : complete 16 x408 := fromValid x408 (by decide +kernel)
theorem ok406 : complete 16 x406 := fuse x406 ok405 ok408 (centerOK x406 (by decide +kernel))
theorem ok403 : complete 16 x403 := fuse x403 ok400 ok406 (centerOK x403 (by decide +kernel))
theorem ok397 : complete 16 x397 := fuse x397 ok391 ok403 (centerOK x397 (by decide +kernel))
theorem ok384 : complete 16 x384 := fuse x384 ok371 ok397 (centerOK x384 (by decide +kernel))
theorem ok358 : complete 16 x358 := fuse x358 ok333 ok384 (centerOK x358 (by decide +kernel))
theorem ok307 : complete 16 x307 := fuse x307 ok256 ok358 (centerOK x307 (by decide +kernel))
theorem ok204 : complete 16 x204 := fuse x204 ok102 ok307 (centerOK x204 (by decide +kernel))
#print axioms ok204
end
end RectangleAudit.Double.Rapid.DB16
