import MemoWords
import MemoDB17P8
namespace RectangleAudit.Double.Rapid.DB17
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok2823 : complete 17 x2823 := fromValid x2823 (by decide +kernel)
theorem ok2825 : complete 17 x2825 := fromValid x2825 (by decide +kernel)
private theorem quick2826 : headOK 17 x2826 := by
  unfold x2826
  rw [headOK]
  apply words_ok 655397 1817717888750500349457822979559986250399757580733400874677692277798447187367923478812554901797129962142195943266148642802782253850099712
  · decide
  · decide
  · decide +kernel
theorem ok2826 : complete 17 x2826 := fuse x2826 ok2825 (by exact True.intro) quick2826
theorem ok2824 : complete 17 x2824 := fuse x2824 ok2823 ok2826 (centerOK x2824 (by decide +kernel))
theorem ok2828 : complete 17 x2828 := fromValid x2828 (by decide +kernel)
private theorem quick2829 : headOK 17 x2829 := by
  unfold x2829
  rw [headOK]
  apply words_ok 655397 709230365358003285128890780936455073921121550989927829423081203776110854699262679889476878614324896010336971612573172962772376075551035521956612489458868544988709388288
  · decide
  · decide
  · decide +kernel
theorem ok2829 : complete 17 x2829 := fuse x2829 ok2828 (by exact True.intro) quick2829
private theorem quick2831 : headOK 17 x2831 := by
  unfold x2831
  rw [headOK]
  apply words_ok 524317 709803864770748629811177360368947102107556347616563035248301917159355846484710780455235418835206283718037432198443035713067232460800
  · decide
  · decide
  · decide +kernel
theorem ok2831 : complete 17 x2831 := fuse x2831 (by exact True.intro) (by exact True.intro) quick2831
private theorem quick2832 : headOK 17 x2832 := by
  unfold x2832
  rw [headOK]
  apply words_ok 262161 3451715671728630470972257170519820541704347709845927122977719830380545
  · decide
  · decide
  · decide +kernel
theorem ok2832 : complete 17 x2832 := fuse x2832 ok2831 (by exact True.intro) quick2832
theorem ok2830 : complete 17 x2830 := fuse x2830 ok2829 ok2832 (centerOK x2830 (by decide +kernel))
theorem ok2827 : complete 17 x2827 := fuse x2827 ok2824 ok2830 (centerOK x2827 (by decide +kernel))
private theorem quick2834 : headOK 17 x2834 := by
  unfold x2834
  rw [headOK]
  apply words_ok 655397 31988557395087973548397925336909636172509619076580072298057574413235271228563348108753763395773168329004865752951918202109283936967603005357329350658
  · decide
  · decide
  · decide +kernel
theorem ok2834 : complete 17 x2834 := fuse x2834 (by exact True.intro) (by exact True.intro) quick2834
private theorem quick2835 : headOK 17 x2835 := by
  unfold x2835
  rw [headOK]
  apply words_ok 327699 3885337784451458141878415923026578371293116817342729556415297819599590526887137378304
  · decide
  · decide
  · decide +kernel
theorem ok2835 : complete 17 x2835 := fuse x2835 ok2834 (by exact True.intro) quick2835
theorem ok2837 : complete 17 x2837 := fromValid x2837 (by decide +kernel)
private theorem quick2838 : headOK 17 x2838 := by
  unfold x2838
  rw [headOK]
  apply words_ok 262161 5300541194335152988749892502245481111034946509803919878102200331309940738
  · decide
  · decide
  · decide +kernel
theorem ok2838 : complete 17 x2838 := fuse x2838 ok2837 (by exact True.intro) quick2838
private theorem quick2836 : headOK 17 x2836 := by
  unfold x2836
  rw [headOK]
  apply words_ok 917557 266112483367778006819839517660592821795446947004422332167735416040807777638147213020650799133792609106352092487509296637059178648640270605450550064046767881762460155848714303806340860989940447799007460242763783420757655224320
  · decide
  · decide
  · decide +kernel
theorem ok2836 : complete 17 x2836 := fuse x2836 ok2835 ok2838 quick2836
theorem ok2842 : complete 17 x2842 := fromValid x2842 (by decide +kernel)
theorem ok2839 : complete 17 x2839 := fuse x2839 ok2836 ok2842 (centerOK x2839 (by decide +kernel))
theorem ok2833 : complete 17 x2833 := fuse x2833 ok2827 ok2839 (centerOK x2833 (by decide +kernel))
theorem ok2846 : complete 17 x2846 := fromValid x2846 (by decide +kernel)
private theorem quick2848 : headOK 17 x2848 := by
  unfold x2848
  rw [headOK]
  apply words_ok 458777 183623259189713799832017739971045934019582439340843660080668299114249864615571523653114532436702888474968064
  · decide
  · decide
  · decide +kernel
theorem ok2848 : complete 17 x2848 := fuse x2848 (by exact True.intro) (by exact True.intro) quick2848
theorem ok2849 : complete 17 x2849 := fuse x2849 ok2848 (by exact True.intro) (centerOK x2849 (by decide +kernel))
theorem ok2847 : complete 17 x2847 := fuse x2847 ok2846 ok2849 (centerOK x2847 (by decide +kernel))
theorem ok2851 : complete 17 x2851 := fromValid x2851 (by decide +kernel)
private theorem quick2852 : headOK 17 x2852 := by
  unfold x2852
  rw [headOK]
  apply words_ok 458775 183479889279222408329574796752247737521350315043479610822694537553747937422317665585118006476760047140470785
  · decide
  · decide
  · decide +kernel
