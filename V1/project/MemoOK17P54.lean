import MemoWords
import MemoDB17P54
namespace RectangleAudit.Double.Rapid.DB17
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok19043 : complete 17 x19043 := fromValid x19043 (by decide +kernel)
private theorem quick19044 : headOK 17 x19044 := by
  unfold x19044
  rw [headOK]
  apply words_ok 1835115 29152412091006397360833859145710453816148918683959756161568660416384588775791691480154049117980317905847117756614764980458756309308978966460910002728798363385220461374882750180796385808234909570930191300439632116502331147937440791790405226252960626141552760751198875763769983218282634053021477995975715615616285274956410709827497425814139196612826157655982100672357043917288981993927160420200580306871852951175567416954193904221400735271861230338994589169010870869715982485368445857693696
  · decide
  · decide
  · decide +kernel
theorem ok19044 : complete 17 x19044 := fuse x19044 ok19043 (by exact True.intro) quick19044
theorem ok19046 : complete 17 x19046 := fromValid x19046 (by decide +kernel)
private theorem quick19047 : headOK 17 x19047 := by
  unfold x19047
  rw [headOK]
  apply words_ok 458781 4098732128945253833683557960421761289141058300927049991710652110859882094998763127292152622350634399531906539505057792
  · decide
  · decide
  · decide +kernel
theorem ok19047 : complete 17 x19047 := fuse x19047 ok19046 (by exact True.intro) quick19047
theorem ok19045 : complete 17 x19045 := fuse x19045 ok19044 ok19047 (centerOK x19045 (by decide +kernel))
theorem ok19050 : complete 17 x19050 := fromValid x19050 (by decide +kernel)
theorem ok19053 : complete 17 x19053 := fromValid x19053 (by decide +kernel)
private theorem quick19051 : headOK 17 x19051 := by
  unfold x19051
  rw [headOK]
  apply words_ok 917545 765450645038547049194567747171811147814755813045064759402399236001190558416713253757536750982592876896216235807309903626852943774959432451229657907827103360875898165806339250890304731406827469651574786
  · decide
  · decide
  · decide +kernel
theorem ok19051 : complete 17 x19051 := fuse x19051 ok19050 ok19053 quick19051
private theorem quick19048 : headOK 17 x19048 := by
  unfold x19048
  rw [headOK]
  apply words_ok 1310797 1557805417112743340744581968295808075398042277359029006122952676946214738695427221212146871503183674847956844192720097374677081682509953801744064531601441991883512349987897898503571612727734013868860575424099521840854182547397126230455252763853103337435736514936992227608210812644249141848459294629544417262649507296696200790863484289026
  · decide
  · decide
  · decide +kernel
theorem ok19048 : complete 17 x19048 := fuse x19048 ok19045 ok19051 quick19048
theorem ok19055 : complete 17 x19055 := fromValid x19055 (by decide +kernel)
private theorem quick19056 : headOK 17 x19056 := by
  unfold x19056
  rw [headOK]
  apply words_ok 655397 9146493261357855603424664478129317728986211885567179974033100761362507793796533825997500037699806560460023013441949887087851159733685371273216
  · decide
  · decide
  · decide +kernel
theorem ok19056 : complete 17 x19056 := fuse x19056 ok19055 (by exact True.intro) quick19056
private theorem quick19058 : headOK 17 x19058 := by
  unfold x19058
  rw [headOK]
  apply words_ok 917557 3459358753351836187563897581581315379285830825952639763687866198575994900817746511832158868629185610862657221939881044475470372574066769755780314261208227806839797583057535325319669820995372627886216045701658495631475967302767546378223618
  · decide
  · decide
  · decide +kernel
theorem ok19058 : complete 17 x19058 := fuse x19058 (by exact True.intro) (by exact True.intro) quick19058
theorem ok19059 : complete 17 x19059 := fuse x19059 ok19058 (by exact True.intro) (centerOK x19059 (by decide +kernel))
theorem ok19057 : complete 17 x19057 := fuse x19057 ok19056 ok19059 (centerOK x19057 (by decide +kernel))
theorem ok19063 : complete 17 x19063 := fromValid x19063 (by decide +kernel)
theorem ok19060 : complete 17 x19060 := fuse x19060 ok19057 ok19063 (centerOK x19060 (by decide +kernel))
theorem ok19054 : complete 17 x19054 := fuse x19054 ok19048 ok19060 (centerOK x19054 (by decide +kernel))
private theorem quick19066 : headOK 17 x19066 := by
  unfold x19066
  rw [headOK]
  apply words_ok 262161 7067388259113537318500841778793176598864863793741908489185327878374424576
  · decide
  · decide
  · decide +kernel
theorem ok19066 : complete 17 x19066 := fuse x19066 (by exact True.intro) (by exact True.intro) quick19066
theorem ok19067 : complete 17 x19067 := fuse x19067 ok19066 (by exact True.intro) (centerOK x19067 (by decide +kernel))
theorem ok19069 : complete 17 x19069 := fromValid x19069 (by decide +kernel)
private theorem quick19070 : headOK 17 x19070 := by
  unfold x19070
  rw [headOK]
  apply words_ok 852011 15190075731295896206063450714728407429816392661320674255544430027615235805766060449271495077616541924600760865243000417487863991238636529463369761776816290192510556391906230455508044050171107999744
  · decide
  · decide
  · decide +kernel
theorem ok19070 : complete 17 x19070 := fuse x19070 ok19069 (by exact True.intro) quick19070
theorem ok19068 : complete 17 x19068 := fuse x19068 ok19067 ok19070 (centerOK x19068 (by decide +kernel))
theorem ok19074 : complete 17 x19074 := fromValid x19074 (by decide +kernel)
private theorem quick19071 : headOK 17 x19071 := by
  unfold x19071
  rw [headOK]
  apply words_ok 458777 601483844733209410938525182024623688098579748162680937673535322608145949326618686680935175469774260902876413952
  · decide
  · decide
  · decide +kernel
