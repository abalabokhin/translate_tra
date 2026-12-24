// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMINSC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMINSC~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67444 /* ~Минск не боится дьявола с рогами, похожими на уши кролика! Мы сдерем шкуру с этого кролика!~ */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60509 /* ~Нет, нет, нет, нет, нет, нет, нет, нет! Нет! Это была последняя капля; Бу больше не в силах это терпеть! То, что ты делаешь - неправильно, <CHARNAME>! Это плохо! Бу в ярости! С Бу хватит — и с меня тоже!~ [BD60509] */
  IF ~~ THEN REPLY #60510 /* ~Мне очень жаль, что так вышло, мой друг.~ */ GOTO 2
  IF ~~ THEN REPLY #60511 /* ~Ты уверен, Минск? Нам тебя будет очень не хватать.~ */ GOTO 3
  IF ~~ THEN REPLY #60512 /* ~Тогда уходи. Мне будет лучше без тебя и этого высокомерного грызуна, чьи ущербные моральные устоит мешают моему делу.~ */ GOTO 4
  IF ~~ THEN REPLY #60513 /* ~Здесь я буду решать, что дать тебе, и, поверь, безумец, тебе это понравится.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #60514 /* ~Посмотри на Бу. Его миниатюрное гигантское космическое сердце разрывается, но мы больше не можем принимать в этом участие. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDDYNAHJ~ 138
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #60515 /* ~У нас нет выбора. Ты поступил так, как хотел, а мы с Бу поступим так, как должны.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #60516 /* ~Ты смеёшься над мнением Бу? Тебе повезло, что у него добрая душа. Иначе, ты бы получил от меня по заслугам. ~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDDYNAHJ~ 138
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #60517 /* ~Ты называешь Минска безумным? Ну, может, в какой-то степени так оно и есть, но Бу видит всё ясно. И то, что он узрел в тебе, он больше терпеть не намерен.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDDYNAHJ~ 138
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66236 /* ~Я ещё могу понять, что ты хочешь, чтобы Минск покинул тебя. Но отвернуться от космического хомяка... Этого я не понимаю.~ [BD66236] */
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #66237 /* ~Просто оставайся здесь и жди моего возвращения, хорошо?~ */ GOTO 7
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #66237 /* ~Просто оставайся здесь и жди моего возвращения, хорошо?~ */ DO ~SetGlobal("bd_joined","locals",0)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("dynaheir")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("minsc")
~ THEN REPLY #66238 /* ~Я хочу, чтобы ты отправился ждать меня у входа в склеп.~ */ GOTO 7
  IF ~  !IsValidForPartyDialogue("dynaheir")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("minsc")
~ THEN REPLY #66238 /* ~Я хочу, чтобы ты отправился ждать меня у входа в склеп.~ */ DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 8
  IF ~~ THEN REPLY #66239 /* ~Обычно да, но сейчас не время для слов. Мы должны быть бдительны к любым опасностям вокруг нас.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2
  SAY #66240 /* ~Я оставлю твою команду, если ты хочешь, но у Минска одна команда с Динахейр и он не уйдет добровольно.~ */
  IF ~~ THEN REPLY #66241 /* ~Тогда вы оба останетесь здесь.~ */ DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("dynaheir",SetGlobal("bd_joined","locals",0))
