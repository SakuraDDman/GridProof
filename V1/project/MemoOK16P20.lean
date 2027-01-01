import MemoWords
import MemoDB16P20
namespace RectangleAudit.Double.Rapid.DB16
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok8184 : complete 16 x8184 := fromValid x8184 (by decide +kernel)
private theorem quick8187 : headOK 16 x8187 := by
  unfold x8187
  rw [headOK]
  apply words_ok 458775 7129627374172370471236363099035683787409693345640643560154479005759280995720850570391584769
  · decide
  · decide
  · decide +kernel
theorem ok8187 : complete 16 x8187 := fuse x8187 (by exact True.intro) (by exact True.intro) quick8187
theorem ok8188 : complete 16 x8188 := fuse x8188 ok8187 (by exact True.intro) (centerOK x8188 (by decide +kernel))
theorem ok8186 : complete 16 x8186 := fuse x8186 ok8184 ok8188 (centerOK x8186 (by decide +kernel))
private theorem quick8190 : headOK 16 x8190 := by
  unfold x8190
  rw [headOK]
  apply words_ok 262161 6041555548843670436849046236520266010179167409143574438085526049259520
  · decide
  · decide
  · decide +kernel
theorem ok8190 : complete 16 x8190 := fuse x8190 (by exact True.intro) (by exact True.intro) quick8190
theorem ok8191 : complete 16 x8191 := fuse x8191 ok8190 (by exact True.intro) (centerOK x8191 (by decide +kernel))
theorem ok8193 : complete 16 x8193 := fromValid x8193 (by decide +kernel)
private theorem quick8194 : headOK 16 x8194 := by
  unfold x8194
  rw [headOK]
  apply words_ok 262161 58460065501405554262188506636338077127011825876993
  · decide
  · decide
  · decide +kernel
theorem ok8194 : complete 16 x8194 := fuse x8194 ok8193 (by exact True.intro) quick8194
theorem ok8192 : complete 16 x8192 := fuse x8192 ok8191 ok8194 (centerOK x8192 (by decide +kernel))
theorem ok8189 : complete 16 x8189 := fuse x8189 ok8186 ok8192 (centerOK x8189 (by decide +kernel))
theorem ok8197 : complete 16 x8197 := fromValid x8197 (by decide +kernel)
theorem ok8201 : complete 16 x8201 := fromValid x8201 (by decide +kernel)
private theorem quick8199 : headOK 16 x8199 := by
  unfold x8199
  rw [headOK]
  apply words_ok 458781 8137598977699256926658928810108032708738657615782343965446826118820280296967615159002700072079498487187642313329847336169373698
  · decide
  · decide
  · decide +kernel
theorem ok8199 : complete 16 x8199 := fuse x8199 ok8197 ok8201 quick8199
theorem ok8204 : complete 16 x8204 := fromValid x8204 (by decide +kernel)
private theorem quick8206 : headOK 16 x8206 := by
  unfold x8206
  rw [headOK]
  apply words_ok 458777 1077398606968506222926395289522199165640826348968614214781825293156875874325247502349413936149871199469665970552836
  · decide
  · decide
  · decide +kernel
theorem ok8206 : complete 16 x8206 := fuse x8206 (by exact True.intro) (by exact True.intro) quick8206
private theorem quick8207 : headOK 16 x8207 := by
  unfold x8207
  rw [headOK]
  apply words_ok 262161 842498333348601165040303191590827582742571085824067972089075728384
  · decide
  · decide
  · decide +kernel
theorem ok8207 : complete 16 x8207 := fuse x8207 ok8206 (by exact True.intro) quick8207
private theorem quick8205 : headOK 16 x8205 := by
  unfold x8205
  rw [headOK]
  apply words_ok 655397 731073491632935340144334217716237156828844069039399345107852558186544062671504528397518937056818795546950301237816520317438556481088618755295776916865704702050304
  · decide
  · decide
  · decide +kernel
theorem ok8205 : complete 16 x8205 := fuse x8205 ok8204 ok8207 quick8205
theorem ok8202 : complete 16 x8202 := fuse x8202 ok8199 ok8205 (centerOK x8202 (by decide +kernel))
private theorem quick8195 : headOK 16 x8195 := by
  unfold x8195
  rw [headOK]
  apply words_ok 524317 1597231204899860441831049217430187342893421938909652633324246053347698272196090834739846184731344636867878253699650068396939996561409
  · decide
  · decide
  · decide +kernel
theorem ok8195 : complete 16 x8195 := fuse x8195 ok8189 ok8202 quick8195
private theorem quick8209 : headOK 16 x8209 := by
  unfold x8209
  rw [headOK]
  apply words_ok 720937 3537114630689481361235197071654407072789587322150745730345344530280333475058011835481485647489787187329934142714763324847058773479877826378603448562493135250118323996391013724141127729152
  · decide
  · decide
  · decide +kernel
theorem ok8209 : complete 16 x8209 := fuse x8209 (by exact True.intro) (by exact True.intro) quick8209
theorem ok8211 : complete 16 x8211 := fromValid x8211 (by decide +kernel)
theorem ok8210 : complete 16 x8210 := fuse x8210 ok8209 ok8211 (centerOK x8210 (by decide +kernel))
theorem ok8214 : complete 16 x8214 := fromValid x8214 (by decide +kernel)
private theorem quick8212 : headOK 16 x8212 := by
  unfold x8212
  rw [headOK]
  apply words_ok 327699 810601163807759132066424652537527159051055534014682262949962060683512882790401
  · decide
  · decide
  · decide +kernel
theorem ok8212 : complete 16 x8212 := fuse x8212 ok8210 ok8214 quick8212
theorem ok8218 : complete 16 x8218 := fromValid x8218 (by decide +kernel)
theorem ok8215 : complete 16 x8215 := fuse x8215 ok8212 ok8218 (centerOK x8215 (by decide +kernel))
theorem ok8222 : complete 16 x8222 := fromValid x8222 (by decide +kernel)
theorem ok8224 : complete 16 x8224 := fromValid x8224 (by decide +kernel)
private theorem quick8223 : headOK 16 x8223 := by
  unfold x8223
  rw [headOK]
  apply words_ok 458777 1077999833833851642267094709771080010551222327161709947861989473113116332958129284199461955624600159831864522047488
  · decide
  · decide
  · decide +kernel
theorem ok8223 : complete 16 x8223 := fuse x8223 ok8222 ok8224 quick8223
theorem ok8227 : complete 16 x8227 := fromValid x8227 (by decide +kernel)
theorem ok8225 : complete 16 x8225 := fuse x8225 ok8223 ok8227 (centerOK x8225 (by decide +kernel))
theorem ok8230 : complete 16 x8230 := fromValid x8230 (by decide +kernel)
private theorem quick8232 : headOK 16 x8232 := by
  unfold x8232
  rw [headOK]
  apply words_ok 262161 2588576129815835495346561901830162546125128574014267347569601362788352
  · decide
  · decide
  · decide +kernel
theorem ok8232 : complete 16 x8232 := fuse x8232 (by exact True.intro) (by exact True.intro) quick8232
private theorem quick8233 : headOK 16 x8233 := by
  unfold x8233
  rw [headOK]
  apply words_ok 1048637 3323741797680667928154906253851727903182641122473972196840513649699659699103631553618516709092292268760368942546873687611706784464130305069184704462877246991531283989308857021384235876210813685969246971427284218319346666925591550860155658540540282999814715632821079756496764932
  · decide
  · decide
  · decide +kernel
theorem ok8233 : complete 16 x8233 := fuse x8233 ok8232 (by exact True.intro) quick8233
theorem ok8231 : complete 16 x8231 := fuse x8231 ok8230 ok8233 (centerOK x8231 (by decide +kernel))
theorem ok8228 : complete 16 x8228 := fuse x8228 ok8225 ok8231 (centerOK x8228 (by decide +kernel))
theorem ok8221 : complete 16 x8221 := fuse x8221 ok8215 ok8228 (centerOK x8221 (by decide +kernel))
theorem ok8208 : complete 16 x8208 := fuse x8208 ok8195 ok8221 (centerOK x8208 (by decide +kernel))
theorem ok8235 : complete 16 x8235 := fromValid x8235 (by decide +kernel)
private theorem quick8237 : headOK 16 x8237 := by
  unfold x8237
  rw [headOK]
  apply words_ok 917551 4176357574834464362050493846778589341329723559024268516596867665381261576475069614719751177050122619321396332920989876863940315920225908162604793203414028073476399723481731436538086979521825270420075966365702
  · decide
  · decide
  · decide +kernel
