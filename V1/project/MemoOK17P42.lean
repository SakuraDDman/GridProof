import MemoWords
import MemoDB17P42
namespace RectangleAudit.Double.Rapid.DB17
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem quick14812 : headOK 17 x14812 := by
  unfold x14812
  rw [headOK]
  apply words_ok 458781 1693054953894686440157792742350027031528542220702149267526517431381274962365117342133457334472726239506692459986944
  · decide
  · decide
  · decide +kernel
theorem ok14812 : complete 17 x14812 := fuse x14812 (by exact True.intro) (by exact True.intro) quick14812
private theorem quick14813 : headOK 17 x14813 := by
  unfold x14813
  rw [headOK]
  apply words_ok 852021 36387142788297866383199956239363727570216684839096529254536045342626287057023227902147812000119092354423704710269051189625165291260239048336996518908488419489182908335090359041263730863567826170319637431101483155682363119230910468
  · decide
  · decide
  · decide +kernel
theorem ok14813 : complete 17 x14813 := fuse x14813 ok14812 (by exact True.intro) quick14813
private theorem quick14815 : headOK 17 x14815 := by
  unfold x14815
  rw [headOK]
  apply words_ok 458775 356118570559793900583483213258729878963149914072865645930669909825120075140562944
  · decide
  · decide
  · decide +kernel
theorem ok14815 : complete 17 x14815 := fuse x14815 (by exact True.intro) (by exact True.intro) quick14815
private theorem quick14816 : headOK 17 x14816 := by
  unfold x14816
  rw [headOK]
  apply words_ok 720937 185626115850666684682977724811103793966759576123827946915037477935055820552477305798905340534100454134826390110713723784954787696059100564400909114058846208936453551939452929
  · decide
  · decide
  · decide +kernel
theorem ok14816 : complete 17 x14816 := fuse x14816 ok14815 (by exact True.intro) quick14816
private theorem quick14814 : headOK 17 x14814 := by
  unfold x14814
  rw [headOK]
  apply words_ok 1704039 269954991815155660894993232080820389650753295002033411703521458349991659855695835516342174262168110087803617967802083195430216206718608772817561148557450485258973161057462461912393011779287659779703685300811317145924773794603982302547568931528600051510754605006322490489055198696644253549634599457147219929345357480779477587450909200387574202518099861643038157226434203898368384118946290127680913606926266980855853481871282314911977919930423340712662143070009098245
  · decide
  · decide
  · decide +kernel
theorem ok14814 : complete 17 x14814 := fuse x14814 ok14813 ok14816 quick14814
theorem ok14819 : complete 17 x14819 := fromValid x14819 (by decide +kernel)
private theorem quick14821 : headOK 17 x14821 := by
  unfold x14821
  rw [headOK]
  apply words_ok 458777 307828173409331868845930000782371982852185463050534353623514127517366881426940472316106397519082991457390162870272
  · decide
  · decide
  · decide +kernel
theorem ok14821 : complete 17 x14821 := fuse x14821 (by exact True.intro) (by exact True.intro) quick14821
theorem ok14822 : complete 17 x14822 := fuse x14822 ok14821 (by exact True.intro) (centerOK x14822 (by decide +kernel))
private theorem quick14820 : headOK 17 x14820 := by
  unfold x14820
  rw [headOK]
  apply words_ok 458781 96281751643396145828775071351940116168477057183994036562838202818210044546912121705082326690855649280
  · decide
  · decide
  · decide +kernel
theorem ok14820 : complete 17 x14820 := fuse x14820 ok14819 ok14822 quick14820
private theorem quick14817 : headOK 17 x14817 := by
  unfold x14817
  rw [headOK]
  apply words_ok 524317 709803441694928604071323864435638222921512148349308051685221015135525443160823076273917169677657671819216385160797984830447994011648
  · decide
  · decide
  · decide +kernel
theorem ok14817 : complete 17 x14817 := fuse x14817 ok14814 ok14820 quick14817
private theorem quick14824 : headOK 17 x14824 := by
  unfold x14824
  rw [headOK]
  apply words_ok 327699 2915189049784696626743236004484992542230000366220003023435895294475272897956660903936
  · decide
  · decide
  · decide +kernel
theorem ok14824 : complete 17 x14824 := fuse x14824 (by exact True.intro) (by exact True.intro) quick14824
theorem ok14825 : complete 17 x14825 := fuse x14825 ok14824 (by exact True.intro) (centerOK x14825 (by decide +kernel))
theorem ok14828 : complete 17 x14828 := fromValid x14828 (by decide +kernel)
theorem ok14826 : complete 17 x14826 := fuse x14826 ok14825 ok14828 (centerOK x14826 (by decide +kernel))
theorem ok14830 : complete 17 x14830 := fromValid x14830 (by decide +kernel)
private theorem quick14831 : headOK 17 x14831 := by
  unfold x14831
  rw [headOK]
  apply words_ok 327699 339289850408249826799766990535755426596194619530447738775240466986658955264
  · decide
  · decide
  · decide +kernel