ActionOverride("dynaheir",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("dynaheir",LeaveParty())
~ EXTERN ~BDDYNAHJ~ 0
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("minsc")
~ THEN REPLY #66242 /* ~Я и не пытаюсь вас разделить. Идите оба, ждите меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
ActionOverride("dynaheir",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_joined","locals",0)
ActionOverride("dynaheir",SetGlobal("bd_joined","locals",0))
ActionOverride("dynaheir",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("dynaheir",LeaveParty())
~ EXTERN ~BDDYNAHJ~ 0
  IF ~~ THEN REPLY #66243 /* ~Ну, хорошо. Тогда вы оба останетесь со мной.~ */ DO ~JoinParty()
~ EXTERN ~BDDYNAHJ~ 0
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.3
  SAY #66652 /* ~Когда я тебе понадоблюсь, я буду здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.4
  SAY #66245 /* ~Если есть одна вещь, относительно которой Минск всегда начеку - это зло. Но здесь есть две вещи, это зло и опасность. Не бойся, <CHARNAME>. Минск и его хомяк с тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #56854 /* ~Что такое? Ты не хочешь, чтобы меч Минска был к твоим услугам? Ты же знаешь, что Бу не останется с тобой, если я уйду, да?~ [BD56854] */
  IF ~  !IsValidForPartyDialogue("dynaheir")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("minsc")
~ THEN REPLY #56855 /* ~Боюсь что пришло время, когда нам нужно разделиться. Забирай Бу, и возвращайся в лагерь. Увидимся там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 12
  IF ~  IsValidForPartyDialogue("dynaheir")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("minsc")
~ THEN REPLY #56855 /* ~Боюсь что пришло время, когда нам нужно разделиться. Забирай Бу, и возвращайся в лагерь. Увидимся там.~ */ DO ~ActionOverride("dynaheir",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDDYNAHJ~ 1
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #56856 /* ~Я хочу, чтобы ты какое-то время подождал меня здесь, Минск. Справишься?~ */ GOTO 12
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #56856 /* ~Я хочу, чтобы ты какое-то время подождал меня здесь, Минск. Справишься?~ */ GOTO 11
  IF ~~ THEN REPLY #56857 /* ~Что ж, мне не хотелось бы лишиться мудрости Бу. Вы оба должны остаться со мной.~ */ GOTO 13
  IF ~~ THEN REPLY #56858 /* ~Мне не принципиально останется ли хомяк, или же мы его бросим где-нибудь, на самом деле это касается и тебя тоже. Хотя, услуги твоего меча могут пригодиться, так что можешь остаться.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.3
  SAY #56859 /* ~А моя ведьма, она останется со мной?~ */
  IF ~~ THEN REPLY #56860 /* ~Да. Вы оба ждите меня здесь.~ */ EXTERN ~BDDYNAHJ~ 2
  IF ~~ THEN REPLY #56861 /* ~Ах, да. Она. Верно, пусть Динахейр побудет с тобой.~ */ EXTERN ~BDDYNAHJ~ 2
  IF ~~ THEN REPLY #56862 /* ~Я и забыл про неё. Ладно. Пока что оставайтесь оба, вместе со мной.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.2
  SAY #56868 /* ~Я это сделаю.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.4 10.5 11.2
  SAY #56869 /* ~Я смогу сделать это!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #65652 /* ~Динахейр мудра, <CHARNAME>. Множество злых задниц получили свой пинок в последние пару недель. Не хотелось бы добавлять к ним твою.~ [BD65652] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 1
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 15 // from:
  SAY #65658 /* ~Ты не знаешь, где можно найти сапожника? Носки моих сапог поизносились из-за всего этого... ну, ты понял.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_minsc_followup","global",0)
AreaCheck("bd0108")
~ THEN BEGIN 16 // from:
  SAY #34715 /* ~Что такое, Бу? Я никогда не видел тебя таким...~ [BD34715] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #34716 /* ~Ах, возможно ли такое? Это же <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура?~ [BD34716] */
  IF ~~ THEN REPLY #34717 /* ~Это я, Минск. Как же давно мы не виделись.~ */ DO ~SetGlobal("bd_know_boo","bd0108",1)
~ GOTO 24
  IF ~~ THEN REPLY #56963 /* ~Ты узнаешь меня?~ */ GOTO 18
  IF ~~ THEN REPLY #34718 /* ~Не хочу гадать, кого именно ты видишь, Минск. Но да, я тут, и мне нужна твоя помощь.~ */ DO ~SetGlobal("bd_know_boo","bd0108",1)
~ GOTO 20
  IF ~~ THEN REPLY #34719 /* ~Минск. Ты мне нужен.~ */ DO ~SetGlobal("bd_know_boo","bd0108",1)
~ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #56964 /* ~Только сумасшедший не узнает убийцу Саревока. Не так ли, Бу? Ах, прости меня. Я Минск, а это Бу. Бу это миниатюрный гигантский космический хомяк.~ [BD56964] */
  IF ~~ THEN REPLY #56965 /* ~Мне порекомендовали разыскать тебя и некую Динахейр. У меня есть для тебя предложение.~ */ GOTO 23
  IF ~~ THEN REPLY #56966 /* ~Над Побережьем Меча нависла новая угроза в лице Сияющей Леди, Каэлар Аргент. Мне предстоит встретиться с ней, но не в одиночку. Присоединяйся ко мне.~ */ GOTO 21
  IF ~~ THEN REPLY #56967 /* ~Конечно, он с нами. Мне пора.~ */ GOTO 33
END

IF ~~ THEN BEGIN 19 // from: 17.3
  SAY #34720 /* ~А Бу?~ [BD34720] */
  IF ~~ THEN REPLY #34721 /* ~Конечно.~ */ GOTO 26
  IF ~~ THEN REPLY #34722 /* ~Естественно.~ */ GOTO 30
  IF ~~ THEN REPLY #34723 /* ~Это неизбежно.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 17.2 19.2 25.0 25.1 27.0 32.0
  SAY #34724 /* ~Бу и я, как минимум, отправимся на Седьмой Круг Ада и обратно ради тебя, <CHARNAME>. Возможно, и на Девятый, но Бу говорит: «Минск! Будь реалистом!» Просто, знай это.~ [BD34724] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 18.1
  SAY #56972 /* ~Я бы присоединился к тебе в одно мгновение, но я здесь не только с Бу! Мы слышали рассказы о злодействах Каэлар. Я тебе говорю, что здесь много задниц, которым нужно дать пинка.~ [BD56972] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 20.0 21.0 36.0
  SAY #34725 /* ~Но мы не можем оставить нашу подругу Динахейр без защиты.~ [BD34725] */
  IF ~~ THEN REPLY #34726 /* ~Так, она тут? Отлично, я хочу поговорить с ней тоже.~ */ GOTO 23
  IF ~~ THEN REPLY #34727 /* ~Я и не прошу. Надеюсь, она тоже пойдет.~ */ GOTO 23
  IF ~~ THEN REPLY #34728 /* ~Динахейр сможет о себе позаботиться. Но раз ты не присоединишься ко мне без нее, то, я поговорю с ней.~ */ GOTO 28
END

IF ~~ THEN BEGIN 23 // from: 18.0 22.0 22.1 35.0
  SAY #34729 /* ~Тогда сделай так, как кошки делают с Бу, когда им кажется, что он не смотрит и не следит!~ [BD34729] */
  IF ~~ THEN DO ~ReallyForceSpellRES("bdbump2",Myself)
SetGlobal("bd_minsc_followup","global",2)
AddJournalEntry(59696,INFO)
MoveToPointNoInterrupt([283.469])
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 17.0
  SAY #34730 /* ~Огромное сморщенное сердце Бу трепещет, увидев тебя снова, <CHARNAME>, как и мое.~ [BD34730] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #34731 /* ~Как ты?~ [BD34731] */
  IF ~~ THEN REPLY #34732 /* ~Хуже, чем день назад. Я отправляюсь на север и надеюсь, что Бу... и ты, конечно, присоединитесь ко мне.~ */ GOTO 20
  IF ~~ THEN REPLY #34733 /* ~Всё было хорошо до сегодняшнего утра. Теперь я собираюсь отправиться в путешествие и хочу, чтобы ты пошел со мной.~ */ GOTO 20
  IF ~~ THEN REPLY #34734 /* ~Отлично. Я просто... напоминаю себе, как ты выглядишь. Мне пора.~ */ GOTO 34
END

IF ~~ THEN BEGIN 26 // from: 19.0
  SAY #34735 /* ~А? Что такое, Бу?~ [BD34735] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #34736 /* ~Понял, понял.~ [BD34736] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 28 // from: 22.2
  SAY #34737 /* ~В тебе не меньше мудрости, чем у Бу. Бу в молодости, еще до того, как он стал таким умным, как сейчас. Немногие такие же умные, понимаешь.~ [BD34737] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #34738 /* ~Пошли, я отведу тебя к Динахейр.~ [BD34738] */
  IF ~~ THEN DO ~ReallyForceSpellRES("bdbump2",Myself)
SetGlobal("bd_minsc_followup","global",2)
AddJournalEntry(59696,INFO)
MoveToPointNoInterrupt([283.469])
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 19.1
  SAY #34739 /* ~Я помню ЭТОТ энтузиазм. Ты не меняешься, <CHARNAME>.~ [BD34739] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #34740 /* ~Ну, может, чуть-чуть.~ [BD34740] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #34741 /* ~Немного.~ [BD34741] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 33 // from: 18.2
  SAY #56973 /* ~Бу говорит, что было приятно познакомиться, герой города. Я думаю, мы скоро снова увидимся. А до тех пор, прощай.~ */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 25.2
  SAY #34742 /* ~Было приятно видеть тебя снова, <CHARNAME>. Я думаю, что вскоре мы встретимся. А пока, прощай!~ [BD34742] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",1)
~ EXIT
END

IF ~  Global("bd_minsc_followup","global",1)
AreaCheck("bd0108")
~ THEN BEGIN 35 // from:
  SAY #38718 /* ~Видишь, Бу? Я же говорил, что мы скоро встретимся, и вот, спустя не так уж и много времени, мы встретились. Да, мой друг, чем Минск может помочь тебе?~ [BD38718] */
  IF ~~ THEN REPLY #38719 /* ~Я хочу поговорить с тобой и Динахейр о путешествии, в которое собираюсь в ближайшее время отправиться.~ */ GOTO 23
  IF ~~ THEN REPLY #38720 /* ~Я покидаю город вместе с отрядом наемником из Пламенного Кулака. Мы отправимся на север, чтобы сразиться с Каэлар, Сияющей Леди. Не хотите составить мне компанию?~ */ GOTO 36
  IF ~~ THEN REPLY #38721 /* ~Мне ничего. Да другим в общем-то тоже.~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #38722 /* ~Давненько Минск не надирал злодейские задницы. И Бу, ну... Бу говорит, что слишком много ног понабежало в этот город. Мы с РАДОСТЬЮ отправимся с тобой.~ [BD38722] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 37 // from: 35.2
  SAY #38723 /* ~Бу сказал тебе ступать осторожно. Прислушайся к мудрости миниатюрного гигантского космического хомяка.~ [BD38723] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_minsc_followup","global",2)
AreaCheck("bd0108")
~ THEN BEGIN 38 // from:
  SAY #34743 /* ~Динахейр, кое-кто хочет поговорить с тобой.~ [BD34743] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXTERN ~BDDYNAHE~ 18
  IF ~  Global("bd_know_boo","bd0108",1)
~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXTERN ~BDDYNAHE~ 22
END

IF ~~ THEN BEGIN 39 // from:
  SAY #56962 /* ~Приготовься, Бу! Мы собираемся начать еще одно эпическое приключение!~ [BD56962] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_join","global",1)
AddJournalEntry(59698,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from:
  SAY #34755 /* ~И с Бу.~ [BD34755] */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 26
END

IF ~~ THEN BEGIN 41 // from:
  SAY #34757 /* ~Готовься, Бу! Мы вот-вот отправимся в новое эпическое приключение!~ [BD56962] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_join","global",1)
AddJournalEntry(59698,INFO)
RemoveMapNote([268.465],67506)
ActionOverride("Dynaheir",JoinParty())
JoinParty()
~ EXIT
END

IF ~  Global("bd_minsc_join","global",0)
See("dynaheir")
!InParty("dynaheir")
AreaCheck("bd0108")
~ THEN BEGIN 42 // from:
  SAY #38742 /* ~Потише, пожалуйста, <CHARNAME>. Бу погрузился в размышления.~ [BD38742] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",57)
~ THEN BEGIN 43 // from:
  SAY #35400 /* ~Минск и Бу здесь! Где же зло? Я желаю наподдать ему, как следует!~ [BD35400] */
  IF ~  See("dynaheir")
!InParty("dynaheir")
~ THEN REPLY #35401 /* ~Доброе утро Минск, Бу. Динахейр.~ */ EXTERN ~BDDYNAHE~ 37
  IF ~  OR(2)
!See("dynaheir")
InParty("dynaheir")
~ THEN REPLY #56311 /* ~Минск. Я рад, что ты здесь.~ */ GOTO 44
  IF ~  OR(2)
!See("dynaheir")
InParty("dynaheir")
~ THEN REPLY #35402 /* ~Оно еще в нескольких днях пути отсюда, но думаю, что по дороге мы найдем кому надрать зад.~ */ GOTO 44
  IF ~  See("dynaheir")
!InParty("dynaheir")
~ THEN REPLY #35402 /* ~Оно еще в нескольких днях пути отсюда, но думаю, что по дороге мы найдем кому надрать зад.~ */ EXTERN ~BDDYNAHE~ 37
  IF ~~ THEN REPLY #56312 /* ~Я уверен, что скоро у тебя будет множество ударов. А пока найди место в караване и приготовься к путешествию.~ */ GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 43.1 43.2
  SAY #56313 /* ~Бу хочет отправиться в это путешествие.~ [BD56313] */
  IF ~~ THEN REPLY #56314 /* ~Его рвение достойно восхищения. Давай Бу, и возьми следопыта с собой.~ */ GOTO 45
  IF ~~ THEN REPLY #56315 /* ~Как и я. Давайте сделаем это вместе.~ */ GOTO 45
  IF ~~ THEN REPLY #56316 /* ~Мы должны скоро отправиться. Если вам нужна какая-то подготовка, делайте это быстро.~ */ GOTO 46
END

IF ~~ THEN BEGIN 45 // from: 44.0 44.1
  SAY #56317 /* ~Ты это слышал, Бу? Зло трепещет перед нашей мощью!~ [BD56317] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("bd_minsc_join","global",0)
~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
SetGlobal("bd_minsc_join","global",1)
AddJournalEntry(59636,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 43.4 44.2
  SAY #56318 /* ~У Минска есть Бу, У Бу есть Минск. Подготовка завершена! Я уверен, что мы снова поговорим.~ [BD56318] */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #66846 /* ~А до тех пор Бу дает советы по здоровой жизни. Мудрые слова от хомяка!~ [BD66846] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #39711 /* ~Ликуй, Бу! Наши друзья вернулись!~ [BD39711] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 101
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 105
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 51
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHE~ 46
  IF ~  Global("bd_player_exiled","global",0)
~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.4
  SAY #39712 /* ~Говорят, что один из наших друзей ввязался в темные дела...~ [BD39712] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 100
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 104
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 50
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHE~ 44
END

IF ~~ THEN BEGIN 50 // from:
  SAY #39738 /* ~Минск думает, что есть вещи и похуже, в которых бы тебя могли обмануть.~ [BD39738] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 108
END

IF ~~ THEN BEGIN 51 // from:
  SAY #68989 /* ~А куда идет Динахейр, туда идет Минск. А куда идет Минск, туда идет Бу. А куда идет Бу... ну... Туда тоже идет Минск. Эх. Ну, ты понял мысль.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
END

IF ~~ THEN BEGIN 52 // from:
  SAY #68994 /* ~Минск слышал много рассказов о твоих темных делишках, <CHARNAME>. Но он также слышал просьбы Имоен. Девица несчастна. Что не сделаешь, чтобы помочь ей?~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #68995 /* ~Но запомни это: я слежу за тобой, да, и Бу тоже. Никакое зло не ускользнёт от взгляда миниатюрного гигантского космического хомяка, и ни одна задница злодея, однажды увиденная, не ускользнёт от ботинка Минска!~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
END

IF ~~ THEN BEGIN 54 // from:
  SAY #39742 /* ~Ликуй, Бу! Наши друзья вернулись к нам!~ [BD39742] */
  IF ~~ THEN DO ~JoinParty()
~ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #39743 /* ~Но кое кто был очень, очень непослушным...~ [BD39743] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 121
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 110
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 55
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHE~ 50
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 56 // from:
  SAY #66246 /* ~Хо-хо, <CHARNAME>! Мы снова встретились. Что Минск и Бу могут сделать для тебя?~ [BD66246] */
  IF ~  See("Dynaheir")
!InParty("Dynaheir")
!Dead("Dynaheir")
~ THEN REPLY #66247 /* ~Присоединяйся ко мне.~ */ GOTO 57
  IF ~  OR(3)
!See("Dynaheir")
InParty("Dynaheir")
Dead("Dynaheir")
~ THEN REPLY #66247 /* ~Присоединяйся ко мне.~ */ GOTO 58
  IF ~~ THEN REPLY #66248 /* ~Сейчас ничего. Оставайся, где ты был.~ */ GOTO 59
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #66249 /* ~А Динахейр, она тоже присоединится к тебе, да?~ */
  IF ~~ THEN REPLY #66250 /* ~Конечно.~ */ DO ~ActionOverride("dynaheir",JoinParty())
~ GOTO 58
  IF ~~ THEN REPLY #66251 /* ~Если этого нельзя избежать, то да.~ */ DO ~ActionOverride("dynaheir",JoinParty())
~ GOTO 58
  IF ~~ THEN REPLY #66252 /* ~Нет. Если ты не можешь расстаться с ней, лучше вам обоим остаться здесь.~ */ GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 56.1 57.0 57.1
  SAY #66253 /* ~Ну, что скажешь, Бу? Может ещё раз ответим на призыв к приключениям? Я думаю, что да!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 56.2 57.2
  SAY #66254 /* ~Мы можем это сделать!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_minsc_followup","global",0)
~ THEN BEGIN 60 // from:
  SAY #65831 /* ~Да, мой друг. Что для тебя может сделать Минск, или ты ищешь этого гигантского миниатюрного космического хомяка?~ [BD65831] */
  IF ~  BeenInParty("minsc")
~ THEN REPLY #65832 /* ~Минск, мой друг. Рад снова тебя видеть. Давай, присоединяйся ко мне на время.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 67
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #65833 /* ~Похоже. ты крепкий и искренний парень, готовый к приключениям. Мне бы пригодился человек вроде тебя.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXTERN ~BDSAFANJ~ 249
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #65833 /* ~Похоже. ты крепкий и искренний парень, готовый к приключениям. Мне бы пригодился человек вроде тебя.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 67
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65834 /* ~Гигантский миниатюрный кто, еще раз?~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXTERN ~BDCORWIJ~ 333
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65834 /* ~Гигантский миниатюрный кто, еще раз?~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 61
  IF ~~ THEN REPLY #65835 /* ~Сейчас мне нечего сказать тебе.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 63
END

IF ~~ THEN BEGIN 61 // from: 60.4
  SAY #65838 /* ~Узрите славного Бу!~ */
  IF ~  CheckStatGT(Player1,11,INT)
~ THEN REPLY #65839 /* ~Это ты про своего грызуна?~ */ GOTO 62
  IF ~~ THEN REPLY #65840 /* ~Более славного хомяка я никогда не видел.~ */ GOTO 64
  IF ~  CheckStatLT(Player1,12,INT)
~ THEN REPLY #65841 /* ~Хомяк. Я даже не собираюсь спрашивать.~ */ EXTERN ~BDDYNAHE~ 64
  IF ~~ THEN REPLY #65842 /* ~Если я должен.~ */ GOTO 65
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #65843 /* ~Ты сам не так уж плох.~ [GAM_48] */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 63 // from: 60.5 65.1
  SAY #65845 /* ~Мудрые хранят свои мысли там, где никто не сможет их найти. Минск знает.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from: 61.1
  SAY #65846 /* ~Ты говоришь истину.~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 61.3 62.0 64.0
  SAY #65847 /* ~Итак, что я и Бу могут сделать для тебя в этот славный день?~ */
  IF ~~ THEN REPLY #65848 /* ~Я хотел бы, чтобы ты путешествовал со мной. Мне бы пригодился такой человек, как ты.~ */ GOTO 67
  IF ~~ THEN REPLY #65849 /* ~Сейчас мне нечего сказать тебе.~ */ GOTO 63
END

IF ~~ THEN BEGIN 66 // from:
  SAY #65850 /* ~Ты думаешь, что Минск сошел с ума? Нет, нет! Мне было обещано дать пинка множеству позорных злодейских задниц, и мое сердце почти разрывается от радости, при мысли об этом.~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 60.0 60.2 65.0 66.0
  SAY #65851 /* ~Ты хочешь, чтобы Минск присоединился к тебе? Ты очень мудрый, хотя и не такой мудрый, как Бу. Или Динахейр, если на то пошло.~ */
  IF ~  BeenInParty("dynaheir")
~ THEN REPLY #65852 /* ~Твоя подруга ведьма тоже будет желанным дополнением к моей компании.~ */ GOTO 69
  IF ~~ THEN REPLY #65853 /* ~Динахейр?~ */ GOTO 68
  IF ~~ THEN REPLY #65854 /* ~Эта женщина - какая-то волшебница, я полагаю?~ */ EXTERN ~BDDYNAHE~ 65
  IF ~~ THEN REPLY #65855 /* ~Я хотел получить только твою силу, но ты можешь пригласить своих друзей, если хочешь.~ */ EXTERN ~BDDYNAHE~ 66
END

IF ~~ THEN BEGIN 68 // from: 67.1
  SAY #65856 /* ~Да, Динахейр, ведьма, которую я поклялся защищать. Да, она сейчас здесь, именно там, где и была с тех пор, как мы начали говорить!~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 65
END

IF ~~ THEN BEGIN 69 // from: 67.0 71.0
  SAY #65860 /* ~И Бу! Ты не должен забывать моего хомяка!~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 66
END

IF ~~ THEN BEGIN 70 // from:
  SAY #65869 /* ~Пока последний вздох не покинет моё тело, и даже тогда. Несколько секунд после этого. Но это не то, о чём я хочу думать, да Бу? Нет, нет это не то.~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 61
END

IF ~~ THEN BEGIN 71 // from:
  SAY #65876 /* ~Приятная встреча, друг. Что тебе нужно от моей подруги Динахейр?~ */
  IF ~~ THEN REPLY #65877 /* ~То, что мне нужно - достаточно просто. Я хочу, чтобы она и ты присоединились ко мне.~ */ GOTO 69
  IF ~~ THEN REPLY #65878 /* ~Я хотел бы, чтобы она присоединилась ко мне, когда я отправлюсь положить конец Освободительному походу.~ */ EXTERN ~BDDYNAHE~ 61
  IF ~~ THEN REPLY #65879 /* ~Она ничего не может предложить мне, как и ты. Прощай.~ */ EXTERN ~BDDYNAHE~ 63
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 72 // from:
  SAY #56841 /* ~Да, <PRO_BROTHERSISTER>. Что Минск может сделать для тебя? Или быть может ты желаешь побеседовать с Бу?~ [BD56841] */
  IF ~  OR(3)
!See("dynaheir")
InParty("dynaheir")
Dead("dynaheir")
~ THEN REPLY #56842 /* ~Я хочу, чтобы ты и Бу вместе, присоединились ко мне, если ты не возражаешь. И Бу.~ */ GOTO 73
  IF ~  See("dynaheir")
!InParty("dynaheir")
!Dead("dynaheir")
~ THEN REPLY #56842 /* ~Я хочу, чтобы ты и Бу вместе, присоединились ко мне, если ты не возражаешь. И Бу.~ */ GOTO 76
  IF ~  OR(3)
!See("dynaheir")
InParty("dynaheir")
Dead("dynaheir")
~ THEN REPLY #56843 /* ~Нет, мне нужен именно ты, но я не возражаю взять хомяка в довесок. Я хочу, чтобы ты сражался рядом со мной.~ */ GOTO 73
  IF ~  See("dynaheir")
!InParty("dynaheir")
!Dead("dynaheir")
~ THEN REPLY #56843 /* ~Нет, мне нужен именно ты, но я не возражаю взять хомяка в довесок. Я хочу, чтобы ты сражался рядом со мной.~ */ GOTO 76
  IF ~~ THEN REPLY #56844 /* ~Как-нибудь в другой раз.~ */ GOTO 75
END

IF ~~ THEN BEGIN 73 // from: 72.0 72.2
  SAY #56845 /* ~Что скажешь, Бу? <CHARNAME> хороший лидер? Присоединимся к ним?~ */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #56846 /* ~Ты слышал хомяка. Мой меч - твой меч!~ [BD56846] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 72.4 76.2
  SAY #56847 /* ~Ну, в другой раз, значит, в другой раз.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 76 // from: 72.1 72.3
  SAY #56848 /* ~Бу сказал да, и я согласен, но оставить свою ведьму без защиты? Я не могу это сделать.~ */
  IF ~~ THEN REPLY #56849 /* ~Динахейр тоже может присоединиться ко мне.~ */ EXTERN ~BDDYNAHE~ 68
  IF ~~ THEN REPLY #56850 /* ~Жаль. Ты был бы чудесным членом нашей команды.~ */ GOTO 77
  IF ~~ THEN REPLY #56851 /* ~Да, точно. Ведьма. Забудь об этом. Поговорим позже.~ */ GOTO 75
END

IF ~~ THEN BEGIN 77 // from: 76.1
  SAY #56853 /* ~Когда мужчина терпит неудачу в своей даджемме, он перестаёт быть мужчиной. Я не брошу свою ведьму.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from:
  SAY #56878 /* ~Куда идет ведьма, туда идет Минск. А куда иду я, туда идет Бу.~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 73
END

IF ~~ THEN BEGIN 79 // from:
  SAY #56884 /* ~Бу говорит «пока-пока»!~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 74
END
