import MemoWords
import MemoDB16P3
namespace RectangleAudit.Double.Rapid.DB16
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem quick1228 : headOK 16 x1228 := by
  unfold x1228
  rw [headOK]
  apply words_ok 655397 576479813481001137985550909660781293750465415418052794113360816129141114739260323918209639523924185678611539292345349961587534559417668803988769418697848660768653313
  · decide
  · decide
  · decide +kernel
theorem ok1228 : complete 16 x1228 := fuse x1228 (by exact True.intro) (by exact True.intro) quick1228
private theorem quick1230 : headOK 16 x1230 := by
  unfold x1230
  rw [headOK]
  apply words_ok 524319 289211986362573986633482599870267144665179812452658765798822367847570859744776721824238462694223360721388291911834411335680
  · decide
  · decide
  · decide +kernel
theorem ok1230 : complete 16 x1230 := fuse x1230 (by exact True.intro) (by exact True.intro) quick1230
theorem ok1229 : complete 16 x1229 := fuse x1229 ok1228 ok1230 (centerOK x1229 (by decide +kernel))
private theorem quick1232 : headOK 16 x1232 := by
  unfold x1232
  rw [headOK]
  apply words_ok 327699 226377320654149030081705666169469016931402490460814946248702359780913577984
  · decide
  · decide
  · decide +kernel
theorem ok1232 : complete 16 x1232 := fuse x1232 (by exact True.intro) (by exact True.intro) quick1232
theorem ok1233 : complete 16 x1233 := fuse x1233 ok1232 (by exact True.intro) (centerOK x1233 (by decide +kernel))
private theorem quick1231 : headOK 16 x1231 := by
  unfold x1231
  rw [headOK]
  apply words_ok 655397 618985075451413101113937229797925518151884526877245096768887173831006086674025739846553818106851023829178825136723955219541067212842257932194691440816682505863168
  · decide
  · decide
  · decide +kernel
theorem ok1231 : complete 16 x1231 := fuse x1231 ok1229 ok1233 quick1231
private theorem quick1235 : headOK 16 x1235 := by
  unfold x1235
  rw [headOK]
  apply words_ok 524319 33668712775726643777126020445039925350424205609841559570147102642154295034626830332089112631694630223350681567232
  · decide
  · decide
  · decide +kernel
theorem ok1235 : complete 16 x1235 := fuse x1235 (by exact True.intro) (by exact True.intro) quick1235
theorem ok1236 : complete 16 x1236 := fuse x1236 ok1235 (by exact True.intro) (centerOK x1236 (by decide +kernel))
theorem ok1238 : complete 16 x1238 := fromValid x1238 (by decide +kernel)
private theorem quick1239 : headOK 16 x1239 := by
  unfold x1239
  rw [headOK]
  apply words_ok 720937 28793052576203485428627241478532814513167761249540288866522282294194121692498097912952929374360092256342555811167388234909304011341220512552016915989852929245839360
  · decide
  · decide
  · decide +kernel
theorem ok1239 : complete 16 x1239 := fuse x1239 ok1238 (by exact True.intro) quick1239
private theorem quick1237 : headOK 16 x1237 := by
  unfold x1237
  rw [headOK]
  apply words_ok 655397 393709955929235665971309594833607279533592338874714255093409683129012264628763555572715917713429925768407606637249828509188048496245533852112012613652612059824128
  · decide
  · decide
  · decide +kernel
theorem ok1237 : complete 16 x1237 := fuse x1237 ok1236 ok1239 quick1237
theorem ok1234 : complete 16 x1234 := fuse x1234 ok1231 ok1237 (centerOK x1234 (by decide +kernel))
theorem ok1242 : complete 16 x1242 := fromValid x1242 (by decide +kernel)
private theorem quick1245 : headOK 16 x1245 := by
  unfold x1245
  rw [headOK]
  apply words_ok 524317 4013622577982951102927179595692377728072260524957491072554306565815204430723766083599731842487719393558528
  · decide
  · decide
  · decide +kernel
theorem ok1245 : complete 16 x1245 := fuse x1245 (by exact True.intro) (by exact True.intro) quick1245
theorem ok1246 : complete 16 x1246 := fuse x1246 ok1245 (by exact True.intro) (centerOK x1246 (by decide +kernel))
private theorem quick1244 : headOK 16 x1244 := by
  unfold x1244
  rw [headOK]
  apply words_ok 524319 5214341185547925024831554552477947829318018269972167289947745914546924494236994145314924936742971696162168829412667384183017131887093088260
  · decide
  · decide
  · decide +kernel
theorem ok1244 : complete 16 x1244 := fuse x1244 ok1242 ok1246 quick1244
theorem ok1250 : complete 16 x1250 := fromValid x1250 (by decide +kernel)
theorem ok1247 : complete 16 x1247 := fuse x1247 ok1244 ok1250 (centerOK x1247 (by decide +kernel))
theorem ok1240 : complete 16 x1240 := fuse x1240 ok1234 ok1247 (centerOK x1240 (by decide +kernel))
private theorem quick1254 : headOK 16 x1254 := by
  unfold x1254
  rw [headOK]
  apply words_ok 655397 120709552056778132065030787684081517000214034950980371299231109428622080421639622989524732383485450089903836468466424607143737473935501388044435811878305792
  · decide
  · decide
  · decide +kernel
theorem ok1254 : complete 16 x1254 := fuse x1254 (by exact True.intro) (by exact True.intro) quick1254
theorem ok1256 : complete 16 x1256 := fromValid x1256 (by decide +kernel)
private theorem quick1255 : headOK 16 x1255 := by
  unfold x1255
  rw [headOK]
  apply words_ok 524317 2521216570149243868206163302015164342939865188750831363202968365313338693989878427116884585554875777024
  · decide
  · decide
  · decide +kernel
theorem ok1255 : complete 16 x1255 := fuse x1255 ok1254 ok1256 quick1255
private theorem quick1258 : headOK 16 x1258 := by
  unfold x1258
  rw [headOK]
  apply words_ok 458777 1385527467309978639522921611948920527789633444330551689585636564836312804231778905792761150627872805969461885534209
  · decide
  · decide
  · decide +kernel