theorem ok14831 : complete 17 x14831 := fuse x14831 ok14830 (by exact True.intro) quick14831
theorem ok14833 : complete 17 x14833 := fromValid x14833 (by decide +kernel)
theorem ok14832 : complete 17 x14832 := fuse x14832 ok14831 ok14833 (centerOK x14832 (by decide +kernel))
theorem ok14829 : complete 17 x14829 := fuse x14829 ok14826 ok14832 (centerOK x14829 (by decide +kernel))
theorem ok14823 : complete 17 x14823 := fuse x14823 ok14817 ok14829 (centerOK x14823 (by decide +kernel))
private theorem quick14835 : headOK 17 x14835 := by
  unfold x14835
  rw [headOK]
  apply words_ok 655397 41556716701808124326183229605029678602652603452932412756977461235216175965206245882992696331653531122002203769617424230362058440570783902152028848128
  · decide
  · decide
  · decide +kernel
theorem ok14835 : complete 17 x14835 := fuse x14835 (by exact True.intro) (by exact True.intro) quick14835
theorem ok14836 : complete 17 x14836 := fuse x14836 ok14835 (by exact True.intro) (centerOK x14836 (by decide +kernel))
theorem ok14839 : complete 17 x14839 := fromValid x14839 (by decide +kernel)
theorem ok14837 : complete 17 x14837 := fuse x14837 ok14836 ok14839 (centerOK x14837 (by decide +kernel))
theorem ok14843 : complete 17 x14843 := fromValid x14843 (by decide +kernel)
theorem ok14840 : complete 17 x14840 := fuse x14840 ok14837 ok14843 (centerOK x14840 (by decide +kernel))
theorem ok14851 : complete 17 x14851 := fromValid x14851 (by decide +kernel)
theorem ok14845 : complete 17 x14845 := fuse x14845 ok14840 ok14851 (centerOK x14845 (by decide +kernel))
theorem ok14834 : complete 17 x14834 := fuse x14834 ok14823 ok14845 (centerOK x14834 (by decide +kernel))
theorem ok14859 : complete 17 x14859 := fromValid x14859 (by decide +kernel)
theorem ok14863 : complete 17 x14863 := fromValid x14863 (by decide +kernel)
private theorem quick14864 : headOK 17 x14864 := by
  unfold x14864
  rw [headOK]
  apply words_ok 917557 60672174894121860286614438358800966208803439396222452717204220741007825617939520355202816692935953861630623196338743863238194654157324387372035787659527859248787924752262215903665169388809755010222716447816294185566208
  · decide
  · decide
  · decide +kernel
theorem ok14864 : complete 17 x14864 := fuse x14864 ok14863 (by exact True.intro) quick14864
private theorem quick14866 : headOK 17 x14866 := by
  unfold x14866
  rw [headOK]
  apply words_ok 458775 220175867135046865114638805949000431125163054837954975462404447124345048846447056312056265123445736590016512
  · decide
  · decide
  · decide +kernel
theorem ok14866 : complete 17 x14866 := fuse x14866 (by exact True.intro) (by exact True.intro) quick14866
theorem ok14865 : complete 17 x14865 := fuse x14865 ok14864 ok14866 (centerOK x14865 (by decide +kernel))
private theorem quick14862 : headOK 17 x14862 := by
  unfold x14862
  rw [headOK]
  apply words_ok 327699 1186405746325541738322774801681499297179433383401443437717332901365105052778233859
  · decide
  · decide
  · decide +kernel
theorem ok14862 : complete 17 x14862 := fuse x14862 ok14859 ok14865 quick14862
theorem ok14870 : complete 17 x14870 := fromValid x14870 (by decide +kernel)
theorem ok14875 : complete 17 x14875 := fromValid x14875 (by decide +kernel)
private theorem quick14877 : headOK 17 x14877 := by
  unfold x14877
  rw [headOK]
  apply words_ok 524317 40347683204002073232722999107149836540080304328541814360676979837441581127704594687885133221530898708423594904580718592
  · decide
  · decide
  · decide +kernel
theorem ok14877 : complete 17 x14877 := fuse x14877 (by exact True.intro) (by exact True.intro) quick14877
private theorem quick14876 : headOK 17 x14876 := by
  unfold x14876
  rw [headOK]
  apply words_ok 655401 78852952592632072246806476344105134613343516385149074927587381348583377111345230101853115833014653027092635071462400106045395937561941550550382162087186291869497852775759720132640768
  · decide
  · decide
  · decide +kernel
theorem ok14876 : complete 17 x14876 := fuse x14876 ok14875 ok14877 quick14876
theorem ok14873 : complete 17 x14873 := fuse x14873 ok14870 ok14876 (centerOK x14873 (by decide +kernel))
theorem ok14867 : complete 17 x14867 := fuse x14867 ok14862 ok14873 (centerOK x14867 (by decide +kernel))
theorem ok14880 : complete 17 x14880 := fromValid x14880 (by decide +kernel)
private theorem quick14882 : headOK 17 x14882 := by
  unfold x14882
  rw [headOK]
  apply words_ok 1441875 7134154736963627892857793919844223327657006978859456885749981614796337503371483267273882580224508019953484060586056861090019186980678021798408404550296059648939124699451065690140883901457530682631274390273774573295515143308300121225520299019011120873067204522836271114624605284721386415872343882837890846211648371455298145409352327335587296865837092924001891520299662776555732992
  · decide
  · decide
  · decide +kernel
theorem ok14882 : complete 17 x14882 := fuse x14882 (by exact True.intro) (by exact True.intro) quick14882
private theorem quick14883 : headOK 17 x14883 := by
  unfold x14883
  rw [headOK]
  apply words_ok 720937 348241205274131194504091054679478238843872351513134300686224925141848195348550924159883535532381429775715278576802422299531630164885823685930315566981495098519615578432155942912
  · decide
  · decide
  · decide +kernel
