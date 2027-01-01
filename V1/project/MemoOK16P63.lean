import MemoWords
import MemoDB16P63
namespace RectangleAudit.Double.Rapid.DB16
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok25773 : complete 16 x25773 := fromValid x25773 (by decide +kernel)
private theorem quick25775 : headOK 16 x25775 := by
  unfold x25775
  rw [headOK]
  apply words_ok 458781 8125699968371736661444103623524778373031793547779513279829408865381931944200025274227147572232162691027730007858264315034402820
  · decide
  · decide
  · decide +kernel
theorem ok25775 : complete 16 x25775 := fuse x25775 (by exact True.intro) (by exact True.intro) quick25775
private theorem quick25774 : headOK 16 x25774 := by
  unfold x25774
  rw [headOK]
  apply words_ok 327699 3886998358803210493436985354518757100602645946091930267574664148151425857780029915138
  · decide
  · decide
  · decide +kernel
theorem ok25774 : complete 16 x25774 := fuse x25774 ok25773 ok25775 quick25774
theorem ok25778 : complete 16 x25778 := fromValid x25778 (by decide +kernel)
theorem ok25776 : complete 16 x25776 := fuse x25776 ok25774 ok25778 (centerOK x25776 (by decide +kernel))
private theorem quick25780 : headOK 16 x25780 := by
  unfold x25780
  rw [headOK]
  apply words_ok 458777 463225034130704557056537557746403658820547871909578801641158380557090980626432
  · decide
  · decide
  · decide +kernel
theorem ok25780 : complete 16 x25780 := fuse x25780 (by exact True.intro) (by exact True.intro) quick25780
theorem ok25781 : complete 16 x25781 := fuse x25781 ok25780 (by exact True.intro) (centerOK x25781 (by decide +kernel))
private theorem quick25783 : headOK 16 x25783 := by
  unfold x25783
  rw [headOK]
  apply words_ok 458777 1385602840794749399607788808418407366881070125698553774292727630397595635005970468482801211535623883516302038401024
  · decide
  · decide
  · decide +kernel
theorem ok25783 : complete 16 x25783 := fuse x25783 (by exact True.intro) (by exact True.intro) quick25783
theorem ok25784 : complete 16 x25784 := fuse x25784 ok25783 (by exact True.intro) (centerOK x25784 (by decide +kernel))
private theorem quick25782 : headOK 16 x25782 := by
  unfold x25782
  rw [headOK]
  apply words_ok 1048637 3883382025421038601848824444217871161773204299688007117849087337502933585093816678980820166649970147254144630196929854292921665066611066816672017502136731269252674779975575049295587474786017686966772602825707623116344169032083324292146934844265342489044446410741084382291886087
  · decide
  · decide
  · decide +kernel
theorem ok25782 : complete 16 x25782 := fuse x25782 ok25781 ok25784 quick25782
theorem ok25779 : complete 16 x25779 := fuse x25779 ok25776 ok25782 (centerOK x25779 (by decide +kernel))
theorem ok25787 : complete 16 x25787 := fromValid x25787 (by decide +kernel)
theorem ok25790 : complete 16 x25790 := fromValid x25790 (by decide +kernel)
private theorem quick25791 : headOK 16 x25791 := by
  unfold x25791
  rw [headOK]
  apply words_ok 458781 315524478971466355681225549933676347991906261017417212077005094142418663477205534368924298261628264800299789238403072
  · decide
  · decide
  · decide +kernel
theorem ok25791 : complete 16 x25791 := fuse x25791 ok25790 (by exact True.intro) quick25791
theorem ok25789 : complete 16 x25789 := fuse x25789 ok25787 ok25791 (centerOK x25789 (by decide +kernel))
theorem ok25795 : complete 16 x25795 := fromValid x25795 (by decide +kernel)
theorem ok25792 : complete 16 x25792 := fuse x25792 ok25789 ok25795 (centerOK x25792 (by decide +kernel))
theorem ok25785 : complete 16 x25785 := fuse x25785 ok25779 ok25792 (centerOK x25785 (by decide +kernel))
theorem ok25802 : complete 16 x25802 := fromValid x25802 (by decide +kernel)
theorem ok25806 : complete 16 x25806 := fromValid x25806 (by decide +kernel)
private theorem quick25807 : headOK 16 x25807 := by
  unfold x25807
  rw [headOK]
  apply words_ok 1048635 2641472655678446352030972919451398251148566787126765135635190033085747844751102018153638777046916255580229054851300695511514815569976873541615396674274969070822810993501248965982345213906934633318329438472771912440624071008046464139301357075854404427233635576409655279616
  · decide
  · decide
  · decide +kernel
theorem ok25807 : complete 16 x25807 := fuse x25807 ok25806 (by exact True.intro) quick25807
theorem ok25810 : complete 16 x25810 := fromValid x25810 (by decide +kernel)
private theorem quick25808 : headOK 16 x25808 := by
  unfold x25808
  rw [headOK]
  apply words_ok 1114177 5305107174199140988881563755262266159950436825859229956845131258219192075125841138649508881220351667193212269946676947443479585087309919700146244407954946372224286532525921349467571938717383712438174193482157228408721316457488167993884789409123048048726284558727450894760816362564250113212416
  · decide
  · decide
  · decide +kernel
theorem ok25808 : complete 16 x25808 := fuse x25808 ok25807 ok25810 quick25808
private theorem quick25805 : headOK 16 x25805 := by
  unfold x25805
  rw [headOK]
  apply words_ok 852021 19095998326559313814403148499189808682669000245195204353617058335836285059112601570841108489820511294711752560307617399312261647936179508726354926036125911696331994318840960418343758624820931174777273038213323980416544763813385736355840
  · decide
  · decide
  · decide +kernel
theorem ok25805 : complete 16 x25805 := fuse x25805 ok25802 ok25808 quick25805
theorem ok25812 : complete 16 x25812 := fromValid x25812 (by decide +kernel)
theorem ok25814 : complete 16 x25814 := fromValid x25814 (by decide +kernel)
private theorem quick25813 : headOK 16 x25813 := by
  unfold x25813
  rw [headOK]
  apply words_ok 262161 10601082810948314734637186048523451604155907832156462172898318819310698500
  · decide
  · decide
  · decide +kernel
theorem ok25813 : complete 16 x25813 := fuse x25813 ok25812 ok25814 quick25813
theorem ok25817 : complete 16 x25817 := fromValid x25817 (by decide +kernel)
private theorem quick25815 : headOK 16 x25815 := by
  unfold x25815
  rw [headOK]
  apply words_ok 852017 799848958478349867375150982273295921486836300920293865899747306599824164222763203174026188937415848907497841535465545232414158725664159681729704247485459904483579628228579138558924587905226123928780621911932534784
  · decide
  · decide
  · decide +kernel