theorem ok8237 : complete 16 x8237 := fuse x8237 (by exact True.intro) (by exact True.intro) quick8237
theorem ok8236 : complete 16 x8236 := fuse x8236 ok8235 ok8237 (centerOK x8236 (by decide +kernel))
theorem ok8239 : complete 16 x8239 := fromValid x8239 (by decide +kernel)
private theorem quick8240 : headOK 16 x8240 := by
  unfold x8240
  rw [headOK]
  apply words_ok 720937 1904926670930330474264919636595345637471069542989091427639301277407401228238062739478454417001987127446733477944924281665755677827893154934760116702195660314759323847911870300103494336512
  · decide
  · decide
  · decide +kernel
theorem ok8240 : complete 16 x8240 := fuse x8240 ok8239 (by exact True.intro) quick8240
theorem ok8238 : complete 16 x8238 := fuse x8238 ok8236 ok8240 (centerOK x8238 (by decide +kernel))
theorem ok8244 : complete 16 x8244 := fromValid x8244 (by decide +kernel)
private theorem quick8241 : headOK 16 x8241 := by
  unfold x8241
  rw [headOK]
  apply words_ok 458777 1385226780341993409806685003520673923240107006506075643711798682323143269011186220170556988080469169476940024774657
  · decide
  · decide
  · decide +kernel
theorem ok8241 : complete 16 x8241 := fuse x8241 ok8238 ok8244 quick8241
theorem ok8248 : complete 16 x8248 := fromValid x8248 (by decide +kernel)
theorem ok8250 : complete 16 x8250 := fromValid x8250 (by decide +kernel)
private theorem quick8249 : headOK 16 x8249 := by
  unfold x8249
  rw [headOK]
  apply words_ok 458775 948858275255187563408094066453052231577536485605515799985300609679902963390218240
  · decide
  · decide
  · decide +kernel
theorem ok8249 : complete 16 x8249 := fuse x8249 ok8248 ok8250 quick8249
theorem ok8253 : complete 16 x8253 := fromValid x8253 (by decide +kernel)
theorem ok8251 : complete 16 x8251 := fuse x8251 ok8249 ok8253 (centerOK x8251 (by decide +kernel))
theorem ok8256 : complete 16 x8256 := fromValid x8256 (by decide +kernel)
theorem ok8258 : complete 16 x8258 := fromValid x8258 (by decide +kernel)
private theorem quick8259 : headOK 16 x8259 := by
  unfold x8259
  rw [headOK]
  apply words_ok 655401 74691290136458940945447374665295959397236551709765210669973253714638483231467045565066362501034564881361184878999894564836719241928724642771960310011322209381580680726552548279975939
  · decide
  · decide
  · decide +kernel
theorem ok8259 : complete 16 x8259 := fuse x8259 ok8258 (by exact True.intro) quick8259
theorem ok8257 : complete 16 x8257 := fuse x8257 ok8256 ok8259 (centerOK x8257 (by decide +kernel))
theorem ok8254 : complete 16 x8254 := fuse x8254 ok8251 ok8257 (centerOK x8254 (by decide +kernel))
theorem ok8247 : complete 16 x8247 := fuse x8247 ok8241 ok8254 (centerOK x8247 (by decide +kernel))
theorem ok8262 : complete 16 x8262 := fromValid x8262 (by decide +kernel)
theorem ok8265 : complete 16 x8265 := fromValid x8265 (by decide +kernel)
private theorem quick8266 : headOK 16 x8266 := by
  unfold x8266
  rw [headOK]
  apply words_ok 655401 12861180876601660799360916061637490995143555593609154240752085509030007986352615587585997928111795574992269162192522880583602345100594737027184746570296136519755968447242043393
  · decide
  · decide
  · decide +kernel
theorem ok8266 : complete 16 x8266 := fuse x8266 ok8265 (by exact True.intro) quick8266
theorem ok8264 : complete 16 x8264 := fuse x8264 ok8262 ok8266 (centerOK x8264 (by decide +kernel))
theorem ok8269 : complete 16 x8269 := fromValid x8269 (by decide +kernel)
theorem ok8272 : complete 16 x8272 := fromValid x8272 (by decide +kernel)
private theorem quick8270 : headOK 16 x8270 := by
  unfold x8270
  rw [headOK]
  apply words_ok 262161 12367929453448690601322284811524946431161193622369641093453999297924169729
  · decide
  · decide
  · decide +kernel
theorem ok8270 : complete 16 x8270 := fuse x8270 ok8269 ok8272 quick8270
private theorem quick8267 : headOK 16 x8267 := by
  unfold x8267
  rw [headOK]
  apply words_ok 524319 39402006196394479486152627957613864848791038432567357013149291284781548430760946440261626567768071965025062946340865
  · decide
  · decide
  · decide +kernel
theorem ok8267 : complete 16 x8267 := fuse x8267 ok8264 ok8270 quick8267
theorem ok8276 : complete 16 x8276 := fromValid x8276 (by decide +kernel)
theorem ok8281 : complete 16 x8281 := fromValid x8281 (by decide +kernel)
theorem ok8283 : complete 16 x8283 := fromValid x8283 (by decide +kernel)
private theorem quick8284 : headOK 16 x8284 := by
  unfold x8284
  rw [headOK]
  apply words_ok 655397 3351271825496914509501501775967353412599065333788787796827152429578394057482107730138434319521350508109995982205670065132087104614738952192
  · decide
  · decide
  · decide +kernel
theorem ok8284 : complete 16 x8284 := fuse x8284 ok8283 (by exact True.intro) quick8284
theorem ok8282 : complete 16 x8282 := fuse x8282 ok8281 ok8284 (centerOK x8282 (by decide +kernel))
theorem ok8279 : complete 16 x8279 := fuse x8279 ok8276 ok8282 (centerOK x8279 (by decide +kernel))
theorem ok8273 : complete 16 x8273 := fuse x8273 ok8267 ok8279 (centerOK x8273 (by decide +kernel))
theorem ok8260 : complete 16 x8260 := fuse x8260 ok8247 ok8273 (centerOK x8260 (by decide +kernel))
private theorem quick8234 : headOK 16 x8234 := by
  unfold x8234
  rw [headOK]
  apply words_ok 1048637 540973599882921212264795939754513005075299661860988472554095856095118838953595359022157824594961445177472708025863533499845276166166266785121558037336108224454309798080580251866466540233014786825334247738122492110928570436330682607663908195395561954579595458280416293748738
  · decide
  · decide
  · decide +kernel
theorem ok8234 : complete 16 x8234 := fuse x8234 ok8208 ok8260 quick8234
theorem ok8287 : complete 16 x8287 := fromValid x8287 (by decide +kernel)
private theorem quick8290 : headOK 16 x8290 := by
  unfold x8290
  rw [headOK]
  apply words_ok 917559 41951519411828556451785328027844001705913448338835925735365128082268566221630174758576952353821794594250322288149657890879015144249151522140480913145181290017740589370969271341339613885460343197092732635053927819020352500283649261614110233092685824
  · decide
  · decide
  · decide +kernel
theorem ok8290 : complete 16 x8290 := fuse x8290 (by exact True.intro) (by exact True.intro) quick8290
theorem ok8291 : complete 16 x8291 := fuse x8291 ok8290 (by exact True.intro) (centerOK x8291 (by decide +kernel))
private theorem quick8289 : headOK 16 x8289 := by
  unfold x8289
  rw [headOK]
  apply words_ok 524317 136703170330766932403517688710453364840452249056164928546240836123816244712302858476698520881463296
  · decide
  · decide
  · decide +kernel
theorem ok8289 : complete 16 x8289 := fuse x8289 ok8287 ok8291 quick8289
theorem ok8294 : complete 16 x8294 := fromValid x8294 (by decide +kernel)
theorem ok8296 : complete 16 x8296 := fromValid x8296 (by decide +kernel)
private theorem quick8297 : headOK 16 x8297 := by
  unfold x8297
  rw [headOK]
  apply words_ok 917557 3752182758777537007674640862831811193049823612809123492499456301790496811417150596878283123359373249047867267874755498522312615106849891156039393254762336887660893495218130444229620775050973433192718769231709189735215066279433801517838761992
  · decide
  · decide
  · decide +kernel