theorem ok19071 : complete 17 x19071 := fuse x19071 ok19068 ok19074 quick19071
theorem ok19078 : complete 17 x19078 := fromValid x19078 (by decide +kernel)
theorem ok19081 : complete 17 x19081 := fromValid x19081 (by decide +kernel)
private theorem quick19079 : headOK 17 x19079 := by
  unfold x19079
  rw [headOK]
  apply words_ok 524317 1951959464661053661143203585636730927219545145661143705320310146773233081709312273637142904933639514461049821857582808893199073935363
  · decide
  · decide
  · decide +kernel
theorem ok19079 : complete 17 x19079 := fuse x19079 ok19078 ok19081 quick19079
theorem ok19085 : complete 17 x19085 := fromValid x19085 (by decide +kernel)
private theorem quick19082 : headOK 17 x19082 := by
  unfold x19082
  rw [headOK]
  apply words_ok 327699 926619575070806427859540701272084202225854291396548099233702814733054448238592
  · decide
  · decide
  · decide +kernel
theorem ok19082 : complete 17 x19082 := fuse x19082 ok19079 ok19085 quick19082
theorem ok19076 : complete 17 x19076 := fuse x19076 ok19071 ok19082 (centerOK x19076 (by decide +kernel))
theorem ok19065 : complete 17 x19065 := fuse x19065 ok19054 ok19076 (centerOK x19065 (by decide +kernel))
theorem ok19093 : complete 17 x19093 := fromValid x19093 (by decide +kernel)
private theorem quick19099 : headOK 17 x19099 := by
  unfold x19099
  rw [headOK]
  apply words_ok 458781 2644869437630516123044770015284102113570228379431238748279632651280254872620254659239870115456759064050109857417043650936833
  · decide
  · decide
  · decide +kernel
theorem ok19099 : complete 17 x19099 := fuse x19099 (by exact True.intro) (by exact True.intro) quick19099
theorem ok19100 : complete 17 x19100 := fuse x19100 ok19099 (by exact True.intro) (centerOK x19100 (by decide +kernel))
private theorem quick19102 : headOK 17 x19102 := by
  unfold x19102
  rw [headOK]
  apply words_ok 524317 953105207354030107980079875799185023121476310246718584366405228605453023386136625700747148501242272160801903313142249481383772160
  · decide
  · decide
  · decide +kernel
theorem ok19102 : complete 17 x19102 := fuse x19102 (by exact True.intro) (by exact True.intro) quick19102
private theorem quick19103 : headOK 17 x19103 := by
  unfold x19103
  rw [headOK]
  apply words_ok 458777 1231688570538566099243908801680445132399408358248004303021002402118861006829651570632256117594442797227765791784960
  · decide
  · decide
  · decide +kernel
theorem ok19103 : complete 17 x19103 := fuse x19103 ok19102 (by exact True.intro) quick19103
theorem ok19101 : complete 17 x19101 := fuse x19101 ok19100 ok19103 (centerOK x19101 (by decide +kernel))
private theorem quick19105 : headOK 17 x19105 := by
  unfold x19105
  rw [headOK]
  apply words_ok 524317 887774177686308407851263491585313613294054196071901876750349742597103250944383730090294857692420681184657682250484895611078194495488
  · decide
  · decide
  · decide +kernel
theorem ok19105 : complete 17 x19105 := fuse x19105 (by exact True.intro) (by exact True.intro) quick19105
theorem ok19106 : complete 17 x19106 := fuse x19106 ok19105 (by exact True.intro) (centerOK x19106 (by decide +kernel))
theorem ok19108 : complete 17 x19108 := fromValid x19108 (by decide +kernel)
private theorem quick19107 : headOK 17 x19107 := by
  unfold x19107
  rw [headOK]
  apply words_ok 720937 316582913885573814144347779473308431032467692290696783637068119327879281267054057466149967944125979364847959118577079867700251834449519685025317554439594964768094767721488646144
  · decide
  · decide
  · decide +kernel
theorem ok19107 : complete 17 x19107 := fuse x19107 ok19106 ok19108 quick19107
theorem ok19104 : complete 17 x19104 := fuse x19104 ok19101 ok19107 (centerOK x19104 (by decide +kernel))
theorem ok19098 : complete 17 x19098 := fuse x19098 ok19093 ok19104 (centerOK x19098 (by decide +kernel))
theorem ok19110 : complete 17 x19110 := fromValid x19110 (by decide +kernel)
private theorem quick19111 : headOK 17 x19111 := by
  unfold x19111
  rw [headOK]
  apply words_ok 327699 695148309166427279899816511682780271799060852145103862520205793261746565218304
  · decide
  · decide
  · decide +kernel
theorem ok19111 : complete 17 x19111 := fuse x19111 ok19110 (by exact True.intro) quick19111
theorem ok19113 : complete 17 x19113 := fromValid x19113 (by decide +kernel)
private theorem quick19114 : headOK 17 x19114 := by
  unfold x19114
  rw [headOK]
  apply words_ok 327699 282861280116673636710296131413221897327165778268087742036480987323441348608
  · decide
  · decide
  · decide +kernel
theorem ok19114 : complete 17 x19114 := fuse x19114 ok19113 (by exact True.intro) quick19114
theorem ok19112 : complete 17 x19112 := fuse x19112 ok19111 ok19114 (centerOK x19112 (by decide +kernel))
theorem ok19116 : complete 17 x19116 := fromValid x19116 (by decide +kernel)
private theorem quick19117 : headOK 17 x19117 := by
  unfold x19117
  rw [headOK]
  apply words_ok 524319 744285338251066084971614107557484732701701936082539529314108924649626082807280776443904471962468587596217750651243746027876459748196876291
  · decide
  · decide
  · decide +kernel
theorem ok19117 : complete 17 x19117 := fuse x19117 ok19116 (by exact True.intro) quick19117
theorem ok19119 : complete 17 x19119 := fromValid x19119 (by decide +kernel)
theorem ok19118 : complete 17 x19118 := fuse x19118 ok19117 ok19119 (centerOK x19118 (by decide +kernel))
private theorem quick19115 : headOK 17 x19115 := by
  unfold x19115
  rw [headOK]
  apply words_ok 1638495 14269793508004519018863627437544615979690667102463408152310581143179695184757592912150856865548413295559789053629339509273797904747672597214568571602991090039663955749450398014875766317313355118901714416261414474634409429800182975315134643587367618917941433805024837733252070384345307648536548972530981642347998463048846652602478711249410922021036593891392785198926636704197306080948918918772480506408025466854474722785508630579904512
  · decide
  · decide
  · decide +kernel