theorem ok14883 : complete 17 x14883 := fuse x14883 ok14882 (by exact True.intro) quick14883
private theorem quick14881 : headOK 17 x14881 := by
  unfold x14881
  rw [headOK]
  apply words_ok 655391 6393347128213924812921503159302230012518817921610904002542878960166020367327927710475156839275314135544350665228151803755653587994370186366297309184
  · decide
  · decide
  · decide +kernel
theorem ok14881 : complete 17 x14881 := fuse x14881 ok14880 ok14883 quick14881
theorem ok14887 : complete 17 x14887 := fromValid x14887 (by decide +kernel)
private theorem quick14884 : headOK 17 x14884 := by
  unfold x14884
  rw [headOK]
  apply words_ok 327699 169617318218744180465804598378973498868154846743512366585299374095542190080
  · decide
  · decide
  · decide +kernel
theorem ok14884 : complete 17 x14884 := fuse x14884 ok14881 ok14887 quick14884
theorem ok14891 : complete 17 x14891 := fromValid x14891 (by decide +kernel)
private theorem quick14893 : headOK 17 x14893 := by
  unfold x14893
  rw [headOK]
  apply words_ok 524317 253928224880716559830510613505539272858907386070315778709911275714812484129848213044709767263413975590583406694401201231888386
  · decide
  · decide
  · decide +kernel
theorem ok14893 : complete 17 x14893 := fuse x14893 (by exact True.intro) (by exact True.intro) quick14893
private theorem quick14894 : headOK 17 x14894 := by
  unfold x14894
  rw [headOK]
  apply words_ok 458777 1539742167357801856181792704604643582531441384069282571816016589122271884743411295108212082171306813832116513669126
  · decide
  · decide
  · decide +kernel
theorem ok14894 : complete 17 x14894 := fuse x14894 ok14893 (by exact True.intro) quick14894
private theorem quick14892 : headOK 17 x14892 := by
  unfold x14892
  rw [headOK]
  apply words_ok 458781 107612778379067961148616496366383730535577781797943013812976821437453599955404069044999989294036370456580
  · decide
  · decide
  · decide +kernel
theorem ok14892 : complete 17 x14892 := fuse x14892 ok14891 ok14894 quick14892
private theorem quick14896 : headOK 17 x14896 := by
  unfold x14896
  rw [headOK]
  apply words_ok 655397 1267231598009743952493720228248683637547869552560539438346001204596546061983004680738884449174199342931011425054045448460876809604109824229169592585495894075786723328
  · decide
  · decide
  · decide +kernel
theorem ok14896 : complete 17 x14896 := fuse x14896 (by exact True.intro) (by exact True.intro) quick14896
theorem ok14897 : complete 17 x14897 := fuse x14897 ok14896 (by exact True.intro) (centerOK x14897 (by decide +kernel))
theorem ok14899 : complete 17 x14899 := fromValid x14899 (by decide +kernel)
theorem ok14898 : complete 17 x14898 := fuse x14898 ok14897 ok14899 (centerOK x14898 (by decide +kernel))
theorem ok14895 : complete 17 x14895 := fuse x14895 ok14892 ok14898 (centerOK x14895 (by decide +kernel))
theorem ok14889 : complete 17 x14889 := fuse x14889 ok14884 ok14895 (centerOK x14889 (by decide +kernel))
private theorem quick14878 : headOK 17 x14878 := by
  unfold x14878
  rw [headOK]
  apply words_ok 2818217 857527318256193083281985065364353721851087031588411445470847458258377932400297303988200701039865538633155556950661712996545442454525130589889213401756252437450574092987971560293828311208860211975098958871956147490175425713815489861879204810770955852913262989702803194095424627272967707602937532677484392077278670029517307001775016495566247845624889929152394398629274118385051757664565168933458663699503594571985190818352153776897965735615909093920086575936705203819437958749086019680901275776335084317960069254860605510230474111704651853085532153278126641324341358582852718445647042268718111580106773264821795816156083841154970622223517663793741758068315205838468272981454492630844982922288857915435618854863222382626382158402962980448389094263485593476306829312
  · decide
  · decide
  · decide +kernel
theorem ok14878 : complete 17 x14878 := fuse x14878 ok14867 ok14889 quick14878
theorem ok14856 : complete 17 x14856 := fuse x14856 ok14834 ok14878 (centerOK x14856 (by decide +kernel))
private theorem quick14901 : headOK 17 x14901 := by
  unfold x14901
  rw [headOK]
  apply words_ok 458777 75263450582330186734187360393738472437388082282388519791046244730317961709009285471721007590993942322035556352
  · decide
  · decide
  · decide +kernel
theorem ok14901 : complete 17 x14901 := fuse x14901 (by exact True.intro) (by exact True.intro) quick14901
theorem ok14902 : complete 17 x14902 := fuse x14902 ok14901 (by exact True.intro) (centerOK x14902 (by decide +kernel))
private theorem quick14904 : headOK 17 x14904 := by
  unfold x14904
  rw [headOK]
  apply words_ok 458777 52494017394792286184940574713111385646467851265564440631381214975814357751823649188712470809883443200
  · decide
  · decide
  · decide +kernel