theorem ok1258 : complete 16 x1258 := fuse x1258 (by exact True.intro) (by exact True.intro) quick1258
theorem ok1259 : complete 16 x1259 := fuse x1259 ok1258 (by exact True.intro) (centerOK x1259 (by decide +kernel))
theorem ok1257 : complete 16 x1257 := fuse x1257 ok1255 ok1259 (centerOK x1257 (by decide +kernel))
theorem ok1261 : complete 16 x1261 := fromValid x1261 (by decide +kernel)
private theorem quick1262 : headOK 16 x1262 := by
  unfold x1262
  rw [headOK]
  apply words_ok 655397 806430682167575964988478650109296182488563770259557141326071587558740245670549181660683037244662918613391899764230350452719962850925402260525823211215795147235262469
  · decide
  · decide
  · decide +kernel
theorem ok1262 : complete 16 x1262 := fuse x1262 ok1261 (by exact True.intro) quick1262
theorem ok1264 : complete 16 x1264 := fromValid x1264 (by decide +kernel)
private theorem quick1265 : headOK 16 x1265 := by
  unfold x1265
  rw [headOK]
  apply words_ok 458777 150526954988543296806686200940681816353962216582972360496807903500154632934405979009705188996166999495256571905
  · decide
  · decide
  · decide +kernel
theorem ok1265 : complete 16 x1265 := fuse x1265 ok1264 (by exact True.intro) quick1265
private theorem quick1263 : headOK 16 x1263 := by
  unfold x1263
  rw [headOK]
  apply words_ok 458777 615656383514694087550398983604349194466090412835949409802940452526185456503536206531840728678469869763488624279552
  · decide
  · decide
  · decide +kernel
theorem ok1263 : complete 16 x1263 := fuse x1263 ok1262 ok1265 quick1263
private theorem quick1260 : headOK 16 x1260 := by
  unfold x1260
  rw [headOK]
  apply words_ok 524317 866459279412754643618254432544714458319025110798548525771427469628727773372518618087660547525766362103761960409697109713459871744
  · decide
  · decide
  · decide +kernel
theorem ok1260 : complete 16 x1260 := fuse x1260 ok1257 ok1263 quick1260
theorem ok1267 : complete 16 x1267 := fromValid x1267 (by decide +kernel)
theorem ok1269 : complete 16 x1269 := fromValid x1269 (by decide +kernel)
private theorem quick1268 : headOK 16 x1268 := by
  unfold x1268
  rw [headOK]
  apply words_ok 524317 519875567647652786170952659526828194394331951640554165443495609807886893841419184987930944495485632669866870675580355944673968128
  · decide
  · decide
  · decide +kernel
theorem ok1268 : complete 16 x1268 := fuse x1268 ok1267 ok1269 quick1268
theorem ok1272 : complete 16 x1272 := fromValid x1272 (by decide +kernel)
private theorem quick1270 : headOK 16 x1270 := by
  unfold x1270
  rw [headOK]
  apply words_ok 458777 375840366522402271768731461233712224579843566147585377655186770083384355795602351790777841945907447525256724482
  · decide
  · decide
  · decide +kernel
theorem ok1270 : complete 16 x1270 := fuse x1270 ok1268 ok1272 quick1270
theorem ok1275 : complete 16 x1275 := fromValid x1275 (by decide +kernel)
theorem ok1277 : complete 16 x1277 := fromValid x1277 (by decide +kernel)
private theorem quick1278 : headOK 16 x1278 := by
  unfold x1278
  rw [headOK]
  apply words_ok 458777 17532202450089216914381674529256596713711581339442914077397030998365686092453558776431339951643230208
  · decide
  · decide
  · decide +kernel
theorem ok1278 : complete 16 x1278 := fuse x1278 ok1277 (by exact True.intro) quick1278
theorem ok1276 : complete 16 x1276 := fuse x1276 ok1275 ok1278 (centerOK x1276 (by decide +kernel))
theorem ok1273 : complete 16 x1273 := fuse x1273 ok1270 ok1276 (centerOK x1273 (by decide +kernel))
theorem ok1266 : complete 16 x1266 := fuse x1266 ok1260 ok1273 (centerOK x1266 (by decide +kernel))
theorem ok1253 : complete 16 x1253 := fuse x1253 ok1240 ok1266 (centerOK x1253 (by decide +kernel))
theorem ok1283 : complete 16 x1283 := fromValid x1283 (by decide +kernel)
theorem ok1289 : complete 16 x1289 := fromValid x1289 (by decide +kernel)
theorem ok1286 : complete 16 x1286 := fuse x1286 ok1283 ok1289 (centerOK x1286 (by decide +kernel))
theorem ok1296 : complete 16 x1296 := fromValid x1296 (by decide +kernel)
theorem ok1302 : complete 16 x1302 := fromValid x1302 (by decide +kernel)
private theorem quick1299 : headOK 16 x1299 := by
  unfold x1299
  rw [headOK]
  apply words_ok 1310799 49262464875371219495966899543477005332974957799266734162894962401465994718294123075887964618898637396656930856246341523991621749756524503812833769891853228944325518382676921126863066901263871895099473832553954697490214691981427580066791156138988937488607758059779665422852025455332418872649284242448251679404215372815651559208176105538820338534168846663680
  · decide
  · decide
  · decide +kernel
theorem ok1299 : complete 16 x1299 := fuse x1299 ok1296 ok1302 quick1299
theorem ok1292 : complete 16 x1292 := fuse x1292 ok1286 ok1299 (centerOK x1292 (by decide +kernel))
theorem ok1306 : complete 16 x1306 := fromValid x1306 (by decide +kernel)
theorem ok1308 : complete 16 x1308 := fromValid x1308 (by decide +kernel)
private theorem quick1307 : headOK 16 x1307 := by
  unfold x1307
  rw [headOK]
  apply words_ok 720931 22713710134899739642160900186204540964416228298743545312425892781708135072045587845769836843113136917908659994727396242109215570657280
  · decide
  · decide
  · decide +kernel