theorem ok19115 : complete 17 x19115 := fuse x19115 ok19112 ok19118 quick19115
theorem ok19121 : complete 17 x19121 := fromValid x19121 (by decide +kernel)
private theorem quick19122 : headOK 17 x19122 := by
  unfold x19122
  rw [headOK]
  apply words_ok 1638497 18500640825213259401577008175123620852482581057752525526781723881012092609620413395694059062638591893559486787672042043728472511735670070027135826344023452265310369193392027856358592784712563024707079837906335359421363327047121894234593932955759954910880697070429094042193650299097587621565760798097923609460392783329657241419718561960109418270520832916009152193455630407244400359820154692413787705695909211383260683590638351239203520513
  · decide
  · decide
  · decide +kernel
theorem ok19122 : complete 17 x19122 := fuse x19122 ok19121 (by exact True.intro) quick19122
private theorem quick19124 : headOK 17 x19124 := by
  unfold x19124
  rw [headOK]
  apply words_ok 655397 1887787642708442544072396079521637157706663003437333831769282320426139082239790544645610775438650515816312963085285357288617161805162462533957531939920000069953755545600
  · decide
  · decide
  · decide +kernel
theorem ok19124 : complete 17 x19124 := fuse x19124 (by exact True.intro) (by exact True.intro) quick19124
theorem ok19125 : complete 17 x19125 := fuse x19125 ok19124 (by exact True.intro) (centerOK x19125 (by decide +kernel))
private theorem quick19123 : headOK 17 x19123 := by
  unfold x19123
  rw [headOK]
  apply words_ok 458781 150306743302973293006832048688354822175960050199982284482000020751412010917439279462397227554304679706777092096
  · decide
  · decide
  · decide +kernel
theorem ok19123 : complete 17 x19123 := fuse x19123 ok19122 ok19125 quick19123
theorem ok19128 : complete 17 x19128 := fromValid x19128 (by decide +kernel)
theorem ok19130 : complete 17 x19130 := fromValid x19130 (by decide +kernel)
private theorem quick19129 : headOK 17 x19129 := by
  unfold x19129
  rw [headOK]
  apply words_ok 917557 833706091621507794385337811498258288988343241264010684770399027787196189732891498940653062220187283294226238370780020083869849699474452472545688699965134664612562673319423761759723720382604404252981087817096335195740307274449319038776573962
  · decide
  · decide
  · decide +kernel
theorem ok19129 : complete 17 x19129 := fuse x19129 ok19128 ok19130 quick19129
theorem ok19126 : complete 17 x19126 := fuse x19126 ok19123 ok19129 (centerOK x19126 (by decide +kernel))
private theorem quick19120 : headOK 17 x19120 := by
  unfold x19120
  rw [headOK]
  apply words_ok 852017 1807368933573259198047429659010961832544866503585032852095085192528565181873523757928572729222299350526533452729605179141067878163776623220102220034912591600045789889850240622517552097993911630001574285632142293875032064000
  · decide
  · decide
  · decide +kernel
theorem ok19120 : complete 17 x19120 := fuse x19120 ok19115 ok19126 quick19120
theorem ok19109 : complete 17 x19109 := fuse x19109 ok19098 ok19120 (centerOK x19109 (by decide +kernel))
theorem ok19087 : complete 17 x19087 := fuse x19087 ok19065 ok19109 (centerOK x19087 (by decide +kernel))
theorem ok19134 : complete 17 x19134 := fromValid x19134 (by decide +kernel)
private theorem quick19138 : headOK 17 x19138 := by
  unfold x19138
  rw [headOK]
  apply words_ok 458777 154064393429963459749549927149380508995844775208395664580436268625642227332999999904594058252898360388265791520770
  · decide
  · decide
  · decide +kernel
theorem ok19138 : complete 17 x19138 := fuse x19138 (by exact True.intro) (by exact True.intro) quick19138
private theorem quick19139 : headOK 17 x19139 := by
  unfold x19139
  rw [headOK]
  apply words_ok 458777 461742260113997828919512755782377586789588664074799493612331024919128502492686915475994461069930752966841723846656
  · decide
  · decide
  · decide +kernel
theorem ok19139 : complete 17 x19139 := fuse x19139 ok19138 (by exact True.intro) quick19139
theorem ok19141 : complete 17 x19141 := fromValid x19141 (by decide +kernel)
theorem ok19140 : complete 17 x19140 := fuse x19140 ok19139 ok19141 (centerOK x19140 (by decide +kernel))
theorem ok19137 : complete 17 x19137 := fuse x19137 ok19134 ok19140 (centerOK x19137 (by decide +kernel))
theorem ok19144 : complete 17 x19144 := fromValid x19144 (by decide +kernel)
theorem ok19147 : complete 17 x19147 := fromValid x19147 (by decide +kernel)
private theorem quick19145 : headOK 17 x19145 := by
  unfold x19145
  rw [headOK]
  apply words_ok 524317 9850501551395198068080358610105144447911016296229059543365577005140056662878199831654726614043692170161671678984192
  · decide
  · decide
  · decide +kernel
theorem ok19145 : complete 17 x19145 := fuse x19145 ok19144 ok19147 quick19145
theorem ok19151 : complete 17 x19151 := fromValid x19151 (by decide +kernel)
private theorem quick19148 : headOK 17 x19148 := by
  unfold x19148
  rw [headOK]
  apply words_ok 262161 7069116223195235004724376862461094915222317165145928177397684264509636608
  · decide
  · decide
  · decide +kernel
theorem ok19148 : complete 17 x19148 := fuse x19148 ok19145 ok19151 quick19148
theorem ok19142 : complete 17 x19142 := fuse x19142 ok19137 ok19148 (centerOK x19142 (by decide +kernel))
theorem ok19155 : complete 17 x19155 := fromValid x19155 (by decide +kernel)
private theorem quick19157 : headOK 17 x19157 := by
  unfold x19157
  rw [headOK]
  apply words_ok 720937 583842271620379283977269703178895150687888643533940269025441752225084315073810086035480584971502412476958551400394021120036746500895883019572923129518319294826881364388912918757379
  · decide
  · decide
  · decide +kernel