theorem ok8297 : complete 16 x8297 := fuse x8297 ok8296 (by exact True.intro) quick8297
private theorem quick8295 : headOK 16 x8295 := by
  unfold x8295
  rw [headOK]
  apply words_ok 4784411 1404265975469429137602365866506830659176950535509182359685661386991833042658844978857766911382542191291189116806591156253886091747032220836425801089150730237816735893814236352337312449372449590097592231511337279447459912331452237450989279564235896969192057619916083281729425511962743429187232234066204589398770963002256897883047353864802814663514580722732951113773589446700580913972776568782879454141422019585231427080161861528009450210687270138509874845168722649722120324648858124083364550224691694129068366891606220575175191510080834792702702320224777491726417346549151235504347844309687653829498952480268473469817303625938409453964383820385178255460557121351968938061266356253986468192454618781041140991177508747522565371148594159715068274875352494493298687823492770800962367851038491743096376428364906889380294446341397059176396851886227856291583769596639328685422847492182800697546926760970952777952667889798995611843444759662854881237266618361921456501532467413501273581964192086818896548413536163074843704895036334231567000118099262113875822110888935735132828677605477302962347424569094190221511320805037185310368823003539416868059384033708216453883771817150702262028710588250655205954854669449049729269790504368960125452979656675795944048852242926119830404781201110480678486017
  · decide
  · decide
  · decide +kernel
theorem ok8295 : complete 16 x8295 := fuse x8295 ok8294 ok8297 quick8295
theorem ok8292 : complete 16 x8292 := fuse x8292 ok8289 ok8295 (centerOK x8292 (by decide +kernel))
private theorem quick8299 : headOK 16 x8299 := by
  unfold x8299
  rw [headOK]
  apply words_ok 1638491 216283275573675326978474039481841868079011552373437408083007936351618604969999705388757371768040322598478269772508015969254937004010359703816092728290455777462342459494595296159918903689336695981294552490199459653085567769918312849040088955390673435844154929758383786270694980763259222439368769005179412768245867071358273923763129898391568181663477017960814256942560878698856283062910001465990107063678534483860055392257
  · decide
  · decide
  · decide +kernel
theorem ok8299 : complete 16 x8299 := fuse x8299 (by exact True.intro) (by exact True.intro) quick8299
private theorem quick8301 : headOK 16 x8301 := by
  unfold x8301
  rw [headOK]
  apply words_ok 524317 532959187382030081750099183196839546288740831239267465042572604418807351729607832309616847471906600905282986298100521830961091969025
  · decide
  · decide
  · decide +kernel
theorem ok8301 : complete 16 x8301 := fuse x8301 (by exact True.intro) (by exact True.intro) quick8301
private theorem quick8300 : headOK 16 x8300 := by
  unfold x8300
  rw [headOK]
  apply words_ok 655391 22392302351418065953148788143087480558750470486405160678974439910938184416315871120789492343377287966786952440357573871778201983206020616148972732416
  · decide
  · decide
  · decide +kernel
theorem ok8300 : complete 16 x8300 := fuse x8300 ok8299 ok8301 quick8300
theorem ok8304 : complete 16 x8304 := fromValid x8304 (by decide +kernel)
private theorem quick8302 : headOK 16 x8302 := by
  unfold x8302
  rw [headOK]
  apply words_ok 3604697 2297460739335870733606406353642892013711605354057003520762847313522957156568402848783127023906706075625342751122156873208080885530903235764069426597045747034854473467279957690927746498126105088562438216750815842543921994789365361602341260030462213453380899773914303861794190340791660450240601947598750435448969797550970237621603748466545299095934877437773348249305545838944569944999473525237139977035674849085140483646043410684020424635525331349968013522571265010879945453638873624066453704196196952439646105336916162675537738789616933228628268848260711835273730485691176064507043885197696345556283820045023166319762349239288402898067347786517158080770959172391328175202071926619959008547049520438245348008007569882527275821327181819911216357073471278956944897154480591571466778200083526926362959131355012101540365705963248309288733287727815483096802914402625205302967248166045146297975926203627585110225202617008871652535753677049048429838444847158571389872987484729612605521920
  · decide
  · decide
  · decide +kernel
theorem ok8302 : complete 16 x8302 := fuse x8302 ok8300 ok8304 quick8302
private theorem quick8306 : headOK 16 x8306 := by
  unfold x8306
  rw [headOK]
  apply words_ok 852005 628644486848781175748564992163493507626535634327958929270697945384941776513891641735678047927314129542066572304140541184695792131051773754372876201361408
  · decide
  · decide
  · decide +kernel
theorem ok8306 : complete 16 x8306 := fuse x8306 (by exact True.intro) (by exact True.intro) quick8306
theorem ok8307 : complete 16 x8307 := fuse x8307 ok8306 (by exact True.intro) (centerOK x8307 (by decide +kernel))
theorem ok8310 : complete 16 x8310 := fromValid x8310 (by decide +kernel)
theorem ok8308 : complete 16 x8308 := fuse x8308 ok8307 ok8310 (centerOK x8308 (by decide +kernel))
private theorem quick8305 : headOK 16 x8305 := by
  unfold x8305
  rw [headOK]
  apply words_ok 720931 2087452617416823949421351273217603090591008409583794978956010172131462560745995671329870708736
  · decide
  · decide
  · decide +kernel
theorem ok8305 : complete 16 x8305 := fuse x8305 ok8302 ok8308 quick8305
private theorem quick8298 : headOK 16 x8298 := by
  unfold x8298
  rw [headOK]
  apply words_ok 720937 1593414390286336048971951897151667934616734734135445897504566501675175364317478370969749532609318184586534826540999202010146709808763272397704201716198635848971508559791697823382110209
  · decide
  · decide
  · decide +kernel
theorem ok8298 : complete 16 x8298 := fuse x8298 ok8292 ok8305 quick8298
theorem ok8312 : complete 16 x8312 := fromValid x8312 (by decide +kernel)
theorem ok8314 : complete 16 x8314 := fromValid x8314 (by decide +kernel)
private theorem quick8313 : headOK 16 x8313 := by
  unfold x8313
  rw [headOK]
  apply words_ok 458781 20863322469618637130113688940740687018800253093683691314498952986159255126411667280536115609601
  · decide
  · decide
  · decide +kernel
theorem ok8313 : complete 16 x8313 := fuse x8313 ok8312 ok8314 quick8313
private theorem quick8316 : headOK 16 x8316 := by
  unfold x8316
  rw [headOK]
  apply words_ok 327699 711426596274070744200242088651640579218704807471297370458598897244909106226003968
  · decide
  · decide
  · decide +kernel
theorem ok8316 : complete 16 x8316 := fuse x8316 (by exact True.intro) (by exact True.intro) quick8316
theorem ok8317 : complete 16 x8317 := fuse x8317 ok8316 (by exact True.intro) (centerOK x8317 (by decide +kernel))
theorem ok8315 : complete 16 x8315 := fuse x8315 ok8313 ok8317 (centerOK x8315 (by decide +kernel))
theorem ok8319 : complete 16 x8319 := fromValid x8319 (by decide +kernel)
private theorem quick8320 : headOK 16 x8320 := by
  unfold x8320
  rw [headOK]
  apply words_ok 720937 538191036640046829554951476328998249849610202797715915182811005381563429578238769732351091558041951858588681639258806138525851913996574228051072756494733346627506032477544120320
  · decide
  · decide
  · decide +kernel
theorem ok8320 : complete 16 x8320 := fuse x8320 ok8319 (by exact True.intro) quick8320
theorem ok8323 : complete 16 x8323 := fromValid x8323 (by decide +kernel)
theorem ok8321 : complete 16 x8321 := fuse x8321 ok8320 ok8323 (centerOK x8321 (by decide +kernel))
theorem ok8318 : complete 16 x8318 := fuse x8318 ok8315 ok8321 (centerOK x8318 (by decide +kernel))
theorem ok8327 : complete 16 x8327 := fromValid x8327 (by decide +kernel)
private theorem quick8331 : headOK 16 x8331 := by
  unfold x8331
  rw [headOK]
  apply words_ok 262161 3533694129556768659310313226494408701021716975723804927870876033352728576
  · decide
  · decide
  · decide +kernel
theorem ok8331 : complete 16 x8331 := fuse x8331 (by exact True.intro) (by exact True.intro) quick8331
private theorem quick8332 : headOK 16 x8332 := by
  unfold x8332
  rw [headOK]
  apply words_ok 524317 693675176558840095008343675482804261949439823492112636062015335342008515567115422870848853980690770824796915207775769556122861569
  · decide
  · decide
  · decide +kernel