theorem ok2852 : complete 17 x2852 := fuse x2852 ok2851 (by exact True.intro) quick2852
private theorem quick2854 : headOK 17 x2854 := by
  unfold x2854
  rw [headOK]
  apply words_ok 262161 7067390365976434898472376238561119842881357567408866598630757008163209218
  · decide
  · decide
  · decide +kernel
theorem ok2854 : complete 17 x2854 := fuse x2854 (by exact True.intro) (by exact True.intro) quick2854
theorem ok2853 : complete 17 x2853 := fuse x2853 ok2852 ok2854 (centerOK x2853 (by decide +kernel))
theorem ok2850 : complete 17 x2850 := fuse x2850 ok2847 ok2853 (centerOK x2850 (by decide +kernel))
theorem ok2861 : complete 17 x2861 := fromValid x2861 (by decide +kernel)
theorem ok2855 : complete 17 x2855 := fuse x2855 ok2850 ok2861 (centerOK x2855 (by decide +kernel))
theorem ok2844 : complete 17 x2844 := fuse x2844 ok2833 ok2855 (centerOK x2844 (by decide +kernel))
theorem ok2868 : complete 17 x2868 := fromValid x2868 (by decide +kernel)
theorem ok2871 : complete 17 x2871 := fromValid x2871 (by decide +kernel)
private theorem quick2869 : headOK 17 x2869 := by
  unfold x2869
  rw [headOK]
  apply words_ok 1310797 27411421132256711515152994327341218073794702897379971815931535947773276192211732149345727304837923258005644565181439992547282198407616299234431991852420509152664521585176563432584723515295458104381675672408432764756324241766134181063888175448164047816556722792381684789122232377715215315670012288198361671463547327161964958337680042574459534028636178
  · decide
  · decide
  · decide +kernel
theorem ok2869 : complete 17 x2869 := fuse x2869 ok2868 ok2871 quick2869
theorem ok2874 : complete 17 x2874 := fromValid x2874 (by decide +kernel)
private theorem quick2876 : headOK 17 x2876 := by
  unfold x2876
  rw [headOK]
  apply words_ok 262161 862718910413029588607824440561516996440413812097939006182333591126018
  · decide
  · decide
  · decide +kernel
theorem ok2876 : complete 17 x2876 := fuse x2876 (by exact True.intro) (by exact True.intro) quick2876
private theorem quick2875 : headOK 17 x2875 := by
  unfold x2875
  rw [headOK]
  apply words_ok 458777 462193253681846129387049517449789143764828454059584115015886328883514579003014931024608760308029866735967638913024
  · decide
  · decide
  · decide +kernel
theorem ok2875 : complete 17 x2875 := fuse x2875 ok2874 ok2876 quick2875
theorem ok2872 : complete 17 x2872 := fuse x2872 ok2869 ok2875 (centerOK x2872 (by decide +kernel))
theorem ok2883 : complete 17 x2883 := fromValid x2883 (by decide +kernel)
theorem ok2877 : complete 17 x2877 := fuse x2877 ok2872 ok2883 (centerOK x2877 (by decide +kernel))
theorem ok2890 : complete 17 x2890 := fromValid x2890 (by decide +kernel)
private theorem quick2892 : headOK 17 x2892 := by
  unfold x2892
  rw [headOK]
  apply words_ok 262161 3451294422561956122546030821912090442893126029369603114198254707802115
  · decide
  · decide
  · decide +kernel
theorem ok2892 : complete 17 x2892 := fuse x2892 (by exact True.intro) (by exact True.intro) quick2892
theorem ok2893 : complete 17 x2893 := fuse x2893 ok2892 (by exact True.intro) (centerOK x2893 (by decide +kernel))
theorem ok2891 : complete 17 x2891 := fuse x2891 ok2890 ok2893 (centerOK x2891 (by decide +kernel))
theorem ok2896 : complete 17 x2896 := fromValid x2896 (by decide +kernel)
private theorem quick2898 : headOK 17 x2898 := by
  unfold x2898
  rw [headOK]
  apply words_ok 1441877 2604524047739059484304525401963974558795850254752064120591846483180640844500433251424569339146658619212264933747620306737062337995655268327735747866141707492075813585843790694274527976796126088235867046294488896712999377477047758253282197241027863556926557269018962371657219991518879000663341664766409225524099596604434760195686847153534023942647296394768930350464054657447678927962115
  · decide
  · decide
  · decide +kernel
theorem ok2898 : complete 17 x2898 := fuse x2898 (by exact True.intro) (by exact True.intro) quick2898
theorem ok2897 : complete 17 x2897 := fuse x2897 ok2896 ok2898 (centerOK x2897 (by decide +kernel))
private theorem quick2894 : headOK 17 x2894 := by
  unfold x2894
  rw [headOK]
  apply words_ok 1704039 347099144593375148277444535582491561555603581922181686783115396515984703689867287519901784236218013723557299581090372142738660177228796014108142091537374110806224432792370118297337892288811341564752714117621732182242459820330896377543002322011943101229867625499313683512277886232198787818569793920026535447833499577019818789260409480429587712374616868742070056505518449792210445124045600621028045978579761939984476895303513323182779551930765226975344782928936828928
  · decide
  · decide
  · decide +kernel
theorem ok2894 : complete 17 x2894 := fuse x2894 ok2891 ok2897 quick2894
theorem ok2902 : complete 17 x2902 := fromValid x2902 (by decide +kernel)
theorem ok2906 : complete 17 x2906 := fromValid x2906 (by decide +kernel)
private theorem quick2907 : headOK 17 x2907 := by
  unfold x2907
  rw [headOK]
  apply words_ok 458777 18780456168726547435165533430732677491885945084619850455713627492862804989940720442643799146496
  · decide
  · decide
  · decide +kernel
