import MemoWords
import MemoDB17P7
namespace RectangleAudit.Double.Rapid.DB17
open RectangleAudit.Double.Rapid
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem ok2472 : complete 17 x2472 := fromValid x2472 (by decide +kernel)
theorem ok2477 : complete 17 x2477 := fromValid x2477 (by decide +kernel)
private theorem quick2479 : headOK 17 x2479 := by
  unfold x2479
  rw [headOK]
  apply words_ok 1638497 23925176407657481731526388397592836400379707815120572565524325203400735102033109899055649677673357239906449961613335601043411586839730010699182025680440242486153649031216181836134128885114899858572930795523905507895240293783499346011516557613696907808256152555014521877714600212022226757813799860292938746863247319694527064506372681851274847239352488936316555123638867086038351870866902409766007815573598945040559294066039737846362984677378
  · decide
  · decide
  · decide +kernel
theorem ok2479 : complete 17 x2479 := fuse x2479 (by exact True.intro) (by exact True.intro) quick2479
theorem ok2478 : complete 17 x2478 := fuse x2478 ok2477 ok2479 (centerOK x2478 (by decide +kernel))
theorem ok2475 : complete 17 x2475 := fuse x2475 ok2472 ok2478 (centerOK x2475 (by decide +kernel))
private theorem quick2481 : headOK 17 x2481 := by
  unfold x2481
  rw [headOK]
  apply words_ok 1507411 630386156130660225536598137006400972408280340008082159391664962866927556171159521809273175087710670710617733639639843799176602955497554268231352418909045797320582616104359505601305871572231924082198037818610102748244203239287410192992353888609364177686867454570071468535056521899867839758244705339859050755341795068474775923090468213459976776651806118329419662279387736616775738064896
  · decide
  · decide
  · decide +kernel
theorem ok2481 : complete 17 x2481 := fuse x2481 (by exact True.intro) (by exact True.intro) quick2481
private theorem quick2482 : headOK 17 x2482 := by
  unfold x2482
  rw [headOK]
  apply words_ok 720937 92869671062522697182211790840737909609834340224803207141838719804938208737612265295294418203286763664478878029911743116954973844608270698635725032845139822807558193433018368
  · decide
  · decide
  · decide +kernel
theorem ok2482 : complete 17 x2482 := fuse x2482 ok2481 (by exact True.intro) quick2482
private theorem quick2484 : headOK 17 x2484 := by
  unfold x2484
  rw [headOK]
  apply words_ok 458777 35034469798910075875684258203569326424419785465885493198013053969931538691153124656552998992166780928
  · decide
  · decide
  · decide +kernel
theorem ok2484 : complete 17 x2484 := fuse x2484 (by exact True.intro) (by exact True.intro) quick2484
private theorem quick2485 : headOK 17 x2485 := by
  unfold x2485
  rw [headOK]
  apply words_ok 852017 88199042863243512853983503558409547299265708566670026019950789432264482597200425061585032884211087166207570193363228250857910815964238732356106942508186269950644785868589939976170648320070865298567200769
  · decide
  · decide
  · decide +kernel
theorem ok2485 : complete 17 x2485 := fuse x2485 ok2484 (by exact True.intro) quick2485
theorem ok2483 : complete 17 x2483 := fuse x2483 ok2482 ok2485 (centerOK x2483 (by decide +kernel))
theorem ok2488 : complete 17 x2488 := fromValid x2488 (by decide +kernel)
private theorem quick2490 : headOK 17 x2490 := by
  unfold x2490
  rw [headOK]
  apply words_ok 1114177 15331484385239412846491167178558024911959815518022024468176647042210987378020066695086225898627149412849987749819601897564516312003832423825094543610683317578436248607805417541217504942000211921430481141895013812220351956075953778885072922460485987365315090899404300913863661150928568424454946817
  · decide
  · decide
  · decide +kernel
theorem ok2490 : complete 17 x2490 := fuse x2490 (by exact True.intro) (by exact True.intro) quick2490
theorem ok2489 : complete 17 x2489 := fuse x2489 ok2488 ok2490 (centerOK x2489 (by decide +kernel))
theorem ok2486 : complete 17 x2486 := fuse x2486 ok2483 ok2489 (centerOK x2486 (by decide +kernel))
theorem ok2480 : complete 17 x2480 := fuse x2480 ok2475 ok2486 (centerOK x2480 (by decide +kernel))
private theorem quick2492 : headOK 17 x2492 := by
  unfold x2492
  rw [headOK]
  apply words_ok 524319 4725339568745079716426772256161344575263920999709146636566526788357062251767785293566470070942322536080799632146827591080452825133678592
  · decide
  · decide
  · decide +kernel
theorem ok2492 : complete 17 x2492 := fuse x2492 (by exact True.intro) (by exact True.intro) quick2492
theorem ok2493 : complete 17 x2493 := fuse x2493 ok2492 (by exact True.intro) (centerOK x2493 (by decide +kernel))
private theorem quick2495 : headOK 17 x2495 := by
  unfold x2495
  rw [headOK]
  apply words_ok 262161 862718293349065840367658846512667848166003939297799860188291256025088
  · decide
  · decide
  · decide +kernel
theorem ok2495 : complete 17 x2495 := fuse x2495 (by exact True.intro) (by exact True.intro) quick2495
theorem ok2496 : complete 17 x2496 := fuse x2496 ok2495 (by exact True.intro) (centerOK x2496 (by decide +kernel))
theorem ok2494 : complete 17 x2494 := fuse x2494 ok2493 ok2496 (centerOK x2494 (by decide +kernel))
theorem ok2500 : complete 17 x2500 := fromValid x2500 (by decide +kernel)
theorem ok2497 : complete 17 x2497 := fuse x2497 ok2494 ok2500 (centerOK x2497 (by decide +kernel))
private theorem quick2503 : headOK 17 x2503 := by
  unfold x2503
  rw [headOK]
  apply words_ok 852017 8554576158041778283796041092880635181244954807977976173016597985564906268437658283991508473877031113536726272020216820777564115612828691885483344426753719867130020263116856940628571460210786304
  · decide
  · decide
  · decide +kernel
theorem ok2503 : complete 17 x2503 := fuse x2503 (by exact True.intro) (by exact True.intro) quick2503
private theorem quick2504 : headOK 17 x2504 := by
  unfold x2504
  rw [headOK]
  apply words_ok 524317 1242329314822007657272360954316237349297668205207645114184129396154042842535925603633267700683105461675499112384276583260248982159360
  · decide
  · decide
  · decide +kernel