theorem ok19157 : complete 17 x19157 := fuse x19157 (by exact True.intro) (by exact True.intro) quick19157
theorem ok19158 : complete 17 x19158 := fuse x19158 ok19157 (by exact True.intro) (centerOK x19158 (by decide +kernel))
private theorem quick19156 : headOK 17 x19156 := by
  unfold x19156
  rw [headOK]
  apply words_ok 262161 3533696236626057393405152596877868372224793552057238769724753559955701760
  · decide
  · decide
  · decide +kernel
theorem ok19156 : complete 17 x19156 := fuse x19156 ok19155 ok19158 quick19156
theorem ok19162 : complete 17 x19162 := fromValid x19162 (by decide +kernel)
theorem ok19159 : complete 17 x19159 := fuse x19159 ok19156 ok19162 (centerOK x19159 (by decide +kernel))
theorem ok19167 : complete 17 x19167 := fromValid x19167 (by decide +kernel)
theorem ok19171 : complete 17 x19171 := fromValid x19171 (by decide +kernel)
private theorem quick19172 : headOK 17 x19172 := by
  unfold x19172
  rw [headOK]
  apply words_ok 327699 1942668892225729070958954028754963817968353516112357821205924799939209656865935851521
  · decide
  · decide
  · decide +kernel
theorem ok19172 : complete 17 x19172 := fuse x19172 ok19171 (by exact True.intro) quick19172
theorem ok19174 : complete 17 x19174 := fromValid x19174 (by decide +kernel)
private theorem quick19173 : headOK 17 x19173 := by
  unfold x19173
  rw [headOK]
  apply words_ok 524319 7445009052959901379896738539958548837579738578134346193841745765588544901203039300857932165002916731973311698949098979035343043047643414528
  · decide
  · decide
  · decide +kernel
theorem ok19173 : complete 17 x19173 := fuse x19173 ok19172 ok19174 quick19173
theorem ok19170 : complete 17 x19170 := fuse x19170 ok19167 ok19173 (centerOK x19170 (by decide +kernel))
theorem ok19164 : complete 17 x19164 := fuse x19164 ok19159 ok19170 (centerOK x19164 (by decide +kernel))
theorem ok19153 : complete 17 x19153 := fuse x19153 ok19142 ok19164 (centerOK x19153 (by decide +kernel))
private theorem quick19176 : headOK 17 x19176 := by
  unfold x19176
  rw [headOK]
  apply words_ok 852015 673297485753195590690870612074809272642431213026616146819724867850217397269859105950311834882432591133603113112770249671531192171291543277674165883421056480672829818692960092186576162492382719123665227563103748096
  · decide
  · decide
  · decide +kernel
theorem ok19176 : complete 17 x19176 := fuse x19176 (by exact True.intro) (by exact True.intro) quick19176
theorem ok19177 : complete 17 x19177 := fuse x19177 ok19176 (by exact True.intro) (centerOK x19177 (by decide +kernel))
private theorem quick19179 : headOK 17 x19179 := by
  unfold x19179
  rw [headOK]
  apply words_ok 524319 9677857614342589459429348359479604964050525672794166219122401769505461828787918894753130597972333393708514810653416269990053593288395522048
  · decide
  · decide
  · decide +kernel
theorem ok19179 : complete 17 x19179 := fuse x19179 (by exact True.intro) (by exact True.intro) quick19179
private theorem quick19180 : headOK 17 x19180 := by
  unfold x19180
  rw [headOK]
  apply words_ok 524319 9677857968897726595128548528078712930278609118876765250465346114735022734647806449836907716888182049314746456564765605031877488139705516033
  · decide
  · decide
  · decide +kernel
theorem ok19180 : complete 17 x19180 := fuse x19180 ok19179 (by exact True.intro) quick19180
theorem ok19178 : complete 17 x19178 := fuse x19178 ok19177 ok19180 (centerOK x19178 (by decide +kernel))
theorem ok19184 : complete 17 x19184 := fromValid x19184 (by decide +kernel)
theorem ok19181 : complete 17 x19181 := fuse x19181 ok19178 ok19184 (centerOK x19181 (by decide +kernel))
theorem ok19187 : complete 17 x19187 := fromValid x19187 (by decide +kernel)
private theorem quick19188 : headOK 17 x19188 := by
  unfold x19188
  rw [headOK]
  apply words_ok 262161 6039028670706819708708275980620256022157947415228790329287603640270848
  · decide
  · decide
  · decide +kernel
theorem ok19188 : complete 17 x19188 := fuse x19188 ok19187 (by exact True.intro) quick19188
private theorem quick19190 : headOK 17 x19190 := by
  unfold x19190
  rw [headOK]
  apply words_ok 1114173 944084699977512696999026054241378407556256561039276593135365308197256863484718179588854734400265885163573198060613042196575418382262934482603298148195086254322232792935013711763363781284796626487710988017670488963173551734759183284859523643189061196698753189162327033626430835523584
  · decide
  · decide
  · decide +kernel
theorem ok19190 : complete 17 x19190 := fuse x19190 (by exact True.intro) (by exact True.intro) quick19190
private theorem quick19191 : headOK 17 x19191 := by
  unfold x19191
  rw [headOK]
  apply words_ok 458777 1231613527281707627575555172853315187589306723659410894348928441373288063418310653767032109680662978597597439131648
  · decide
  · decide
  · decide +kernel
theorem ok19191 : complete 17 x19191 := fuse x19191 ok19190 (by exact True.intro) quick19191
theorem ok19189 : complete 17 x19189 := fuse x19189 ok19188 ok19191 (centerOK x19189 (by decide +kernel))
private theorem quick19193 : headOK 17 x19193 := by
  unfold x19193
  rw [headOK]
  apply words_ok 262161 822752327868147192064708077618100220871352231975587350229024769
  · decide
  · decide
  · decide +kernel