theorem ok2907 : complete 17 x2907 := fuse x2907 ok2906 (by exact True.intro) quick2907
theorem ok2909 : complete 17 x2909 := fromValid x2909 (by decide +kernel)
private theorem quick2908 : headOK 17 x2908 := by
  unfold x2908
  rw [headOK]
  apply words_ok 327699 972283825452521290946008811921676925426072663923639423964050899312488899186935332865
  · decide
  · decide
  · decide +kernel
theorem ok2908 : complete 17 x2908 := fuse x2908 ok2907 ok2909 quick2908
theorem ok2905 : complete 17 x2905 := fuse x2905 ok2902 ok2908 (centerOK x2905 (by decide +kernel))
theorem ok2899 : complete 17 x2899 := fuse x2899 ok2894 ok2905 (centerOK x2899 (by decide +kernel))
theorem ok2888 : complete 17 x2888 := fuse x2888 ok2877 ok2899 (centerOK x2888 (by decide +kernel))
theorem ok2866 : complete 17 x2866 := fuse x2866 ok2844 ok2888 (centerOK x2866 (by decide +kernel))
theorem ok2916 : complete 17 x2916 := fromValid x2916 (by decide +kernel)
theorem ok2927 : complete 17 x2927 := fromValid x2927 (by decide +kernel)
theorem ok2921 : complete 17 x2921 := fuse x2921 ok2916 ok2927 (centerOK x2921 (by decide +kernel))
theorem ok2935 : complete 17 x2935 := fromValid x2935 (by decide +kernel)
private theorem quick2939 : headOK 17 x2939 := by
  unfold x2939
  rw [headOK]
  apply words_ok 1835117 113125654095468544362253002276991071734133549370502845082552896266588670749395821436689531766244990474710919894569495207788516906982379039442008466021617449985934309655123064839847138141443533237176100578296113009177508476120867016367944251033216298114093789518717360223792891664589346361723530175363422499391725088385739425700721094923247429483422780948737343038861897609698398284761447748031046140315134444073656546232888017436877182675471177193562897228250170041264370368386179642214320308226
  · decide
  · decide
  · decide +kernel
theorem ok2939 : complete 17 x2939 := fuse x2939 (by exact True.intro) (by exact True.intro) quick2939
theorem ok2940 : complete 17 x2940 := fuse x2940 ok2939 (by exact True.intro) (centerOK x2940 (by decide +kernel))
private theorem quick2942 : headOK 17 x2942 := by
  unfold x2942
  rw [headOK]
  apply words_ok 1507411 1211331170018054961861797635221316605641547867760876902951134172563366452831153760241473971673544868833054141307372671537412080599832355077972547107343160387179130559704173948992045324667375410686279169704835989673154131646777360195427257060988163540444607926307494455469105709201191410924812207779335352633081222965935832328797247479474353633998526257230249986
  · decide
  · decide
  · decide +kernel
theorem ok2942 : complete 17 x2942 := fuse x2942 (by exact True.intro) (by exact True.intro) quick2942
private theorem quick2941 : headOK 17 x2941 := by
  unfold x2941
  rw [headOK]
  apply words_ok 1245257 4145201211970713966341132102559037237237324935401253643658233004980277821391086603714342529717000509833044831761213346290152661184029127664789945318326365710177548765924115502583962519600699339658263322588483854505444806939356861880881546795184659760987676700392686254453260138532412946971037472914959284661804844533254623068160
  · decide
  · decide
  · decide +kernel
theorem ok2941 : complete 17 x2941 := fuse x2941 ok2940 ok2942 quick2941
private theorem quick2938 : headOK 17 x2938 := by
  unfold x2938
  rw [headOK]
  apply words_ok 262161 2949772607264158246277369069839405463437675315721004410799703195648
  · decide
  · decide
  · decide +kernel
theorem ok2938 : complete 17 x2938 := fuse x2938 ok2935 ok2941 quick2938
private theorem quick2944 : headOK 17 x2944 := by
  unfold x2944
  rw [headOK]
  apply words_ok 917557 8756449251137179746872105695827296092361234252724566658597230891392701916211632686964407515953576732602054700671770033732820016935965234330520873963567386977524405435966935292104204638125882291256197815728419895925694414451093802543529066497
  · decide
  · decide
  · decide +kernel
theorem ok2944 : complete 17 x2944 := fuse x2944 (by exact True.intro) (by exact True.intro) quick2944
theorem ok2945 : complete 17 x2945 := fuse x2945 ok2944 (by exact True.intro) (centerOK x2945 (by decide +kernel))
private theorem quick2947 : headOK 17 x2947 := by
  unfold x2947
  rw [headOK]
  apply words_ok 524317 380892266717572520327598586508146711473921228174323580102335459559122827177471311014685844168202445158609386359036965847826435
  · decide
  · decide
  · decide +kernel
theorem ok2947 : complete 17 x2947 := fuse x2947 (by exact True.intro) (by exact True.intro) quick2947
theorem ok2948 : complete 17 x2948 := fuse x2948 ok2947 (by exact True.intro) (centerOK x2948 (by decide +kernel))
private theorem quick2946 : headOK 17 x2946 := by
  unfold x2946
  rw [headOK]
  apply words_ok 1507411 26576798528628614064753859253854884169812184198504799087874839847786916551616734906462330165041707221591095540401856847410701910729635783683543192325598868996290077384622220908180207373914288140329911647014304058363368073248989537537382990455149938219615166609998147589688234813669687210229174907363936968586948645531374239042089002053305992161448860940477829632214695936
  · decide
  · decide
  · decide +kernel