theorem ok25815 : complete 16 x25815 := fuse x25815 ok25813 ok25817 quick25815
theorem ok25820 : complete 16 x25820 := fromValid x25820 (by decide +kernel)
theorem ok25823 : complete 16 x25823 := fromValid x25823 (by decide +kernel)
private theorem quick25821 : headOK 16 x25821 := by
  unfold x25821
  rw [headOK]
  apply words_ok 327699 695035230954261739751447346274788702655562131355112415308577725385829695684608
  · decide
  · decide
  · decide +kernel
theorem ok25821 : complete 16 x25821 := fuse x25821 ok25820 ok25823 quick25821
theorem ok25818 : complete 16 x25818 := fuse x25818 ok25815 ok25821 (centerOK x25818 (by decide +kernel))
theorem ok25811 : complete 16 x25811 := fuse x25811 ok25805 ok25818 (centerOK x25811 (by decide +kernel))
theorem ok25798 : complete 16 x25798 := fuse x25798 ok25785 ok25811 (centerOK x25798 (by decide +kernel))
theorem ok25828 : complete 16 x25828 := fromValid x25828 (by decide +kernel)
theorem ok25833 : complete 16 x25833 := fromValid x25833 (by decide +kernel)
theorem ok25835 : complete 16 x25835 := fromValid x25835 (by decide +kernel)
private theorem quick25836 : headOK 16 x25836 := by
  unfold x25836
  rw [headOK]
  apply words_ok 262161 8834235324714674220816246103027134798987623228302486620329085134388068352
  · decide
  · decide
  · decide +kernel
theorem ok25836 : complete 16 x25836 := fuse x25836 ok25835 (by exact True.intro) quick25836
private theorem quick25834 : headOK 16 x25834 := by
  unfold x25834
  rw [headOK]
  apply words_ok 655397 1886981212548066629323389484793772461440088474553608954667724680155870934730779331466565502979509833088734502543701863924744789586753889051759214479684209436168951037952
  · decide
  · decide
  · decide +kernel
theorem ok25834 : complete 16 x25834 := fuse x25834 ok25833 ok25836 quick25834
theorem ok25831 : complete 16 x25831 := fuse x25831 ok25828 ok25834 (centerOK x25831 (by decide +kernel))
private theorem quick25838 : headOK 16 x25838 := by
  unfold x25838
  rw [headOK]
  apply words_ok 524317 1952652843663870412046715284402920145819484431687964724819522352221459144941655363197718873995618358855702967432663762089903331999751
  · decide
  · decide
  · decide +kernel
theorem ok25838 : complete 16 x25838 := fuse x25838 (by exact True.intro) (by exact True.intro) quick25838
theorem ok25840 : complete 16 x25840 := fromValid x25840 (by decide +kernel)
theorem ok25839 : complete 16 x25839 := fuse x25839 ok25838 ok25840 (centerOK x25839 (by decide +kernel))
theorem ok25843 : complete 16 x25843 := fromValid x25843 (by decide +kernel)
theorem ok25841 : complete 16 x25841 := fuse x25841 ok25839 ok25843 (centerOK x25841 (by decide +kernel))
theorem ok25847 : complete 16 x25847 := fromValid x25847 (by decide +kernel)
theorem ok25844 : complete 16 x25844 := fuse x25844 ok25841 ok25847 (centerOK x25844 (by decide +kernel))
theorem ok25837 : complete 16 x25837 := fuse x25837 ok25831 ok25844 (centerOK x25837 (by decide +kernel))
private theorem quick25851 : headOK 16 x25851 := by
  unfold x25851
  rw [headOK]
  apply words_ok 327699 138034933517829505033519285865722259916247024102110950634716088900911104
  · decide
  · decide
  · decide +kernel
theorem ok25851 : complete 16 x25851 := fuse x25851 (by exact True.intro) (by exact True.intro) quick25851
theorem ok25853 : complete 16 x25853 := fromValid x25853 (by decide +kernel)
theorem ok25852 : complete 16 x25852 := fuse x25852 ok25851 ok25853 (centerOK x25852 (by decide +kernel))
theorem ok25856 : complete 16 x25856 := fromValid x25856 (by decide +kernel)
private theorem quick25854 : headOK 16 x25854 := by
  unfold x25854
  rw [headOK]
  apply words_ok 458781 1576080849082680358618099801390033624371380344880675697440136220076995360416933271666396406969625458187974314614063104
  · decide
  · decide
  · decide +kernel
theorem ok25854 : complete 16 x25854 := fuse x25854 ok25852 ok25856 quick25854
theorem ok25860 : complete 16 x25860 := fromValid x25860 (by decide +kernel)
theorem ok25857 : complete 16 x25857 := fuse x25857 ok25854 ok25860 (centerOK x25857 (by decide +kernel))
theorem ok25866 : complete 16 x25866 := fromValid x25866 (by decide +kernel)
theorem ok25872 : complete 16 x25872 := fromValid x25872 (by decide +kernel)
theorem ok25869 : complete 16 x25869 := fuse x25869 ok25866 ok25872 (centerOK x25869 (by decide +kernel))
theorem ok25863 : complete 16 x25863 := fuse x25863 ok25857 ok25869 (centerOK x25863 (by decide +kernel))
theorem ok25850 : complete 16 x25850 := fuse x25850 ok25837 ok25863 (centerOK x25850 (by decide +kernel))
private theorem quick25824 : headOK 16 x25824 := by
  unfold x25824
  rw [headOK]
  apply words_ok 458777 1231312693637327475383720003129488168608978002670133430360691566362719354629040102136854283350492801428429178339328
  · decide
  · decide
  · decide +kernel
theorem ok25824 : complete 16 x25824 := fuse x25824 ok25798 ok25850 quick25824
theorem ok25876 : complete 16 x25876 := fromValid x25876 (by decide +kernel)
private theorem quick25878 : headOK 16 x25878 := by
  unfold x25878
  rw [headOK]
  apply words_ok 524317 1064705162542443384992550408433181593238407856080385509003468343402154538740206222550116889730627818367731684470210875638487149838336
  · decide
  · decide
  · decide +kernel