theorem ok14904 : complete 17 x14904 := fuse x14904 (by exact True.intro) (by exact True.intro) quick14904
theorem ok14905 : complete 17 x14905 := fuse x14905 ok14904 (by exact True.intro) (centerOK x14905 (by decide +kernel))
private theorem quick14903 : headOK 17 x14903 := by
  unfold x14903
  rw [headOK]
  apply words_ok 458777 330263853196587692464244393864017336541472346810371962656396759388097341610331836027891661840462267021262848
  · decide
  · decide
  · decide +kernel
theorem ok14903 : complete 17 x14903 := fuse x14903 ok14902 ok14905 quick14903
theorem ok14909 : complete 17 x14909 := fromValid x14909 (by decide +kernel)
theorem ok14906 : complete 17 x14906 := fuse x14906 ok14903 ok14909 (centerOK x14906 (by decide +kernel))
theorem ok14912 : complete 17 x14912 := fromValid x14912 (by decide +kernel)
private theorem quick14913 : headOK 17 x14913 := by
  unfold x14913
  rw [headOK]
  apply words_ok 1441875 108488163712738854728759678142251748289047946279316650552339746346160698939872023933433169617221932315378747420787184498967801663925761555854464192720624997906540382986006093128044040990748278797028085846757326269624932775078156568996914167855932206092816154332405473707228280549307807162563354913059359357593805481791037345649518249676522603905309200265176556714852352
  · decide
  · decide
  · decide +kernel
theorem ok14913 : complete 17 x14913 := fuse x14913 ok14912 (by exact True.intro) quick14913
theorem ok14916 : complete 17 x14916 := fromValid x14916 (by decide +kernel)
theorem ok14914 : complete 17 x14914 := fuse x14914 ok14913 ok14916 (centerOK x14914 (by decide +kernel))
private theorem quick14918 : headOK 17 x14918 := by
  unfold x14918
  rw [headOK]
  apply words_ok 524319 8190018745709524462056894972799482027862224144826967700702611998896475129043866975735349350313689220590340200028372217296773117690146455552
  · decide
  · decide
  · decide +kernel
theorem ok14918 : complete 17 x14918 := fuse x14918 (by exact True.intro) (by exact True.intro) quick14918
theorem ok14919 : complete 17 x14919 := fuse x14919 ok14918 (by exact True.intro) (centerOK x14919 (by decide +kernel))
private theorem quick14921 : headOK 17 x14921 := by
  unfold x14921
  rw [headOK]
  apply words_ok 524317 84615164005159044785696645009858766589990761681823859338509234650159748583535242630197828859711983683427046045188194683584512
  · decide
  · decide
  · decide +kernel
theorem ok14921 : complete 17 x14921 := fuse x14921 (by exact True.intro) (by exact True.intro) quick14921
private theorem quick14920 : headOK 17 x14920 := by
  unfold x14920
  rw [headOK]
  apply words_ok 1048637 12745609160409729141146282713031877602090427199989837878807523217077920532242900989456949515836299600041641722409623372433208851355074803409332389678345536608441588502190809292001412083827269878384181338257719454527448635119532244566239417654250945544373379550846144106542989312
  · decide
  · decide
  · decide +kernel
theorem ok14920 : complete 17 x14920 := fuse x14920 ok14919 ok14921 quick14920
theorem ok14917 : complete 17 x14917 := fuse x14917 ok14914 ok14920 (centerOK x14917 (by decide +kernel))
private theorem quick14911 : headOK 17 x14911 := by
  unfold x14911
  rw [headOK]
  apply words_ok 458777 462268627220361992913078969516027054416970389771759563211500500337458986027416418605639760458001392659111828520961
  · decide
  · decide
  · decide +kernel
theorem ok14911 : complete 17 x14911 := fuse x14911 ok14906 ok14917 quick14911
theorem ok14928 : complete 17 x14928 := fromValid x14928 (by decide +kernel)
theorem ok14939 : complete 17 x14939 := fromValid x14939 (by decide +kernel)
theorem ok14933 : complete 17 x14933 := fuse x14933 ok14928 ok14939 (centerOK x14933 (by decide +kernel))
theorem ok14922 : complete 17 x14922 := fuse x14922 ok14911 ok14933 (centerOK x14922 (by decide +kernel))
private theorem quick14945 : headOK 17 x14945 := by
  unfold x14945
  rw [headOK]
  apply words_ok 720939 546009921451879173840916384660499649630681969872299047704127054856858735950516434067843490658914235559408391579776804989656651823818573780813502984578581219152301901575672714524301983745
  · decide
  · decide
  · decide +kernel
theorem ok14945 : complete 17 x14945 := fuse x14945 (by exact True.intro) (by exact True.intro) quick14945
private theorem quick14946 : headOK 17 x14946 := by
  unfold x14946
  rw [headOK]
  apply words_ok 458781 7932671625482983554382762267639389874755558562046465460378860271566625504186929763483110382194065417997250662756574610587648
  · decide
  · decide
  · decide +kernel
theorem ok14946 : complete 17 x14946 := fuse x14946 ok14945 (by exact True.intro) quick14946
theorem ok14949 : complete 17 x14949 := fromValid x14949 (by decide +kernel)
theorem ok14947 : complete 17 x14947 := fuse x14947 ok14946 ok14949 (centerOK x14947 (by decide +kernel))
theorem ok14951 : complete 17 x14951 := fromValid x14951 (by decide +kernel)
private theorem quick14952 : headOK 17 x14952 := by
  unfold x14952
  rw [headOK]
  apply words_ok 458777 616107377082489911098867879586714479087699636490172774232473791662857089154321106911153469392112331911625961373696
  · decide
  · decide
  · decide +kernel