theorem ok2946 : complete 17 x2946 := fuse x2946 ok2945 ok2948 quick2946
theorem ok2951 : complete 17 x2951 := fromValid x2951 (by decide +kernel)
theorem ok2953 : complete 17 x2953 := fromValid x2953 (by decide +kernel)
private theorem quick2952 : headOK 17 x2952 := by
  unfold x2952
  rw [headOK]
  apply words_ok 852021 12718228212127407597171350302650025733616435966190868865178980805550464886602081210392941159645988712665192656823030464583783998588608928392212553774935149723221587255771934196114361999624570483168440460698187469837748208868872830320641
  · decide
  · decide
  · decide +kernel
theorem ok2952 : complete 17 x2952 := fuse x2952 ok2951 ok2953 quick2952
theorem ok2949 : complete 17 x2949 := fuse x2949 ok2946 ok2952 (centerOK x2949 (by decide +kernel))
private theorem quick2943 : headOK 17 x2943 := by
  unfold x2943
  rw [headOK]
  apply words_ok 1048637 84346957577309039443677527209826998395409959021361211490671492226625022917449235041126800349427523542731874596958146688165794941955301242950291286637683655330646094141185695910703262539132782681245616129463215627656171383825679789845157548880846179532800
  · decide
  · decide
  · decide +kernel
theorem ok2943 : complete 17 x2943 := fuse x2943 ok2938 ok2949 quick2943
theorem ok2932 : complete 17 x2932 := fuse x2932 ok2921 ok2943 (centerOK x2932 (by decide +kernel))
theorem ok2955 : complete 17 x2955 := fromValid x2955 (by decide +kernel)
private theorem quick2956 : headOK 17 x2956 := by
  unfold x2956
  rw [headOK]
  apply words_ok 262161 1684996666844034559095522764111952071550361418509559452048100950016
  · decide
  · decide
  · decide +kernel
theorem ok2956 : complete 17 x2956 := fuse x2956 ok2955 (by exact True.intro) quick2956
theorem ok2958 : complete 17 x2958 := fromValid x2958 (by decide +kernel)
private theorem quick2959 : headOK 17 x2959 := by
  unfold x2959
  rw [headOK]
  apply words_ok 1114177 290432989983587887028500245455077596605879245453848768349892367858914210922820036773258003816197948059090240163581587374431479132927882997135881992071966861892057701132738009830124517366383798422731629453639683683520984105058874557163084668328824418790735415415736560853134350483457
  · decide
  · decide
  · decide +kernel
theorem ok2959 : complete 17 x2959 := fuse x2959 ok2958 (by exact True.intro) quick2959
theorem ok2957 : complete 17 x2957 := fuse x2957 ok2956 ok2959 (centerOK x2957 (by decide +kernel))
theorem ok2961 : complete 17 x2961 := fromValid x2961 (by decide +kernel)
private theorem quick2962 : headOK 17 x2962 := by
  unfold x2962
  rw [headOK]
  apply words_ok 524319 30300142765027354514243316082665476125223533121100525720919939398799074345606145085981154015909339442058021677060653056
  · decide
  · decide
  · decide +kernel
theorem ok2962 : complete 17 x2962 := fuse x2962 ok2961 (by exact True.intro) quick2962
theorem ok2964 : complete 17 x2964 := fromValid x2964 (by decide +kernel)
theorem ok2963 : complete 17 x2963 := fuse x2963 ok2962 ok2964 (centerOK x2963 (by decide +kernel))
theorem ok2960 : complete 17 x2960 := fuse x2960 ok2957 ok2963 (centerOK x2960 (by decide +kernel))
theorem ok2967 : complete 17 x2967 := fromValid x2967 (by decide +kernel)
theorem ok2969 : complete 17 x2969 := fromValid x2969 (by decide +kernel)
private theorem quick2970 : headOK 17 x2970 := by
  unfold x2970
  rw [headOK]
  apply words_ok 720939 7984271080838842170936669116187528201246886887696430585355558758903291203115151786525526844465501108174922946022425802311012413386833282348249947038989423271320478805181475350084646324467138560
  · decide
  · decide
  · decide +kernel
theorem ok2970 : complete 17 x2970 := fuse x2970 ok2969 (by exact True.intro) quick2970
theorem ok2968 : complete 17 x2968 := fuse x2968 ok2967 ok2970 (centerOK x2968 (by decide +kernel))
theorem ok2973 : complete 17 x2973 := fromValid x2973 (by decide +kernel)
private theorem quick2975 : headOK 17 x2975 := by
  unfold x2975
  rw [headOK]
  apply words_ok 720939 253529142362766928262478562530803873992941875467100916957646248420186688484472503923859723537742215716424864755688062587176645613086345648769306863261657129158933475227414298624
  · decide
  · decide
  · decide +kernel
theorem ok2975 : complete 17 x2975 := fuse x2975 (by exact True.intro) (by exact True.intro) quick2975
theorem ok2974 : complete 17 x2974 := fuse x2974 ok2973 ok2975 (centerOK x2974 (by decide +kernel))
theorem ok2971 : complete 17 x2971 := fuse x2971 ok2968 ok2974 (centerOK x2971 (by decide +kernel))
theorem ok2965 : complete 17 x2965 := fuse x2965 ok2960 ok2971 (centerOK x2965 (by decide +kernel))
theorem ok2979 : complete 17 x2979 := fromValid x2979 (by decide +kernel)
theorem ok2983 : complete 17 x2983 := fromValid x2983 (by decide +kernel)
private theorem quick2984 : headOK 17 x2984 := by
  unfold x2984
  rw [headOK]
  apply words_ok 524317 347049239783225054666446726004103787983234220571830722170872991155728438717645772503040275517789796292084489472779177018217725952
  · decide
  · decide
  · decide +kernel