theorem ok8332 : complete 16 x8332 := fuse x8332 ok8331 (by exact True.intro) quick8332
theorem ok8334 : complete 16 x8334 := fromValid x8334 (by decide +kernel)
private theorem quick8335 : headOK 16 x8335 := by
  unfold x8335
  rw [headOK]
  apply words_ok 458777 330335490032327874651185173071977994923629637738803596031177024787612284392694016569214401100628527595651072
  · decide
  · decide
  · decide +kernel
theorem ok8335 : complete 16 x8335 := fuse x8335 ok8334 (by exact True.intro) quick8335
theorem ok8333 : complete 16 x8333 := fuse x8333 ok8332 ok8335 (centerOK x8333 (by decide +kernel))
theorem ok8330 : complete 16 x8330 := fuse x8330 ok8327 ok8333 (centerOK x8330 (by decide +kernel))
theorem ok8324 : complete 16 x8324 := fuse x8324 ok8318 ok8330 (centerOK x8324 (by decide +kernel))
theorem ok8311 : complete 16 x8311 := fuse x8311 ok8298 ok8324 (centerOK x8311 (by decide +kernel))
theorem ok8337 : complete 16 x8337 := fromValid x8337 (by decide +kernel)
private theorem quick8339 : headOK 16 x8339 := by
  unfold x8339
  rw [headOK]
  apply words_ok 1704037 78169918999645366516557367969867917945504422704800294994217124186447361056937653788070930740866570224803430363864471344590720289273480973959380035620277714806717589386984364527769609934755247827099076415054431749965347944466280592098965221035985167659193154252624902503469041945636273336675689438856209789672196464494264678910567492996753014048241526790076478065041002984130710567311081502447034164112093903276641541189822531908099408887615858513055068651524
  · decide
  · decide
  · decide +kernel
theorem ok8339 : complete 16 x8339 := fuse x8339 (by exact True.intro) (by exact True.intro) quick8339
theorem ok8338 : complete 16 x8338 := fuse x8338 ok8337 ok8339 (centerOK x8338 (by decide +kernel))
private theorem quick8341 : headOK 16 x8341 := by
  unfold x8341
  rw [headOK]
  apply words_ok 262161 3539733157610311032267865982669916554765127564245254507194982507168661504
  · decide
  · decide
  · decide +kernel
theorem ok8341 : complete 16 x8341 := fuse x8341 (by exact True.intro) (by exact True.intro) quick8341
private theorem quick8342 : headOK 16 x8342 := by
  unfold x8342
  rw [headOK]
  apply words_ok 262161 3539733157610311081307723290378360022232232591511397853659583689808412672
  · decide
  · decide
  · decide +kernel
theorem ok8342 : complete 16 x8342 := fuse x8342 ok8341 (by exact True.intro) quick8342
theorem ok8340 : complete 16 x8340 := fuse x8340 ok8338 ok8342 (centerOK x8340 (by decide +kernel))
theorem ok8346 : complete 16 x8346 := fromValid x8346 (by decide +kernel)
theorem ok8343 : complete 16 x8343 := fuse x8343 ok8340 ok8346 (centerOK x8343 (by decide +kernel))
theorem ok8351 : complete 16 x8351 := fromValid x8351 (by decide +kernel)
theorem ok8355 : complete 16 x8355 := fromValid x8355 (by decide +kernel)
private theorem quick8353 : headOK 16 x8353 := by
  unfold x8353
  rw [headOK]
  apply words_ok 262161 4316118962447183181916342383493487036760405842085888979114468342497280
  · decide
  · decide
  · decide +kernel
theorem ok8353 : complete 16 x8353 := fuse x8353 ok8351 ok8355 quick8353
theorem ok8358 : complete 16 x8358 := fromValid x8358 (by decide +kernel)
private theorem quick8360 : headOK 16 x8360 := by
  unfold x8360
  rw [headOK]
  apply words_ok 1048637 7208205770495096944333094825670726614689919289693114618699378870249739332742952895525752198126259988550798025642507960910248219523428117206101188222482180405778865480897967092832383050728812564261137108024711266199869278808514072238540801893173404537582871231619762740699070466
  · decide
  · decide
  · decide +kernel
theorem ok8360 : complete 16 x8360 := fuse x8360 (by exact True.intro) (by exact True.intro) quick8360
theorem ok8361 : complete 16 x8361 := fuse x8361 ok8360 (by exact True.intro) (centerOK x8361 (by decide +kernel))
theorem ok8359 : complete 16 x8359 := fuse x8359 ok8358 ok8361 (centerOK x8359 (by decide +kernel))
private theorem quick8356 : headOK 16 x8356 := by
  unfold x8356
  rw [headOK]
  apply words_ok 458777 1385302080488571093840352474089403296251789270457002586949832532244130816815043488338985469689670469085790881185792
  · decide
  · decide
  · decide +kernel
theorem ok8356 : complete 16 x8356 := fuse x8356 ok8353 ok8359 quick8356
theorem ok8349 : complete 16 x8349 := fuse x8349 ok8343 ok8356 (centerOK x8349 (by decide +kernel))
theorem ok8366 : complete 16 x8366 := fromValid x8366 (by decide +kernel)
theorem ok8372 : complete 16 x8372 := fromValid x8372 (by decide +kernel)
theorem ok8369 : complete 16 x8369 := fuse x8369 ok8366 ok8372 (centerOK x8369 (by decide +kernel))
theorem ok8378 : complete 16 x8378 := fromValid x8378 (by decide +kernel)
theorem ok8384 : complete 16 x8384 := fromValid x8384 (by decide +kernel)
theorem ok8381 : complete 16 x8381 := fuse x8381 ok8378 ok8384 (centerOK x8381 (by decide +kernel))
theorem ok8375 : complete 16 x8375 := fuse x8375 ok8369 ok8381 (centerOK x8375 (by decide +kernel))
theorem ok8362 : complete 16 x8362 := fuse x8362 ok8349 ok8375 (centerOK x8362 (by decide +kernel))
theorem ok8336 : complete 16 x8336 := fuse x8336 ok8311 ok8362 (centerOK x8336 (by decide +kernel))
theorem ok8285 : complete 16 x8285 := fuse x8285 ok8234 ok8336 (centerOK x8285 (by decide +kernel))
theorem ok8389 : complete 16 x8389 := fromValid x8389 (by decide +kernel)
theorem ok8392 : complete 16 x8392 := fromValid x8392 (by decide +kernel)
private theorem quick8393 : headOK 16 x8393 := by
  unfold x8393
  rw [headOK]
  apply words_ok 327699 339372671364411318275341253004850850199502214013157943913510405087030149120
  · decide
  · decide
  · decide +kernel
theorem ok8393 : complete 16 x8393 := fuse x8393 ok8392 (by exact True.intro) quick8393
private theorem quick8391 : headOK 16 x8391 := by
  unfold x8391
  rw [headOK]
  apply words_ok 327699 169782973663683776338034255248614162334571438291864279486960149731542564868
  · decide
  · decide
  · decide +kernel
theorem ok8391 : complete 16 x8391 := fuse x8391 ok8389 ok8393 quick8391
theorem ok8397 : complete 16 x8397 := fromValid x8397 (by decide +kernel)
theorem ok8394 : complete 16 x8394 := fuse x8394 ok8391 ok8397 (centerOK x8394 (by decide +kernel))
theorem ok8404 : complete 16 x8404 := fromValid x8404 (by decide +kernel)
theorem ok8409 : complete 16 x8409 := fromValid x8409 (by decide +kernel)
theorem ok8411 : complete 16 x8411 := fromValid x8411 (by decide +kernel)
private theorem quick8412 : headOK 16 x8412 := by
  unfold x8412
  rw [headOK]
  apply words_ok 1114177 9583777362587787216272302506414556970299616091445024632870250226697741282059604340536787320193826977088314687397403298274467199802386984681950289344943234841142592593294741283152013170580365818821541942936502513720463751268504569910950535141996796903562330701304580358971350001341424636478685185
  · decide
  · decide
  · decide +kernel
theorem ok8412 : complete 16 x8412 := fuse x8412 ok8411 (by exact True.intro) quick8412
private theorem quick8410 : headOK 16 x8410 := by
  unfold x8410
  rw [headOK]
  apply words_ok 262161 70152078601413904803872018323255487974058181722112
  · decide
  · decide
  · decide +kernel