theorem ok1307 : complete 16 x1307 := fuse x1307 ok1306 ok1308 quick1307
theorem ok1311 : complete 16 x1311 := fromValid x1311 (by decide +kernel)
theorem ok1309 : complete 16 x1309 := fuse x1309 ok1307 ok1311 (centerOK x1309 (by decide +kernel))
theorem ok1315 : complete 16 x1315 := fromValid x1315 (by decide +kernel)
private theorem quick1312 : headOK 16 x1312 := by
  unfold x1312
  rw [headOK]
  apply words_ok 1245261 44811243110125689733700640130581759362475821429901565335488812094010427915383711796468947398547831837293165174169209320198605644892042382959180918123296733743877514571300884430891411097428234227133388421279395772102227861579898261508037662665705431877748716397306471684085148777945389974363356134607699962267185096689497745734896662822974062593
  · decide
  · decide
  · decide +kernel
theorem ok1312 : complete 16 x1312 := fuse x1312 ok1309 ok1315 quick1312
private theorem quick1319 : headOK 16 x1319 := by
  unfold x1319
  rw [headOK]
  apply words_ok 852017 4337686216214503954382495054053156668749133235047214247198212876315085316881982544303834393162993973237963066491878820656387806815583077060459991977071802442242566522634262594120074587233452803813746990249964563809274429440
  · decide
  · decide
  · decide +kernel
theorem ok1319 : complete 16 x1319 := fuse x1319 (by exact True.intro) (by exact True.intro) quick1319
theorem ok1320 : complete 16 x1320 := fuse x1320 ok1319 (by exact True.intro) (centerOK x1320 (by decide +kernel))
theorem ok1323 : complete 16 x1323 := fromValid x1323 (by decide +kernel)
private theorem quick1321 : headOK 16 x1321 := by
  unfold x1321
  rw [headOK]
  apply words_ok 524317 247896027698349421001447452791329240164743005417991244403220263356440277754899785247182698513542390237245035475042543075332
  · decide
  · decide
  · decide +kernel
theorem ok1321 : complete 16 x1321 := fuse x1321 ok1320 ok1323 quick1321
theorem ok1327 : complete 16 x1327 := fromValid x1327 (by decide +kernel)
theorem ok1324 : complete 16 x1324 := fuse x1324 ok1321 ok1327 (centerOK x1324 (by decide +kernel))
theorem ok1318 : complete 16 x1318 := fuse x1318 ok1312 ok1324 (centerOK x1318 (by decide +kernel))
theorem ok1305 : complete 16 x1305 := fuse x1305 ok1292 ok1318 (centerOK x1305 (by decide +kernel))
theorem ok1279 : complete 16 x1279 := fuse x1279 ok1253 ok1305 (centerOK x1279 (by decide +kernel))
private theorem quick1331 : headOK 16 x1331 := by
  unfold x1331
  rw [headOK]
  apply words_ok 1245257 3402794576291543491466873693673408153215073839268698265635538864908756832982013401995278638644505276123176273662494003044825145782565801167596724140768984221768084288916285499903203403857518759053334642464074454767467442783339458399957844096172766236023165158293816970201383272491557045259577640746909302436619866072616001238728704
  · decide
  · decide
  · decide +kernel
theorem ok1331 : complete 16 x1331 := fuse x1331 (by exact True.intro) (by exact True.intro) quick1331
private theorem quick1333 : headOK 16 x1333 := by
  unfold x1333
  rw [headOK]
  apply words_ok 327699 165641932069028221820890883639397468651598135181393797557527627759091712
  · decide
  · decide
  · decide +kernel
theorem ok1333 : complete 16 x1333 := fuse x1333 (by exact True.intro) (by exact True.intro) quick1333
theorem ok1332 : complete 16 x1332 := fuse x1332 ok1331 ok1333 (centerOK x1332 (by decide +kernel))
theorem ok1336 : complete 16 x1336 := fromValid x1336 (by decide +kernel)
theorem ok1334 : complete 16 x1334 := fuse x1334 ok1332 ok1336 (centerOK x1334 (by decide +kernel))
theorem ok1339 : complete 16 x1339 := fromValid x1339 (by decide +kernel)
theorem ok1341 : complete 16 x1341 := fromValid x1341 (by decide +kernel)
private theorem quick1342 : headOK 16 x1342 := by
  unfold x1342
  rw [headOK]
  apply words_ok 327699 1423200568815853357954324855897911148641587282935223744636090204649870970526367744
  · decide
  · decide
  · decide +kernel
theorem ok1342 : complete 16 x1342 := fuse x1342 ok1341 (by exact True.intro) quick1342
theorem ok1340 : complete 16 x1340 := fuse x1340 ok1339 ok1342 (centerOK x1340 (by decide +kernel))
theorem ok1337 : complete 16 x1337 := fuse x1337 ok1334 ok1340 (centerOK x1337 (by decide +kernel))
theorem ok1347 : complete 16 x1347 := fromValid x1347 (by decide +kernel)
theorem ok1353 : complete 16 x1353 := fromValid x1353 (by decide +kernel)
theorem ok1350 : complete 16 x1350 := fuse x1350 ok1347 ok1353 (centerOK x1350 (by decide +kernel))
theorem ok1343 : complete 16 x1343 := fuse x1343 ok1337 ok1350 (centerOK x1343 (by decide +kernel))
theorem ok1358 : complete 16 x1358 := fromValid x1358 (by decide +kernel)
theorem ok1361 : complete 16 x1361 := fromValid x1361 (by decide +kernel)
private theorem quick1362 : headOK 16 x1362 := by
  unfold x1362
  rw [headOK]
  apply words_ok 327699 94366421073683185092316577958578224114282028371791451525301116338176
  · decide
  · decide
  · decide +kernel
theorem ok1362 : complete 16 x1362 := fuse x1362 ok1361 (by exact True.intro) quick1362
private theorem quick1360 : headOK 16 x1360 := by
  unfold x1360
  rw [headOK]
  apply words_ok 327699 712237480243809777022159004700412891149794737948057539407182409753189678382841856
  · decide
  · decide
  · decide +kernel