theorem ok2504 : complete 17 x2504 := fuse x2504 ok2503 (by exact True.intro) quick2504
private theorem quick2506 : headOK 17 x2506 := by
  unfold x2506
  rw [headOK]
  apply words_ok 327699 237142198758023620883627063318038099462389991777889770559458200510914802485297152
  · decide
  · decide
  · decide +kernel
theorem ok2506 : complete 17 x2506 := fuse x2506 (by exact True.intro) (by exact True.intro) quick2506
theorem ok2507 : complete 17 x2507 := fuse x2507 ok2506 (by exact True.intro) (centerOK x2507 (by decide +kernel))
private theorem quick2505 : headOK 17 x2505 := by
  unfold x2505
  rw [headOK]
  apply words_ok 524317 956922192092567716912971534059223401233740704606740012003169497048748238703906734817370967072112640
  · decide
  · decide
  · decide +kernel
theorem ok2505 : complete 17 x2505 := fuse x2505 ok2504 ok2507 quick2505
private theorem quick2509 : headOK 17 x2509 := by
  unfold x2509
  rw [headOK]
  apply words_ok 262161 5300542879537507755330112268278260164592457804858225136438691275030396928
  · decide
  · decide
  · decide +kernel
theorem ok2509 : complete 17 x2509 := fuse x2509 (by exact True.intro) (by exact True.intro) quick2509
private theorem quick2510 : headOK 17 x2510 := by
  unfold x2510
  rw [headOK]
  apply words_ok 524317 296153074018031372337338554530167785205829579204836159222361284773705393605832564400480713795437695679037504122077230498447360
  · decide
  · decide
  · decide +kernel
theorem ok2510 : complete 17 x2510 := fuse x2510 ok2509 (by exact True.intro) quick2510
theorem ok2512 : complete 17 x2512 := fromValid x2512 (by decide +kernel)
theorem ok2511 : complete 17 x2511 := fuse x2511 ok2510 ok2512 (centerOK x2511 (by decide +kernel))
theorem ok2508 : complete 17 x2508 := fuse x2508 ok2505 ok2511 (centerOK x2508 (by decide +kernel))
private theorem quick2502 : headOK 17 x2502 := by
  unfold x2502
  rw [headOK]
  apply words_ok 524319 1242329653344728471951762939758117403140367025251482165160097774386648395091512325140306335907091926255658660829194444440437317042176
  · decide
  · decide
  · decide +kernel
theorem ok2502 : complete 17 x2502 := fuse x2502 ok2497 ok2508 quick2502
theorem ok2491 : complete 17 x2491 := fuse x2491 ok2480 ok2502 (centerOK x2491 (by decide +kernel))
theorem ok2519 : complete 17 x2519 := fromValid x2519 (by decide +kernel)
theorem ok2526 : complete 17 x2526 := fromValid x2526 (by decide +kernel)
theorem ok2528 : complete 17 x2528 := fromValid x2528 (by decide +kernel)
private theorem quick2529 : headOK 17 x2529 := by
  unfold x2529
  rw [headOK]
  apply words_ok 1638491 233831469194320596289525506713594433540503751541224343259409253329553134132165721817482053818978377267129116672769883937741645233236675901056558974940123388129806750441797793485108933253378936646188121600251835291723501016882828849454741444827519794108767905696273525152354151718340597096750783903315222095131863178701946789901663352527818904249559894291215695620583778789325558513665
  · decide
  · decide
  · decide +kernel
theorem ok2529 : complete 17 x2529 := fuse x2529 ok2528 (by exact True.intro) quick2529
theorem ok2527 : complete 17 x2527 := fuse x2527 ok2526 ok2529 (centerOK x2527 (by decide +kernel))
theorem ok2533 : complete 17 x2533 := fromValid x2533 (by decide +kernel)
theorem ok2530 : complete 17 x2530 := fuse x2530 ok2527 ok2533 (centerOK x2530 (by decide +kernel))
private theorem quick2524 : headOK 17 x2524 := by
  unfold x2524
  rw [headOK]
  apply words_ok 655397 1415812332638003854127130568116898100519513137599447593719313614454537745841822676216506323220484502927610900686913621126525859081179712053749653205219264419935689900033
  · decide
  · decide
  · decide +kernel
theorem ok2524 : complete 17 x2524 := fuse x2524 ok2519 ok2530 quick2524
theorem ok2538 : complete 17 x2538 := fromValid x2538 (by decide +kernel)
theorem ok2544 : complete 17 x2544 := fromValid x2544 (by decide +kernel)
private theorem quick2541 : headOK 17 x2541 := by
  unfold x2541
  rw [headOK]
  apply words_ok 524317 1597491058068459781007232005150891008865638855058037462655890106863990074885671775501045042219389073228483446539457760241364550877184
  · decide
  · decide
  · decide +kernel
theorem ok2541 : complete 17 x2541 := fuse x2541 ok2538 ok2544 quick2541
theorem ok2552 : complete 17 x2552 := fromValid x2552 (by decide +kernel)
theorem ok2546 : complete 17 x2546 := fuse x2546 ok2541 ok2552 (centerOK x2546 (by decide +kernel))
theorem ok2535 : complete 17 x2535 := fuse x2535 ok2524 ok2546 (centerOK x2535 (by decide +kernel))
theorem ok2513 : complete 17 x2513 := fuse x2513 ok2491 ok2535 (centerOK x2513 (by decide +kernel))
theorem ok2558 : complete 17 x2558 := fromValid x2558 (by decide +kernel)
private theorem quick2559 : headOK 17 x2559 := by
  unfold x2559
  rw [headOK]
  apply words_ok 327699 115792089237316195428284942041776703552704622749482525412145050330297935265795
  · decide
  · decide
  · decide +kernel
theorem ok2559 : complete 17 x2559 := fuse x2559 ok2558 (by exact True.intro) quick2559
private theorem quick2561 : headOK 17 x2561 := by
  unfold x2561
  rw [headOK]
  apply words_ok 1507411 630167774464341398285153117460075434070591977047714912367220382763890153184405473434400981532013098094731809342465713866746101104749679687424324452521513202640166833671289710515224144529181014263406695769217893592870843050054917786840877462603968551916263421535291293658342144697743512686470855030762225010191446862947452480305487861328700240403142051853249161844901611062132989886464
  · decide
  · decide
  · decide +kernel