theorem ok25878 : complete 16 x25878 := fuse x25878 (by exact True.intro) (by exact True.intro) quick25878
theorem ok25877 : complete 16 x25877 := fuse x25877 ok25876 ok25878 (centerOK x25877 (by decide +kernel))
theorem ok25881 : complete 16 x25881 := fromValid x25881 (by decide +kernel)
theorem ok25879 : complete 16 x25879 := fuse x25879 ok25877 ok25881 (centerOK x25879 (by decide +kernel))
theorem ok25884 : complete 16 x25884 := fromValid x25884 (by decide +kernel)
theorem ok25886 : complete 16 x25886 := fromValid x25886 (by decide +kernel)
private theorem quick25887 : headOK 16 x25887 := by
  unfold x25887
  rw [headOK]
  apply words_ok 524317 1774508604237321510130185077851573570733512058588821804485320654162679517003794748441878371662863121938212499255952361132636975988736
  · decide
  · decide
  · decide +kernel
theorem ok25887 : complete 16 x25887 := fuse x25887 ok25886 (by exact True.intro) quick25887
theorem ok25885 : complete 16 x25885 := fuse x25885 ok25884 ok25887 (centerOK x25885 (by decide +kernel))
theorem ok25882 : complete 16 x25882 := fuse x25882 ok25879 ok25885 (centerOK x25882 (by decide +kernel))
theorem ok25890 : complete 16 x25890 := fromValid x25890 (by decide +kernel)
private theorem quick25893 : headOK 16 x25893 := by
  unfold x25893
  rw [headOK]
  apply words_ok 917557 7501516238008676056412173503252932811092595135320392547483935643702194385279677101741096528731983480254621348445890499151048995005933983517232174822365434788631710087077669747117090835330169953455941259539397965824913373335000063116222398464
  · decide
  · decide
  · decide +kernel
theorem ok25893 : complete 16 x25893 := fuse x25893 (by exact True.intro) (by exact True.intro) quick25893
theorem ok25894 : complete 16 x25894 := fuse x25894 ok25893 (by exact True.intro) (centerOK x25894 (by decide +kernel))
private theorem quick25892 : headOK 16 x25892 := by
  unfold x25892
  rw [headOK]
  apply words_ok 655395 26231881377473011968375750969797919409961276899749271010547148590776357617885729486838328344021472057121521614880459322197533218240964070649448533917697
  · decide
  · decide
  · decide +kernel
theorem ok25892 : complete 16 x25892 := fuse x25892 ok25890 ok25894 quick25892
theorem ok25898 : complete 16 x25898 := fromValid x25898 (by decide +kernel)
theorem ok25895 : complete 16 x25895 := fuse x25895 ok25892 ok25898 (centerOK x25895 (by decide +kernel))
theorem ok25888 : complete 16 x25888 := fuse x25888 ok25882 ok25895 (centerOK x25888 (by decide +kernel))
theorem ok25905 : complete 16 x25905 := fromValid x25905 (by decide +kernel)
theorem ok25910 : complete 16 x25910 := fromValid x25910 (by decide +kernel)
private theorem quick25912 : headOK 16 x25912 := by
  unfold x25912
  rw [headOK]
  apply words_ok 720937 2719426523222017713267515750605419825199398178158886117487754501133632001911746174950206533013615292243772661801453252061689550025741793435070194652096633539474515787630665674955979489280
  · decide
  · decide
  · decide +kernel
theorem ok25912 : complete 16 x25912 := fuse x25912 (by exact True.intro) (by exact True.intro) quick25912
theorem ok25913 : complete 16 x25913 := fuse x25913 ok25912 (by exact True.intro) (centerOK x25913 (by decide +kernel))
theorem ok25911 : complete 16 x25911 := fuse x25911 ok25910 ok25913 (centerOK x25911 (by decide +kernel))
theorem ok25908 : complete 16 x25908 := fuse x25908 ok25905 ok25911 (centerOK x25908 (by decide +kernel))
theorem ok25917 : complete 16 x25917 := fromValid x25917 (by decide +kernel)
theorem ok25923 : complete 16 x25923 := fromValid x25923 (by decide +kernel)
theorem ok25920 : complete 16 x25920 := fuse x25920 ok25917 ok25923 (centerOK x25920 (by decide +kernel))
theorem ok25914 : complete 16 x25914 := fuse x25914 ok25908 ok25920 (centerOK x25914 (by decide +kernel))
theorem ok25901 : complete 16 x25901 := fuse x25901 ok25888 ok25914 (centerOK x25901 (by decide +kernel))
private theorem quick25927 : headOK 16 x25927 := by
  unfold x25927
  rw [headOK]
  apply words_ok 917551 200747387175376589620211550651158447347577891236993515421014798120599865906353636363415458122553913715462805393943129279586326789022010021690334088048372718807515200609684984948183670987922866176
  · decide
  · decide
  · decide +kernel
theorem ok25927 : complete 16 x25927 := fuse x25927 (by exact True.intro) (by exact True.intro) quick25927
theorem ok25929 : complete 16 x25929 := fromValid x25929 (by decide +kernel)
theorem ok25928 : complete 16 x25928 := fuse x25928 ok25927 ok25929 (centerOK x25928 (by decide +kernel))
theorem ok25932 : complete 16 x25932 := fromValid x25932 (by decide +kernel)
theorem ok25930 : complete 16 x25930 := fuse x25930 ok25928 ok25932 (centerOK x25930 (by decide +kernel))
theorem ok25934 : complete 16 x25934 := fromValid x25934 (by decide +kernel)
private theorem quick25935 : headOK 16 x25935 := by
  unfold x25935
  rw [headOK]
  apply words_ok 327699 2914004148883218321512460587285630420218516730066962790191802584485386743083385749504
  · decide
  · decide
  · decide +kernel
theorem ok25935 : complete 16 x25935 := fuse x25935 ok25934 (by exact True.intro) quick25935
theorem ok25938 : complete 16 x25938 := fromValid x25938 (by decide +kernel)
theorem ok25936 : complete 16 x25936 := fuse x25936 ok25935 ok25938 (centerOK x25936 (by decide +kernel))
theorem ok25933 : complete 16 x25933 := fuse x25933 ok25930 ok25936 (centerOK x25933 (by decide +kernel))
theorem ok25941 : complete 16 x25941 := fromValid x25941 (by decide +kernel)
private theorem quick25944 : headOK 16 x25944 := by
  unfold x25944
  rw [headOK]
  apply words_ok 262161 6039028053441743433755009552568262193601018544632760465270537701031936
  · decide
  · decide
  · decide +kernel
theorem ok25944 : complete 16 x25944 := fuse x25944 (by exact True.intro) (by exact True.intro) quick25944
private theorem quick25945 : headOK 16 x25945 := by
  unfold x25945
  rw [headOK]
  apply words_ok 720933 123687885051713184240315077168905432187968214801719842329678800731442660714792718234733624685714149528949753346051726840295586856886757012241828875704575735867991633227153408
  · decide
  · decide
  · decide +kernel