theorem ok1360 : complete 16 x1360 := fuse x1360 ok1358 ok1362 quick1360
private theorem quick1364 : headOK 16 x1364 := by
  unfold x1364
  rw [headOK]
  apply words_ok 655397 1652375454983967725372999721509395354910886982267232468468179722193414199727098750555931112716199218207132283970884607727100678093513895431601553282549377650966466134016
  · decide
  · decide
  · decide +kernel
theorem ok1364 : complete 16 x1364 := fuse x1364 (by exact True.intro) (by exact True.intro) quick1364
theorem ok1365 : complete 16 x1365 := fuse x1365 ok1364 (by exact True.intro) (centerOK x1365 (by decide +kernel))
theorem ok1368 : complete 16 x1368 := fromValid x1368 (by decide +kernel)
theorem ok1366 : complete 16 x1366 := fuse x1366 ok1365 ok1368 (centerOK x1366 (by decide +kernel))
theorem ok1363 : complete 16 x1363 := fuse x1363 ok1360 ok1366 (centerOK x1363 (by decide +kernel))
theorem ok1372 : complete 16 x1372 := fromValid x1372 (by decide +kernel)
private theorem quick1376 : headOK 16 x1376 := by
  unfold x1376
  rw [headOK]
  apply words_ok 327699 2914003454300521017797210483766092071837977806982596847020392682083653904077428883456
  · decide
  · decide
  · decide +kernel
theorem ok1376 : complete 16 x1376 := fuse x1376 (by exact True.intro) (by exact True.intro) quick1376
theorem ok1377 : complete 16 x1377 := fuse x1377 ok1376 (by exact True.intro) (centerOK x1377 (by decide +kernel))
theorem ok1380 : complete 16 x1380 := fromValid x1380 (by decide +kernel)
theorem ok1378 : complete 16 x1378 := fuse x1378 ok1377 ok1380 (centerOK x1378 (by decide +kernel))
theorem ok1375 : complete 16 x1375 := fuse x1375 ok1372 ok1378 (centerOK x1375 (by decide +kernel))
theorem ok1369 : complete 16 x1369 := fuse x1369 ok1363 ok1375 (centerOK x1369 (by decide +kernel))
theorem ok1356 : complete 16 x1356 := fuse x1356 ok1343 ok1369 (centerOK x1356 (by decide +kernel))
private theorem quick1382 : headOK 16 x1382 := by
  unfold x1382
  rw [headOK]
  apply words_ok 1245251 115119787839055732035100131752240343752289066992595362547417220737405789070340913326536516642081200909326065337539475774957403560051204499211056497839362847390057316061993080551169342586673565208904038441687983328142706810139111499398979500231771057950418135407708830394376929635849589283554278329659035570405383
  · decide
  · decide
  · decide +kernel
theorem ok1382 : complete 16 x1382 := fuse x1382 (by exact True.intro) (by exact True.intro) quick1382
theorem ok1384 : complete 16 x1384 := fromValid x1384 (by decide +kernel)
theorem ok1383 : complete 16 x1383 := fuse x1383 ok1382 ok1384 (centerOK x1383 (by decide +kernel))
theorem ok1387 : complete 16 x1387 := fromValid x1387 (by decide +kernel)
theorem ok1385 : complete 16 x1385 := fuse x1385 ok1383 ok1387 (centerOK x1385 (by decide +kernel))
private theorem quick1389 : headOK 16 x1389 := by
  unfold x1389
  rw [headOK]
  apply words_ok 262161 5300541194540841058415113409576718579972720351008075210368789107793985536
  · decide
  · decide
  · decide +kernel
theorem ok1389 : complete 16 x1389 := fuse x1389 (by exact True.intro) (by exact True.intro) quick1389
theorem ok1390 : complete 16 x1390 := fuse x1390 ok1389 (by exact True.intro) (centerOK x1390 (by decide +kernel))
theorem ok1393 : complete 16 x1393 := fromValid x1393 (by decide +kernel)
theorem ok1391 : complete 16 x1391 := fuse x1391 ok1390 ok1393 (centerOK x1391 (by decide +kernel))
theorem ok1388 : complete 16 x1388 := fuse x1388 ok1385 ok1391 (centerOK x1388 (by decide +kernel))
theorem ok1398 : complete 16 x1398 := fromValid x1398 (by decide +kernel)
theorem ok1404 : complete 16 x1404 := fromValid x1404 (by decide +kernel)
private theorem quick1401 : headOK 16 x1401 := by
  unfold x1401
  rw [headOK]
  apply words_ok 327699 474400189770980284866682869416159504188897464573291682350077204607505496268603392
  · decide
  · decide
  · decide +kernel
theorem ok1401 : complete 16 x1401 := fuse x1401 ok1398 ok1404 quick1401
theorem ok1394 : complete 16 x1394 := fuse x1394 ok1388 ok1401 (centerOK x1394 (by decide +kernel))
theorem ok1409 : complete 16 x1409 := fromValid x1409 (by decide +kernel)
theorem ok1412 : complete 16 x1412 := fromValid x1412 (by decide +kernel)
private theorem quick1413 : headOK 16 x1413 := by
  unfold x1413
  rw [headOK]
  apply words_ok 458777 615731757232363351801876073078030669115532569576832623770828827470480952416763285808335823278091363928949504868356
  · decide
  · decide
  · decide +kernel
theorem ok1413 : complete 16 x1413 := fuse x1413 ok1412 (by exact True.intro) quick1413
theorem ok1411 : complete 16 x1411 := fuse x1411 ok1409 ok1413 (centerOK x1411 (by decide +kernel))
theorem ok1417 : complete 16 x1417 := fromValid x1417 (by decide +kernel)
theorem ok1414 : complete 16 x1414 := fuse x1414 ok1411 ok1417 (centerOK x1414 (by decide +kernel))
theorem ok1422 : complete 16 x1422 := fromValid x1422 (by decide +kernel)
theorem ok1424 : complete 16 x1424 := fromValid x1424 (by decide +kernel)
private theorem quick1425 : headOK 16 x1425 := by
  unfold x1425
  rw [headOK]
  apply words_ok 655397 134117359986724535426392307915312257379376086215967287193708018792472714292201890417369180523959035797758167756104165220667403558087674424977963823419949056
  · decide
  · decide
  · decide +kernel