theorem ok2561 : complete 17 x2561 := fuse x2561 (by exact True.intro) (by exact True.intro) quick2561
theorem ok2562 : complete 17 x2562 := fuse x2562 ok2561 (by exact True.intro) (centerOK x2562 (by decide +kernel))
theorem ok2560 : complete 17 x2560 := fuse x2560 ok2559 ok2562 (centerOK x2560 (by decide +kernel))
theorem ok2566 : complete 17 x2566 := fromValid x2566 (by decide +kernel)
theorem ok2563 : complete 17 x2563 := fuse x2563 ok2560 ok2566 (centerOK x2563 (by decide +kernel))
theorem ok2570 : complete 17 x2570 := fromValid x2570 (by decide +kernel)
private theorem quick2572 : headOK 17 x2572 := by
  unfold x2572
  rw [headOK]
  apply words_ok 458777 770096507061906006773640623479933756164907469228941776069131237399056582643855082607203294872297247967153125195777
  · decide
  · decide
  · decide +kernel
theorem ok2572 : complete 17 x2572 := fuse x2572 (by exact True.intro) (by exact True.intro) quick2572
theorem ok2573 : complete 17 x2573 := fuse x2573 ok2572 (by exact True.intro) (centerOK x2573 (by decide +kernel))
theorem ok2571 : complete 17 x2571 := fuse x2571 ok2570 ok2573 (centerOK x2571 (by decide +kernel))
theorem ok2575 : complete 17 x2575 := fromValid x2575 (by decide +kernel)
private theorem quick2576 : headOK 17 x2576 := by
  unfold x2576
  rw [headOK]
  apply words_ok 262161 245199298270518254106572366473391719780870038640450863104
  · decide
  · decide
  · decide +kernel
theorem ok2576 : complete 17 x2576 := fuse x2576 ok2575 (by exact True.intro) quick2576
theorem ok2578 : complete 17 x2578 := fromValid x2578 (by decide +kernel)
private theorem quick2577 : headOK 17 x2577 := by
  unfold x2577
  rw [headOK]
  apply words_ok 262161 10601085337414874480651993072923089973491605665868619554935606066454462464
  · decide
  · decide
  · decide +kernel
theorem ok2577 : complete 17 x2577 := fuse x2577 ok2576 ok2578 quick2577
theorem ok2574 : complete 17 x2574 := fuse x2574 ok2571 ok2577 (centerOK x2574 (by decide +kernel))
theorem ok2568 : complete 17 x2568 := fuse x2568 ok2563 ok2574 (centerOK x2568 (by decide +kernel))
theorem ok2580 : complete 17 x2580 := fromValid x2580 (by decide +kernel)
private theorem quick2581 : headOK 17 x2581 := by
  unfold x2581
  rw [headOK]
  apply words_ok 524317 90806848530365626655692341652374812462029558278446042480772258658683186235766803150204752604555147390172825484248743937
  · decide
  · decide
  · decide +kernel
theorem ok2581 : complete 17 x2581 := fuse x2581 ok2580 (by exact True.intro) quick2581
theorem ok2584 : complete 17 x2584 := fromValid x2584 (by decide +kernel)
private theorem quick2582 : headOK 17 x2582 := by
  unfold x2582
  rw [headOK]
  apply words_ok 458781 21661488440944638706334857222244425106062106470249619901104615655081135481608271472351003465473436210012731406894045859703422977
  · decide
  · decide
  · decide +kernel
theorem ok2582 : complete 17 x2582 := fuse x2582 ok2581 ok2584 quick2582
private theorem quick2586 : headOK 17 x2586 := by
  unfold x2586
  rw [headOK]
  apply words_ok 458777 616032150489164556195885174381636562211190903423298667655065434145487391680352594525335249149416780416276494286850
  · decide
  · decide
  · decide +kernel
theorem ok2586 : complete 17 x2586 := fuse x2586 (by exact True.intro) (by exact True.intro) quick2586
private theorem quick2587 : headOK 17 x2587 := by
  unfold x2587
  rw [headOK]
  apply words_ok 327699 237490027338584100080132463576980185766613959640066915539481472653599345836294144
  · decide
  · decide
  · decide +kernel
theorem ok2587 : complete 17 x2587 := fuse x2587 ok2586 (by exact True.intro) quick2587
theorem ok2589 : complete 17 x2589 := fromValid x2589 (by decide +kernel)
private theorem quick2588 : headOK 17 x2588 := by
  unfold x2588
  rw [headOK]
  apply words_ok 458777 153914086812252423073591790927220630973554291244247349013448355369337543258572084057304133872636071431651637329921
  · decide
  · decide
  · decide +kernel
theorem ok2588 : complete 17 x2588 := fuse x2588 ok2587 ok2589 quick2588
theorem ok2585 : complete 17 x2585 := fuse x2585 ok2582 ok2588 (centerOK x2585 (by decide +kernel))
theorem ok2593 : complete 17 x2593 := fromValid x2593 (by decide +kernel)
private theorem quick2597 : headOK 17 x2597 := by
  unfold x2597
  rw [headOK]
  apply words_ok 327699 948684587121331589105317080176180029488204380077536089747090112533708497733287942
  · decide
  · decide
  · decide +kernel
theorem ok2597 : complete 17 x2597 := fuse x2597 (by exact True.intro) (by exact True.intro) quick2597
theorem ok2598 : complete 17 x2598 := fuse x2598 ok2597 (by exact True.intro) (centerOK x2598 (by decide +kernel))
theorem ok2600 : complete 17 x2600 := fromValid x2600 (by decide +kernel)
theorem ok2599 : complete 17 x2599 := fuse x2599 ok2598 ok2600 (centerOK x2599 (by decide +kernel))
theorem ok2596 : complete 17 x2596 := fuse x2596 ok2593 ok2599 (centerOK x2596 (by decide +kernel))
theorem ok2590 : complete 17 x2590 := fuse x2590 ok2585 ok2596 (centerOK x2590 (by decide +kernel))
theorem ok2579 : complete 17 x2579 := fuse x2579 ok2568 ok2590 (centerOK x2579 (by decide +kernel))
theorem ok2603 : complete 17 x2603 := fromValid x2603 (by decide +kernel)
private theorem quick2605 : headOK 17 x2605 := by
  unfold x2605
  rw [headOK]
  apply words_ok 458777 35897180261273036541073544109172663106475662478921410290312607559697464734551431314486355013888878051329
  · decide
  · decide
  · decide +kernel