theorem ok25945 : complete 16 x25945 := fuse x25945 ok25944 (by exact True.intro) quick25945
theorem ok25943 : complete 16 x25943 := fuse x25943 ok25941 ok25945 (centerOK x25943 (by decide +kernel))
theorem ok25949 : complete 16 x25949 := fromValid x25949 (by decide +kernel)
theorem ok25946 : complete 16 x25946 := fuse x25946 ok25943 ok25949 (centerOK x25946 (by decide +kernel))
theorem ok25939 : complete 16 x25939 := fuse x25939 ok25933 ok25946 (centerOK x25939 (by decide +kernel))
theorem ok25954 : complete 16 x25954 := fromValid x25954 (by decide +kernel)
theorem ok25958 : complete 16 x25958 := fromValid x25958 (by decide +kernel)
private theorem quick25956 : headOK 16 x25956 := by
  unfold x25956
  rw [headOK]
  apply words_ok 1507417 40527719174284834980996583343157277822572806835554458235652027842511300189155201910108938974875420291456889134297726206826111720746689775778498619182564627799833081134938926766018513939877793307495666495071295609771174279423395613875141612931388516406640409416763134736639743289587020366589859705561827129104955830810116395653229075742702893366734814432215132857082206600340412084761141624130554866827264
  · decide
  · decide
  · decide +kernel
theorem ok25956 : complete 16 x25956 := fuse x25956 ok25954 ok25958 quick25956
private theorem quick25960 : headOK 16 x25960 := by
  unfold x25960
  rw [headOK]
  apply words_ok 655395 1488930014537051365594574851497159534154698796912557465441624328979239115914819267903995208144380844982737344486182321383427296183858495490
  · decide
  · decide
  · decide +kernel
theorem ok25960 : complete 16 x25960 := fuse x25960 (by exact True.intro) (by exact True.intro) quick25960
theorem ok25961 : complete 16 x25961 := fuse x25961 ok25960 (by exact True.intro) (centerOK x25961 (by decide +kernel))
theorem ok25964 : complete 16 x25964 := fromValid x25964 (by decide +kernel)
theorem ok25962 : complete 16 x25962 := fuse x25962 ok25961 ok25964 (centerOK x25962 (by decide +kernel))
theorem ok25959 : complete 16 x25959 := fuse x25959 ok25956 ok25962 (centerOK x25959 (by decide +kernel))
theorem ok25967 : complete 16 x25967 := fromValid x25967 (by decide +kernel)
private theorem quick25969 : headOK 16 x25969 := by
  unfold x25969
  rw [headOK]
  apply words_ok 458777 16689435754352463827573890608851324606700350623495004203300766964828670792451432114841232343040
  · decide
  · decide
  · decide +kernel
theorem ok25969 : complete 16 x25969 := fuse x25969 (by exact True.intro) (by exact True.intro) quick25969
theorem ok25970 : complete 16 x25970 := fuse x25970 ok25969 (by exact True.intro) (centerOK x25970 (by decide +kernel))
theorem ok25968 : complete 16 x25968 := fuse x25968 ok25967 ok25970 (centerOK x25968 (by decide +kernel))
theorem ok25973 : complete 16 x25973 := fromValid x25973 (by decide +kernel)
theorem ok25975 : complete 16 x25975 := fromValid x25975 (by decide +kernel)
private theorem quick25976 : headOK 16 x25976 := by
  unfold x25976
  rw [headOK]
  apply words_ok 262161 2527495000290667630115397034650734168643777307504678314879932694528
  · decide
  · decide
  · decide +kernel
theorem ok25976 : complete 16 x25976 := fuse x25976 ok25975 (by exact True.intro) quick25976
theorem ok25974 : complete 16 x25974 := fuse x25974 ok25973 ok25976 (centerOK x25974 (by decide +kernel))
theorem ok25971 : complete 16 x25971 := fuse x25971 ok25968 ok25974 (centerOK x25971 (by decide +kernel))
theorem ok25965 : complete 16 x25965 := fuse x25965 ok25959 ok25971 (centerOK x25965 (by decide +kernel))
theorem ok25952 : complete 16 x25952 := fuse x25952 ok25939 ok25965 (centerOK x25952 (by decide +kernel))
theorem ok25926 : complete 16 x25926 := fuse x25926 ok25901 ok25952 (centerOK x25926 (by decide +kernel))
theorem ok25875 : complete 16 x25875 := fuse x25875 ok25824 ok25926 (centerOK x25875 (by decide +kernel))
theorem ok25981 : complete 16 x25981 := fromValid x25981 (by decide +kernel)
theorem ok25987 : complete 16 x25987 := fromValid x25987 (by decide +kernel)
theorem ok25984 : complete 16 x25984 := fuse x25984 ok25981 ok25987 (centerOK x25984 (by decide +kernel))
theorem ok25991 : complete 16 x25991 := fromValid x25991 (by decide +kernel)
private theorem quick25993 : headOK 16 x25993 := by
  unfold x25993
  rw [headOK]
  apply words_ok 1114179 496345441786985801109287491297873065693981328499604523179155287137241874352790360340281707716061188010973527843676862872065534058208778629905260803268432052010187540085536694292983244419233735043131898674774001946622382397638889139640721118937754163553803505675321958851210706945
  · decide
  · decide
  · decide +kernel
theorem ok25993 : complete 16 x25993 := fuse x25993 (by exact True.intro) (by exact True.intro) quick25993
theorem ok25992 : complete 16 x25992 := fuse x25992 ok25991 ok25993 (centerOK x25992 (by decide +kernel))
private theorem quick25995 : headOK 16 x25995 := by
  unfold x25995
  rw [headOK]
  apply words_ok 3211451 36096341221906756238419704993806069821838854593848614883621985026575643710108150999740147946548044169487851919405587723632977072337888841427868372348311835488949810939676781925411531554586538216729696909633924657682125519899230577312452226044202053709596086293291726918757531611057741120976611707230625511534832566726372105634498224662948358845595721427306045851590210726622910758407168364701501396432400072090343430225651657967734835321305943982249620166599844625147994876133595690503592686873191838145466259362992623225457099076085188535408007844408205547391955007100108012074428152444660838512832520963758833197861017871663425519944555030017446757866522963232260621662294977227850987913513192366410306684938578911788781925171061998073841979728859346634651225985932285912778762188079937315426249211845790245015393796100
  · decide
  · decide
  · decide +kernel