theorem ok8410 : complete 16 x8410 := fuse x8410 ok8409 ok8412 quick8410
theorem ok8407 : complete 16 x8407 := fuse x8407 ok8404 ok8410 (centerOK x8407 (by decide +kernel))
theorem ok8400 : complete 16 x8400 := fuse x8400 ok8394 ok8407 (centerOK x8400 (by decide +kernel))
theorem ok8414 : complete 16 x8414 := fromValid x8414 (by decide +kernel)
private theorem quick8416 : headOK 16 x8416 := by
  unfold x8416
  rw [headOK]
  apply words_ok 1048637 3331046922384303365846052646331378492811040085652817078650170698655774835122844346154883462414672590117809013492145327914147406803749280590593962546628647782337876912701881846891965346470905648768877902162218407361059916470731458504496827706983424270639953857089857163947474945
  · decide
  · decide
  · decide +kernel
theorem ok8416 : complete 16 x8416 := fuse x8416 (by exact True.intro) (by exact True.intro) quick8416
theorem ok8415 : complete 16 x8415 := fuse x8415 ok8414 ok8416 (centerOK x8415 (by decide +kernel))
theorem ok8419 : complete 16 x8419 := fromValid x8419 (by decide +kernel)
private theorem quick8417 : headOK 16 x8417 := by
  unfold x8417
  rw [headOK]
  apply words_ok 917551 16946859088058240450416773647930350506513181999195615063635679257339415362350352810612955453676887508390601609034530077210682575761746904215778184137850090585793268528856552080870731843260470319168041130101674950172606464
  · decide
  · decide
  · decide +kernel
theorem ok8417 : complete 16 x8417 := fuse x8417 ok8415 ok8419 quick8417
theorem ok8421 : complete 16 x8421 := fromValid x8421 (by decide +kernel)
private theorem quick8422 : headOK 16 x8422 := by
  unfold x8422
  rw [headOK]
  apply words_ok 524319 5089290850244741920027163801543900240118242102750941794858198164106345535868561751154786635872117129329023459835385997418051932090597376
  · decide
  · decide
  · decide +kernel
theorem ok8422 : complete 16 x8422 := fuse x8422 ok8421 (by exact True.intro) quick8422
private theorem quick8424 : headOK 16 x8424 := by
  unfold x8424
  rw [headOK]
  apply words_ok 327699 463451107774499709278676817980050077195866221975023794389650435843406011170816
  · decide
  · decide
  · decide +kernel
theorem ok8424 : complete 16 x8424 := fuse x8424 (by exact True.intro) (by exact True.intro) quick8424
private theorem quick8425 : headOK 16 x8425 := by
  unfold x8425
  rw [headOK]
  apply words_ok 852015 44089949795916081932530977793518631890610627780295680815178753636217203668427181120927552482775796520687264696993234971306291472618191035232768495900050270318573780642729991920285528678730132091318566916
  · decide
  · decide
  · decide +kernel
theorem ok8425 : complete 16 x8425 := fuse x8425 ok8424 (by exact True.intro) quick8425
theorem ok8423 : complete 16 x8423 := fuse x8423 ok8422 ok8425 (centerOK x8423 (by decide +kernel))
private theorem quick8420 : headOK 16 x8420 := by
  unfold x8420
  rw [headOK]
  apply words_ok 327699 475095168297200047914443087955194438847528578545329934249549735661852195553345536
  · decide
  · decide
  · decide +kernel
theorem ok8420 : complete 16 x8420 := fuse x8420 ok8417 ok8423 quick8420
theorem ok8428 : complete 16 x8428 := fromValid x8428 (by decide +kernel)
theorem ok8430 : complete 16 x8430 := fromValid x8430 (by decide +kernel)
private theorem quick8431 : headOK 16 x8431 := by
  unfold x8431
  rw [headOK]
  apply words_ok 458777 4476395269195533838161468062394231616141603248063940530050482782612424015338356554661888
  · decide
  · decide
  · decide +kernel
theorem ok8431 : complete 16 x8431 := fuse x8431 ok8430 (by exact True.intro) quick8431
theorem ok8429 : complete 16 x8429 := fuse x8429 ok8428 ok8431 (centerOK x8429 (by decide +kernel))
private theorem quick8433 : headOK 16 x8433 := by
  unfold x8433
  rw [headOK]
  apply words_ok 720939 75527160132299266404106314449853084407239787952914612969802487813139997991062398427967862845881746906908439317563398885333460684532548598957540804011474954805758149001220
  · decide
  · decide
  · decide +kernel
theorem ok8433 : complete 16 x8433 := fuse x8433 (by exact True.intro) (by exact True.intro) quick8433
theorem ok8434 : complete 16 x8434 := fuse x8434 ok8433 (by exact True.intro) (centerOK x8434 (by decide +kernel))
private theorem quick8436 : headOK 16 x8436 := by
  unfold x8436
  rw [headOK]
  apply words_ok 2031737 234185966361639096593446532214879134179872948243581453412286504734633916244860747622781641697986352369124783358522075099948697482760001142708008327796344647386587774945934899890527491481852795273045508394003650710239465951881960394060388844206542958946826841741885917801937289145239044384077534673618339908497627784560794137367007190254367277832229640618087221128692150022283962471199473120011569601263800336135996365244123628252120053158373623874966582566533749515906280782207290247521580563844241969394358032048567279206059454338232926790849462272
  · decide
  · decide
  · decide +kernel
theorem ok8436 : complete 16 x8436 := fuse x8436 (by exact True.intro) (by exact True.intro) quick8436
theorem ok8437 : complete 16 x8437 := fuse x8437 ok8436 (by exact True.intro) (centerOK x8437 (by decide +kernel))
theorem ok8435 : complete 16 x8435 := fuse x8435 ok8434 ok8437 (centerOK x8435 (by decide +kernel))
theorem ok8432 : complete 16 x8432 := fuse x8432 ok8429 ok8435 (centerOK x8432 (by decide +kernel))
theorem ok8426 : complete 16 x8426 := fuse x8426 ok8420 ok8432 (centerOK x8426 (by decide +kernel))
theorem ok8413 : complete 16 x8413 := fuse x8413 ok8400 ok8426 (centerOK x8413 (by decide +kernel))
private theorem quick8439 : headOK 16 x8439 := by
  unfold x8439
  rw [headOK]
  apply words_ok 458777 14601476863277535403319680757611134172727814631646943660300301554659077767459865002679902535681
  · decide
  · decide
  · decide +kernel
theorem ok8439 : complete 16 x8439 := fuse x8439 (by exact True.intro) (by exact True.intro) quick8439
theorem ok8441 : complete 16 x8441 := fromValid x8441 (by decide +kernel)
theorem ok8440 : complete 16 x8440 := fuse x8440 ok8439 ok8441 (centerOK x8440 (by decide +kernel))
theorem ok8444 : complete 16 x8444 := fromValid x8444 (by decide +kernel)
theorem ok8442 : complete 16 x8442 := fuse x8442 ok8440 ok8444 (centerOK x8442 (by decide +kernel))
theorem ok8446 : complete 16 x8446 := fromValid x8446 (by decide +kernel)
private theorem quick8447 : headOK 16 x8447 := by
  unfold x8447
  rw [headOK]
  apply words_ok 458777 461742260113997803268895001173557974278504351000081631432700742334318268557715104363678958987228994888865482276864
  · decide
  · decide
  · decide +kernel
theorem ok8447 : complete 16 x8447 := fuse x8447 ok8446 (by exact True.intro) quick8447
theorem ok8450 : complete 16 x8450 := fromValid x8450 (by decide +kernel)
theorem ok8448 : complete 16 x8448 := fuse x8448 ok8447 ok8450 (centerOK x8448 (by decide +kernel))
theorem ok8445 : complete 16 x8445 := fuse x8445 ok8442 ok8448 (centerOK x8445 (by decide +kernel))
theorem ok8455 : complete 16 x8455 := fromValid x8455 (by decide +kernel)
theorem ok8460 : complete 16 x8460 := fromValid x8460 (by decide +kernel)
theorem ok8462 : complete 16 x8462 := fromValid x8462 (by decide +kernel)
private theorem quick8463 : headOK 16 x8463 := by
  unfold x8463
  rw [headOK]
  apply words_ok 1310791 1092488214277200647035618861919108994902397687610538923599617706840107412304926391658477097109247353041724558911203331564477873518867455826818616237302616606499281459467097493090026995888612031001311126556977861656043462401737778012321078957244416
  · decide
  · decide
  · decide +kernel