theorem ok2605 : complete 17 x2605 := fuse x2605 (by exact True.intro) (by exact True.intro) quick2605
theorem ok2606 : complete 17 x2606 := fuse x2606 ok2605 (by exact True.intro) (centerOK x2606 (by decide +kernel))
theorem ok2604 : complete 17 x2604 := fuse x2604 ok2603 ok2606 (centerOK x2604 (by decide +kernel))
theorem ok2609 : complete 17 x2609 := fromValid x2609 (by decide +kernel)
theorem ok2611 : complete 17 x2611 := fromValid x2611 (by decide +kernel)
private theorem quick2610 : headOK 17 x2610 := by
  unfold x2610
  rw [headOK]
  apply words_ok 327699 9417951721449177964147345773464021521659506480093065314310
  · decide
  · decide
  · decide +kernel
theorem ok2610 : complete 17 x2610 := fuse x2610 ok2609 ok2611 quick2610
private theorem quick2607 : headOK 17 x2607 := by
  unfold x2607
  rw [headOK]
  apply words_ok 458777 526257036348592874095041715727183387126705689913991484447611167912164226615397712148255854293539446720955416578
  · decide
  · decide
  · decide +kernel
theorem ok2607 : complete 17 x2607 := fuse x2607 ok2604 ok2610 quick2607
theorem ok2618 : complete 17 x2618 := fromValid x2618 (by decide +kernel)
theorem ok2612 : complete 17 x2612 := fuse x2612 ok2607 ok2618 (centerOK x2612 (by decide +kernel))
private theorem quick2624 : headOK 17 x2624 := by
  unfold x2624
  rw [headOK]
  apply words_ok 458781 10585287813209652603093829742053360955884556192570510048627035835555146601702963629460233743987838616475401989867839189745666
  · decide
  · decide
  · decide +kernel
theorem ok2624 : complete 17 x2624 := fuse x2624 (by exact True.intro) (by exact True.intro) quick2624
private theorem quick2625 : headOK 17 x2625 := by
  unfold x2625
  rw [headOK]
  apply words_ok 458777 6111110114506077917917991311634805818308862509383655887835666214368555993148682216589492225
  · decide
  · decide
  · decide +kernel
theorem ok2625 : complete 17 x2625 := fuse x2625 ok2624 (by exact True.intro) quick2625
theorem ok2628 : complete 17 x2628 := fromValid x2628 (by decide +kernel)
theorem ok2626 : complete 17 x2626 := fuse x2626 ok2625 ok2628 (centerOK x2626 (by decide +kernel))
theorem ok2632 : complete 17 x2632 := fromValid x2632 (by decide +kernel)
theorem ok2629 : complete 17 x2629 := fuse x2629 ok2626 ok2632 (centerOK x2629 (by decide +kernel))
theorem ok2637 : complete 17 x2637 := fromValid x2637 (by decide +kernel)
theorem ok2641 : complete 17 x2641 := fromValid x2641 (by decide +kernel)
private theorem quick2642 : headOK 17 x2642 := by
  unfold x2642
  rw [headOK]
  apply words_ok 720937 3536715434387742690832345820278768308841645381028681528188918431055667927334869067375541882143069091188070798836801239547623710097165895351277378003210899039544520170954204284396777832449
  · decide
  · decide
  · decide +kernel
theorem ok2642 : complete 17 x2642 := fuse x2642 ok2641 (by exact True.intro) quick2642
private theorem quick2644 : headOK 17 x2644 := by
  unfold x2644
  rw [headOK]
  apply words_ok 655391 9622566097270088326616038667719859622077806817608653517254449500590880292447516388723102287368495884247079321600
  · decide
  · decide
  · decide +kernel
theorem ok2644 : complete 17 x2644 := fuse x2644 (by exact True.intro) (by exact True.intro) quick2644
theorem ok2643 : complete 17 x2643 := fuse x2643 ok2642 ok2644 (centerOK x2643 (by decide +kernel))
theorem ok2640 : complete 17 x2640 := fuse x2640 ok2637 ok2643 (centerOK x2640 (by decide +kernel))
theorem ok2634 : complete 17 x2634 := fuse x2634 ok2629 ok2640 (centerOK x2634 (by decide +kernel))
theorem ok2623 : complete 17 x2623 := fuse x2623 ok2612 ok2634 (centerOK x2623 (by decide +kernel))
theorem ok2601 : complete 17 x2601 := fuse x2601 ok2579 ok2623 (centerOK x2601 (by decide +kernel))
theorem ok2557 : complete 17 x2557 := fuse x2557 ok2513 ok2601 (centerOK x2557 (by decide +kernel))
theorem ok2647 : complete 17 x2647 := fromValid x2647 (by decide +kernel)
private theorem quick2649 : headOK 17 x2649 := by
  unfold x2649
  rw [headOK]
  apply words_ok 1114171 33018408195979665395831968882202678051153371807065791981735047098021023364727798003439182617611855439171135321614521799097095579827678406009297523089855853643795767427776809381592802176781626858745827181351600840040137361348437851439954765200995880919938681133758152710
  · decide
  · decide
  · decide +kernel
theorem ok2649 : complete 17 x2649 := fuse x2649 (by exact True.intro) (by exact True.intro) quick2649
private theorem quick2650 : headOK 17 x2650 := by
  unfold x2650
  rw [headOK]
  apply words_ok 655397 1651108560859545011877049612556263806001353713049709198882924088714591161381615090891691954337989847578596140224340413972186467866413727261558372084062547168076853411840
  · decide
  · decide
  · decide +kernel
theorem ok2650 : complete 17 x2650 := fuse x2650 ok2649 (by exact True.intro) quick2650
private theorem quick2648 : headOK 17 x2648 := by
  unfold x2648
  rw [headOK]
  apply words_ok 1310791 4538015468658169005338100669300268721164130954699308147862750633676319369242438964164198357221291377003407006812742065713422600425113706950241380569583063363175144971972964877995195200481944807506005434970321382590467155593551071588611322596781579347992140374250240667231835127808
  · decide
  · decide
  · decide +kernel
theorem ok2648 : complete 17 x2648 := fuse x2648 ok2647 ok2650 quick2648
theorem ok2654 : complete 17 x2654 := fromValid x2654 (by decide +kernel)
private theorem quick2651 : headOK 17 x2651 := by
  unfold x2651
  rw [headOK]
  apply words_ok 720939 19390376705760702100833912290503380009551242465114291839843659315853710490165231185098050151207049744912337900385828369588284851640745109417799096517110106352029361794978503946477483996043280384
  · decide
  · decide
  · decide +kernel