theorem ok14952 : complete 17 x14952 := fuse x14952 ok14951 (by exact True.intro) quick14952
theorem ok14954 : complete 17 x14954 := fromValid x14954 (by decide +kernel)
theorem ok14953 : complete 17 x14953 := fuse x14953 ok14952 ok14954 (centerOK x14953 (by decide +kernel))
theorem ok14950 : complete 17 x14950 := fuse x14950 ok14947 ok14953 (centerOK x14950 (by decide +kernel))
theorem ok14958 : complete 17 x14958 := fromValid x14958 (by decide +kernel)
theorem ok14963 : complete 17 x14963 := fromValid x14963 (by decide +kernel)
theorem ok14965 : complete 17 x14965 := fromValid x14965 (by decide +kernel)
private theorem quick14964 : headOK 17 x14964 := by
  unfold x14964
  rw [headOK]
  apply words_ok 720931 12601352526578061188718417779795748819469786476717113759298600091376019052973321049815280939280608141653292485380488983215460877604798678876348941480960037996199936
  · decide
  · decide
  · decide +kernel
theorem ok14964 : complete 17 x14964 := fuse x14964 ok14963 ok14965 quick14964
theorem ok14961 : complete 17 x14961 := fuse x14961 ok14958 ok14964 (centerOK x14961 (by decide +kernel))
theorem ok14955 : complete 17 x14955 := fuse x14955 ok14950 ok14961 (centerOK x14955 (by decide +kernel))
theorem ok14972 : complete 17 x14972 := fromValid x14972 (by decide +kernel)
theorem ok14980 : complete 17 x14980 := fromValid x14980 (by decide +kernel)
private theorem quick14984 : headOK 17 x14984 := by
  unfold x14984
  rw [headOK]
  apply words_ok 458777 499266142444380801782059444784219535398740703201445193535172809049463153876597487960067
  · decide
  · decide
  · decide +kernel
theorem ok14984 : complete 17 x14984 := fuse x14984 (by exact True.intro) (by exact True.intro) quick14984
theorem ok14985 : complete 17 x14985 := fuse x14985 ok14984 (by exact True.intro) (centerOK x14985 (by decide +kernel))
private theorem quick14987 : headOK 17 x14987 := by
  unfold x14987
  rw [headOK]
  apply words_ok 458777 601557200879230856773326014100288888214049725202999475488714320071851959406317217751243834984428377180462972928
  · decide
  · decide
  · decide +kernel
theorem ok14987 : complete 17 x14987 := fuse x14987 (by exact True.intro) (by exact True.intro) quick14987
theorem ok14986 : complete 17 x14986 := fuse x14986 ok14985 ok14987 (centerOK x14986 (by decide +kernel))
theorem ok14983 : complete 17 x14983 := fuse x14983 ok14980 ok14986 (centerOK x14983 (by decide +kernel))
theorem ok14977 : complete 17 x14977 := fuse x14977 ok14972 ok14983 (centerOK x14977 (by decide +kernel))
theorem ok14966 : complete 17 x14966 := fuse x14966 ok14955 ok14977 (centerOK x14966 (by decide +kernel))
theorem ok14944 : complete 17 x14944 := fuse x14944 ok14922 ok14966 (centerOK x14944 (by decide +kernel))
theorem ok14900 : complete 17 x14900 := fuse x14900 ok14856 ok14944 (centerOK x14900 (by decide +kernel))
private theorem quick14989 : headOK 17 x14989 := by
  unfold x14989
  rw [headOK]
  apply words_ok 458777 3979071677072618621054761478070555859976400859356977130057976949416318259942028128288768
  · decide
  · decide
  · decide +kernel
theorem ok14989 : complete 17 x14989 := fuse x14989 (by exact True.intro) (by exact True.intro) quick14989
theorem ok14990 : complete 17 x14990 := fuse x14990 ok14989 (by exact True.intro) (centerOK x14990 (by decide +kernel))
theorem ok14992 : complete 17 x14992 := fromValid x14992 (by decide +kernel)
private theorem quick14993 : headOK 17 x14993 := by
  unfold x14993
  rw [headOK]
  apply words_ok 458777 71680580752593959376933481045426242743078795427307697019280023738124183162088958316407762105389331578880
  · decide
  · decide
  · decide +kernel
theorem ok14993 : complete 17 x14993 := fuse x14993 ok14992 (by exact True.intro) quick14993
private theorem quick14991 : headOK 17 x14991 := by
  unfold x14991
  rw [headOK]
  apply words_ok 655397 1497632165780998285882855335158682251242402602064137213608163971376793911793714377176783570048127488659437904704605074520786512082072949912600128436492935099544764416
  · decide
  · decide
  · decide +kernel
theorem ok14991 : complete 17 x14991 := fuse x14991 ok14990 ok14993 quick14991
theorem ok14995 : complete 17 x14995 := fromValid x14995 (by decide +kernel)
private theorem quick14996 : headOK 17 x14996 := by
  unfold x14996
  rw [headOK]
  apply words_ok 458777 521177479786835020389988292397346217433225826345269991290545667701509267128320
  · decide
  · decide
  · decide +kernel