theorem ok8463 : complete 16 x8463 := fuse x8463 ok8462 (by exact True.intro) quick8463
theorem ok8461 : complete 16 x8461 := fuse x8461 ok8460 ok8463 (centerOK x8461 (by decide +kernel))
theorem ok8458 : complete 16 x8458 := fuse x8458 ok8455 ok8461 (centerOK x8458 (by decide +kernel))
theorem ok8451 : complete 16 x8451 := fuse x8451 ok8445 ok8458 (centerOK x8451 (by decide +kernel))
theorem ok8466 : complete 16 x8466 := fromValid x8466 (by decide +kernel)
private theorem quick8469 : headOK 16 x8469 := by
  unfold x8469
  rw [headOK]
  apply words_ok 655397 943490606205385338060388645247069403246009713575305695702225633907945754528295086605755658141139928962380927581657314147094020446341673184735069630246711822216322875392
  · decide
  · decide
  · decide +kernel
theorem ok8469 : complete 16 x8469 := fuse x8469 (by exact True.intro) (by exact True.intro) quick8469
private theorem quick8470 : headOK 16 x8470 := by
  unfold x8470
  rw [headOK]
  apply words_ok 655397 943490606205385338060388645247069766665241892486839059630212227593360829065334731438552952714513429233394781311666269242606525357387097951125289291004228255966239391744
  · decide
  · decide
  · decide +kernel
theorem ok8470 : complete 16 x8470 := fuse x8470 ok8469 (by exact True.intro) quick8470
theorem ok8468 : complete 16 x8468 := fuse x8468 ok8466 ok8470 (centerOK x8468 (by decide +kernel))
theorem ok8473 : complete 16 x8473 := fromValid x8473 (by decide +kernel)
private theorem quick8475 : headOK 16 x8475 := by
  unfold x8475
  rw [headOK]
  apply words_ok 1245257 25478048731530915368629679450300354501934844113526458417508744807685448332882762541889288407366274810627678748421691728785442370955240350116571767597111279663289098612419505111785864481504466009612726870308629284280968178845822509541288928723968148905315834676503045195030059984402519085975045872029378734876101438008113056484163584
  · decide
  · decide
  · decide +kernel
theorem ok8475 : complete 16 x8475 := fuse x8475 (by exact True.intro) (by exact True.intro) quick8475
theorem ok8476 : complete 16 x8476 := fuse x8476 ok8475 (by exact True.intro) (centerOK x8476 (by decide +kernel))
theorem ok8474 : complete 16 x8474 := fuse x8474 ok8473 ok8476 (centerOK x8474 (by decide +kernel))
private theorem quick8471 : headOK 16 x8471 := by
  unfold x8471
  rw [headOK]
  apply words_ok 1900657 70539521564158882822360265828127881556533534026233530321405575595655813398085727193516358469541638253883715103016829059479255845323685156281292593395939882590379126596168282146876140847921609973839573293343504676901730350555026984431038431211431128275319745108939234719300771636493459289805379617775675598749610639325658389407130834783110183390884483757023943789271572035767962714145650200495296400501723633246349720506276438510292746940694519277426849115265062140129650122428036393975677548831127755732654489600
  · decide
  · decide
  · decide +kernel
theorem ok8471 : complete 16 x8471 := fuse x8471 ok8468 ok8474 quick8471
theorem ok8478 : complete 16 x8478 := fromValid x8478 (by decide +kernel)
private theorem quick8479 : headOK 16 x8479 := by
  unfold x8479
  rw [headOK]
  apply words_ok 262161 5305717504506622050920770079664205616865048860442466452049115200958234624
  · decide
  · decide
  · decide +kernel
theorem ok8479 : complete 16 x8479 := fuse x8479 ok8478 (by exact True.intro) quick8479
theorem ok8482 : complete 16 x8482 := fromValid x8482 (by decide +kernel)
private theorem quick8480 : headOK 16 x8480 := by
  unfold x8480
  rw [headOK]
  apply words_ok 327699 237952856460896927412035470591877935716431809739546078034684742507576286255251457
  · decide
  · decide
  · decide +kernel
theorem ok8480 : complete 16 x8480 := fuse x8480 ok8479 ok8482 quick8480
theorem ok8485 : complete 16 x8485 := fromValid x8485 (by decide +kernel)
private theorem quick8487 : headOK 16 x8487 := by
  unfold x8487
  rw [headOK]
  apply words_ok 917559 34973258106771752656688167676528313128799664728873889270590459182621896506516130315072749434968485819726109770304149815549935461058854207888122154562535371372537994820719373832920182616110559900626186558907845592525754271614164642307625054118084612
  · decide
  · decide
  · decide +kernel
theorem ok8487 : complete 16 x8487 := fuse x8487 (by exact True.intro) (by exact True.intro) quick8487
private theorem quick8488 : headOK 16 x8488 := by
  unfold x8488
  rw [headOK]
  apply words_ok 1245251 18572854611319900379911978355177895005734525704866784410653224740635939846550286662228169220654203986687441966902964535494025042947487202744213552461248901811674864816553222545015265804211114396335405056095172721538805652025666409971780816100601963564788290331061780486
  · decide
  · decide
  · decide +kernel
theorem ok8488 : complete 16 x8488 := fuse x8488 ok8487 (by exact True.intro) quick8488
theorem ok8486 : complete 16 x8486 := fuse x8486 ok8485 ok8488 (centerOK x8486 (by decide +kernel))
private theorem quick8483 : headOK 16 x8483 := by
  unfold x8483
  rw [headOK]
  apply words_ok 852021 246568988008532015005193962639754238853939484695521180781009005041112911564798760216217169331915275278678293139576869246075173070325984830367122478639633137230705017128722306063952743256284357389689852789063683
  · decide
  · decide
  · decide +kernel
theorem ok8483 : complete 16 x8483 := fuse x8483 ok8480 ok8486 quick8483
theorem ok8477 : complete 16 x8477 := fuse x8477 ok8471 ok8483 (centerOK x8477 (by decide +kernel))
theorem ok8464 : complete 16 x8464 := fuse x8464 ok8451 ok8477 (centerOK x8464 (by decide +kernel))
private theorem quick8438 : headOK 16 x8438 := by
  unfold x8438
  rw [headOK]
  apply words_ok 458777 14601476862305489530610542151446720799184161799819889749988446098328484972680003904210951602177
  · decide
  · decide
  · decide +kernel
theorem ok8438 : complete 16 x8438 := fuse x8438 ok8413 ok8464 quick8438
private theorem quick8490 : headOK 16 x8490 := by
  unfold x8490
  rw [headOK]
  apply words_ok 2097277 712210937170096734500355182736405727113416081903410302240190991510338208700502276573401698372785121711288139278299770099299106676295783643308957069695088842682968643369060034568933285987604454191145319633682380271838363576020728087904916054636473942155216128654272777128087744297480799358731402316488893979851740027505315170275172374238407885963799563718737171282002022648759539390481940488083362595376736566743276902957941371798002167958050158596292704898688811407217046420780807146370226673262195382550528
  · decide
  · decide
  · decide +kernel
theorem ok8490 : complete 16 x8490 := fuse x8490 (by exact True.intro) (by exact True.intro) quick8490
private theorem quick8492 : headOK 16 x8492 := by
  unfold x8492
  rw [headOK]
  apply words_ok 262161 12370517608328736768623096752778936506916120468740030556638718591806472192
  · decide
  · decide
  · decide +kernel
theorem ok8492 : complete 16 x8492 := fuse x8492 (by exact True.intro) (by exact True.intro) quick8492
private theorem quick8491 : headOK 16 x8491 := by
  unfold x8491
  rw [headOK]
  apply words_ok 262161 1769435219658430791147256991147456291144182891679282925664286760161509376
  · decide
  · decide
  · decide +kernel
theorem ok8491 : complete 16 x8491 := fuse x8491 ok8490 ok8492 quick8491
theorem ok8494 : complete 16 x8494 := fromValid x8494 (by decide +kernel)
private theorem quick8495 : headOK 16 x8495 := by
  unfold x8495
  rw [headOK]
  apply words_ok 524317 710670197127475913005979944313926875759099328125170018588741537661113817613552534480481980081098003597378725831097916028125836214272
  · decide
  · decide
  · decide +kernel
theorem ok8495 : complete 16 x8495 := fuse x8495 ok8494 (by exact True.intro) quick8495
theorem ok8493 : complete 16 x8493 := fuse x8493 ok8491 ok8495 (centerOK x8493 (by decide +kernel))
theorem ok8499 : complete 16 x8499 := fromValid x8499 (by decide +kernel)
theorem ok8496 : complete 16 x8496 := fuse x8496 ok8493 ok8499 (centerOK x8496 (by decide +kernel))
theorem ok8503 : complete 16 x8503 := fromValid x8503 (by decide +kernel)
theorem ok8505 : complete 16 x8505 := fromValid x8505 (by decide +kernel)
private theorem quick8504 : headOK 16 x8504 := by
  unfold x8504
  rw [headOK]
  apply words_ok 262161 5300542879331819783768539567123050330322304372499628526155833121529921537
  · decide
  · decide
  · decide +kernel