theorem ok25995 : complete 16 x25995 := fuse x25995 (by exact True.intro) (by exact True.intro) quick25995
private theorem quick25996 : headOK 16 x25996 := by
  unfold x25996
  rw [headOK]
  apply words_ok 917559 1990395634571043112183375397376628966146676791251439119126057812837263007935300012243084670423063348901204196304789371234282889428353649942805240267182641561632236502511575551891474373368037592082219008
  · decide
  · decide
  · decide +kernel
theorem ok25996 : complete 16 x25996 := fuse x25996 ok25995 (by exact True.intro) quick25996
theorem ok25994 : complete 16 x25994 := fuse x25994 ok25992 ok25996 (centerOK x25994 (by decide +kernel))
private theorem quick25998 : headOK 16 x25998 := by
  unfold x25998
  rw [headOK]
  apply words_ok 1245257 2547229323322156569500744720555818402489537429511375449468020651677323163209500224301399051048712133404582094228069922464056169557040025848652205472206895017188260414088172128979885171899486550936410884072703447048517261366515061639744147350194645730053631113007750839826916584147949204996959856631326387596504683741588574242340865
  · decide
  · decide
  · decide +kernel
theorem ok25998 : complete 16 x25998 := fuse x25998 (by exact True.intro) (by exact True.intro) quick25998
theorem ok25999 : complete 16 x25999 := fuse x25999 ok25998 (by exact True.intro) (centerOK x25999 (by decide +kernel))
theorem ok26001 : complete 16 x26001 := fromValid x26001 (by decide +kernel)
private theorem quick26002 : headOK 16 x26002 := by
  unfold x26002
  rw [headOK]
  apply words_ok 655397 2595405428790510205450435402362128197590426551154821975627770461422727358125666678389401123196235527520634577085677078407897817361462181830388338761833797411178056581120
  · decide
  · decide
  · decide +kernel
theorem ok26002 : complete 16 x26002 := fuse x26002 ok26001 (by exact True.intro) quick26002
theorem ok26000 : complete 16 x26000 := fuse x26000 ok25999 ok26002 (centerOK x26000 (by decide +kernel))
theorem ok25997 : complete 16 x25997 := fuse x25997 ok25994 ok26000 (centerOK x25997 (by decide +kernel))
theorem ok25990 : complete 16 x25990 := fuse x25990 ok25984 ok25997 (centerOK x25990 (by decide +kernel))
private theorem quick26004 : headOK 16 x26004 := by
  unfold x26004
  rw [headOK]
  apply words_ok 327699 3226434125846982654623346974665456098730993825795658716938240
  · decide
  · decide
  · decide +kernel
theorem ok26004 : complete 16 x26004 := fuse x26004 (by exact True.intro) (by exact True.intro) quick26004
theorem ok26006 : complete 16 x26006 := fromValid x26006 (by decide +kernel)
private theorem quick26005 : headOK 16 x26005 := by
  unfold x26005
  rw [headOK]
  apply words_ok 917557 2695167911514130288719505405949271637149176889250559960823434465592219888055316775927757913316207297650730711893367521358073240462389962053316941395579327879340485826784586802004213959776964633599659789266484068352
  · decide
  · decide
  · decide +kernel
theorem ok26005 : complete 16 x26005 := fuse x26005 ok26004 ok26006 quick26005
private theorem quick26008 : headOK 16 x26008 := by
  unfold x26008
  rw [headOK]
  apply words_ok 917551 62128323252035556465133402074768131602975733971961752739808912519014853213044843977558080787312743657993708175765126862984504400671790130185651770270462640758288458515750820712917881716365392840127549085053159269241847810
  · decide
  · decide
  · decide +kernel
theorem ok26008 : complete 16 x26008 := fuse x26008 (by exact True.intro) (by exact True.intro) quick26008
theorem ok26009 : complete 16 x26009 := fuse x26009 ok26008 (by exact True.intro) (centerOK x26009 (by decide +kernel))
theorem ok26007 : complete 16 x26007 := fuse x26007 ok26005 ok26009 (centerOK x26007 (by decide +kernel))
theorem ok26011 : complete 16 x26011 := fromValid x26011 (by decide +kernel)
private theorem quick26012 : headOK 16 x26012 := by
  unfold x26012
  rw [headOK]
  apply words_ok 1114179 77684374021004382107439642176209692373517102181316392752828248867938693884678438374350182830381095571089093025530035408084636675075915121561530692896195598675022331139432863837894195649628511739368959632261592349981948272319355375377769960852964402978518954653305470001748237167068064805957155227303938
  · decide
  · decide
  · decide +kernel
theorem ok26012 : complete 16 x26012 := fuse x26012 ok26011 (by exact True.intro) quick26012
private theorem quick26014 : headOK 16 x26014 := by
  unfold x26014
  rw [headOK]
  apply words_ok 720937 4352145556169292900680810265003575588814913516677376121458686880913925085932534522266520993809011757512865547255089950022546375430848919026799180091238124759874846836722000399337594683392
  · decide
  · decide
  · decide +kernel
theorem ok26014 : complete 16 x26014 := fuse x26014 (by exact True.intro) (by exact True.intro) quick26014
theorem ok26015 : complete 16 x26015 := fuse x26015 ok26014 (by exact True.intro) (centerOK x26015 (by decide +kernel))
private theorem quick26013 : headOK 16 x26013 := by
  unfold x26013
  rw [headOK]
  apply words_ok 458775 34186222202414656541950548277135643667598984481193833664388493967269136736602606237360542393040896
  · decide
  · decide
  · decide +kernel
theorem ok26013 : complete 16 x26013 := fuse x26013 ok26012 ok26015 quick26013
private theorem quick26010 : headOK 16 x26010 := by
  unfold x26010
  rw [headOK]
  apply words_ok 1507411 671101676507615423895959233297100968872617830306961453462518271883420040844755269719466679627529669131080443386780601613639285878698569014622170949144942998945647377142715378766678833878943129623013459742754132297206517203338920857228821835050715604759342909110923400025489293520493103296519536553327037414176892889635743699472451943867747302735429421330201562210832187730174048206848
  · decide
  · decide
  · decide +kernel
theorem ok26010 : complete 16 x26010 := fuse x26010 ok26007 ok26013 quick26010
theorem ok26018 : complete 16 x26018 := fromValid x26018 (by decide +kernel)
theorem ok26021 : complete 16 x26021 := fromValid x26021 (by decide +kernel)
private theorem quick26019 : headOK 16 x26019 := by
  unfold x26019
  rw [headOK]
  apply words_ok 720937 1858983291441651566461323881062663616635154387697036793729692255365163504468956136385465533943729721804907925382689733760962624555296015118720985568111913753277884221965335586211364866
  · decide
  · decide
  · decide +kernel