theorem ok19193 : complete 17 x19193 := fuse x19193 (by exact True.intro) (by exact True.intro) quick19193
theorem ok19194 : complete 17 x19194 := fuse x19194 ok19193 (by exact True.intro) (centerOK x19194 (by decide +kernel))
private theorem quick19196 : headOK 17 x19196 := by
  unfold x19196
  rw [headOK]
  apply words_ok 327699 2914240828026697554041823201418862218910164100499858688897996374524235414277837553664
  · decide
  · decide
  · decide +kernel
theorem ok19196 : complete 17 x19196 := fuse x19196 (by exact True.intro) (by exact True.intro) quick19196
theorem ok19195 : complete 17 x19195 := fuse x19195 ok19194 ok19196 (centerOK x19195 (by decide +kernel))
private theorem quick19192 : headOK 17 x19192 := by
  unfold x19192
  rw [headOK]
  apply words_ok 720937 544948747902864921381407481051245424948463428877026231252655791087137806407906914664028714683373922208864419272910012185796320759177511307948474013006610944428448866509770919569004691457
  · decide
  · decide
  · decide +kernel
theorem ok19192 : complete 17 x19192 := fuse x19192 ok19189 ok19195 quick19192
theorem ok19186 : complete 17 x19186 := fuse x19186 ok19181 ok19192 (centerOK x19186 (by decide +kernel))
private theorem quick19198 : headOK 17 x19198 := by
  unfold x19198
  rw [headOK]
  apply words_ok 262161 6039028053743338556185724450063535578955462172314471140605342324555776
  · decide
  · decide
  · decide +kernel
theorem ok19198 : complete 17 x19198 := fuse x19198 (by exact True.intro) (by exact True.intro) quick19198
theorem ok19199 : complete 17 x19199 := fuse x19199 ok19198 (by exact True.intro) (centerOK x19199 (by decide +kernel))
theorem ok19202 : complete 17 x19202 := fromValid x19202 (by decide +kernel)
theorem ok19200 : complete 17 x19200 := fuse x19200 ok19199 ok19202 (centerOK x19200 (by decide +kernel))
theorem ok19205 : complete 17 x19205 := fromValid x19205 (by decide +kernel)
theorem ok19207 : complete 17 x19207 := fromValid x19207 (by decide +kernel)
private theorem quick19206 : headOK 17 x19206 := by
  unfold x19206
  rw [headOK]
  apply words_ok 1245257 2075413730201994174784827358387280270478904747082799348837608338946571675548768216481981748502384700294770436625165835855585559828391893746382892083185546750447834842941833609162714785464537069642097452737655638937889108991764375859949244095734696272334999094871598820933498063757114498338845804817330771878754626052620288
  · decide
  · decide
  · decide +kernel
theorem ok19206 : complete 17 x19206 := fuse x19206 ok19205 ok19207 quick19206
theorem ok19203 : complete 17 x19203 := fuse x19203 ok19200 ok19206 (centerOK x19203 (by decide +kernel))
theorem ok19214 : complete 17 x19214 := fromValid x19214 (by decide +kernel)
private theorem quick19208 : headOK 17 x19208 := by
  unfold x19208
  rw [headOK]
  apply words_ok 327699 347772179597232255286402448392323023246236374755927257138064344744297448407040
  · decide
  · decide
  · decide +kernel
theorem ok19208 : complete 17 x19208 := fuse x19208 ok19203 ok19214 quick19208
theorem ok19197 : complete 17 x19197 := fuse x19197 ok19186 ok19208 (centerOK x19197 (by decide +kernel))
private theorem quick19175 : headOK 17 x19175 := by
  unfold x19175
  rw [headOK]
  apply words_ok 458777 153914086704727185997640766679493988802405828417726833142461741598253796134425693055217275628345437323753156509696
  · decide
  · decide
  · decide +kernel
theorem ok19175 : complete 17 x19175 := fuse x19175 ok19153 ok19197 quick19175
theorem ok19131 : complete 17 x19131 := fuse x19131 ok19087 ok19175 (centerOK x19131 (by decide +kernel))
theorem ok19221 : complete 17 x19221 := fromValid x19221 (by decide +kernel)
private theorem quick19223 : headOK 17 x19223 := by
  unfold x19223
  rw [headOK]
  apply words_ok 655397 1887096384604112144913799893724010952266652668338741972646909670744056013633129251625551709332468038277010529361255537708122051256961412660545399799704321622844945465344
  · decide
  · decide
  · decide +kernel
theorem ok19223 : complete 17 x19223 := fuse x19223 (by exact True.intro) (by exact True.intro) quick19223
theorem ok19224 : complete 17 x19224 := fuse x19224 ok19223 (by exact True.intro) (centerOK x19224 (by decide +kernel))
theorem ok19222 : complete 17 x19222 := fuse x19222 ok19221 ok19224 (centerOK x19222 (by decide +kernel))
theorem ok19227 : complete 17 x19227 := fromValid x19227 (by decide +kernel)
theorem ok19229 : complete 17 x19229 := fromValid x19229 (by decide +kernel)
private theorem quick19228 : headOK 17 x19228 := by
  unfold x19228
  rw [headOK]
  apply words_ok 852015 1465305537892762632302783722356718928287146735258970171899709218181446736197863426864807794354706993164760413648358712405761318593750637051775897882337255074241881809737050910933334453097619061568232301240294964264960
  · decide
  · decide
  · decide +kernel
theorem ok19228 : complete 17 x19228 := fuse x19228 ok19227 ok19229 quick19228
theorem ok19225 : complete 17 x19225 := fuse x19225 ok19222 ok19228 (centerOK x19225 (by decide +kernel))
theorem ok19236 : complete 17 x19236 := fromValid x19236 (by decide +kernel)
theorem ok19230 : complete 17 x19230 := fuse x19230 ok19225 ok19236 (centerOK x19230 (by decide +kernel))
theorem ok19243 : complete 17 x19243 := fromValid x19243 (by decide +kernel)
theorem ok19246 : complete 17 x19246 := fromValid x19246 (by decide +kernel)
private theorem quick19244 : headOK 17 x19244 := by
  unfold x19244
  rw [headOK]
  apply words_ok 262161 7067388259113537318500841778793176598864863793741908489185327878374424576
  · decide
  · decide
  · decide +kernel