theorem ok8504 : complete 16 x8504 := fuse x8504 ok8503 ok8505 quick8504
theorem ok8508 : complete 16 x8508 := fromValid x8508 (by decide +kernel)
theorem ok8506 : complete 16 x8506 := fuse x8506 ok8504 ok8508 (centerOK x8506 (by decide +kernel))
theorem ok8511 : complete 16 x8511 := fromValid x8511 (by decide +kernel)
theorem ok8514 : complete 16 x8514 := fromValid x8514 (by decide +kernel)
private theorem quick8512 : headOK 16 x8512 := by
  unfold x8512
  rw [headOK]
  apply words_ok 262161 1028440348493440628210447255982891422078876609755372883896762368
  · decide
  · decide
  · decide +kernel
theorem ok8512 : complete 16 x8512 := fuse x8512 ok8511 ok8514 quick8512
theorem ok8509 : complete 16 x8509 := fuse x8509 ok8506 ok8512 (centerOK x8509 (by decide +kernel))
theorem ok8502 : complete 16 x8502 := fuse x8502 ok8496 ok8509 (centerOK x8502 (by decide +kernel))
theorem ok8517 : complete 16 x8517 := fromValid x8517 (by decide +kernel)
theorem ok8520 : complete 16 x8520 := fromValid x8520 (by decide +kernel)
private theorem quick8521 : headOK 16 x8521 := by
  unfold x8521
  rw [headOK]
  apply words_ok 655395 219700340740039396073619973620600994644876922823807400492399844409297431080427542648814536368126425744652823878294929271521921064475805090776180233069555351553
  · decide
  · decide
  · decide +kernel
theorem ok8521 : complete 16 x8521 := fuse x8521 ok8520 (by exact True.intro) quick8521
theorem ok8519 : complete 16 x8519 := fuse x8519 ok8517 ok8521 (centerOK x8519 (by decide +kernel))
theorem ok8524 : complete 16 x8524 := fromValid x8524 (by decide +kernel)
theorem ok8526 : complete 16 x8526 := fromValid x8526 (by decide +kernel)
private theorem quick8527 : headOK 16 x8527 := by
  unfold x8527
  rw [headOK]
  apply words_ok 1638497 39875292258206100184640028808309037160706654825481715626014289529492855722432599081550896994466754655019730923841485430978748361317316748831695003064906900959107540706860377402618969121522152933749401733129645125652490388412866633099199660983506557893642519275296388227011380897106905584508483199333499656015404423619434811838304182445819305927922046466726741777226409885928131490467038448821051393224005184121305089848270497108681935552512
  · decide
  · decide
  · decide +kernel
theorem ok8527 : complete 16 x8527 := fuse x8527 ok8526 (by exact True.intro) quick8527
theorem ok8525 : complete 16 x8525 := fuse x8525 ok8524 ok8527 (centerOK x8525 (by decide +kernel))
private theorem quick8522 : headOK 16 x8522 := by
  unfold x8522
  rw [headOK]
  apply words_ok 524317 606521495609131655667488707628996756016027034278972562122829447156707628053395772760385078824162475194003896211518855110740475907
  · decide
  · decide
  · decide +kernel
theorem ok8522 : complete 16 x8522 := fuse x8522 ok8519 ok8525 quick8522
private theorem quick8529 : headOK 16 x8529 := by
  unfold x8529
  rw [headOK]
  apply words_ok 458777 150306725297525326584926758194517569752043683130142117276722257679843708846551943137409030953928892160629800964
  · decide
  · decide
  · decide +kernel
theorem ok8529 : complete 16 x8529 := fuse x8529 (by exact True.intro) (by exact True.intro) quick8529
private theorem quick8530 : headOK 16 x8530 := by
  unfold x8530
  rw [headOK]
  apply words_ok 458777 1385377087067290935133269930278868440404586627410431001537335444745959932656490649730306260695729505745797721882625
  · decide
  · decide
  · decide +kernel
theorem ok8530 : complete 16 x8530 := fuse x8530 ok8529 (by exact True.intro) quick8530
theorem ok8533 : complete 16 x8533 := fromValid x8533 (by decide +kernel)
theorem ok8531 : complete 16 x8531 := fuse x8531 ok8530 ok8533 (centerOK x8531 (by decide +kernel))
theorem ok8537 : complete 16 x8537 := fromValid x8537 (by decide +kernel)
private theorem quick8534 : headOK 16 x8534 := by
  unfold x8534
  rw [headOK]
  apply words_ok 458781 6455624696194595559882196929697269522857781728278181552514088197204939164859861082549738645643513980543500205189004001280
  · decide
  · decide
  · decide +kernel
theorem ok8534 : complete 16 x8534 := fuse x8534 ok8531 ok8537 quick8534
theorem ok8528 : complete 16 x8528 := fuse x8528 ok8522 ok8534 (centerOK x8528 (by decide +kernel))
theorem ok8515 : complete 16 x8515 := fuse x8515 ok8502 ok8528 (centerOK x8515 (by decide +kernel))
private theorem quick8541 : headOK 16 x8541 := by
  unfold x8541
  rw [headOK]
  apply words_ok 262161 100629787195417725995246489146890501640482368657139716587520
  · decide
  · decide
  · decide +kernel
theorem ok8541 : complete 16 x8541 := fuse x8541 (by exact True.intro) (by exact True.intro) quick8541
theorem ok8543 : complete 16 x8543 := fromValid x8543 (by decide +kernel)
theorem ok8542 : complete 16 x8542 := fuse x8542 ok8541 ok8543 (centerOK x8542 (by decide +kernel))
theorem ok8546 : complete 16 x8546 := fromValid x8546 (by decide +kernel)
theorem ok8544 : complete 16 x8544 := fuse x8544 ok8542 ok8546 (centerOK x8544 (by decide +kernel))
theorem ok8549 : complete 16 x8549 := fromValid x8549 (by decide +kernel)
theorem ok8551 : complete 16 x8551 := fromValid x8551 (by decide +kernel)
private theorem quick8552 : headOK 16 x8552 := by
  unfold x8552
  rw [headOK]
  apply words_ok 655391 532352581271196453039060221014432224862927985259521118180916073647193442252693146316208882485997874673375782017505039423638442344449
  · decide
  · decide
  · decide +kernel
theorem ok8552 : complete 16 x8552 := fuse x8552 ok8551 (by exact True.intro) quick8552
theorem ok8550 : complete 16 x8550 := fuse x8550 ok8549 ok8552 (centerOK x8550 (by decide +kernel))
theorem ok8547 : complete 16 x8547 := fuse x8547 ok8544 ok8550 (centerOK x8547 (by decide +kernel))
theorem ok8554 : complete 16 x8554 := fromValid x8554 (by decide +kernel)
private theorem quick8556 : headOK 16 x8556 := by
  unfold x8556
  rw [headOK]
  apply words_ok 720931 1808355891849567345008160998449907419097265493948038934873018221056296746930396015793054926974607817957412895813570570210447037250715365954586200611720441435783168
  · decide
  · decide
  · decide +kernel
theorem ok8556 : complete 16 x8556 := fuse x8556 (by exact True.intro) (by exact True.intro) quick8556
theorem ok8555 : complete 16 x8555 := fuse x8555 ok8554 ok8556 (centerOK x8555 (by decide +kernel))
theorem ok8558 : complete 16 x8558 := fromValid x8558 (by decide +kernel)
private theorem quick8559 : headOK 16 x8559 := by
  unfold x8559
  rw [headOK]
  apply words_ok 524319 2977858253439101430580633818679200873778006976535480365844425856940834001898065300810960993752341502953721613900727210271866573393961746432
  · decide
  · decide
  · decide +kernel
theorem ok8559 : complete 16 x8559 := fuse x8559 ok8558 (by exact True.intro) quick8559
theorem ok8557 : complete 16 x8557 := fuse x8557 ok8555 ok8559 (centerOK x8557 (by decide +kernel))
private theorem quick8561 : headOK 16 x8561 := by
  unfold x8561
  rw [headOK]
  apply words_ok 262161 4313591466744102367146756679019499579552400975855414570181450337878016
  · decide
  · decide
  · decide +kernel