theorem ok26019 : complete 16 x26019 := fuse x26019 ok26018 ok26021 quick26019
theorem ok26025 : complete 16 x26025 := fromValid x26025 (by decide +kernel)
theorem ok26022 : complete 16 x26022 := fuse x26022 ok26019 ok26025 (centerOK x26022 (by decide +kernel))
private theorem quick26016 : headOK 16 x26016 := by
  unfold x26016
  rw [headOK]
  apply words_ok 917557 4042421183712584593367652311411616814541536877875320568111919745926103086159096413438822919079669041651597204208991084347306392764918251701148639425396504799551369352026553859299606138325468463761630396480911704064
  · decide
  · decide
  · decide +kernel
theorem ok26016 : complete 16 x26016 := fuse x26016 ok26010 ok26022 quick26016
theorem ok26003 : complete 16 x26003 := fuse x26003 ok25990 ok26016 (centerOK x26003 (by decide +kernel))
theorem ok26029 : complete 16 x26029 := fromValid x26029 (by decide +kernel)
theorem ok26031 : complete 16 x26031 := fromValid x26031 (by decide +kernel)
private theorem quick26030 : headOK 16 x26030 := by
  unfold x26030
  rw [headOK]
  apply words_ok 1310779 1600844860374949400999805515316949725365588855059726656709987202135489213192022483570174325115269962749372945605664668420087193141489917792540833383424736512782073989057547354696439388335968004998836523432048756670601604337030599165909238218752
  · decide
  · decide
  · decide +kernel
theorem ok26030 : complete 16 x26030 := fuse x26030 ok26029 ok26031 quick26030
theorem ok26034 : complete 16 x26034 := fromValid x26034 (by decide +kernel)
theorem ok26032 : complete 16 x26032 := fuse x26032 ok26030 ok26034 (centerOK x26032 (by decide +kernel))
theorem ok26037 : complete 16 x26037 := fromValid x26037 (by decide +kernel)
theorem ok26040 : complete 16 x26040 := fromValid x26040 (by decide +kernel)
private theorem quick26038 : headOK 16 x26038 := by
  unfold x26038
  rw [headOK]
  apply words_ok 1310797 21549387489551501444315539084674927418099873780612074810198061267383410444504520290274739162019169797438166955235042189948050005822544581487861881023003402948853852501788203670406709173201519805579054139333736411632351242158922430128359919045658419612284634067575710614511111421976500342118685074254082624745765419267523090379097709765425678457569281
  · decide
  · decide
  · decide +kernel
theorem ok26038 : complete 16 x26038 := fuse x26038 ok26037 ok26040 quick26038
theorem ok26035 : complete 16 x26035 := fuse x26035 ok26032 ok26038 (centerOK x26035 (by decide +kernel))
theorem ok26045 : complete 16 x26045 := fromValid x26045 (by decide +kernel)
theorem ok26051 : complete 16 x26051 := fromValid x26051 (by decide +kernel)
theorem ok26048 : complete 16 x26048 := fuse x26048 ok26045 ok26051 (centerOK x26048 (by decide +kernel))
theorem ok26041 : complete 16 x26041 := fuse x26041 ok26035 ok26048 (centerOK x26041 (by decide +kernel))
theorem ok26055 : complete 16 x26055 := fromValid x26055 (by decide +kernel)
private theorem quick26057 : headOK 16 x26057 := by
  unfold x26057
  rw [headOK]
  apply words_ok 655397 235872651551440254638418917414301225097415460197971869712438822840530780632309836297514591170175223096812878707428976173172045358880012573749763631098002997579215929344
  · decide
  · decide
  · decide +kernel
theorem ok26057 : complete 16 x26057 := fuse x26057 (by exact True.intro) (by exact True.intro) quick26057
private theorem quick26056 : headOK 16 x26056 := by
  unfold x26056
  rw [headOK]
  apply words_ok 655397 235872651990787304886777939173142876238624626103215728921610369041776442020184600034964578506019040206933100748744220687545921607492507284120758977564756176997865095168
  · decide
  · decide
  · decide +kernel
theorem ok26056 : complete 16 x26056 := fuse x26056 ok26055 ok26057 quick26056
theorem ok26060 : complete 16 x26060 := fromValid x26060 (by decide +kernel)
private theorem quick26058 : headOK 16 x26058 := by
  unfold x26058
  rw [headOK]
  apply words_ok 458775 110087933567523432557319402974963454621003515465531126360218726547874118889443352236908638347246856201830400
  · decide
  · decide
  · decide +kernel
theorem ok26058 : complete 16 x26058 := fuse x26058 ok26056 ok26060 quick26058
theorem ok26064 : complete 16 x26064 := fromValid x26064 (by decide +kernel)
theorem ok26061 : complete 16 x26061 := fuse x26061 ok26058 ok26064 (centerOK x26061 (by decide +kernel))
theorem ok26069 : complete 16 x26069 := fromValid x26069 (by decide +kernel)
theorem ok26072 : complete 16 x26072 := fromValid x26072 (by decide +kernel)
private theorem quick26070 : headOK 16 x26070 := by
  unfold x26070
  rw [headOK]
  apply words_ok 262161 2948744769517527277306463028396991041379089674180109292518728859648
  · decide
  · decide
  · decide +kernel
theorem ok26070 : complete 16 x26070 := fuse x26070 ok26069 ok26072 quick26070
theorem ok26076 : complete 16 x26076 := fromValid x26076 (by decide +kernel)
theorem ok26073 : complete 16 x26073 := fuse x26073 ok26070 ok26076 (centerOK x26073 (by decide +kernel))
theorem ok26067 : complete 16 x26067 := fuse x26067 ok26061 ok26073 (centerOK x26067 (by decide +kernel))
theorem ok26054 : complete 16 x26054 := fuse x26054 ok26041 ok26067 (centerOK x26054 (by decide +kernel))
theorem ok26028 : complete 16 x26028 := fuse x26028 ok26003 ok26054 (centerOK x26028 (by decide +kernel))
theorem ok26080 : complete 16 x26080 := fromValid x26080 (by decide +kernel)
private theorem quick26082 : headOK 16 x26082 := by
  unfold x26082
  rw [headOK]
  apply words_ok 852011 16351787730496499619634286062487227942695426045301847548110755284936500834214693636795187492158076957091646032827147201184641038996317074329616012583547007947206025436462780438256091475581320822784
  · decide
  · decide
  · decide +kernel