theorem ok19244 : complete 17 x19244 := fuse x19244 ok19243 ok19246 quick19244
theorem ok19250 : complete 17 x19250 := fromValid x19250 (by decide +kernel)
theorem ok19247 : complete 17 x19247 := fuse x19247 ok19244 ok19250 (centerOK x19247 (by decide +kernel))
theorem ok19258 : complete 17 x19258 := fromValid x19258 (by decide +kernel)
theorem ok19252 : complete 17 x19252 := fuse x19252 ok19247 ok19258 (centerOK x19252 (by decide +kernel))
theorem ok19241 : complete 17 x19241 := fuse x19241 ok19230 ok19252 (centerOK x19241 (by decide +kernel))
theorem ok19266 : complete 17 x19266 := fromValid x19266 (by decide +kernel)
theorem ok19270 : complete 17 x19270 := fromValid x19270 (by decide +kernel)
private theorem quick19271 : headOK 17 x19271 := by
  unfold x19271
  rw [headOK]
  apply words_ok 262161 2528317953191360463565385778932089487490498529204446979813034426368
  · decide
  · decide
  · decide +kernel
theorem ok19271 : complete 17 x19271 := fuse x19271 ok19270 (by exact True.intro) quick19271
theorem ok19273 : complete 17 x19273 := fromValid x19273 (by decide +kernel)
theorem ok19272 : complete 17 x19272 := fuse x19272 ok19271 ok19273 (centerOK x19272 (by decide +kernel))
theorem ok19269 : complete 17 x19269 := fuse x19269 ok19266 ok19272 (centerOK x19269 (by decide +kernel))
theorem ok19280 : complete 17 x19280 := fromValid x19280 (by decide +kernel)
theorem ok19274 : complete 17 x19274 := fuse x19274 ok19269 ok19280 (centerOK x19274 (by decide +kernel))
theorem ok19286 : complete 17 x19286 := fromValid x19286 (by decide +kernel)
private theorem quick19287 : headOK 17 x19287 := by
  unfold x19287
  rw [headOK]
  apply words_ok 458775 110087933593165706614558449477641274642815929864081815086261492038983434182563358799914198816906194238636032
  · decide
  · decide
  · decide +kernel
theorem ok19287 : complete 17 x19287 := fuse x19287 ok19286 (by exact True.intro) quick19287
theorem ok19289 : complete 17 x19289 := fromValid x19289 (by decide +kernel)
private theorem quick19290 : headOK 17 x19290 := by
  unfold x19290
  rw [headOK]
  apply words_ok 720931 22113061082938718860790358872978138032717691432197553830017583644756133306304705153127750852339106487136645668198155491612015553728839852754759738909035692742431342596
  · decide
  · decide
  · decide +kernel
theorem ok19290 : complete 17 x19290 := fuse x19290 ok19289 (by exact True.intro) quick19290
theorem ok19288 : complete 17 x19288 := fuse x19288 ok19287 ok19290 (centerOK x19288 (by decide +kernel))
private theorem quick19292 : headOK 17 x19292 := by
  unfold x19292
  rw [headOK]
  apply words_ok 458781 21662806681082404922418633468644240582197426710403688814670850472624883337402190357639675050404358407051261272385409855627722753
  · decide
  · decide
  · decide +kernel
theorem ok19292 : complete 17 x19292 := fuse x19292 (by exact True.intro) (by exact True.intro) quick19292
theorem ok19293 : complete 17 x19293 := fuse x19293 ok19292 (by exact True.intro) (centerOK x19293 (by decide +kernel))
theorem ok19295 : complete 17 x19295 := fromValid x19295 (by decide +kernel)
private theorem quick19294 : headOK 17 x19294 := by
  unfold x19294
  rw [headOK]
  apply words_ok 458775 36731857516730484713380540851367028513662733138037597346981711410488201708528559108676901831432664707497984
  · decide
  · decide
  · decide +kernel
theorem ok19294 : complete 17 x19294 := fuse x19294 ok19293 ok19295 quick19294
theorem ok19291 : complete 17 x19291 := fuse x19291 ok19288 ok19294 (centerOK x19291 (by decide +kernel))
private theorem quick19297 : headOK 17 x19297 := by
  unfold x19297
  rw [headOK]
  apply words_ok 327699 1457950816924830311540305227172368539323223280178532733221900730554627644514858172419
  · decide
  · decide
  · decide +kernel
theorem ok19297 : complete 17 x19297 := fuse x19297 (by exact True.intro) (by exact True.intro) quick19297
theorem ok19298 : complete 17 x19298 := fuse x19298 ok19297 (by exact True.intro) (centerOK x19298 (by decide +kernel))
theorem ok19301 : complete 17 x19301 := fromValid x19301 (by decide +kernel)
theorem ok19299 : complete 17 x19299 := fuse x19299 ok19298 ok19301 (centerOK x19299 (by decide +kernel))
theorem ok19305 : complete 17 x19305 := fromValid x19305 (by decide +kernel)
theorem ok19302 : complete 17 x19302 := fuse x19302 ok19299 ok19305 (centerOK x19302 (by decide +kernel))
theorem ok19296 : complete 17 x19296 := fuse x19296 ok19291 ok19302 (centerOK x19296 (by decide +kernel))
theorem ok19285 : complete 17 x19285 := fuse x19285 ok19274 ok19296 (centerOK x19285 (by decide +kernel))
theorem ok19263 : complete 17 x19263 := fuse x19263 ok19241 ok19285 (centerOK x19263 (by decide +kernel))
theorem ok19313 : complete 17 x19313 := fromValid x19313 (by decide +kernel)
theorem ok19320 : complete 17 x19320 := fromValid x19320 (by decide +kernel)
theorem ok19323 : complete 17 x19323 := fromValid x19323 (by decide +kernel)
private theorem quick19321 : headOK 17 x19321 := by
  unfold x19321
  rw [headOK]
  apply words_ok 1245257 21224244973237339018631467139851132502870965239985491424665928386480324241191366391553989439295299748426941723405073914909408855262794364339340343188699789714384339178003239710367110745604816760759837300049908503007878790151432196451445034117327624425355237271395506717838425598184061728522556738690548680526011442619077558292971523
  · decide
  · decide
  · decide +kernel