theorem ok1425 : complete 16 x1425 := fuse x1425 ok1424 (by exact True.intro) quick1425
theorem ok1423 : complete 16 x1423 := fuse x1423 ok1422 ok1425 (centerOK x1423 (by decide +kernel))
theorem ok1428 : complete 16 x1428 := fromValid x1428 (by decide +kernel)
private theorem quick1430 : headOK 16 x1430 := by
  unfold x1430
  rw [headOK]
  apply words_ok 262161 1766848751215470115920937075670294532053277041587170271195625114784759808
  · decide
  · decide
  · decide +kernel
theorem ok1430 : complete 16 x1430 := fuse x1430 (by exact True.intro) (by exact True.intro) quick1430
theorem ok1431 : complete 16 x1431 := fuse x1431 ok1430 (by exact True.intro) (centerOK x1431 (by decide +kernel))
theorem ok1429 : complete 16 x1429 := fuse x1429 ok1428 ok1431 (centerOK x1429 (by decide +kernel))
theorem ok1426 : complete 16 x1426 := fuse x1426 ok1423 ok1429 (centerOK x1426 (by decide +kernel))
theorem ok1420 : complete 16 x1420 := fuse x1420 ok1414 ok1426 (centerOK x1420 (by decide +kernel))
theorem ok1407 : complete 16 x1407 := fuse x1407 ok1394 ok1420 (centerOK x1407 (by decide +kernel))
theorem ok1381 : complete 16 x1381 := fuse x1381 ok1356 ok1407 (centerOK x1381 (by decide +kernel))
theorem ok1330 : complete 16 x1330 := fuse x1330 ok1279 ok1381 (centerOK x1330 (by decide +kernel))
theorem ok1433 : complete 16 x1433 := fromValid x1433 (by decide +kernel)
private theorem quick1435 : headOK 16 x1435 := by
  unfold x1435
  rw [headOK]
  apply words_ok 458777 769871157061867047838274688523059786359136198391327871342851240477473811827685810179870247174192966570517018574848
  · decide
  · decide
  · decide +kernel
theorem ok1435 : complete 16 x1435 := fuse x1435 (by exact True.intro) (by exact True.intro) quick1435
theorem ok1434 : complete 16 x1434 := fuse x1434 ok1433 ok1435 (centerOK x1434 (by decide +kernel))
theorem ok1438 : complete 16 x1438 := fromValid x1438 (by decide +kernel)
theorem ok1436 : complete 16 x1436 := fuse x1436 ok1434 ok1438 (centerOK x1436 (by decide +kernel))
theorem ok1441 : complete 16 x1441 := fromValid x1441 (by decide +kernel)
private theorem quick1443 : headOK 16 x1443 := by
  unfold x1443
  rw [headOK]
  apply words_ok 524319 3721778220714757849843233276339015603750708935523795737167678190638009963354055598299892996306740346362960105816691497487504134147437428737
  · decide
  · decide
  · decide +kernel
theorem ok1443 : complete 16 x1443 := fuse x1443 (by exact True.intro) (by exact True.intro) quick1443
theorem ok1444 : complete 16 x1444 := fuse x1444 ok1443 (by exact True.intro) (centerOK x1444 (by decide +kernel))
theorem ok1442 : complete 16 x1442 := fuse x1442 ok1441 ok1444 (centerOK x1442 (by decide +kernel))
theorem ok1439 : complete 16 x1439 := fuse x1439 ok1436 ok1442 (centerOK x1439 (by decide +kernel))
theorem ok1447 : complete 16 x1447 := fromValid x1447 (by decide +kernel)
private theorem quick1450 : headOK 16 x1450 := by
  unfold x1450
  rw [headOK]
  apply words_ok 655391 266566197311333966109155976172381156809355860826867273978861893515715629328638209441921133813973376054535194522446956403334980829184
  · decide
  · decide
  · decide +kernel
theorem ok1450 : complete 16 x1450 := fuse x1450 (by exact True.intro) (by exact True.intro) quick1450
theorem ok1451 : complete 16 x1451 := fuse x1451 ok1450 (by exact True.intro) (centerOK x1451 (by decide +kernel))
private theorem quick1449 : headOK 16 x1449 := by
  unfold x1449
  rw [headOK]
  apply words_ok 524319 4724451708175476283331701390793249436133786489946960556456495810062513024153075702878347539153038902977881364731691164682230463754993664
  · decide
  · decide
  · decide +kernel
theorem ok1449 : complete 16 x1449 := fuse x1449 ok1447 ok1451 quick1449
theorem ok1455 : complete 16 x1455 := fromValid x1455 (by decide +kernel)
theorem ok1452 : complete 16 x1452 := fuse x1452 ok1449 ok1455 (centerOK x1452 (by decide +kernel))
theorem ok1445 : complete 16 x1445 := fuse x1445 ok1439 ok1452 (centerOK x1445 (by decide +kernel))
private theorem quick1459 : headOK 16 x1459 := by
  unfold x1459
  rw [headOK]
  apply words_ok 327699 766248866915984499427182224770739704631248666222395394
  · decide
  · decide
  · decide +kernel
theorem ok1459 : complete 16 x1459 := fuse x1459 (by exact True.intro) (by exact True.intro) quick1459
theorem ok1461 : complete 16 x1461 := fromValid x1461 (by decide +kernel)
theorem ok1460 : complete 16 x1460 := fuse x1460 ok1459 ok1461 (centerOK x1460 (by decide +kernel))
private theorem quick1463 : headOK 16 x1463 := by
  unfold x1463
  rw [headOK]
  apply words_ok 458777 225643567835567195607485664856905708971537255492174377297293310834179657401354973063927679992950407773095460864
  · decide
  · decide
  · decide +kernel