theorem ok14996 : complete 17 x14996 := fuse x14996 ok14995 (by exact True.intro) quick14996
theorem ok14998 : complete 17 x14998 := fromValid x14998 (by decide +kernel)
theorem ok14997 : complete 17 x14997 := fuse x14997 ok14996 ok14998 (centerOK x14997 (by decide +kernel))
theorem ok14994 : complete 17 x14994 := fuse x14994 ok14991 ok14997 (centerOK x14994 (by decide +kernel))
theorem ok15001 : complete 17 x15001 := fromValid x15001 (by decide +kernel)
theorem ok15003 : complete 17 x15003 := fromValid x15003 (by decide +kernel)
private theorem quick15004 : headOK 17 x15004 := by
  unfold x15004
  rw [headOK]
  apply words_ok 524317 1242416214822699101452540017649115725716174478580050389539392775306147172529905127459064458988630105451301358211625932442198127935492
  · decide
  · decide
  · decide +kernel
theorem ok15004 : complete 17 x15004 := fuse x15004 ok15003 (by exact True.intro) quick15004
theorem ok15002 : complete 17 x15002 := fuse x15002 ok15001 ok15004 (centerOK x15002 (by decide +kernel))
theorem ok15008 : complete 17 x15008 := fromValid x15008 (by decide +kernel)
theorem ok15005 : complete 17 x15005 := fuse x15005 ok15002 ok15008 (centerOK x15005 (by decide +kernel))
theorem ok14999 : complete 17 x14999 := fuse x14999 ok14994 ok15005 (centerOK x14999 (by decide +kernel))
theorem ok15013 : complete 17 x15013 := fromValid x15013 (by decide +kernel)
theorem ok15017 : complete 17 x15017 := fromValid x15017 (by decide +kernel)
private theorem quick15018 : headOK 17 x15018 := by
  unfold x15018
  rw [headOK]
  apply words_ok 524317 1230328532706389633726930338084002256712882877716646438505018854544260218524903279260913517365035011
  · decide
  · decide
  · decide +kernel
theorem ok15018 : complete 17 x15018 := fuse x15018 ok15017 (by exact True.intro) quick15018
theorem ok15020 : complete 17 x15020 := fromValid x15020 (by decide +kernel)
theorem ok15019 : complete 17 x15019 := fuse x15019 ok15018 ok15020 (centerOK x15019 (by decide +kernel))
theorem ok15016 : complete 17 x15016 := fuse x15016 ok15013 ok15019 (centerOK x15016 (by decide +kernel))
theorem ok15023 : complete 17 x15023 := fromValid x15023 (by decide +kernel)
private theorem quick15025 : headOK 17 x15025 := by
  unfold x15025
  rw [headOK]
  apply words_ok 262161 2527700888982293163879086487829077860898594431279590463910677905410
  · decide
  · decide
  · decide +kernel
theorem ok15025 : complete 17 x15025 := fuse x15025 (by exact True.intro) (by exact True.intro) quick15025
theorem ok15026 : complete 17 x15026 := fuse x15026 ok15025 (by exact True.intro) (centerOK x15026 (by decide +kernel))
theorem ok15024 : complete 17 x15024 := fuse x15024 ok15023 ok15026 (centerOK x15024 (by decide +kernel))
theorem ok15030 : complete 17 x15030 := fromValid x15030 (by decide +kernel)
theorem ok15027 : complete 17 x15027 := fuse x15027 ok15024 ok15030 (centerOK x15027 (by decide +kernel))
theorem ok15021 : complete 17 x15021 := fuse x15021 ok15016 ok15027 (centerOK x15021 (by decide +kernel))
theorem ok15010 : complete 17 x15010 := fuse x15010 ok14999 ok15021 (centerOK x15010 (by decide +kernel))
theorem ok15034 : complete 17 x15034 := fromValid x15034 (by decide +kernel)
theorem ok15037 : complete 17 x15037 := fromValid x15037 (by decide +kernel)
private theorem quick15035 : headOK 17 x15035 := by
  unfold x15035
  rw [headOK]
  apply words_ok 458781 8392312103782452916381737309019974766099689077010568093266578432161828258744900307626185293102404757265994220953982205952
  · decide
  · decide
  · decide +kernel
theorem ok15035 : complete 17 x15035 := fuse x15035 ok15034 ok15037 quick15035
theorem ok15039 : complete 17 x15039 := fromValid x15039 (by decide +kernel)
private theorem quick15040 : headOK 17 x15040 := by
  unfold x15040
  rw [headOK]
  apply words_ok 720931 25557082905560386264955217492039070506684145126304142495321555261729873440873819977994967238031574151246262995805039452387594242883587
  · decide
  · decide
  · decide +kernel
theorem ok15040 : complete 17 x15040 := fuse x15040 ok15039 (by exact True.intro) quick15040
theorem ok15042 : complete 17 x15042 := fromValid x15042 (by decide +kernel)
theorem ok15041 : complete 17 x15041 := fuse x15041 ok15040 ok15042 (centerOK x15041 (by decide +kernel))
theorem ok15038 : complete 17 x15038 := fuse x15038 ok15035 ok15041 (centerOK x15038 (by decide +kernel))
theorem ok15046 : complete 17 x15046 := fromValid x15046 (by decide +kernel)
theorem ok15050 : complete 17 x15050 := fromValid x15050 (by decide +kernel)
private theorem quick15051 : headOK 17 x15051 := by
  unfold x15051
  rw [headOK]
  apply words_ok 1048631 127635133775073580584953253763698910678884083149973004393020734631195361935767731114012196476883355141866848099779777907765726342836612295662671584557891434688254808018910055030236522639096608725682346247419491383533201614022647036717907059466577408637796352
  · decide
  · decide
  · decide +kernel