theorem ok19321 : complete 17 x19321 := fuse x19321 ok19320 ok19323 quick19321
private theorem quick19325 : headOK 17 x19325 := by
  unfold x19325
  rw [headOK]
  apply words_ok 1507411 5785409098083266304111744407925241993809785371548246039773521464726824297159700724376854365310695738005100582090007633418383253726379791480227111980564040929618702396816401021735090800556346689559752530125866936421103037348200389912509117101998006344335590107064409172632288420967507009653506516462954537316767490027191901729705720218769139093439590884030952767488
  · decide
  · decide
  · decide +kernel
theorem ok19325 : complete 17 x19325 := fuse x19325 (by exact True.intro) (by exact True.intro) quick19325
theorem ok19326 : complete 17 x19326 := fuse x19326 ok19325 (by exact True.intro) (centerOK x19326 (by decide +kernel))
theorem ok19328 : complete 17 x19328 := fromValid x19328 (by decide +kernel)
private theorem quick19327 : headOK 17 x19327 := by
  unfold x19327
  rw [headOK]
  apply words_ok 262161 1771160656862192640945943257017349693741899893835554472805597487030075392
  · decide
  · decide
  · decide +kernel
theorem ok19327 : complete 17 x19327 := fuse x19327 ok19326 ok19328 quick19327
private theorem quick19324 : headOK 17 x19324 := by
  unfold x19324
  rw [headOK]
  apply words_ok 655397 576592286352713067676694076703063271952501092215525358354605387766377678142878142202674339613428494686080114835154554496372091889076697895711800821268055196663021568
  · decide
  · decide
  · decide +kernel
theorem ok19324 : complete 17 x19324 := fuse x19324 ok19321 ok19327 quick19324
theorem ok19318 : complete 17 x19318 := fuse x19318 ok19313 ok19324 (centerOK x19318 (by decide +kernel))
theorem ok19331 : complete 17 x19331 := fromValid x19331 (by decide +kernel)
private theorem quick19333 : headOK 17 x19333 := by
  unfold x19333
  rw [headOK]
  apply words_ok 852015 16761753259803940993548412340247617349968063440617521609082045272468220250380060489376548141029077433031317966712677393542549119920202033187954309175070549745510745111071389098576600459415930735296512
  · decide
  · decide
  · decide +kernel
theorem ok19333 : complete 17 x19333 := fuse x19333 (by exact True.intro) (by exact True.intro) quick19333
private theorem quick19334 : headOK 17 x19334 := by
  unfold x19334
  rw [headOK]
  apply words_ok 458775 7129626160597631495435335905049769049594053238703656558207968350271584100980799440936763392
  · decide
  · decide
  · decide +kernel
theorem ok19334 : complete 17 x19334 := fuse x19334 ok19333 (by exact True.intro) quick19334
private theorem quick19332 : headOK 17 x19332 := by
  unfold x19332
  rw [headOK]
  apply words_ok 655397 798528872051415822817262125359759132864934016676882338752298415760480068739110692390130251711146208347342909770702166391070341988352
  · decide
  · decide
  · decide +kernel
theorem ok19332 : complete 17 x19332 := fuse x19332 ok19331 ok19334 quick19332
theorem ok19337 : complete 17 x19337 := fromValid x19337 (by decide +kernel)
private theorem quick19339 : headOK 17 x19339 := by
  unfold x19339
  rw [headOK]
  apply words_ok 917559 6991919901971426075297554710851810596437394153336161499871971484115317343960553316046953139420760442140440654146657674731989613732228032191240606936309921127623994061167438667038006018184779084273390185346321959746371569618688902747686769673633797
  · decide
  · decide
  · decide +kernel
theorem ok19339 : complete 17 x19339 := fuse x19339 (by exact True.intro) (by exact True.intro) quick19339
theorem ok19338 : complete 17 x19338 := fuse x19338 ok19337 ok19339 (centerOK x19338 (by decide +kernel))
theorem ok19335 : complete 17 x19335 := fuse x19335 ok19332 ok19338 (centerOK x19335 (by decide +kernel))
theorem ok19341 : complete 17 x19341 := fromValid x19341 (by decide +kernel)
private theorem quick19342 : headOK 17 x19342 := by
  unfold x19342
  rw [headOK]
  apply words_ok 458781 3966338334623802506767605812552658591836044249425815352715527069956173843180564739968128595395982698833608894248480847953921
  · decide
  · decide
  · decide +kernel
theorem ok19342 : complete 17 x19342 := fuse x19342 ok19341 (by exact True.intro) quick19342
theorem ok19345 : complete 17 x19345 := fromValid x19345 (by decide +kernel)
theorem ok19343 : complete 17 x19343 := fuse x19343 ok19342 ok19345 (centerOK x19343 (by decide +kernel))
theorem ok19349 : complete 17 x19349 := fromValid x19349 (by decide +kernel)
theorem ok19346 : complete 17 x19346 := fuse x19346 ok19343 ok19349 (centerOK x19346 (by decide +kernel))
theorem ok19340 : complete 17 x19340 := fuse x19340 ok19335 ok19346 (centerOK x19340 (by decide +kernel))
private theorem quick19329 : headOK 17 x19329 := by
  unfold x19329
  rw [headOK]
  apply words_ok 852011 39226963335179422295824672327153705342690826245058030777435102231411573019236597095513502206705160479737598297069190620034924483212679866796944122430055573338305451077999011381078146795708927491379888128
  · decide
  · decide
  · decide +kernel
theorem ok19329 : complete 17 x19329 := fuse x19329 ok19318 ok19340 quick19329
theorem ok19352 : complete 17 x19352 := fromValid x19352 (by decide +kernel)
private theorem quick19353 : headOK 17 x19353 := by
  unfold x19353
  rw [headOK]
  apply words_ok 458777 526293786080309722007827598923690740135430967047020418884559361707566159454175888468541518256905192939687247873
  · decide
  · decide
  · decide +kernel