theorem ok2651 : complete 17 x2651 := fuse x2651 ok2648 ok2654 quick2651
theorem ok2657 : complete 17 x2657 := fromValid x2657 (by decide +kernel)
private theorem quick2658 : headOK 17 x2658 := by
  unfold x2658
  rw [headOK]
  apply words_ok 1245251 138102223133597343756896627913008522361901736823888656999615558007104420162434883152878207377429134296406083316520217538149833357505626778064983906435879585901473287854731510441120655102676082654916226844685862582552194063205043996378869302471018960886947330292109671850848713381855190972766916427842921026355200
  · decide
  · decide
  · decide +kernel
theorem ok2658 : complete 17 x2658 := fuse x2658 ok2657 (by exact True.intro) quick2658
theorem ok2660 : complete 17 x2660 := fromValid x2660 (by decide +kernel)
private theorem quick2661 : headOK 17 x2661 := by
  unfold x2661
  rw [headOK]
  apply words_ok 327699 485667223056432267729865479849794328747329514714781628106421247507410338292925726720
  · decide
  · decide
  · decide +kernel
theorem ok2661 : complete 17 x2661 := fuse x2661 ok2660 (by exact True.intro) quick2661
theorem ok2659 : complete 17 x2659 := fuse x2659 ok2658 ok2661 (centerOK x2659 (by decide +kernel))
theorem ok2663 : complete 17 x2663 := fromValid x2663 (by decide +kernel)
private theorem quick2664 : headOK 17 x2664 := by
  unfold x2664
  rw [headOK]
  apply words_ok 655397 2594714339395245977999144917547276102433932173527591867945829456256797918861077213037796937732823971744116471843423302126517351098068629473591631524631801202256333766656
  · decide
  · decide
  · decide +kernel
theorem ok2664 : complete 17 x2664 := fuse x2664 ok2663 (by exact True.intro) quick2664
private theorem quick2666 : headOK 17 x2666 := by
  unfold x2666
  rw [headOK]
  apply words_ok 262161 10607121417752288502767310396203052916437081099688129993248463032877580288
  · decide
  · decide
  · decide +kernel
theorem ok2666 : complete 17 x2666 := fuse x2666 (by exact True.intro) (by exact True.intro) quick2666
theorem ok2665 : complete 17 x2665 := fuse x2665 ok2664 ok2666 (centerOK x2665 (by decide +kernel))
theorem ok2662 : complete 17 x2662 := fuse x2662 ok2659 ok2665 (centerOK x2662 (by decide +kernel))
theorem ok2656 : complete 17 x2656 := fuse x2656 ok2651 ok2662 (centerOK x2656 (by decide +kernel))
theorem ok2669 : complete 17 x2669 := fromValid x2669 (by decide +kernel)
theorem ok2671 : complete 17 x2671 := fromValid x2671 (by decide +kernel)
private theorem quick2672 : headOK 17 x2672 := by
  unfold x2672
  rw [headOK]
  apply words_ok 524317 710063379520078515408136321891567259394941873408906623345829293525306624158900048992534422542549458360515648145113923783263195758592
  · decide
  · decide
  · decide +kernel
theorem ok2672 : complete 17 x2672 := fuse x2672 ok2671 (by exact True.intro) quick2672
theorem ok2670 : complete 17 x2670 := fuse x2670 ok2669 ok2672 (centerOK x2670 (by decide +kernel))
theorem ok2676 : complete 17 x2676 := fromValid x2676 (by decide +kernel)
theorem ok2673 : complete 17 x2673 := fuse x2673 ok2670 ok2676 (centerOK x2673 (by decide +kernel))
theorem ok2684 : complete 17 x2684 := fromValid x2684 (by decide +kernel)
theorem ok2678 : complete 17 x2678 := fuse x2678 ok2673 ok2684 (centerOK x2678 (by decide +kernel))
theorem ok2667 : complete 17 x2667 := fuse x2667 ok2656 ok2678 (centerOK x2667 (by decide +kernel))
theorem ok2691 : complete 17 x2691 := fromValid x2691 (by decide +kernel)
theorem ok2694 : complete 17 x2694 := fromValid x2694 (by decide +kernel)
private theorem quick2692 : headOK 17 x2692 := by
  unfold x2692
  rw [headOK]
  apply words_ok 458777 153914306880533069469830115029991940426439047995520942492378848814498098442680997708697211016740217027480034344960
  · decide
  · decide
  · decide +kernel
theorem ok2692 : complete 17 x2692 := fuse x2692 ok2691 ok2694 quick2692
theorem ok2698 : complete 17 x2698 := fromValid x2698 (by decide +kernel)
theorem ok2695 : complete 17 x2695 := fuse x2695 ok2692 ok2698 (centerOK x2695 (by decide +kernel))
theorem ok2702 : complete 17 x2702 := fromValid x2702 (by decide +kernel)
private theorem quick2704 : headOK 17 x2704 := by
  unfold x2704
  rw [headOK]
  apply words_ok 458777 1078150140559149171865653708371094692968829143374927277391607654448483300756462231003124961683075313831707685158914
  · decide
  · decide
  · decide +kernel
theorem ok2704 : complete 17 x2704 := fuse x2704 (by exact True.intro) (by exact True.intro) quick2704
private theorem quick2705 : headOK 17 x2705 := by
  unfold x2705
  rw [headOK]
  apply words_ok 720939 1140615321315942926448875655396388781320977910949359336916929527436348916724799112184916773259363318361267096418566954648750312195964533232516824218985930900486592738004808377724971437839613952
  · decide
  · decide
  · decide +kernel
theorem ok2705 : complete 17 x2705 := fuse x2705 ok2704 (by exact True.intro) quick2705
theorem ok2703 : complete 17 x2703 := fuse x2703 ok2702 ok2705 (centerOK x2703 (by decide +kernel))
private theorem quick2707 : headOK 17 x2707 := by
  unfold x2707
  rw [headOK]
  apply words_ok 458777 1231312767118899223761817939241146742730259452603981618125879206974691839466908552366188415613328339807202074165248
  · decide
  · decide
  · decide +kernel
theorem ok2707 : complete 17 x2707 := fuse x2707 (by exact True.intro) (by exact True.intro) quick2707
theorem ok2708 : complete 17 x2708 := fuse x2708 ok2707 (by exact True.intro) (centerOK x2708 (by decide +kernel))
theorem ok2710 : complete 17 x2710 := fromValid x2710 (by decide +kernel)
theorem ok2709 : complete 17 x2709 := fuse x2709 ok2708 ok2710 (centerOK x2709 (by decide +kernel))
theorem ok2706 : complete 17 x2706 := fuse x2706 ok2703 ok2709 (centerOK x2706 (by decide +kernel))
theorem ok2700 : complete 17 x2700 := fuse x2700 ok2695 ok2706 (centerOK x2700 (by decide +kernel))
private theorem quick2712 : headOK 17 x2712 := by
  unfold x2712
  rw [headOK]
  apply words_ok 458777 1385301933794258209165787031465161343274446210908664232279377545195429141996816069044680186717102958505680577757185
  · decide
  · decide
  · decide +kernel