theorem ok15051 : complete 17 x15051 := fuse x15051 ok15050 (by exact True.intro) quick15051
theorem ok15053 : complete 17 x15053 := fromValid x15053 (by decide +kernel)
theorem ok15052 : complete 17 x15052 := fuse x15052 ok15051 ok15053 (centerOK x15052 (by decide +kernel))
private theorem quick15049 : headOK 17 x15049 := by
  unfold x15049
  rw [headOK]
  apply words_ok 327699 1457001900753475277821987277259609198636434942845791776776437441211331772159509921795
  · decide
  · decide
  · decide +kernel
theorem ok15049 : complete 17 x15049 := fuse x15049 ok15046 ok15052 quick15049
theorem ok15043 : complete 17 x15043 := fuse x15043 ok15038 ok15049 (centerOK x15043 (by decide +kernel))
theorem ok15060 : complete 17 x15060 := fromValid x15060 (by decide +kernel)
theorem ok15071 : complete 17 x15071 := fromValid x15071 (by decide +kernel)
theorem ok15065 : complete 17 x15065 := fuse x15065 ok15060 ok15071 (centerOK x15065 (by decide +kernel))
theorem ok15054 : complete 17 x15054 := fuse x15054 ok15043 ok15065 (centerOK x15054 (by decide +kernel))
theorem ok15032 : complete 17 x15032 := fuse x15032 ok15010 ok15054 (centerOK x15032 (by decide +kernel))
private theorem quick15077 : headOK 17 x15077 := by
  unfold x15077
  rw [headOK]
  apply words_ok 327699 474284397516047189111092591939170649945320280441748709467078640069792864061620224
  · decide
  · decide
  · decide +kernel
theorem ok15077 : complete 17 x15077 := fuse x15077 (by exact True.intro) (by exact True.intro) quick15077
theorem ok15078 : complete 17 x15078 := fuse x15078 ok15077 (by exact True.intro) (centerOK x15078 (by decide +kernel))
theorem ok15081 : complete 17 x15081 := fromValid x15081 (by decide +kernel)
theorem ok15079 : complete 17 x15079 := fuse x15079 ok15078 ok15081 (centerOK x15079 (by decide +kernel))
theorem ok15085 : complete 17 x15085 := fromValid x15085 (by decide +kernel)
theorem ok15082 : complete 17 x15082 := fuse x15082 ok15079 ok15085 (centerOK x15082 (by decide +kernel))
theorem ok15093 : complete 17 x15093 := fromValid x15093 (by decide +kernel)
theorem ok15087 : complete 17 x15087 := fuse x15087 ok15082 ok15093 (centerOK x15087 (by decide +kernel))
theorem ok15104 : complete 17 x15104 := fromValid x15104 (by decide +kernel)
theorem ok15111 : complete 17 x15111 := fromValid x15111 (by decide +kernel)
theorem ok15113 : complete 17 x15113 := fromValid x15113 (by decide +kernel)
private theorem quick15114 : headOK 17 x15114 := by
  unfold x15114
  rw [headOK]
  apply words_ok 458781 27092726217212268018428511919177838835190043154071379599235808531486702833635694520039472732662398329400370977396944632105074688
  · decide
  · decide
  · decide +kernel
theorem ok15114 : complete 17 x15114 := fuse x15114 ok15113 (by exact True.intro) quick15114
theorem ok15112 : complete 17 x15112 := fuse x15112 ok15111 ok15114 (centerOK x15112 (by decide +kernel))
private theorem quick15116 : headOK 17 x15116 := by
  unfold x15116
  rw [headOK]
  apply words_ok 720937 3535653157863918248368651816421186247370753256954291150659701272616062952950550922369008771874957911967693943758968495048126787323800744776590165013550532504244092673134935691542650683392
  · decide
  · decide
  · decide +kernel
theorem ok15116 : complete 17 x15116 := fuse x15116 (by exact True.intro) (by exact True.intro) quick15116
theorem ok15117 : complete 17 x15117 := fuse x15117 ok15116 (by exact True.intro) (centerOK x15117 (by decide +kernel))
theorem ok15119 : complete 17 x15119 := fromValid x15119 (by decide +kernel)
theorem ok15118 : complete 17 x15118 := fuse x15118 ok15117 ok15119 (centerOK x15118 (by decide +kernel))
private theorem quick15115 : headOK 17 x15115 := by
  unfold x15115
  rw [headOK]
  apply words_ok 262161 1234329432485735042656147604300843771889932468392630353521541120
  · decide
  · decide
  · decide +kernel
theorem ok15115 : complete 17 x15115 := fuse x15115 ok15112 ok15118 quick15115
theorem ok15109 : complete 17 x15109 := fuse x15109 ok15104 ok15115 (centerOK x15109 (by decide +kernel))
theorem ok15098 : complete 17 x15098 := fuse x15098 ok15087 ok15109 (centerOK x15098 (by decide +kernel))
theorem ok15123 : complete 17 x15123 := fromValid x15123 (by decide +kernel)
theorem ok15128 : complete 17 x15128 := fromValid x15128 (by decide +kernel)
private theorem quick15130 : headOK 17 x15130 := by
  unfold x15130
  rw [headOK]
  apply words_ok 655397 44753394076640844398652208261716107556716164935294715307056108808484645884014019954882079079183178518221076341854246964142508156609791128453148311552
  · decide
  · decide
  · decide +kernel