theorem ok2984 : complete 17 x2984 := fuse x2984 ok2983 (by exact True.intro) quick2984
theorem ok2986 : complete 17 x2986 := fromValid x2986 (by decide +kernel)
theorem ok2985 : complete 17 x2985 := fuse x2985 ok2984 ok2986 (centerOK x2985 (by decide +kernel))
theorem ok2982 : complete 17 x2982 := fuse x2982 ok2979 ok2985 (centerOK x2982 (by decide +kernel))
theorem ok2993 : complete 17 x2993 := fromValid x2993 (by decide +kernel)
theorem ok2987 : complete 17 x2987 := fuse x2987 ok2982 ok2993 (centerOK x2987 (by decide +kernel))
theorem ok2976 : complete 17 x2976 := fuse x2976 ok2965 ok2987 (centerOK x2976 (by decide +kernel))
theorem ok2954 : complete 17 x2954 := fuse x2954 ok2932 ok2976 (centerOK x2954 (by decide +kernel))
theorem ok2910 : complete 17 x2910 := fuse x2910 ok2866 ok2954 (centerOK x2910 (by decide +kernel))
theorem ok3004 : complete 17 x3004 := fromValid x3004 (by decide +kernel)
private theorem quick3010 : headOK 17 x3010 := by
  unfold x3010
  rw [headOK]
  apply words_ok 655397 1179478429949872043918647972004417021567476326925335910258825481193612869517538297896894350082131819207668817233204575316600631722633014658806511453855211038679960190977
  · decide
  · decide
  · decide +kernel
theorem ok3010 : complete 17 x3010 := fuse x3010 (by exact True.intro) (by exact True.intro) quick3010
theorem ok3011 : complete 17 x3011 := fuse x3011 ok3010 (by exact True.intro) (centerOK x3011 (by decide +kernel))
private theorem quick3013 : headOK 17 x3013 := by
  unfold x3013
  rw [headOK]
  apply words_ok 458777 1385226780341993409806685003520673922834834721762250838726813866745597253941403180496289020021952859276891691941888
  · decide
  · decide
  · decide +kernel
theorem ok3013 : complete 17 x3013 := fuse x3013 (by exact True.intro) (by exact True.intro) quick3013
theorem ok3014 : complete 17 x3014 := fuse x3014 ok3013 (by exact True.intro) (centerOK x3014 (by decide +kernel))
theorem ok3012 : complete 17 x3012 := fuse x3012 ok3011 ok3014 (centerOK x3012 (by decide +kernel))
theorem ok3018 : complete 17 x3018 := fromValid x3018 (by decide +kernel)
theorem ok3015 : complete 17 x3015 := fuse x3015 ok3012 ok3018 (centerOK x3015 (by decide +kernel))
theorem ok3009 : complete 17 x3009 := fuse x3009 ok3004 ok3015 (centerOK x3009 (by decide +kernel))
theorem ok3023 : complete 17 x3023 := fromValid x3023 (by decide +kernel)
private theorem quick3027 : headOK 17 x3027 := by
  unfold x3027
  rw [headOK]
  apply words_ok 262161 8835963287973619334235873710768017953540380547419856618121218667065638912
  · decide
  · decide
  · decide +kernel
theorem ok3027 : complete 17 x3027 := fuse x3027 (by exact True.intro) (by exact True.intro) quick3027
theorem ok3028 : complete 17 x3028 := fuse x3028 ok3027 (by exact True.intro) (centerOK x3028 (by decide +kernel))
theorem ok3030 : complete 17 x3030 := fromValid x3030 (by decide +kernel)
theorem ok3029 : complete 17 x3029 := fuse x3029 ok3028 ok3030 (centerOK x3029 (by decide +kernel))
theorem ok3026 : complete 17 x3026 := fuse x3026 ok3023 ok3029 (centerOK x3026 (by decide +kernel))
theorem ok3037 : complete 17 x3037 := fromValid x3037 (by decide +kernel)
theorem ok3031 : complete 17 x3031 := fuse x3031 ok3026 ok3037 (centerOK x3031 (by decide +kernel))
private theorem quick3020 : headOK 17 x3020 := by
  unfold x3020
  rw [headOK]
  apply words_ok 327699 1660922010881276223940169200683215295616591902251615992202056246446375481460654082
  · decide
  · decide
  · decide +kernel
theorem ok3020 : complete 17 x3020 := fuse x3020 ok3009 ok3031 quick3020
theorem ok3044 : complete 17 x3044 := fromValid x3044 (by decide +kernel)
theorem ok3047 : complete 17 x3047 := fromValid x3047 (by decide +kernel)
private theorem quick3045 : headOK 17 x3045 := by
  unfold x3045
  rw [headOK]
  apply words_ok 655401 20771891412191376860678432821925795709238629577026477876994871735269933323545436996382092787825471684391035461134481133677955836747216977905600022835825195133678234321984278342139907
  · decide
  · decide
  · decide +kernel
theorem ok3045 : complete 17 x3045 := fuse x3045 ok3044 ok3047 quick3045
theorem ok3051 : complete 17 x3051 := fromValid x3051 (by decide +kernel)
theorem ok3048 : complete 17 x3048 := fuse x3048 ok3045 ok3051 (centerOK x3048 (by decide +kernel))
theorem ok3056 : complete 17 x3056 := fromValid x3056 (by decide +kernel)
theorem ok3061 : complete 17 x3061 := fromValid x3061 (by decide +kernel)
private theorem quick3063 : headOK 17 x3063 := by
  unfold x3063
  rw [headOK]
  apply words_ok 1048637 22522550486418799347959636546102216649335281594570644551656473694320419982209848735617068177946135854770826845726097727450045961982167464549764398886567648223460284184653016539022623865781399837078871670021494898925829252309293582668591258417278099778437120
  · decide
  · decide
  · decide +kernel