theorem ok26082 : complete 16 x26082 := fuse x26082 (by exact True.intro) (by exact True.intro) quick26082
theorem ok26081 : complete 16 x26081 := fuse x26081 ok26080 ok26082 (centerOK x26081 (by decide +kernel))
theorem ok26085 : complete 16 x26085 := fromValid x26085 (by decide +kernel)
private theorem quick26083 : headOK 16 x26083 := by
  unfold x26083
  rw [headOK]
  apply words_ok 524319 1091677866661108384621730396082958020638293664525667086951839492143630799731077101922415865275028274954615988286792565842237631387140096
  · decide
  · decide
  · decide +kernel
theorem ok26083 : complete 16 x26083 := fuse x26083 ok26081 ok26085 quick26083
theorem ok26088 : complete 16 x26088 := fromValid x26088 (by decide +kernel)
theorem ok26090 : complete 16 x26090 := fromValid x26090 (by decide +kernel)
private theorem quick26091 : headOK 16 x26091 := by
  unfold x26091
  rw [headOK]
  apply words_ok 458777 243189324826477441114486098601787394599252000676146973603032786733072518982366396418
  · decide
  · decide
  · decide +kernel
theorem ok26091 : complete 16 x26091 := fuse x26091 ok26090 (by exact True.intro) quick26091
theorem ok26089 : complete 16 x26089 := fuse x26089 ok26088 ok26091 (centerOK x26089 (by decide +kernel))
theorem ok26086 : complete 16 x26086 := fuse x26086 ok26083 ok26089 (centerOK x26086 (by decide +kernel))
theorem ok26094 : complete 16 x26094 := fromValid x26094 (by decide +kernel)
private theorem quick26097 : headOK 16 x26097 := by
  unfold x26097
  rw [headOK]
  apply words_ok 917545 18267584519033608202367149486891232850199987775981073269713495306968395902847627969756737525785299273945459287358965124410534704700826482282036233253081788783509685811384812058696685383300677633
  · decide
  · decide
  · decide +kernel
theorem ok26097 : complete 16 x26097 := fuse x26097 (by exact True.intro) (by exact True.intro) quick26097
theorem ok26098 : complete 16 x26098 := fuse x26098 ok26097 (by exact True.intro) (centerOK x26098 (by decide +kernel))
theorem ok26096 : complete 16 x26096 := fuse x26096 ok26094 ok26098 (centerOK x26096 (by decide +kernel))
theorem ok26101 : complete 16 x26101 := fromValid x26101 (by decide +kernel)
private theorem quick26103 : headOK 16 x26103 := by
  unfold x26103
  rw [headOK]
  apply words_ok 262161 3451295656690374113368701219476136319810495304116450779984145344888832
  · decide
  · decide
  · decide +kernel
theorem ok26103 : complete 16 x26103 := fuse x26103 (by exact True.intro) (by exact True.intro) quick26103
private theorem quick26104 : headOK 16 x26104 := by
  unfold x26104
  rw [headOK]
  apply words_ok 327699 452312848583285674772239993812888158332579795709711576897551054148739268608
  · decide
  · decide
  · decide +kernel
theorem ok26104 : complete 16 x26104 := fuse x26104 ok26103 (by exact True.intro) quick26104
private theorem quick26102 : headOK 16 x26102 := by
  unfold x26102
  rw [headOK]
  apply words_ok 720939 200955980680979757823701910246427196628344414988434596965149549451426754424544846388274344755940468704483837939774512612811244789019299234124112132087609901969164944864706560
  · decide
  · decide
  · decide +kernel
theorem ok26102 : complete 16 x26102 := fuse x26102 ok26101 ok26104 quick26102
theorem ok26099 : complete 16 x26099 := fuse x26099 ok26096 ok26102 (centerOK x26099 (by decide +kernel))
theorem ok26092 : complete 16 x26092 := fuse x26092 ok26086 ok26099 (centerOK x26092 (by decide +kernel))
theorem ok26106 : complete 16 x26106 := fromValid x26106 (by decide +kernel)
theorem ok26108 : complete 16 x26108 := fromValid x26108 (by decide +kernel)
private theorem quick26107 : headOK 16 x26107 := by
  unfold x26107
  rw [headOK]
  apply words_ok 262161 10601083231169141690255538753096613299346751644597694693655220954251395072
  · decide
  · decide
  · decide +kernel
theorem ok26107 : complete 16 x26107 := fuse x26107 ok26106 ok26108 quick26107
private theorem quick26110 : headOK 16 x26110 := by
  unfold x26110
  rw [headOK]
  apply words_ok 262161 421660542813559048302210862561550411153243792431441482270514348033
  · decide
  · decide
  · decide +kernel
theorem ok26110 : complete 16 x26110 := fuse x26110 (by exact True.intro) (by exact True.intro) quick26110
theorem ok26111 : complete 16 x26111 := fuse x26111 ok26110 (by exact True.intro) (centerOK x26111 (by decide +kernel))
theorem ok26109 : complete 16 x26109 := fuse x26109 ok26107 ok26111 (centerOK x26109 (by decide +kernel))
private theorem quick26113 : headOK 16 x26113 := by
  unfold x26113
  rw [headOK]
  apply words_ok 720937 272873246024687118705154794190083072670805011795981999110228191513599280363893163976244622560386983043446474809356843969970617599001127085963132141414526972180239029501276006017721696264
  · decide
  · decide
  · decide +kernel
theorem ok26113 : complete 16 x26113 := fuse x26113 (by exact True.intro) (by exact True.intro) quick26113
theorem ok26114 : complete 16 x26114 := fuse x26114 ok26113 (by exact True.intro) (centerOK x26114 (by decide +kernel))
theorem ok26117 : complete 16 x26117 := fromValid x26117 (by decide +kernel)
private theorem quick26115 : headOK 16 x26115 := by
  unfold x26115
  rw [headOK]
  apply words_ok 458777 10188163822158318525829360083051181010324592688688537467868597077462663249455420770103590913
  · decide
  · decide
  · decide +kernel
theorem ok26115 : complete 16 x26115 := fuse x26115 ok26114 ok26117 quick26115
theorem ok26112 : complete 16 x26112 := fuse x26112 ok26109 ok26115 (centerOK x26112 (by decide +kernel))
theorem ok26120 : complete 16 x26120 := fromValid x26120 (by decide +kernel)
theorem ok26122 : complete 16 x26122 := fromValid x26122 (by decide +kernel)
private theorem quick26123 : headOK 16 x26123 := by
  unfold x26123
  rw [headOK]
  apply words_ok 327699 82874882636842438395737118502479138783464353238378663428063370932125696
  · decide
  · decide
  · decide +kernel