theorem ok1463 : complete 16 x1463 := fuse x1463 (by exact True.intro) (by exact True.intro) quick1463
theorem ok1464 : complete 16 x1464 := fuse x1464 ok1463 (by exact True.intro) (centerOK x1464 (by decide +kernel))
theorem ok1462 : complete 16 x1462 := fuse x1462 ok1460 ok1464 (centerOK x1462 (by decide +kernel))
theorem ok1468 : complete 16 x1468 := fromValid x1468 (by decide +kernel)
theorem ok1465 : complete 16 x1465 := fuse x1465 ok1462 ok1468 (centerOK x1465 (by decide +kernel))
private theorem quick1472 : headOK 16 x1472 := by
  unfold x1472
  rw [headOK]
  apply words_ok 458777 461742480289864938330366682280670355760212400854745359405888235708625101797887484802375111582998198584805831999489
  · decide
  · decide
  · decide +kernel
theorem ok1472 : complete 16 x1472 := fuse x1472 (by exact True.intro) (by exact True.intro) quick1472
private theorem quick1473 : headOK 16 x1473 := by
  unfold x1473
  rw [headOK]
  apply words_ok 458777 225496783924178006818224716940088480538953873945677805172804396840238408390182318242618081653785214524332179456
  · decide
  · decide
  · decide +kernel
theorem ok1473 : complete 16 x1473 := fuse x1473 ok1472 (by exact True.intro) quick1473
private theorem quick1475 : headOK 16 x1475 := by
  unfold x1475
  rw [headOK]
  apply words_ok 524317 1420473554207240497108835643246773431237639100360778046065181803131411401351938707859587189012082387215313903044618102679711575834624
  · decide
  · decide
  · decide +kernel
theorem ok1475 : complete 16 x1475 := fuse x1475 (by exact True.intro) (by exact True.intro) quick1475
theorem ok1476 : complete 16 x1476 := fuse x1476 ok1475 (by exact True.intro) (centerOK x1476 (by decide +kernel))
theorem ok1474 : complete 16 x1474 := fuse x1474 ok1473 ok1476 (centerOK x1474 (by decide +kernel))
theorem ok1480 : complete 16 x1480 := fromValid x1480 (by decide +kernel)
theorem ok1477 : complete 16 x1477 := fuse x1477 ok1474 ok1480 (centerOK x1477 (by decide +kernel))
theorem ok1471 : complete 16 x1471 := fuse x1471 ok1465 ok1477 (centerOK x1471 (by decide +kernel))
theorem ok1458 : complete 16 x1458 := fuse x1458 ok1445 ok1471 (centerOK x1458 (by decide +kernel))
theorem ok1487 : complete 16 x1487 := fromValid x1487 (by decide +kernel)
theorem ok1492 : complete 16 x1492 := fromValid x1492 (by decide +kernel)
theorem ok1494 : complete 16 x1494 := fromValid x1494 (by decide +kernel)
private theorem quick1495 : headOK 16 x1495 := by
  unfold x1495
  rw [headOK]
  apply words_ok 327699 1096215605352447863987266665652039213063721844736
  · decide
  · decide
  · decide +kernel
theorem ok1495 : complete 16 x1495 := fuse x1495 ok1494 (by exact True.intro) quick1495
theorem ok1493 : complete 16 x1493 := fuse x1493 ok1492 ok1495 (centerOK x1493 (by decide +kernel))
theorem ok1490 : complete 16 x1490 := fuse x1490 ok1487 ok1493 (centerOK x1490 (by decide +kernel))
private theorem quick1497 : headOK 16 x1497 := by
  unfold x1497
  rw [headOK]
  apply words_ok 458777 1077624140412563540632925860991361139370305508208044301631461784964828974382914285113679543921047571721768067399681
  · decide
  · decide
  · decide +kernel
theorem ok1497 : complete 16 x1497 := fuse x1497 (by exact True.intro) (by exact True.intro) quick1497
theorem ok1499 : complete 16 x1499 := fromValid x1499 (by decide +kernel)
private theorem quick1498 : headOK 16 x1498 := by
  unfold x1498
  rw [headOK]
  apply words_ok 720937 1087770609288739018116276647019455748771006705104961378731875022996065615715029031879519246592548964918250533037041879323530251039319799288624146024339994558299934561486613631510218014721
  · decide
  · decide
  · decide +kernel
theorem ok1498 : complete 16 x1498 := fuse x1498 ok1497 ok1499 quick1498
theorem ok1502 : complete 16 x1502 := fromValid x1502 (by decide +kernel)
theorem ok1500 : complete 16 x1500 := fuse x1500 ok1498 ok1502 (centerOK x1500 (by decide +kernel))
theorem ok1505 : complete 16 x1505 := fromValid x1505 (by decide +kernel)
theorem ok1507 : complete 16 x1507 := fromValid x1507 (by decide +kernel)
private theorem quick1508 : headOK 16 x1508 := by
  unfold x1508
  rw [headOK]
  apply words_ok 458775 592971288998126715732428209583451629603417933959513325099719791420183052143296512
  · decide
  · decide
  · decide +kernel
theorem ok1508 : complete 16 x1508 := fuse x1508 ok1507 (by exact True.intro) quick1508
theorem ok1506 : complete 16 x1506 := fuse x1506 ok1505 ok1508 (centerOK x1506 (by decide +kernel))
theorem ok1503 : complete 16 x1503 := fuse x1503 ok1500 ok1506 (centerOK x1503 (by decide +kernel))
theorem ok1496 : complete 16 x1496 := fuse x1496 ok1490 ok1503 (centerOK x1496 (by decide +kernel))
theorem ok1511 : complete 16 x1511 := fromValid x1511 (by decide +kernel)
private theorem quick1514 : headOK 16 x1514 := by
  unfold x1514
  rw [headOK]
  apply words_ok 262161 3450873584771421224018894198384731240064904049446251342889237881028608
  · decide
  · decide
  · decide +kernel
theorem ok1514 : complete 16 x1514 := fuse x1514 (by exact True.intro) (by exact True.intro) quick1514
theorem ok1515 : complete 16 x1515 := fuse x1515 ok1514 (by exact True.intro) (centerOK x1515 (by decide +kernel))
theorem ok1513 : complete 16 x1513 := fuse x1513 ok1511 ok1515 (centerOK x1513 (by decide +kernel))
theorem ok1518 : complete 16 x1518 := fromValid x1518 (by decide +kernel)
private theorem quick1520 : headOK 16 x1520 := by
  unfold x1520
  rw [headOK]
  apply words_ok 1835117 3655524466317135633856481579310455938835943351079606577085384629523054390796106422882291576041790006910668580012334484363475432522748871773859718463831285930304379915197317366981988007425754771132627498356559539305217314013247378874687437845857880349134728070805600432181182717099633658771477319447679647261241730722632103291595355999205936822134131921914843227878513052023702129903117908703224339035637223518438215838288170060714194192810004702704113194027598311941511773819534435352581
  · decide
  · decide
  · decide +kernel