theorem ok3063 : complete 17 x3063 := fuse x3063 (by exact True.intro) (by exact True.intro) quick3063
theorem ok3062 : complete 17 x3062 := fuse x3062 ok3061 ok3063 (centerOK x3062 (by decide +kernel))
theorem ok3059 : complete 17 x3059 := fuse x3059 ok3056 ok3062 (centerOK x3059 (by decide +kernel))
theorem ok3053 : complete 17 x3053 := fuse x3053 ok3048 ok3059 (centerOK x3053 (by decide +kernel))
theorem ok3067 : complete 17 x3067 := fromValid x3067 (by decide +kernel)
theorem ok3072 : complete 17 x3072 := fromValid x3072 (by decide +kernel)
private theorem quick3074 : headOK 17 x3074 := by
  unfold x3074
  rw [headOK]
  apply words_ok 458777 154440160243207273066012244044866803267657815533083173210569060206740349419872054718294946724257659606802829934592
  · decide
  · decide
  · decide +kernel
theorem ok3074 : complete 17 x3074 := fuse x3074 (by exact True.intro) (by exact True.intro) quick3074
theorem ok3073 : complete 17 x3073 := fuse x3073 ok3072 ok3074 (centerOK x3073 (by decide +kernel))
theorem ok3070 : complete 17 x3070 := fuse x3070 ok3067 ok3073 (centerOK x3070 (by decide +kernel))
theorem ok3077 : complete 17 x3077 := fromValid x3077 (by decide +kernel)
theorem ok3079 : complete 17 x3079 := fromValid x3079 (by decide +kernel)
private theorem quick3080 : headOK 17 x3080 := by
  unfold x3080
  rw [headOK]
  apply words_ok 262161 5300542879332321902891528548817399726994102396541983020086045303786962944
  · decide
  · decide
  · decide +kernel
theorem ok3080 : complete 17 x3080 := fuse x3080 ok3079 (by exact True.intro) quick3080
theorem ok3078 : complete 17 x3078 := fuse x3078 ok3077 ok3080 (centerOK x3078 (by decide +kernel))
theorem ok3084 : complete 17 x3084 := fromValid x3084 (by decide +kernel)
theorem ok3081 : complete 17 x3081 := fuse x3081 ok3078 ok3084 (centerOK x3081 (by decide +kernel))
private theorem quick3075 : headOK 17 x3075 := by
  unfold x3075
  rw [headOK]
  apply words_ok 327699 231640910829603009289321063125394349569486188046011134456737677733499030732800
  · decide
  · decide
  · decide +kernel
theorem ok3075 : complete 17 x3075 := fuse x3075 ok3070 ok3081 quick3075
theorem ok3064 : complete 17 x3064 := fuse x3064 ok3053 ok3075 (centerOK x3064 (by decide +kernel))
theorem ok3042 : complete 17 x3042 := fuse x3042 ok3020 ok3064 (centerOK x3042 (by decide +kernel))
theorem ok3092 : complete 17 x3092 := fromValid x3092 (by decide +kernel)
theorem ok3099 : complete 17 x3099 := fromValid x3099 (by decide +kernel)
theorem ok3102 : complete 17 x3102 := fromValid x3102 (by decide +kernel)
private theorem quick3100 : headOK 17 x3100 := by
  unfold x3100
  rw [headOK]
  apply words_ok 458777 154289853517909747739427317286672285813641197729532259033765209201328767974409844883885849458567851292429264093186
  · decide
  · decide
  · decide +kernel
theorem ok3100 : complete 17 x3100 := fuse x3100 ok3099 ok3102 quick3100
theorem ok3106 : complete 17 x3106 := fromValid x3106 (by decide +kernel)
theorem ok3103 : complete 17 x3103 := fuse x3103 ok3100 ok3106 (centerOK x3103 (by decide +kernel))
theorem ok3097 : complete 17 x3097 := fuse x3097 ok3092 ok3103 (centerOK x3097 (by decide +kernel))
theorem ok3110 : complete 17 x3110 := fromValid x3110 (by decide +kernel)
private theorem quick3112 : headOK 17 x3112 := by
  unfold x3112
  rw [headOK]
  apply words_ok 327699 1423663737283230564307165289988918678788871750878049007851984345997115453807394817
  · decide
  · decide
  · decide +kernel
theorem ok3112 : complete 17 x3112 := fuse x3112 (by exact True.intro) (by exact True.intro) quick3112
theorem ok3113 : complete 17 x3113 := fuse x3113 ok3112 (by exact True.intro) (centerOK x3113 (by decide +kernel))
private theorem quick3111 : headOK 17 x3111 := by
  unfold x3111
  rw [headOK]
  apply words_ok 524317 28858891257125683056826920947875908059945466555882452616488593313257006929937877158314163387833048204128245055488
  · decide
  · decide
  · decide +kernel
theorem ok3111 : complete 17 x3111 := fuse x3111 ok3110 ok3113 quick3111
theorem ok3117 : complete 17 x3117 := fromValid x3117 (by decide +kernel)
private theorem quick3114 : headOK 17 x3114 := by
  unfold x3114
  rw [headOK]
  apply words_ok 327699 452312875582705172746051565679949112712113892634870703957993832618230087681
  · decide
  · decide
  · decide +kernel