theorem ok8561 : complete 16 x8561 := fuse x8561 (by exact True.intro) (by exact True.intro) quick8561
theorem ok8562 : complete 16 x8562 := fuse x8562 ok8561 (by exact True.intro) (centerOK x8562 (by decide +kernel))
private theorem quick8564 : headOK 16 x8564 := by
  unfold x8564
  rw [headOK]
  apply words_ok 720931 3432608736238109446941339100221591968861814583881275191846577709163722397097484846514066890805448744404124383512395325583899297258640434743589409546955653120
  · decide
  · decide
  · decide +kernel
theorem ok8564 : complete 16 x8564 := fuse x8564 (by exact True.intro) (by exact True.intro) quick8564
theorem ok8565 : complete 16 x8565 := fuse x8565 ok8564 (by exact True.intro) (centerOK x8565 (by decide +kernel))
theorem ok8563 : complete 16 x8563 := fuse x8563 ok8562 ok8565 (centerOK x8563 (by decide +kernel))
private theorem quick8560 : headOK 16 x8560 := by
  unfold x8560
  rw [headOK]
  apply words_ok 1507411 284721066760917913048130719173616103329418309855007628620822847046034002931910709665754122784109251897231254199965616758636721365771396557215314685064545956765411978134074667636408747371113820909851902265347357826413835535754110005056846074545291661413461660373497676272001277621696465007406423091392178602490158749492448912846808376955314354244274690329349942786720116912878379925505
  · decide
  · decide
  · decide +kernel
theorem ok8560 : complete 16 x8560 := fuse x8560 ok8557 ok8563 quick8560
theorem ok8553 : complete 16 x8553 := fuse x8553 ok8547 ok8560 (centerOK x8553 (by decide +kernel))
theorem ok8567 : complete 16 x8567 := fromValid x8567 (by decide +kernel)
theorem ok8569 : complete 16 x8569 := fromValid x8569 (by decide +kernel)
private theorem quick8568 : headOK 16 x8568 := by
  unfold x8568
  rw [headOK]
  apply words_ok 524317 380850940627703531996598194065645472858748991025436927008597529522501644089717121828468476236178375598513276134248883618316290
  · decide
  · decide
  · decide +kernel
theorem ok8568 : complete 16 x8568 := fuse x8568 ok8567 ok8569 quick8568
theorem ok8572 : complete 16 x8572 := fromValid x8572 (by decide +kernel)
theorem ok8570 : complete 16 x8570 := fuse x8570 ok8568 ok8572 (centerOK x8570 (by decide +kernel))
private theorem quick8574 : headOK 16 x8574 := by
  unfold x8574
  rw [headOK]
  apply words_ok 262161 4313591466744151407039106161662550047195330538806265582593281154416642
  · decide
  · decide
  · decide +kernel
theorem ok8574 : complete 16 x8574 := fuse x8574 (by exact True.intro) (by exact True.intro) quick8574
theorem ok8575 : complete 16 x8575 := fuse x8575 ok8574 (by exact True.intro) (centerOK x8575 (by decide +kernel))
private theorem quick8577 : headOK 16 x8577 := by
  unfold x8577
  rw [headOK]
  apply words_ok 720937 399326385688947620772030137541022272851835577387710565611987492531367166761835998119167912730002155354142725007843238415588998998242646733886042860247245101648302484742804554729390081
  · decide
  · decide
  · decide +kernel
theorem ok8577 : complete 16 x8577 := fuse x8577 (by exact True.intro) (by exact True.intro) quick8577
theorem ok8578 : complete 16 x8578 := fuse x8578 ok8577 (by exact True.intro) (centerOK x8578 (by decide +kernel))
theorem ok8576 : complete 16 x8576 := fuse x8576 ok8575 ok8578 (centerOK x8576 (by decide +kernel))
theorem ok8573 : complete 16 x8573 := fuse x8573 ok8570 ok8576 (centerOK x8573 (by decide +kernel))
theorem ok8581 : complete 16 x8581 := fromValid x8581 (by decide +kernel)
private theorem quick8583 : headOK 16 x8583 := by
  unfold x8583
  rw [headOK]
  apply words_ok 655391 1116425079046924090678450778001396232521311153230016934190450297809398583387807193825876140445268002220660715830210607960912704543859474432
  · decide
  · decide
  · decide +kernel
theorem ok8583 : complete 16 x8583 := fuse x8583 (by exact True.intro) (by exact True.intro) quick8583
theorem ok8584 : complete 16 x8584 := fuse x8584 ok8583 (by exact True.intro) (centerOK x8584 (by decide +kernel))
private theorem quick8582 : headOK 16 x8582 := by
  unfold x8582
  rw [headOK]
  apply words_ok 524317 519875794885661766046128891473159228945857836722513826594210468231488203967980285324410095794255096779149732149366559680418742272
  · decide
  · decide
  · decide +kernel
theorem ok8582 : complete 16 x8582 := fuse x8582 ok8581 ok8584 quick8582
theorem ok8586 : complete 16 x8586 := fromValid x8586 (by decide +kernel)
private theorem quick8587 : headOK 16 x8587 := by
  unfold x8587
  rw [headOK]
  apply words_ok 3211457 646518476208324021684859950042095764149445722669427319679771673009459793544045481737357520748114913230558486161086008400982910362174101256296645341219970272437098645846782079809860388674691950269829954004452501836250116523207902458799642282275623011207257116643023099091860922099982494847565389691422598422149878882294950039891071072427713079630247745808812625055260303125576932364703187181759580979793693193933131363476735592526935585654512017472480723740986755534031864461266532339868700554292337995281091019046404283179110205635276488339327417163827221736156312749815756741186841008744838031219349215007995873248661997855607453656688735871362919709384663786938704015067502412678781923859088613670980778444010625841866249581947859076011567426510864221612435415358848099412772235742514860082475866070931483845531761792589561415729157
  · decide
  · decide
  · decide +kernel
theorem ok8587 : complete 16 x8587 := fuse x8587 ok8586 (by exact True.intro) quick8587
private theorem quick8589 : headOK 16 x8589 := by
  unfold x8589
  rw [headOK]
  apply words_ok 458777 616182603980516760066105944091625712424634613401703358522920103522923201590429731153802798166347556244331874484224
  · decide
  · decide
  · decide +kernel
theorem ok8589 : complete 16 x8589 := fuse x8589 (by exact True.intro) (by exact True.intro) quick8589
private theorem quick8590 : headOK 16 x8590 := by
  unfold x8590
  rw [headOK]
  apply words_ok 524317 34496008779672775977754935259266521628856856777949163691345510425157544579150301386786876200459865744518927433596928
  · decide
  · decide
  · decide +kernel
theorem ok8590 : complete 16 x8590 := fuse x8590 ok8589 (by exact True.intro) quick8590
theorem ok8588 : complete 16 x8588 := fuse x8588 ok8587 ok8590 (centerOK x8588 (by decide +kernel))
private theorem quick8585 : headOK 16 x8585 := by
  unfold x8585
  rw [headOK]
  apply words_ok 327699 1185710993845385731808239580287655230744212375093555038360148097599885200177758208
  · decide
  · decide
  · decide +kernel
theorem ok8585 : complete 16 x8585 := fuse x8585 ok8582 ok8588 quick8585
theorem ok8579 : complete 16 x8579 := fuse x8579 ok8573 ok8585 (centerOK x8579 (by decide +kernel))
theorem ok8566 : complete 16 x8566 := fuse x8566 ok8553 ok8579 (centerOK x8566 (by decide +kernel))
theorem ok8540 : complete 16 x8540 := fuse x8540 ok8515 ok8566 (centerOK x8540 (by decide +kernel))
theorem ok8489 : complete 16 x8489 := fuse x8489 ok8438 ok8540 (centerOK x8489 (by decide +kernel))
private theorem quick8387 : headOK 16 x8387 := by
  unfold x8387
  rw [headOK]
  apply words_ok 1245257 26328641770547944798054792858033236440959683587388001034852904863369885430499919950330270680531692704256262309250829889074864071190761845453243176014205376003915322920999809015153418845957335661224780372778563869885794662785932977392862447375472305479211985727017384327653621431628545341036143824054910503031846875884416166560595970
  · decide
  · decide
  · decide +kernel
theorem ok8387 : complete 16 x8387 := fuse x8387 ok8285 ok8489 quick8387
#print axioms ok8387
end
end RectangleAudit.Double.Rapid.DB16