theorem ok2712 : complete 17 x2712 := fuse x2712 (by exact True.intro) (by exact True.intro) quick2712
private theorem quick2713 : headOK 17 x2713 := by
  unfold x2713
  rw [headOK]
  apply words_ok 1507411 2234161967687808782507592391082829585762404382841888456455389818643852590731939479464599708755187136490568798631166074693152088118244835837418001257215171764916875516679537111371594924512999572016833178061144480844286593775162372645281695898302718806197546192988459813956569556223412062099545679945054747019792733287405194330669925333814727740412018351538176
  · decide
  · decide
  · decide +kernel
theorem ok2713 : complete 17 x2713 := fuse x2713 ok2712 (by exact True.intro) quick2713
theorem ok2716 : complete 17 x2716 := fromValid x2716 (by decide +kernel)
theorem ok2714 : complete 17 x2714 := fuse x2714 ok2713 ok2716 (centerOK x2714 (by decide +kernel))
private theorem quick2718 : headOK 17 x2718 := by
  unfold x2718
  rw [headOK]
  apply words_ok 262161 4313591467447137761510053512164113776373108911620066332794091877695488
  · decide
  · decide
  · decide +kernel
theorem ok2718 : complete 17 x2718 := fuse x2718 (by exact True.intro) (by exact True.intro) quick2718
private theorem quick2719 : headOK 17 x2719 := by
  unfold x2719
  rw [headOK]
  apply words_ok 458777 1077398900590109181932568385271392257627152065205942962091859213823322450323687004691379847961560339599508795031552
  · decide
  · decide
  · decide +kernel
theorem ok2719 : complete 17 x2719 := fuse x2719 ok2718 (by exact True.intro) quick2719
theorem ok2721 : complete 17 x2721 := fromValid x2721 (by decide +kernel)
private theorem quick2720 : headOK 17 x2720 := by
  unfold x2720
  rw [headOK]
  apply words_ok 2031725 222067567609979195268230864232458421105554579540704056396154887947724943782851294547766924154477866106723058045233462066460665012180740313220645520028666267150113169256544280483506039966678875679624073964054451092607079690947917002773416054623783307018810420724370128389483141217578728591754251593220024945693338196702539130840461528003683262754011376183633895755835641124717847849312085032665744976783503229458148063456080093276088385452359785543445718088738165392941616983292996747264
  · decide
  · decide
  · decide +kernel
theorem ok2720 : complete 17 x2720 := fuse x2720 ok2719 ok2721 quick2720
theorem ok2717 : complete 17 x2717 := fuse x2717 ok2714 ok2720 (centerOK x2717 (by decide +kernel))
theorem ok2723 : complete 17 x2723 := fromValid x2723 (by decide +kernel)
private theorem quick2724 : headOK 17 x2724 := by
  unfold x2724
  rw [headOK]
  apply words_ok 1441875 9620596280785172512872789848239644400030266664439136344929983453928025963893525202210889422406267325830856974551146864517433272597726710271652291718904813816314793792396128996179952104938516457571900650152907949428897023077212369372939116890271366446358834236546230406721207155236697036746841825285771663662667640097114243791328790025547474451087604637653206228524438269383081985
  · decide
  · decide
  · decide +kernel
theorem ok2724 : complete 17 x2724 := fuse x2724 ok2723 (by exact True.intro) quick2724
theorem ok2727 : complete 17 x2727 := fromValid x2727 (by decide +kernel)
theorem ok2725 : complete 17 x2725 := fuse x2725 ok2724 ok2727 (centerOK x2725 (by decide +kernel))
theorem ok2730 : complete 17 x2730 := fromValid x2730 (by decide +kernel)
theorem ok2732 : complete 17 x2732 := fromValid x2732 (by decide +kernel)
private theorem quick2731 : headOK 17 x2731 := by
  unfold x2731
  rw [headOK]
  apply words_ok 458777 462343560478815452279186886332263011992302104037364021528833919253487211459112746808847030416200472424691498221568
  · decide
  · decide
  · decide +kernel
theorem ok2731 : complete 17 x2731 := fuse x2731 ok2730 ok2732 quick2731
theorem ok2728 : complete 17 x2728 := fuse x2728 ok2725 ok2731 (centerOK x2728 (by decide +kernel))
theorem ok2722 : complete 17 x2722 := fuse x2722 ok2717 ok2728 (centerOK x2722 (by decide +kernel))
private theorem quick2711 : headOK 17 x2711 := by
  unfold x2711
  rw [headOK]
  apply words_ok 524317 12036281313451397133106998085740310468795170494588317412953689688999619370701698094694258085174770710933049245696
  · decide
  · decide
  · decide +kernel
theorem ok2711 : complete 17 x2711 := fuse x2711 ok2700 ok2722 quick2711
theorem ok2689 : complete 17 x2689 := fuse x2689 ok2667 ok2711 (centerOK x2689 (by decide +kernel))
theorem ok2734 : complete 17 x2734 := fromValid x2734 (by decide +kernel)
private theorem quick2735 : headOK 17 x2735 := by
  unfold x2735
  rw [headOK]
  apply words_ok 327699 485667454640748885128978803726157617821723305018223389793966928289216507341109788673
  · decide
  · decide
  · decide +kernel
theorem ok2735 : complete 17 x2735 := fuse x2735 ok2734 (by exact True.intro) quick2735
theorem ok2738 : complete 17 x2738 := fromValid x2738 (by decide +kernel)
theorem ok2736 : complete 17 x2736 := fuse x2736 ok2735 ok2738 (centerOK x2736 (by decide +kernel))
private theorem quick2740 : headOK 17 x2740 := by
  unfold x2740
  rw [headOK]
  apply words_ok 524317 1065398330193261992826773772147282556946132133573273986449341353027533198309695283719474308546735338132367164007101329448044010143746
  · decide
  · decide
  · decide +kernel
theorem ok2740 : complete 17 x2740 := fuse x2740 (by exact True.intro) (by exact True.intro) quick2740
private theorem quick2741 : headOK 17 x2741 := by
  unfold x2741
  rw [headOK]
  apply words_ok 327699 1457239506120590250654996455907310551298197043763225644558722110279984290480655433729
  · decide
  · decide
  · decide +kernel