theorem ok15130 : complete 17 x15130 := fuse x15130 (by exact True.intro) (by exact True.intro) quick15130
theorem ok15129 : complete 17 x15129 := fuse x15129 ok15128 ok15130 (centerOK x15129 (by decide +kernel))
private theorem quick15126 : headOK 17 x15126 := by
  unfold x15126
  rw [headOK]
  apply words_ok 327699 1897948417384380136893282776450085800399855334323369469436257029077494756599136258
  · decide
  · decide
  · decide +kernel
theorem ok15126 : complete 17 x15126 := fuse x15126 ok15123 ok15129 quick15126
theorem ok15137 : complete 17 x15137 := fromValid x15137 (by decide +kernel)
private theorem quick15131 : headOK 17 x15131 := by
  unfold x15131
  rw [headOK]
  apply words_ok 524317 24049076620978706251399619732495946074491833645392619988610603051460383692448516569822809585692842053158209323008
  · decide
  · decide
  · decide +kernel
theorem ok15131 : complete 17 x15131 := fuse x15131 ok15126 ok15137 quick15131
theorem ok15143 : complete 17 x15143 := fromValid x15143 (by decide +kernel)
private theorem quick15144 : headOK 17 x15144 := by
  unfold x15144
  rw [headOK]
  apply words_ok 524317 1230595563742097239696622750908165435262045336442338060685831317236397524157385238971209833722740736
  · decide
  · decide
  · decide +kernel
theorem ok15144 : complete 17 x15144 := fuse x15144 ok15143 (by exact True.intro) quick15144
theorem ok15146 : complete 17 x15146 := fromValid x15146 (by decide +kernel)
private theorem quick15147 : headOK 17 x15147 := by
  unfold x15147
  rw [headOK]
  apply words_ok 524319 1488929659592472937576771635043823398712563056928756452994006655759310104430375947661727088521279020868556439509011107776860715009213202432
  · decide
  · decide
  · decide +kernel
theorem ok15147 : complete 17 x15147 := fuse x15147 ok15146 (by exact True.intro) quick15147
theorem ok15145 : complete 17 x15145 := fuse x15145 ok15144 ok15147 (centerOK x15145 (by decide +kernel))
theorem ok15150 : complete 17 x15150 := fromValid x15150 (by decide +kernel)
private theorem quick15152 : headOK 17 x15152 := by
  unfold x15152
  rw [headOK]
  apply words_ok 327699 2914714764934978105032028444749675144595734645970756398915919485575518319709456957440
  · decide
  · decide
  · decide +kernel
theorem ok15152 : complete 17 x15152 := fuse x15152 (by exact True.intro) (by exact True.intro) quick15152
theorem ok15151 : complete 17 x15151 := fuse x15151 ok15150 ok15152 (centerOK x15151 (by decide +kernel))
theorem ok15148 : complete 17 x15148 := fuse x15148 ok15145 ok15151 (centerOK x15148 (by decide +kernel))
theorem ok15156 : complete 17 x15156 := fromValid x15156 (by decide +kernel)
theorem ok15160 : complete 17 x15160 := fromValid x15160 (by decide +kernel)
private theorem quick15161 : headOK 17 x15161 := by
  unfold x15161
  rw [headOK]
  apply words_ok 458777 1385301933704642172469977466899771181619710605568888962726000571669879828849045510027190343043481880364316421521408
  · decide
  · decide
  · decide +kernel
theorem ok15161 : complete 17 x15161 := fuse x15161 ok15160 (by exact True.intro) quick15161
private theorem quick15163 : headOK 17 x15163 := by
  unfold x15163
  rw [headOK]
  apply words_ok 524319 4467150799607445877257419587641506475123454259444252897278710882691431610035011780305328207365131475173857587948268643178370982778136166401
  · decide
  · decide
  · decide +kernel
theorem ok15163 : complete 17 x15163 := fuse x15163 (by exact True.intro) (by exact True.intro) quick15163
theorem ok15162 : complete 17 x15162 := fuse x15162 ok15161 ok15163 (centerOK x15162 (by decide +kernel))
theorem ok15159 : complete 17 x15159 := fuse x15159 ok15156 ok15162 (centerOK x15159 (by decide +kernel))
theorem ok15153 : complete 17 x15153 := fuse x15153 ok15148 ok15159 (centerOK x15153 (by decide +kernel))
theorem ok15142 : complete 17 x15142 := fuse x15142 ok15131 ok15153 (centerOK x15142 (by decide +kernel))
theorem ok15120 : complete 17 x15120 := fuse x15120 ok15098 ok15142 (centerOK x15120 (by decide +kernel))
theorem ok15076 : complete 17 x15076 := fuse x15076 ok15032 ok15120 (centerOK x15076 (by decide +kernel))
theorem ok14988 : complete 17 x14988 := fuse x14988 ok14900 ok15076 (centerOK x14988 (by decide +kernel))
#print axioms ok14988
end
end RectangleAudit.Double.Rapid.DB17