theorem ok1520 : complete 16 x1520 := fuse x1520 (by exact True.intro) (by exact True.intro) quick1520
private theorem quick1521 : headOK 16 x1521 := by
  unfold x1521
  rw [headOK]
  apply words_ok 458777 615656346818663737691863059605324649482433622367422620481865050815591108109817119596172264830998561996181801533441
  · decide
  · decide
  · decide +kernel
theorem ok1521 : complete 16 x1521 := fuse x1521 ok1520 (by exact True.intro) quick1521
private theorem quick1519 : headOK 16 x1519 := by
  unfold x1519
  rw [headOK]
  apply words_ok 1048637 283399300816173139761255205187392220100104817207905669772343418657303178376686841031595662296946973334085237061794323738170794049760703367503098035317505494608127688316850638803430444477655570726657750775120803919995595377226767831285415523040781218413158521176064
  · decide
  · decide
  · decide +kernel
theorem ok1519 : complete 16 x1519 := fuse x1519 ok1518 ok1521 quick1519
theorem ok1516 : complete 16 x1516 := fuse x1516 ok1513 ok1519 (centerOK x1516 (by decide +kernel))
theorem ok1524 : complete 16 x1524 := fromValid x1524 (by decide +kernel)
theorem ok1526 : complete 16 x1526 := fromValid x1526 (by decide +kernel)
private theorem quick1527 : headOK 16 x1527 := by
  unfold x1527
  rw [headOK]
  apply words_ok 458781 1577927968503396946744514144605706448723151369284372916526234522806756054933314776082661854421392279862035497428713473
  · decide
  · decide
  · decide +kernel
theorem ok1527 : complete 16 x1527 := fuse x1527 ok1526 (by exact True.intro) quick1527
theorem ok1525 : complete 16 x1525 := fuse x1525 ok1524 ok1527 (centerOK x1525 (by decide +kernel))
theorem ok1530 : complete 16 x1530 := fromValid x1530 (by decide +kernel)
theorem ok1533 : complete 16 x1533 := fromValid x1533 (by decide +kernel)
private theorem quick1531 : headOK 16 x1531 := by
  unfold x1531
  rw [headOK]
  apply words_ok 327699 486142433790662213395883812030654126242481011931376261182239965070082869807162589184
  · decide
  · decide
  · decide +kernel
theorem ok1531 : complete 16 x1531 := fuse x1531 ok1530 ok1533 quick1531
theorem ok1528 : complete 16 x1528 := fuse x1528 ok1525 ok1531 (centerOK x1528 (by decide +kernel))
theorem ok1522 : complete 16 x1522 := fuse x1522 ok1516 ok1528 (centerOK x1522 (by decide +kernel))
theorem ok1509 : complete 16 x1509 := fuse x1509 ok1496 ok1522 (centerOK x1509 (by decide +kernel))
theorem ok1483 : complete 16 x1483 := fuse x1483 ok1458 ok1509 (centerOK x1483 (by decide +kernel))
theorem ok1536 : complete 16 x1536 := fromValid x1536 (by decide +kernel)
theorem ok1539 : complete 16 x1539 := fromValid x1539 (by decide +kernel)
private theorem quick1540 : headOK 16 x1540 := by
  unfold x1540
  rw [headOK]
  apply words_ok 262161 2591103624213181021515575153129029975555555788864385594522724464590848
  · decide
  · decide
  · decide +kernel
theorem ok1540 : complete 16 x1540 := fuse x1540 ok1539 (by exact True.intro) quick1540
theorem ok1538 : complete 16 x1538 := fuse x1538 ok1536 ok1540 (centerOK x1538 (by decide +kernel))
theorem ok1544 : complete 16 x1544 := fromValid x1544 (by decide +kernel)
theorem ok1541 : complete 16 x1541 := fuse x1541 ok1538 ok1544 (centerOK x1541 (by decide +kernel))
theorem ok1551 : complete 16 x1551 := fromValid x1551 (by decide +kernel)
theorem ok1557 : complete 16 x1557 := fromValid x1557 (by decide +kernel)
theorem ok1554 : complete 16 x1554 := fuse x1554 ok1551 ok1557 (centerOK x1554 (by decide +kernel))
theorem ok1547 : complete 16 x1547 := fuse x1547 ok1541 ok1554 (centerOK x1547 (by decide +kernel))
theorem ok1564 : complete 16 x1564 := fromValid x1564 (by decide +kernel)
theorem ok1570 : complete 16 x1570 := fromValid x1570 (by decide +kernel)
theorem ok1567 : complete 16 x1567 := fuse x1567 ok1564 ok1570 (centerOK x1567 (by decide +kernel))
theorem ok1575 : complete 16 x1575 := fromValid x1575 (by decide +kernel)
theorem ok1578 : complete 16 x1578 := fromValid x1578 (by decide +kernel)
private theorem quick1576 : headOK 16 x1576 := by
  unfold x1576
  rw [headOK]
  apply words_ok 524317 465383402028335013662148376855071105372439677148617058680014937075956221777302079034217927328624262836823858763086560617299968
  · decide
  · decide
  · decide +kernel
theorem ok1576 : complete 16 x1576 := fuse x1576 ok1575 ok1578 quick1576
private theorem quick1580 : headOK 16 x1580 := by
  unfold x1580
  rw [headOK]
  apply words_ok 655391 19180024617804882030818372512877043569784263585569460211166514639847668059570780120855761751733503201286810051654112994659699292223908495546856308736
  · decide
  · decide
  · decide +kernel