theorem ok2741 : complete 17 x2741 := fuse x2741 ok2740 (by exact True.intro) quick2741
theorem ok2743 : complete 17 x2743 := fromValid x2743 (by decide +kernel)
theorem ok2742 : complete 17 x2742 := fuse x2742 ok2741 ok2743 (centerOK x2742 (by decide +kernel))
private theorem quick2739 : headOK 17 x2739 := by
  unfold x2739
  rw [headOK]
  apply words_ok 458777 615731610412607250743633115043416308913834542643936433705558596657133539049795514340384613467977692205978577272832
  · decide
  · decide
  · decide +kernel
theorem ok2739 : complete 17 x2739 := fuse x2739 ok2736 ok2742 quick2739
theorem ok2745 : complete 17 x2745 := fromValid x2745 (by decide +kernel)
private theorem quick2746 : headOK 17 x2746 := by
  unfold x2746
  rw [headOK]
  apply words_ok 720939 10265492477818966861474993318634487112089243774348775930131864004587851010364962491747049603997002140542183166568022695886191822388283235085839742770660928631976530455784223926339715311704604672
  · decide
  · decide
  · decide +kernel
theorem ok2746 : complete 17 x2746 := fuse x2746 ok2745 (by exact True.intro) quick2746
theorem ok2749 : complete 17 x2749 := fromValid x2749 (by decide +kernel)
theorem ok2747 : complete 17 x2747 := fuse x2747 ok2746 ok2749 (centerOK x2747 (by decide +kernel))
theorem ok2752 : complete 17 x2752 := fromValid x2752 (by decide +kernel)
private theorem quick2754 : headOK 17 x2754 := by
  unfold x2754
  rw [headOK]
  apply words_ok 262161 2106246034532638456952157042583190040278775976162536555021344964610
  · decide
  · decide
  · decide +kernel
theorem ok2754 : complete 17 x2754 := fuse x2754 (by exact True.intro) (by exact True.intro) quick2754
private theorem quick2753 : headOK 17 x2753 := by
  unfold x2753
  rw [headOK]
  apply words_ok 458777 307828466977154715575088584034025046257193983925109007679766024398635072111428539898273439587910697563404720275456
  · decide
  · decide
  · decide +kernel
theorem ok2753 : complete 17 x2753 := fuse x2753 ok2752 ok2754 quick2753
theorem ok2750 : complete 17 x2750 := fuse x2750 ok2747 ok2753 (centerOK x2750 (by decide +kernel))
theorem ok2744 : complete 17 x2744 := fuse x2744 ok2739 ok2750 (centerOK x2744 (by decide +kernel))
theorem ok2756 : complete 17 x2756 := fromValid x2756 (by decide +kernel)
private theorem quick2757 : headOK 17 x2757 := by
  unfold x2757
  rw [headOK]
  apply words_ok 262161 1686230995982161482537863596577847040298242459998997734865888083968
  · decide
  · decide
  · decide +kernel
theorem ok2757 : complete 17 x2757 := fuse x2757 ok2756 (by exact True.intro) quick2757
private theorem quick2759 : headOK 17 x2759 := by
  unfold x2759
  rw [headOK]
  apply words_ok 655397 15998961320369460185830982038416197288417559352076641233926705847498875106462564486631387423318205961946098540118184188288810476204067600110561853440
  · decide
  · decide
  · decide +kernel
theorem ok2759 : complete 17 x2759 := fuse x2759 (by exact True.intro) (by exact True.intro) quick2759
theorem ok2760 : complete 17 x2760 := fuse x2760 ok2759 (by exact True.intro) (centerOK x2760 (by decide +kernel))
theorem ok2758 : complete 17 x2758 := fuse x2758 ok2757 ok2760 (centerOK x2758 (by decide +kernel))
theorem ok2764 : complete 17 x2764 := fromValid x2764 (by decide +kernel)
theorem ok2761 : complete 17 x2761 := fuse x2761 ok2758 ok2764 (centerOK x2761 (by decide +kernel))
theorem ok2772 : complete 17 x2772 := fromValid x2772 (by decide +kernel)
theorem ok2766 : complete 17 x2766 := fuse x2766 ok2761 ok2772 (centerOK x2766 (by decide +kernel))
private theorem quick2755 : headOK 17 x2755 := by
  unfold x2755
  rw [headOK]
  apply words_ok 262161 2527495201108787500820425365030160905446215231743397853466298679298
  · decide
  · decide
  · decide +kernel
theorem ok2755 : complete 17 x2755 := fuse x2755 ok2744 ok2766 quick2755
theorem ok2780 : complete 17 x2780 := fromValid x2780 (by decide +kernel)
theorem ok2785 : complete 17 x2785 := fromValid x2785 (by decide +kernel)
theorem ok2787 : complete 17 x2787 := fromValid x2787 (by decide +kernel)
private theorem quick2786 : headOK 17 x2786 := by
  unfold x2786
  rw [headOK]
  apply words_ok 327699 2429758968474902755916349026729876352032240098972198371110249131585470665685624422400
  · decide
  · decide
  · decide +kernel
theorem ok2786 : complete 17 x2786 := fuse x2786 ok2785 ok2787 quick2786
theorem ok2783 : complete 17 x2783 := fuse x2783 ok2780 ok2786 (centerOK x2783 (by decide +kernel))
theorem ok2791 : complete 17 x2791 := fromValid x2791 (by decide +kernel)
theorem ok2796 : complete 17 x2796 := fromValid x2796 (by decide +kernel)
private theorem quick2798 : headOK 17 x2798 := by
  unfold x2798
  rw [headOK]
  apply words_ok 458777 601226901268872244600208823005978985843114033301666934879852288268617240007914568152999279180299472528853696512
  · decide
  · decide
  · decide +kernel
theorem ok2798 : complete 17 x2798 := fuse x2798 (by exact True.intro) (by exact True.intro) quick2798
private theorem quick2797 : headOK 17 x2797 := by
  unfold x2797
  rw [headOK]
  apply words_ok 458777 1231613307087922526036894949235817802763461734913960743813202319267792223481939295297036495182303281597208995037184
  · decide
  · decide
  · decide +kernel
theorem ok2797 : complete 17 x2797 := fuse x2797 ok2796 ok2798 quick2797
theorem ok2794 : complete 17 x2794 := fuse x2794 ok2791 ok2797 (centerOK x2794 (by decide +kernel))
theorem ok2788 : complete 17 x2788 := fuse x2788 ok2783 ok2794 (centerOK x2788 (by decide +kernel))
private theorem quick2800 : headOK 17 x2800 := by
  unfold x2800
  rw [headOK]
  apply words_ok 1114177 3430504736283662586711684905485793012756727717508618536802533503478642506566986017051965935554630097346523724752987221936420635607287266198400926793164094839004954333410969149559055715567100019337411764227384388077967347934914594844101444274630077821163973744360970781954791604522496334757888
  · decide
  · decide
  · decide +kernel