theorem ok3114 : complete 17 x3114 := fuse x3114 ok3111 ok3117 quick3114
private theorem quick3120 : headOK 17 x3120 := by
  unfold x3120
  rw [headOK]
  apply words_ok 3866857 18122985135014267734211348036000882691880742270335991420508787330797309242071897573779889437908451896252981867693129531023128996914718342280239811248020593871221269176165821497343656938452591817912156772178929685909058245656640221986178220026048175334647485671480919226074183018190047301434932289031266380177855587005484923096320209739015361368387682153238458112275013005628596671434536946174729701559565039728786699803681782195061303340352591391437545120894841509283980596874049230392081537937547636656824539133661596275861672183522453789513016840692636371773909679393615028314070872024784572246172993127726015325449183462510599259493620161436351085539072698169878331382119878665099961356779750939244881603797335654036561840343097977617015122134080472145337254406626432965261180867166725918663885464077732816524714077766415501270518350487683446161683508380589345935213753085495314420556012032351318224784985209007220586378748471048711698166976165704333357139005800280148737539882546101712766345458990947948068787675000481318320830054508448951399788576782
  · decide
  · decide
  · decide +kernel
theorem ok3120 : complete 17 x3120 := fuse x3120 (by exact True.intro) (by exact True.intro) quick3120
private theorem quick3121 : headOK 17 x3121 := by
  unfold x3121
  rw [headOK]
  apply words_ok 262161 4313592290098982842272466501813925381513362134051712688063168978681856
  · decide
  · decide
  · decide +kernel
theorem ok3121 : complete 17 x3121 := fuse x3121 ok3120 (by exact True.intro) quick3121
theorem ok3123 : complete 17 x3123 := fromValid x3123 (by decide +kernel)
private theorem quick3124 : headOK 17 x3124 := by
  unfold x3124
  rw [headOK]
  apply words_ok 720939 15968544337219291429733368467931889221160231705557745329931637090374489530899569719176338163665968588448210901058753176063117489298947590954919410071771775894245921837113319880029903595275091968
  · decide
  · decide
  · decide +kernel
theorem ok3124 : complete 17 x3124 := fuse x3124 ok3123 (by exact True.intro) quick3124
private theorem quick3122 : headOK 17 x3122 := by
  unfold x3122
  rw [headOK]
  apply words_ok 720939 7245370344194386720392327748842177365662368763385644153582132884902604907951891670520906896579718525365501195517795854614048766074259202942273712801411712753723943818670333612770813077028864
  · decide
  · decide
  · decide +kernel
theorem ok3122 : complete 17 x3122 := fuse x3122 ok3121 ok3124 quick3122
private theorem quick3126 : headOK 17 x3126 := by
  unfold x3126
  rw [headOK]
  apply words_ok 852015 1465389699996952085141223925532277764163675948649540542170583087295042131220855964300675480273246266856967467884563734959921728613909406857372981262659395342035949589397772821852010580475824893012116573069238259941377
  · decide
  · decide
  · decide +kernel
theorem ok3126 : complete 17 x3126 := fuse x3126 (by exact True.intro) (by exact True.intro) quick3126
theorem ok3127 : complete 17 x3127 := fuse x3127 ok3126 (by exact True.intro) (centerOK x3127 (by decide +kernel))
private theorem quick3129 : headOK 17 x3129 := by
  unfold x3129
  rw [headOK]
  apply words_ok 262161 2588577157653827253789755426424630594477223018015730483907501171474432
  · decide
  · decide
  · decide +kernel
theorem ok3129 : complete 17 x3129 := fuse x3129 (by exact True.intro) (by exact True.intro) quick3129
theorem ok3128 : complete 17 x3128 := fuse x3128 ok3127 ok3129 (centerOK x3128 (by decide +kernel))
theorem ok3125 : complete 17 x3125 := fuse x3125 ok3122 ok3128 (centerOK x3125 (by decide +kernel))
private theorem quick3119 : headOK 17 x3119 := by
  unfold x3119
  rw [headOK]
  apply words_ok 524317 10571308496572456495204137556137967795380700412812356668927492069275429361923300989227385257663369922796847104
  · decide
  · decide
  · decide +kernel
theorem ok3119 : complete 17 x3119 := fuse x3119 ok3114 ok3125 quick3119
theorem ok3108 : complete 17 x3108 := fuse x3108 ok3097 ok3119 (centerOK x3108 (by decide +kernel))
theorem ok3131 : complete 17 x3131 := fromValid x3131 (by decide +kernel)
private theorem quick3132 : headOK 17 x3132 := by
  unfold x3132
  rw [headOK]
  apply words_ok 458781 13228224345562831905104241627219838833549811823781608666546465972573900239507244314503707578212374608408379230679816107720705
  · decide
  · decide
  · decide +kernel
theorem ok3132 : complete 17 x3132 := fuse x3132 ok3131 (by exact True.intro) quick3132
theorem ok3135 : complete 17 x3135 := fromValid x3135 (by decide +kernel)
theorem ok3133 : complete 17 x3133 := fuse x3133 ok3132 ok3135 (centerOK x3133 (by decide +kernel))
theorem ok3139 : complete 17 x3139 := fromValid x3139 (by decide +kernel)
theorem ok3136 : complete 17 x3136 := fuse x3136 ok3133 ok3139 (centerOK x3136 (by decide +kernel))
theorem ok3144 : complete 17 x3144 := fromValid x3144 (by decide +kernel)
theorem ok3148 : complete 17 x3148 := fromValid x3148 (by decide +kernel)
private theorem quick3149 : headOK 17 x3149 := by
  unfold x3149
  rw [headOK]
  apply words_ok 720937 3263975750357377166764752338369479635874548032364852551097628950920670244961430309868568576155878726292487195017560024735999205716634379041834817389744242203825585903750068651538971230209
  · decide
  · decide
  · decide +kernel