theorem ok1580 : complete 16 x1580 := fuse x1580 (by exact True.intro) (by exact True.intro) quick1580
theorem ok1581 : complete 16 x1581 := fuse x1581 ok1580 (by exact True.intro) (centerOK x1581 (by decide +kernel))
theorem ok1584 : complete 16 x1584 := fromValid x1584 (by decide +kernel)
theorem ok1582 : complete 16 x1582 := fuse x1582 ok1581 ok1584 (centerOK x1582 (by decide +kernel))
private theorem quick1579 : headOK 16 x1579 := by
  unfold x1579
  rw [headOK]
  apply words_ok 458777 197942085255582097009930197745628422262229862366859558577174966702866235394
  · decide
  · decide
  · decide +kernel
theorem ok1579 : complete 16 x1579 := fuse x1579 ok1576 ok1582 quick1579
theorem ok1573 : complete 16 x1573 := fuse x1573 ok1567 ok1579 (centerOK x1573 (by decide +kernel))
theorem ok1560 : complete 16 x1560 := fuse x1560 ok1547 ok1573 (centerOK x1560 (by decide +kernel))
theorem ok1587 : complete 16 x1587 := fromValid x1587 (by decide +kernel)
theorem ok1591 : complete 16 x1591 := fromValid x1591 (by decide +kernel)
private theorem quick1589 : headOK 16 x1589 := by
  unfold x1589
  rw [headOK]
  apply words_ok 458777 463196750753971893121212447579251050619164635945124583775196515302099925336067
  · decide
  · decide
  · decide +kernel
theorem ok1589 : complete 16 x1589 := fuse x1589 ok1587 ok1591 quick1589
private theorem quick1593 : headOK 16 x1593 := by
  unfold x1593
  rw [headOK]
  apply words_ok 720937 4623025089477140827060523940574727280715813673086551970696441004776638358868232541186203146025496353738312751767919881242040505782826415957893627785490104792667148411379498676236928942081
  · decide
  · decide
  · decide +kernel
theorem ok1593 : complete 16 x1593 := fuse x1593 (by exact True.intro) (by exact True.intro) quick1593
theorem ok1594 : complete 16 x1594 := fuse x1594 ok1593 (by exact True.intro) (centerOK x1594 (by decide +kernel))
theorem ok1597 : complete 16 x1597 := fromValid x1597 (by decide +kernel)
private theorem quick1595 : headOK 16 x1595 := by
  unfold x1595
  rw [headOK]
  apply words_ok 1704031 274811898414791637025281281603261243714880884298369630378623195566121436705110276776413481650354499823735123720927136115311148950552142860781349769426859080179417008540878310961128249863719450835072689635319986285087648741066961019080256710539183649640810658944303038002157768889952784593447844858101928698170186570406560053933683743892547942023630022404631313338139176806939399427973664021799834012832297523874357398045630868488199
  · decide
  · decide
  · decide +kernel
theorem ok1595 : complete 16 x1595 := fuse x1595 ok1594 ok1597 quick1595
theorem ok1592 : complete 16 x1592 := fuse x1592 ok1589 ok1595 (centerOK x1592 (by decide +kernel))
theorem ok1599 : complete 16 x1599 := fromValid x1599 (by decide +kernel)
private theorem quick1601 : headOK 16 x1601 := by
  unfold x1601
  rw [headOK]
  apply words_ok 458777 1385677700643381683371589875968054163327191358235194706102161947547639366979500315563999858840669479082425006948352
  · decide
  · decide
  · decide +kernel
theorem ok1601 : complete 16 x1601 := fuse x1601 (by exact True.intro) (by exact True.intro) quick1601
private theorem quick1600 : headOK 16 x1600 := by
  unfold x1600
  rw [headOK]
  apply words_ok 458781 403727533289578988112293423802173094333901080988773465949885546978339954134851959637857663654055288280186882
  · decide
  · decide
  · decide +kernel
theorem ok1600 : complete 16 x1600 := fuse x1600 ok1599 ok1601 quick1600
theorem ok1603 : complete 16 x1603 := fromValid x1603 (by decide +kernel)
private theorem quick1604 : headOK 16 x1604 := by
  unfold x1604
  rw [headOK]
  apply words_ok 262161 2588577363341896918940510695795778414146036063486461232768716908855296
  · decide
  · decide
  · decide +kernel
theorem ok1604 : complete 16 x1604 := fuse x1604 ok1603 (by exact True.intro) quick1604
theorem ok1602 : complete 16 x1602 := fuse x1602 ok1600 ok1604 (centerOK x1602 (by decide +kernel))
theorem ok1608 : complete 16 x1608 := fromValid x1608 (by decide +kernel)
theorem ok1605 : complete 16 x1605 := fuse x1605 ok1602 ok1608 (centerOK x1605 (by decide +kernel))
theorem ok1598 : complete 16 x1598 := fuse x1598 ok1592 ok1605 (centerOK x1598 (by decide +kernel))
theorem ok1615 : complete 16 x1615 := fromValid x1615 (by decide +kernel)
theorem ok1621 : complete 16 x1621 := fromValid x1621 (by decide +kernel)
theorem ok1618 : complete 16 x1618 := fuse x1618 ok1615 ok1621 (centerOK x1618 (by decide +kernel))
theorem ok1627 : complete 16 x1627 := fromValid x1627 (by decide +kernel)
theorem ok1633 : complete 16 x1633 := fromValid x1633 (by decide +kernel)
theorem ok1630 : complete 16 x1630 := fuse x1630 ok1627 ok1633 (centerOK x1630 (by decide +kernel))
theorem ok1624 : complete 16 x1624 := fuse x1624 ok1618 ok1630 (centerOK x1624 (by decide +kernel))
theorem ok1611 : complete 16 x1611 := fuse x1611 ok1598 ok1624 (centerOK x1611 (by decide +kernel))
theorem ok1585 : complete 16 x1585 := fuse x1585 ok1560 ok1611 (centerOK x1585 (by decide +kernel))
theorem ok1534 : complete 16 x1534 := fuse x1534 ok1483 ok1585 (centerOK x1534 (by decide +kernel))
theorem ok1432 : complete 16 x1432 := fuse x1432 ok1330 ok1534 (centerOK x1432 (by decide +kernel))
#print axioms ok1432
end
end RectangleAudit.Double.Rapid.DB16