theorem ok26123 : complete 16 x26123 := fuse x26123 ok26122 (by exact True.intro) quick26123
theorem ok26121 : complete 16 x26121 := fuse x26121 ok26120 ok26123 (centerOK x26121 (by decide +kernel))
theorem ok26127 : complete 16 x26127 := fromValid x26127 (by decide +kernel)
theorem ok26124 : complete 16 x26124 := fuse x26124 ok26121 ok26127 (centerOK x26124 (by decide +kernel))
theorem ok26118 : complete 16 x26118 := fuse x26118 ok26112 ok26124 (centerOK x26118 (by decide +kernel))
theorem ok26105 : complete 16 x26105 := fuse x26105 ok26092 ok26118 (centerOK x26105 (by decide +kernel))
theorem ok26132 : complete 16 x26132 := fromValid x26132 (by decide +kernel)
theorem ok26135 : complete 16 x26135 := fromValid x26135 (by decide +kernel)
private theorem quick26136 : headOK 16 x26136 := by
  unfold x26136
  rw [headOK]
  apply words_ok 327699 926336741505514950557100132667443222716026087064661910680811434866443863195651
  · decide
  · decide
  · decide +kernel
theorem ok26136 : complete 16 x26136 := fuse x26136 ok26135 (by exact True.intro) quick26136
theorem ok26134 : complete 16 x26134 := fuse x26134 ok26132 ok26136 (centerOK x26134 (by decide +kernel))
theorem ok26139 : complete 16 x26139 := fromValid x26139 (by decide +kernel)
private theorem quick26141 : headOK 16 x26141 := by
  unfold x26141
  rw [headOK]
  apply words_ok 655397 19180026903869667104906634886555149550720308566929627088119331663390395599550248320924675893310177921774190872999075619673768948368849121203330285568
  · decide
  · decide
  · decide +kernel
theorem ok26141 : complete 16 x26141 := fuse x26141 (by exact True.intro) (by exact True.intro) quick26141
theorem ok26142 : complete 16 x26142 := fuse x26142 ok26141 (by exact True.intro) (centerOK x26142 (by decide +kernel))
theorem ok26140 : complete 16 x26140 := fuse x26140 ok26139 ok26142 (centerOK x26140 (by decide +kernel))
theorem ok26137 : complete 16 x26137 := fuse x26137 ok26134 ok26140 (centerOK x26137 (by decide +kernel))
theorem ok26147 : complete 16 x26147 := fromValid x26147 (by decide +kernel)
private theorem quick26151 : headOK 16 x26151 := by
  unfold x26151
  rw [headOK]
  apply words_ok 852017 102914833729517796789588608553742708439874207483176303883069846271804988551928093065162972080453597091890914833033208873323158474562494741651242498125431003426225845685357662966812036614316235725901922307
  · decide
  · decide
  · decide +kernel
theorem ok26151 : complete 16 x26151 := fuse x26151 (by exact True.intro) (by exact True.intro) quick26151
theorem ok26152 : complete 16 x26152 := fuse x26152 ok26151 (by exact True.intro) (centerOK x26152 (by decide +kernel))
theorem ok26155 : complete 16 x26155 := fromValid x26155 (by decide +kernel)
private theorem quick26153 : headOK 16 x26153 := by
  unfold x26153
  rw [headOK]
  apply words_ok 262161 1439816487703945789664634819217006885571888333063280430629781504
  · decide
  · decide
  · decide +kernel
theorem ok26153 : complete 16 x26153 := fuse x26153 ok26152 ok26155 quick26153
theorem ok26150 : complete 16 x26150 := fuse x26150 ok26147 ok26153 (centerOK x26150 (by decide +kernel))
private theorem quick26143 : headOK 16 x26143 := by
  unfold x26143
  rw [headOK]
  apply words_ok 655397 1886981212410770676120777290498228001153736791179774730523508229005460950755853174547502582199589069723019952594976838678875770366158285214816756056030819911263550701569
  · decide
  · decide
  · decide +kernel
theorem ok26143 : complete 16 x26143 := fuse x26143 ok26137 ok26150 quick26143
theorem ok26157 : complete 16 x26157 := fromValid x26157 (by decide +kernel)
private theorem quick26159 : headOK 16 x26159 := by
  unfold x26159
  rw [headOK]
  apply words_ok 458781 17187457710275762386183188740296933385628045343206055826319544386292126319296099567532299090841109421097767626608701662560259
  · decide
  · decide
  · decide +kernel
theorem ok26159 : complete 16 x26159 := fuse x26159 (by exact True.intro) (by exact True.intro) quick26159
theorem ok26158 : complete 16 x26158 := fuse x26158 ok26157 ok26159 (centerOK x26158 (by decide +kernel))
theorem ok26162 : complete 16 x26162 := fromValid x26162 (by decide +kernel)
theorem ok26160 : complete 16 x26160 := fuse x26160 ok26158 ok26162 (centerOK x26160 (by decide +kernel))
theorem ok26166 : complete 16 x26166 := fromValid x26166 (by decide +kernel)
theorem ok26163 : complete 16 x26163 := fuse x26163 ok26160 ok26166 (centerOK x26163 (by decide +kernel))
theorem ok26170 : complete 16 x26170 := fromValid x26170 (by decide +kernel)
private theorem quick26171 : headOK 16 x26171 := by
  unfold x26171
  rw [headOK]
  apply words_ok 458777 78741026092191414917612388388701363730247318873368636470806395573058879415078272220782335880933146624
  · decide
  · decide
  · decide +kernel
theorem ok26171 : complete 16 x26171 := fuse x26171 ok26170 (by exact True.intro) quick26171
theorem ok26174 : complete 16 x26174 := fromValid x26174 (by decide +kernel)
theorem ok26172 : complete 16 x26172 := fuse x26172 ok26171 ok26174 (centerOK x26172 (by decide +kernel))
theorem ok26178 : complete 16 x26178 := fromValid x26178 (by decide +kernel)
theorem ok26175 : complete 16 x26175 := fuse x26175 ok26172 ok26178 (centerOK x26175 (by decide +kernel))
theorem ok26169 : complete 16 x26169 := fuse x26169 ok26163 ok26175 (centerOK x26169 (by decide +kernel))
theorem ok26156 : complete 16 x26156 := fuse x26156 ok26143 ok26169 (centerOK x26156 (by decide +kernel))
theorem ok26130 : complete 16 x26130 := fuse x26130 ok26105 ok26156 (centerOK x26130 (by decide +kernel))
theorem ok26079 : complete 16 x26079 := fuse x26079 ok26028 ok26130 (centerOK x26079 (by decide +kernel))
theorem ok25977 : complete 16 x25977 := fuse x25977 ok25875 ok26079 (centerOK x25977 (by decide +kernel))
#print axioms ok25977
end
end RectangleAudit.Double.Rapid.DB16