theorem ok3149 : complete 17 x3149 := fuse x3149 ok3148 (by exact True.intro) quick3149
theorem ok3151 : complete 17 x3151 := fromValid x3151 (by decide +kernel)
theorem ok3150 : complete 17 x3150 := fuse x3150 ok3149 ok3151 (centerOK x3150 (by decide +kernel))
theorem ok3147 : complete 17 x3147 := fuse x3147 ok3144 ok3150 (centerOK x3147 (by decide +kernel))
theorem ok3141 : complete 17 x3141 := fuse x3141 ok3136 ok3147 (centerOK x3141 (by decide +kernel))
private theorem quick3153 : headOK 17 x3153 := by
  unfold x3153
  rw [headOK]
  apply words_ok 327699 474400189605284452650370325582090936776243392866516889990836323771204832401162240
  · decide
  · decide
  · decide +kernel
theorem ok3153 : complete 17 x3153 := fuse x3153 (by exact True.intro) (by exact True.intro) quick3153
theorem ok3154 : complete 17 x3154 := fuse x3154 ok3153 (by exact True.intro) (centerOK x3154 (by decide +kernel))
private theorem quick3156 : headOK 17 x3156 := by
  unfold x3156
  rw [headOK]
  apply words_ok 262161 421249166772476148287494750000958154617564538022481879737282068480
  · decide
  · decide
  · decide +kernel
theorem ok3156 : complete 17 x3156 := fuse x3156 (by exact True.intro) (by exact True.intro) quick3156
theorem ok3157 : complete 17 x3157 := fuse x3157 ok3156 (by exact True.intro) (centerOK x3157 (by decide +kernel))
theorem ok3155 : complete 17 x3155 := fuse x3155 ok3154 ok3157 (centerOK x3155 (by decide +kernel))
private theorem quick3159 : headOK 17 x3159 := by
  unfold x3159
  rw [headOK]
  apply words_ok 1638497 7199437258264483066273478747759547234578458302144023645824539216281872965595391928255992359823659118537251393386987527869941393726157144586743862752199041529229473776737709896826117477610822120721117918048121395297056957200033427891535048548365882772121743126286920882184436291100446912032366004410472684381252372029798714146869316515977220694048710334001247419865909108698344471922161549483158516247104120594473561560487226245125
  · decide
  · decide
  · decide +kernel
theorem ok3159 : complete 17 x3159 := fuse x3159 (by exact True.intro) (by exact True.intro) quick3159
theorem ok3160 : complete 17 x3160 := fuse x3160 ok3159 (by exact True.intro) (centerOK x3160 (by decide +kernel))
theorem ok3162 : complete 17 x3162 := fromValid x3162 (by decide +kernel)
theorem ok3161 : complete 17 x3161 := fuse x3161 ok3160 ok3162 (centerOK x3161 (by decide +kernel))
private theorem quick3158 : headOK 17 x3158 := by
  unfold x3158
  rw [headOK]
  apply words_ok 655401 62242733533214894377686118143089873009155439302161092766227477053320558398752180505815348353778982104278474845752556131673013580382047939135209840996178146346043908880004986727038980
  · decide
  · decide
  · decide +kernel
theorem ok3158 : complete 17 x3158 := fuse x3158 ok3155 ok3161 quick3158
theorem ok3166 : complete 17 x3166 := fromValid x3166 (by decide +kernel)
theorem ok3170 : complete 17 x3170 := fromValid x3170 (by decide +kernel)
private theorem quick3171 : headOK 17 x3171 := by
  unfold x3171
  rw [headOK]
  apply words_ok 458775 71671836021663810060920972926446531451240135885554943952647396216424386103841834193981321018166374105088
  · decide
  · decide
  · decide +kernel
theorem ok3171 : complete 17 x3171 := fuse x3171 ok3170 (by exact True.intro) quick3171
private theorem quick3173 : headOK 17 x3173 := by
  unfold x3173
  rw [headOK]
  apply words_ok 262161 864403290015517388451621464477661427821311054948789271984772451729409
  · decide
  · decide
  · decide +kernel
theorem ok3173 : complete 17 x3173 := fuse x3173 (by exact True.intro) (by exact True.intro) quick3173
theorem ok3172 : complete 17 x3172 := fuse x3172 ok3171 ok3173 (centerOK x3172 (by decide +kernel))
theorem ok3169 : complete 17 x3169 := fuse x3169 ok3166 ok3172 (centerOK x3169 (by decide +kernel))
private theorem quick3163 : headOK 17 x3163 := by
  unfold x3163
  rw [headOK]
  apply words_ok 262161 4316540622588458485086715137154294774398604917513305869687042437283842
  · decide
  · decide
  · decide +kernel
theorem ok3163 : complete 17 x3163 := fuse x3163 ok3158 ok3169 quick3163
theorem ok3152 : complete 17 x3152 := fuse x3152 ok3141 ok3163 (centerOK x3152 (by decide +kernel))
private theorem quick3130 : headOK 17 x3130 := by
  unfold x3130
  rw [headOK]
  apply words_ok 327699 26992856767718847997331275842322429356925299147976392143238668025857
  · decide
  · decide
  · decide +kernel
theorem ok3130 : complete 17 x3130 := fuse x3130 ok3108 ok3152 quick3130
theorem ok3086 : complete 17 x3086 := fuse x3086 ok3042 ok3130 (centerOK x3086 (by decide +kernel))
theorem ok2998 : complete 17 x2998 := fuse x2998 ok2910 ok3086 (centerOK x2998 (by decide +kernel))
#print axioms ok2998
end
end RectangleAudit.Double.Rapid.DB17