theorem ok2800 : complete 17 x2800 := fuse x2800 (by exact True.intro) (by exact True.intro) quick2800
private theorem quick2801 : headOK 17 x2801 := by
  unfold x2801
  rw [headOK]
  apply words_ok 2687139 1870239970410272246791962305792924616516016053251623993627908215414425321592192568757862353349407585076099854788911000744256326541261575452940497175375846823227204104513039640291268441387204717392077687714534724253489431454509035695044208317438808744942447189047596152693478648142165533781549647483013241537333863086420938323328521493589201866261367790657702987076620238380836456246983117805421099660108994360425310022541978220725181416023063687729142077925185759994826337895273896704778894758254966954125267625025680834780213260465616867829417574933321798529506491918070194028141719189588112117644015129328839785241137039627544012075062157622567927213534621945387512472744095012661820240960786576963725839322584891705920337022746627
  · decide
  · decide
  · decide +kernel
theorem ok2801 : complete 17 x2801 := fuse x2801 ok2800 (by exact True.intro) quick2801
theorem ok2803 : complete 17 x2803 := fromValid x2803 (by decide +kernel)
private theorem quick2804 : headOK 17 x2804 := by
  unfold x2804
  rw [headOK]
  apply words_ok 327699 237142198758023568227473383429646086753463135327092584388198803132257442608447488
  · decide
  · decide
  · decide +kernel
theorem ok2804 : complete 17 x2804 := fuse x2804 ok2803 (by exact True.intro) quick2804
private theorem quick2802 : headOK 17 x2802 := by
  unfold x2802
  rw [headOK]
  apply words_ok 262161 7067388259113537318333190002985612033711315687659563218155706927118548992
  · decide
  · decide
  · decide +kernel
theorem ok2802 : complete 17 x2802 := fuse x2802 ok2801 ok2804 quick2802
private theorem quick2806 : headOK 17 x2806 := by
  unfold x2806
  rw [headOK]
  apply words_ok 327699 485667223056432267729865476710477213283823927957168293585793078943703254987708563456
  · decide
  · decide
  · decide +kernel
theorem ok2806 : complete 17 x2806 := fuse x2806 (by exact True.intro) (by exact True.intro) quick2806
theorem ok2807 : complete 17 x2807 := fuse x2807 ok2806 (by exact True.intro) (centerOK x2807 (by decide +kernel))
private theorem quick2809 : headOK 17 x2809 := by
  unfold x2809
  rw [headOK]
  apply words_ok 458777 330263835698581894200148998883536153356694383997617166831175176149957035652896001620503533987409164138250240
  · decide
  · decide
  · decide +kernel
theorem ok2809 : complete 17 x2809 := fuse x2809 (by exact True.intro) (by exact True.intro) quick2809
theorem ok2808 : complete 17 x2808 := fuse x2808 ok2807 ok2809 (centerOK x2808 (by decide +kernel))
theorem ok2805 : complete 17 x2805 := fuse x2805 ok2802 ok2808 (centerOK x2805 (by decide +kernel))
theorem ok2812 : complete 17 x2812 := fromValid x2812 (by decide +kernel)
theorem ok2814 : complete 17 x2814 := fromValid x2814 (by decide +kernel)
private theorem quick2815 : headOK 17 x2815 := by
  unfold x2815
  rw [headOK]
  apply words_ok 655401 78840795808741460811071523487139831724063915106770681946932685215248014458570435313834827109885622350293079725229671105280661463403257572836968149020846083653459953713798934280863744
  · decide
  · decide
  · decide +kernel
theorem ok2815 : complete 17 x2815 := fuse x2815 ok2814 (by exact True.intro) quick2815
theorem ok2813 : complete 17 x2813 := fuse x2813 ok2812 ok2815 (centerOK x2813 (by decide +kernel))
private theorem quick2817 : headOK 17 x2817 := by
  unfold x2817
  rw [headOK]
  apply words_ok 524317 338460656020607282669690559408165504890223600068163111238988448171300489444171319781834086975630624169096015709838124521619457
  · decide
  · decide
  · decide +kernel
theorem ok2817 : complete 17 x2817 := fuse x2817 (by exact True.intro) (by exact True.intro) quick2817
private theorem quick2818 : headOK 17 x2818 := by
  unfold x2818
  rw [headOK]
  apply words_ok 852011 34299369791909507790665343649419835974841004262300010083238998166561268007493992917598846420791681185115857198959115736316885566821091515787729375799372378309276802260992379894936949865119601720349949952
  · decide
  · decide
  · decide +kernel
theorem ok2818 : complete 17 x2818 := fuse x2818 ok2817 (by exact True.intro) quick2818
theorem ok2820 : complete 17 x2820 := fromValid x2820 (by decide +kernel)
theorem ok2819 : complete 17 x2819 := fuse x2819 ok2818 ok2820 (centerOK x2819 (by decide +kernel))
theorem ok2816 : complete 17 x2816 := fuse x2816 ok2813 ok2819 (centerOK x2816 (by decide +kernel))
theorem ok2810 : complete 17 x2810 := fuse x2810 ok2805 ok2816 (centerOK x2810 (by decide +kernel))
private theorem quick2799 : headOK 17 x2799 := by
  unfold x2799
  rw [headOK]
  apply words_ok 458777 451030263913671988291045020971310043219266524607876914597568418641323155477098980858513779593570797763289939968
  · decide
  · decide
  · decide +kernel
theorem ok2799 : complete 17 x2799 := fuse x2799 ok2788 ok2810 quick2799
theorem ok2777 : complete 17 x2777 := fuse x2777 ok2755 ok2799 (centerOK x2777 (by decide +kernel))
theorem ok2733 : complete 17 x2733 := fuse x2733 ok2689 ok2777 (centerOK x2733 (by decide +kernel))
private theorem quick2645 : headOK 17 x2645 := by
  unfold x2645
  rw [headOK]
  apply words_ok 655391 2935678228467425148133598732085657083006798143548562183513013555180850505806052335436551569000827674496598016
  · decide
  · decide
  · decide +kernel
theorem ok2645 : complete 17 x2645 := fuse x2645 ok2557 ok2733 quick2645
#print axioms ok2645
end
end RectangleAudit.Double.Rapid.DB17