theorem ok19353 : complete 17 x19353 := fuse x19353 ok19352 (by exact True.intro) quick19353
private theorem quick19355 : headOK 17 x19355 := by
  unfold x19355
  rw [headOK]
  apply words_ok 458777 53815142468582599204979133665942520147253612475108711086570772075006232304077585217872319923671797858304
  · decide
  · decide
  · decide +kernel
theorem ok19355 : complete 17 x19355 := fuse x19355 (by exact True.intro) (by exact True.intro) quick19355
private theorem quick19356 : headOK 17 x19356 := by
  unfold x19356
  rw [headOK]
  apply words_ok 917557 2087312059173963511785129118397362021000328245554607075477744840183889499949389280833677075474464626008168185076972861761324015404323330257290693238223667995868545405899977983492882942339797699382402620059017163053880727091422244634625
  · decide
  · decide
  · decide +kernel
theorem ok19356 : complete 17 x19356 := fuse x19356 ok19355 (by exact True.intro) quick19356
private theorem quick19354 : headOK 17 x19354 := by
  unfold x19354
  rw [headOK]
  apply words_ok 655395 225192835850732451038960540341523754371087162136411212842004352088031422866730285779443142141765169325737022228306527195880719508660590430519210140147335078871040
  · decide
  · decide
  · decide +kernel
theorem ok19354 : complete 17 x19354 := fuse x19354 ok19353 ok19356 quick19354
theorem ok19359 : complete 17 x19359 := fromValid x19359 (by decide +kernel)
theorem ok19361 : complete 17 x19361 := fromValid x19361 (by decide +kernel)
private theorem quick19360 : headOK 17 x19360 := by
  unfold x19360
  rw [headOK]
  apply words_ok 262161 2949978395571339671242395765560268008540657836241123531328994672640
  · decide
  · decide
  · decide +kernel
theorem ok19360 : complete 17 x19360 := fuse x19360 ok19359 ok19361 quick19360
private theorem quick19357 : headOK 17 x19357 := by
  unfold x19357
  rw [headOK]
  apply words_ok 1638497 87756777653544394948697390993581560864812284587591443457021457625239436815772377388836434835823402196917913040117989804725257033711456949521763661192077550483629775846366373017793734275600001730158340433732573644704915850288010228417931983138847857939185497783300532108089849419404954673361003940433595729828211488772844913274348374670766155416869497837417890991692814029413651288365615207025468436505882182217896520822102647188951696146432
  · decide
  · decide
  · decide +kernel
theorem ok19357 : complete 17 x19357 := fuse x19357 ok19354 ok19360 quick19357
theorem ok19364 : complete 17 x19364 := fromValid x19364 (by decide +kernel)
theorem ok19367 : complete 17 x19367 := fromValid x19367 (by decide +kernel)
private theorem quick19365 : headOK 17 x19365 := by
  unfold x19365
  rw [headOK]
  apply words_ok 262161 100580747338110017551778357428499168263737255820241596973057
  · decide
  · decide
  · decide +kernel
theorem ok19365 : complete 17 x19365 := fuse x19365 ok19364 ok19367 quick19365
theorem ok19371 : complete 17 x19371 := fromValid x19371 (by decide +kernel)
theorem ok19368 : complete 17 x19368 := fuse x19368 ok19365 ok19371 (centerOK x19368 (by decide +kernel))
private theorem quick19362 : headOK 17 x19362 := by
  unfold x19362
  rw [headOK]
  apply words_ok 327699 579356440784974445370645087014107070280581272120935918862438644289673176809472
  · decide
  · decide
  · decide +kernel
theorem ok19362 : complete 17 x19362 := fuse x19362 ok19357 ok19368 quick19362
theorem ok19376 : complete 17 x19376 := fromValid x19376 (by decide +kernel)
theorem ok19382 : complete 17 x19382 := fromValid x19382 (by decide +kernel)
private theorem quick19379 : headOK 17 x19379 := by
  unfold x19379
  rw [headOK]
  apply words_ok 262161 1264982030175212154897027476817157070535936023089310628969061548032
  · decide
  · decide
  · decide +kernel
theorem ok19379 : complete 17 x19379 := fuse x19379 ok19376 ok19382 quick19379
theorem ok19387 : complete 17 x19387 := fromValid x19387 (by decide +kernel)
theorem ok19392 : complete 17 x19392 := fromValid x19392 (by decide +kernel)
theorem ok19394 : complete 17 x19394 := fromValid x19394 (by decide +kernel)
private theorem quick19393 : headOK 17 x19393 := by
  unfold x19393
  rw [headOK]
  apply words_ok 852011 1224074091203884166132466506977155056752228958769501164441570018419162348474030433301956021242607607660334218603408105850943141117199124023417987683645369375409472658279576902554563510273
  · decide
  · decide
  · decide +kernel
theorem ok19393 : complete 17 x19393 := fuse x19393 ok19392 ok19394 quick19393
private theorem quick19390 : headOK 17 x19390 := by
  unfold x19390
  rw [headOK]
  apply words_ok 852017 18895441369480254873109226402869814910833183121398574487453914191979765724401570480901157018427225354567470362244121236469972870087023724639543088553915629321650176
  · decide
  · decide
  · decide +kernel
theorem ok19390 : complete 17 x19390 := fuse x19390 ok19387 ok19393 quick19390
theorem ok19384 : complete 17 x19384 := fuse x19384 ok19379 ok19390 (centerOK x19384 (by decide +kernel))
theorem ok19373 : complete 17 x19373 := fuse x19373 ok19362 ok19384 (centerOK x19373 (by decide +kernel))
theorem ok19351 : complete 17 x19351 := fuse x19351 ok19329 ok19373 (centerOK x19351 (by decide +kernel))
theorem ok19307 : complete 17 x19307 := fuse x19307 ok19263 ok19351 (centerOK x19307 (by decide +kernel))
theorem ok19219 : complete 17 x19219 := fuse x19219 ok19131 ok19307 (centerOK x19219 (by decide +kernel))
#print axioms ok19219
end
end RectangleAudit.Double.Rapid.DB17
