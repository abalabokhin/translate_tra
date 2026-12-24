// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSAFANJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSAFANJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #65073 /* ~Каждый ворует не без причины. Даже если это просто азарт.~ [BD65073] */
  IF ~~ THEN EXTERN ~BDPORIOS~ 10
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46058 /* ~Будь осторожен, <CHARNAME>. Чем-то здесь пахнет. Я полагаю, этот склеп...~ */
  IF ~~ THEN DO ~AddJournalEntry(56383,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46118 /* ~Это правда. Мне было скучно от своего разума.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 11
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46125 /* ~Ты слишком много мнишь о себе, <CHARNAME>. Какая может быть причина возвращаться, кроме как забрать награду? Тебе нравится компания нежити? Теперь, когда я об этом думаю, это кое-что объясняет...~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 14
END

IF ~~ THEN BEGIN 4 // from:
  SAY #52678 /* ~Наверное, это будет ужасно скучным путешествием, но наш друг хочет не рисковать, чтобы не произошло ничего захватывающего.~ [BD52678] */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 23
END

IF ~~ THEN BEGIN 5 // from:
  SAY #52748 /* ~Что по правде говоря не очень хорошо...~ [BD52748] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 16
END

IF ~~ THEN BEGIN 6 // from:
  SAY #52754 /* ~Боги, эта история когда-нибудь закончится? Вот, позволь сразу перейти к делу: единственной персоне, которой позволено петь в таверна «Эльфийская песня» — это призрак эльфийки, в честь которой она была названа. Из-за чего разумные барды, как правило, избегают это место.~ [BD52754] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 19
END

IF ~~ THEN BEGIN 7 // from:
  SAY #52755 /* ~Тебе действительно нужно это спрашивать?~ [BD52755] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 28
END

IF ~~ THEN BEGIN 8 // from:
  SAY #52756 /* ~На самом деле она может быть довольно приятной... в зависимости от того, кто не отвечает взаимностью.~ [BD52756] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 30
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 14
END

IF ~~ THEN BEGIN 9 // from:
  SAY #52761 /* ~Тут нечем восхищаться. Женщинам... настоящим женщинам, а не фантастическим существам, которые существуют в ваших причудливых «романтических» сказках... нравится верить на слово. А вежливый мужчина кланяется и уходит от женщины, которая не заинтересована.~ [BD52761] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 45
END

IF ~~ THEN BEGIN 10 // from:
  SAY #52763 /* ~Ну же, <CHARNAME>, давай простимся с этим влюблённым тупицей. Или ещё лучше, давай подождём и посмотрим, как он будет поражён чем-то менее абстрактным по характеру. Например сковородой.~ [BD52763] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #52765 /* ~Знаешь, что мне в тебе нравится, <CHARNAME>? Должно быть хоть что-то... я бы не стала бродить по штабу Пламенного Кулака, не то, что другие.~ [BD52765] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #52766 /* ~Ах, ты привел<PRO_HIMHER> меня в тюрьму. У тебя душа романтика, <CHARNAME>.~ [BD52766] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #52789 /* ~Ой, он хочет пойти баиньки. Как очаровательно.~ [BD52789] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #52809 /* ~Я бы сказала, что мы можем быть уверены, что с одним из вас что-то не так, независимо от того, что монах видит.~ [BD52809] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 21
END

IF ~~ THEN BEGIN 15 // from:
  SAY #52820 /* ~Им действительно нужно об этом говорить? Вряд ли бы они стояли тут, если бы убийцы выполнили своё дело.~ [BD52820] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 38
END

IF ~~ THEN BEGIN 16 // from:
  SAY #52827 /* ~Да ладно. Я восхищаюсь оптимизмом, как и все остальные, <CHARNAME>, но существует предел.~ [BD52827] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 66
END

IF ~~ THEN BEGIN 17 // from:
  SAY #52829 /* ~Не представляю зачем. Один только взгляд на неё говорит мне всё, что я хочу знать.~ [BD52829] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 125
END

IF ~~ THEN BEGIN 18 // from:
  SAY #52830 /* ~Всегда приятно видеть женщину, наделённую властью. Расскажи нам о себе.~ [BD52830] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 125
END

IF ~~ THEN BEGIN 19 // from:
  SAY #57484 /* ~Сказка о безрадостном отчаянии, которая затронет даже самое чёрствое сердце. Кто-нибудь, разбудите меня, когда всё закончится.~ [BD57484] */
  IF ~~ THEN EXTERN ~BDOZIL~ 8
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52839 /* ~Тебе не нужно беспокоиться об этом. Наш<PRO_HIMHER> <PRO_GIRLBOY> даже не обратил<PRO_HIMHER> внимания на это. Он<PRO_HIMHER> не замечает самых очевидных вещей, даже тех, которые прямо перед <PRO_HISHER> лицом.~ [BD52839] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 147
END

IF ~~ THEN BEGIN 21 // from:
  SAY #52860 /* ~Ты не думаешь, что в этой ситуации есть более разумный подход, чем злить полусумасшедшего мага?~ [BD52860] */
  IF ~~ THEN EXTERN ~BDKORLAS~ 26
END

IF ~~ THEN BEGIN 22 // from:
  SAY #52904 /* ~Я с тобой солидарна.~ [BD52904] */
  IF ~~ THEN EXTERN ~BDKORLAS~ 27
END

IF ~~ THEN BEGIN 23 // from:
  SAY #52865 /* ~Все мальчики уходят? Какая жалость. Ну ладно, жизнь продолжается.~ [BD52865] */
  IF ~~ THEN DO ~ActionOverride("bdfist1a",EscapeAreaObject("TranBD0102"))
ActionOverride("bdfist1c",EscapeAreaObject("TranBD0102"))
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #52880 /* ~Спасибо не булькает, любила поговаривать моя бабушка.~ [BD52880] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 29
END

IF ~~ THEN BEGIN 25 // from:
  SAY #52881 /* ~Я уже слышала ЭТУ историю.~ [BD52881] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 50
END

IF ~~ THEN BEGIN 26 // from:
  SAY #52908 /* ~Ах, <CHARNAME>. Ты ведь не поверил<PRO_HIMHER> этому доппельгангеру, не так ли?~ [BD52908] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 61
END

IF ~~ THEN BEGIN 27 // from:
  SAY #52914 /* ~Настоящая философия. ЕСЛИ можешь позволить себе проиграть то, чем рискуешь. Однако, сейчас об этом уже немного поздно думать. В будущем, тебе стоит советоваться со мной чуть раньше, чтобы воспользоваться моей мудростью.~ [BD52914] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 73
END

IF ~~ THEN BEGIN 28 // from:
  SAY #52916 /* ~Как тебе не стыдно, <CHARNAME>. Как ты можешь сомневаться в намерениях жестокого меняющего облик монстра?~ [BD52916] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 73
END

IF ~~ THEN BEGIN 29 // from:
  SAY #56305 /* ~О, мне нравится эта малышка. У неё огонь в пузе.~ [BD56305] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 253
END

IF ~~ THEN BEGIN 30 // from:
  SAY #56308 /* ~Все так циничны в наши дни...~ [BD56308] */
  IF ~~ THEN EXTERN ~BDROHMA~ 20
END

IF ~~ THEN BEGIN 31 // from:
  SAY #58145 /* ~Знаешь, если бы я такой человек, как ты, присматривал за мной, когда я была ребенком... ну, жизнь, наверное, не была бы такой интересной. Но, возможно, это и не было бы к худшему.~ [BD58145] */
  IF ~~ THEN EXTERN ~BDAUDAM~ 9
END

IF ~~ THEN BEGIN 32 // from:
  SAY #58173 /* ~Одна из её целей - твоя смерть. Другие цели действительно имеют значение?~ [BD58173] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 19
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 38
END

IF ~~ THEN BEGIN 33 // from:
  SAY #56328 /* ~Мне в жизни не понять, почему...~ [BD56328] */
  IF ~~ THEN EXTERN ~BDVICONI~ 25
END

IF ~~ THEN BEGIN 34 // from:
  SAY #56330 /* ~Не так часто, как тебе хотелось бы думать.~ [BD56330] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 9
END

IF ~~ THEN BEGIN 35 // from:
  SAY #42110 /* ~Твой энтузиазм заразен, <CHARNAME>.~ [BD42110] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 11
END

IF ~~ THEN BEGIN 36 // from:
  SAY #42269 /* ~Мне трудно представить, как наш друг куда-то бежит. Скорее, семенит или бодро шагает.~ [BD42269] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 56
END

IF ~~ THEN BEGIN 37 // from:
  SAY #35653 /* ~У нас был ТАКОЙ прекрасный момент, а теперь вот...~ [BD35653] */
  IF ~~ THEN EXTERN ~BDIVANN~ 0
  IF ~  IsValidForPartyDialogue("MKhiin")
~ THEN EXTERN ~BDMKHIIJ~ 0
END

IF ~~ THEN BEGIN 38 // from:
  SAY #60744 /* ~Торговля может ничего не значить для тебя, <CHARNAME>, но у всех есть насиженное местечко, как у тебя.~ [BD60744] */
  IF ~~ THEN EXTERN ~BDFSCOUT~ 2
END

IF ~~ THEN BEGIN 39 // from:
  SAY #35711 /* ~Забудь Ее Сиятельство. Мы должны вернуться в лагерь.~ [BD35711] */
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 11
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDCAELAR~ 6
END

IF ~~ THEN BEGIN 40 // from:
  SAY #35752 /* ~Когда ты найдешь те сокровища, о которых говоришь, надеюсь ты будешь в щедром настроении...~ [BD35752] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 38
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 8
END

IF ~~ THEN BEGIN 41 // from:
  SAY #35945 /* ~М-м-м. Прекрасно И виртуозно подмечено очевидное. Пламенный Кулак умеет подбирать рекрутов.~ [BD35945] */
  IF ~~ THEN EXTERN ~BDBENCE~ 18
END

IF ~~ THEN BEGIN 42 // from:
  SAY #43163 /* ~Я постараюсь, милашка.~ [BD43163] */
  IF ~~ THEN EXTERN ~BDMENHI1~ 2
END

IF ~~ THEN BEGIN 43 // from:
  SAY #43168 /* ~Я и раньше растопляла каменные сердца. Почему бы и нет?~ [BD43168] */
  IF ~~ THEN EXTERN ~BDMENHI2~ 2
END

IF ~~ THEN BEGIN 44 // from:
  SAY #43182 /* ~Ты привел<PRO_HIMHER> меня сюда, чтобы петь камням? Ох, ладно. Если после этого мы двинемся дальше.~ [BD43182] */
  IF ~~ THEN EXTERN ~BDMENHI3~ 2
END

IF ~~ THEN BEGIN 45 // from:
  SAY #43184 /* ~«Довольно-таки» очаровательна? Что за сомнительный комплимент такой?~ [BD43184] */
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 46
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.1
  SAY #56067 /* ~Ладно. Я подогревала и более холодных типов, чем этот кусок камня. Смотри на эксперта в действии.~ [BD56067] */
  IF ~~ THEN EXTERN ~BDMENHI4~ 2
END

IF ~~ THEN BEGIN 47 // from:
  SAY #56068 /* ~Я в этом вся, милый.~ [BD56068] */
  IF ~~ THEN EXTERN ~BDMENHI5~ 2
END

IF ~~ THEN BEGIN 48 // from:
  SAY #56243 /* ~Ладно, если ты действительно хочешь, чтобы я это сделала. Но давай подумаем о более весёлых занятиях в будущем, а?~ [BD56243] */
  IF ~~ THEN EXTERN ~BDMENHI6~ 2
END

IF ~~ THEN BEGIN 49 // from:
  SAY #43499 /* ~Прошло много времени с тех пор, как я обчищала чьи-либо карманы, но если ты настаиваешь, я попытаюсь стащить свиток у этого мага. Может быть тогда мы сможем покинуть этот мрачный лагерь.~ [BD43499] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #42364 /* ~Ты хочешь, чтобы этот потрепанный зверь присоединился к нам? Я была лучшего мнения о твоем вкусе.~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 44
END

IF ~~ THEN BEGIN 51 // from:
  SAY #42495 /* ~И ты просто так собираешься отдать всё этой эльфийке, не так ли? Ты меня разочаровываешь, <CHARNAME>.~ [BD36496] */
  IF ~~ THEN EXTERN ~BDNEERA~ 46
END

IF ~~ THEN BEGIN 52 // from:
  SAY #52476 /* ~Она посмеет.~ [BD52476] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 10
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 10
END

IF ~~ THEN BEGIN 53 // from:
  SAY #50047 /* ~Вор? Бред. Я в это не верю.~ [BD50047] */
  IF ~~ THEN EXTERN ~BDJUNIA~ 20
END

IF ~~ THEN BEGIN 54 // from:
  SAY #50814 /* ~Мы сейчас будем готовить суп из курятины? Давайте бросим тимьян в колодец, раз уж мы здесь, может быть, лавровый лист и морковь.~ [BD50814] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 4
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 11
END

IF ~~ THEN BEGIN 55 // from:
  SAY #59883 /* ~Деньги дурака никогда не бывают в покое. Они снуют с места на место, пока, наконец, не окажутся в сумочке мудрой женщины. Только тогда они могут отдохнуть.~ [BD59883] */
  IF ~~ THEN EXTERN ~BDKAVA~ 19
END

IF ~~ THEN BEGIN 56 // from:
  SAY #36370 /* ~Начинается...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #36496 /* ~И ты просто так собираешься отдать всё этой эльфийке, не так ли? Ты меня разочаровываешь, <CHARNAME>.~ [BD36496] */
  IF ~~ THEN EXTERN ~BDNEERA~ 77
END

IF ~~ THEN BEGIN 58 // from:
  SAY #36681 /* ~И ты, вот так просто, отдашь всё это эльфийке? Ты огорчаешь меня, <CHARNAME>.~ [BD36496] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 29
END

IF ~~ THEN BEGIN 59 // from:
  SAY #36731 /* ~И так вот так просто возьмешь и отдашь всё этой эльфийке? Ты разочаровываешь меня, <CHARNAME>.~ [BD36496] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 47
END

IF ~~ THEN BEGIN 60 // from:
  SAY #46595 /* ~Мы можем это сделать? Почему я только что узнаю об этом?~ [BD46595] */
  IF ~~ THEN EXTERN ~BDELANDR~ 8
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 23
END

IF ~~ THEN BEGIN 61 // from:
  SAY #46658 /* ~Кто-нибудь, разбудите меня, когда всё закончится.~ [BD46658] */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 15
END

IF ~~ THEN BEGIN 62 // from:
  SAY #46665 /* ~Правда? Боги, помогите мне...~ [BD46665] */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 18
END

IF ~~ THEN BEGIN 63 // from:
  SAY #46692 /* ~У дроу есть тяга к жестокости. Мне это нравиться.~ [BD46692] */
  IF ~  TimeOfDay(DAY)
~ THEN EXTERN ~BDELANDR~ 19
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #49538 /* ~А почему бы и нет? Не похоже, что есть какие-то другие важные дела, которые требуют внимания.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 11
END

IF ~~ THEN BEGIN 65 // from:
  SAY #49787 /* ~Было бы весело... если бы случилось с кем-нибудь другим.~ [BD49787] */
  IF ~~ THEN EXTERN ~BDHOACH~ 37
END

IF ~~ THEN BEGIN 66 // from:
  SAY #47474 /* ~Ох, с этим ЕЩЁ можно поспорить...~ [BD47474] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 7
END

IF ~~ THEN BEGIN 67 // from:
  SAY #47482 /* ~Какая нам РАЗНИЦА, что тут происходит?~ [BD47482] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 4
END

IF ~~ THEN BEGIN 68 // from:
  SAY #47652 /* ~Тебе стоило бы использовать более короткие фразы, <CHARNAME>. Просто советую.~ [BD47652] */
  IF ~~ THEN EXTERN ~BDRAVOC~ 1
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 19
END

IF ~~ THEN BEGIN 69 // from:
  SAY #47773 /* ~Валис, Коринт, Валис, Коринт, мне надоело слышать эти имена. Народ вообще о чём-нибудь другом тут говорит?~ [BD47773] */
  IF ~~ THEN EXTERN ~BDDAMARR~ 4
END

IF ~~ THEN BEGIN 70 // from:
  SAY #52379 /* ~Не думаю, что у нас есть время обсуждать это сейчас.~ [BD52379] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 81
END

IF ~~ THEN BEGIN 71 // from:
  SAY #35966 /* ~За всю историю Торила еще никому не понадобился сок из репы.~ [BD35966] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 3
END

IF ~~ THEN BEGIN 72 // from:
  SAY #62130 /* ~Присесть - это хорошая идея. Присесть где-нибудь, где не воняет тухлый гриб - ещё лучше.~ [BD62130] */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 34
END

IF ~~ THEN BEGIN 73 // from:
  SAY #41845 /* ~О, это слишком хорошо.~ [BD41845] */
  IF ~~ THEN EXTERN ~BDUMAR~ 6
END

IF ~~ THEN BEGIN 74 // from:
  SAY #41847 /* ~Они слышали о тебе. Как чудесно!~ [BD41847] */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 29
END

IF ~~ THEN BEGIN 75 // from:
  SAY #58232 /* ~Возможно, тебе пора торговать телохранителями. Положи все орехи в одну корзину.~ [BD58232] */
  IF ~~ THEN EXTERN ~BDJULANN~ 10
END

IF ~~ THEN BEGIN 76 // from:
  SAY #57961 /* ~Решение труса, ты имеешь в виду.~ [BD57961] */
  IF ~~ THEN EXTERN ~BDKHALID~ 42
END

IF ~~ THEN BEGIN 77 // from:
  SAY #37011 /* ~Блестяще. «Смотри-ка гадюка, дай-ка я ее потыкаю». Меня удивляет, как тебе вообще удалось выжить, <CHARNAME>.~ [BD37011] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 47
END

IF ~~ THEN BEGIN 78 // from:
  SAY #65097 /* ~Мужчины никогда не отдают леди должное. Если они что-то хотят, то сначала делают это, а потом спрашивают разрешения. Если вообще спрашивают.~ [BD65097] */
  IF ~~ THEN EXTERN ~BDBENCE~ 26
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 127
END

IF ~~ THEN BEGIN 79 // from:
  SAY #51145 /* ~Смотрю, ты вникаешь в дух вещей. Это должно быть весело.~ [BD51145] */
  IF ~~ THEN EXTERN ~BDWAIZAH~ 19
END

IF ~~ THEN BEGIN 80 // from:
  SAY #60261 /* ~И тебе не следует раскрывать свой рот, если ты ещё когда-нибудь рассчитываешь им воспользоваться.~ [BD60261] */
  IF ~~ THEN EXTERN ~BDDREON~ 2
END

IF ~~ THEN BEGIN 81 // from:
  SAY #60117 /* ~Пытаешься вразумить кровожадных огров? Возможно, нам пора перейти к плану «Б». У тебя ведь есть план «Б», правда?~ [BD60117] */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #60118 /* ~<CHARNAME>? Я требую, чтобы ты сказал мне, что у тебя есть резервный план.~ [BD60118] */
  IF ~~ THEN EXTERN ~BDMURS~ 8
END

IF ~~ THEN BEGIN 83 // from:
  SAY #41142 /* ~О, боги. Как будто НЕЛЬЗЯ было обойтись без этого образа.~ [BD41142] */
  IF ~~ THEN EXTERN ~BDARBING~ 8
END

IF ~~ THEN BEGIN 84 // from:
  SAY #41276 /* ~Ух. Мы можем убить их, пожалуйста? Я не могу больше слушать это.~ [BD41276] */
  IF ~~ THEN EXTERN ~BDUMAR~ 16
END

IF ~~ THEN BEGIN 85 // from:
  SAY #51832 /* ~Потребуется больше, чем возвышенные слова, чтобы пробудить совесть в этом звере, <CHARNAME>.~ [BD51832] */
  IF ~~ THEN EXTERN ~BDSLUG~ 6
END

IF ~~ THEN BEGIN 86 // from:
  SAY #37454 /* ~Так или иначе, они говорят об этом прямо.~ [BD37454] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 2
END

IF ~~ THEN BEGIN 87 // from:
  SAY #37509 /* ~При всём уважении к ним, их голоса действительно раздражают...~ [BD37509] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 15
END

IF ~~ THEN BEGIN 88 // from:
  SAY #43974 /* ~Да. Это было бы ужасно.~ [BD43974] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 37
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN EXTERN ~BDVICONJ~ 39
END

IF ~~ THEN BEGIN 89 // from:
  SAY #37587 /* ~Ты отвратителен.~ [BD37587] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 27
END

IF ~~ THEN BEGIN 90 // from:
  SAY #37620 /* ~Ты уверен, что она сбита с толку? Ты не думаешь, что она просто глупа?~ [BD37620] */
  IF ~~ THEN EXTERN ~BDBENCE~ 41
END

IF ~~ THEN BEGIN 91 // from:
  SAY #44034 /* ~Ты говоришь так, как будто у нас и без этого проблем не хватает...~ [BD44034] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 152
END

IF ~~ THEN BEGIN 92 // from:
  SAY #58601 /* ~Нет, не будем. Мы очень хороши во внедрении и шпионаже. Лучше, чем ты думаешь.~ [BD58601] */
  IF ~~ THEN EXTERN ~BDDSSEN~ 5
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN EXTERN ~BDDSSEN~ 12
END

IF ~~ THEN BEGIN 93 // from:
  SAY #44105 /* ~Принцесса уклоняется от обычного труда? Я в шоке.~ [BD44105] */
  IF ~~ THEN EXTERN ~BDSKIE~ 50
END

IF ~~ THEN BEGIN 94 // from:
  SAY #37817 /* ~Можно было хотя бы попытаться, <CHARNAME>...~ [BD37817] */
  IF ~~ THEN EXTERN ~BDBELBEN~ 14
END

IF ~~ THEN BEGIN 95 // from:
  SAY #37828 /* ~А я бы хотела это услышать.~ [BD37828] */
  IF ~~ THEN EXTERN ~BDBELBEN~ 12
END

IF ~~ THEN BEGIN 96 // from:
  SAY #38169 /* ~А у тебя проблемы с женщинами?~ [BD38169] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 103
END

IF ~~ THEN BEGIN 97 // from:
  SAY #62395 /* ~Мы волновались, правда?~ [BD62395] */
  IF ~~ THEN EXTERN ~BDSKIE~ 54
END

IF ~~ THEN BEGIN 98 // from:
  SAY #62410 /* ~И ты думал, что она послушается? Ты очарователен.~ [BD62410] */
  IF ~~ THEN EXTERN ~BDSKIE~ 62
END

IF ~~ THEN BEGIN 99 // from:
  SAY #38748 /* ~Вытащи меня отсюда, <CHARNAME>. Побыстрей, пожалуйста.~ [BD38748] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from:
  SAY #38498 /* ~И мы доставили ее к ней. Или же, если точнее, ее прихвостню.~ [BD38498] */
  IF ~~ THEN EXTERN ~BDDARNAS~ 5
END

IF ~~ THEN BEGIN 101 // from:
  SAY #39815 /* ~Твоя преданность друзьям восхитительна, <CHARNAME>.~ [BD39815] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 34
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 35
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 36
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 37
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 102 // from:
  SAY #39000 /* ~Ты только что совершил<PRO_HIMHER> самую большую ошибку в своей жизни, <CHARNAME>.~ [BD39000] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF WEIGHT #2 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("BD_Sacrifice_Safana","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 103 // from:
  SAY #39037 /* ~Что за игру ты затеял<PRO_HIMHER>, <CHARNAME>? Ты рискнешь моей жизнью, душой, чтобы достичь своей цели?~ [BD39037] */
  IF ~  !Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39038 /* ~Я поступил<PRO_HIMHER> неправильно по отношению к тебе сгоряча. Теперь я это понимаю и глубоко сожалею об этом. Прости меня, Сафана.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 104
  IF ~  Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39038 /* ~Я поступил<PRO_HIMHER> неправильно по отношению к тебе сгоряча. Теперь я это понимаю и глубоко сожалею об этом. Прости меня, Сафана.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 107
  IF ~  !Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39039 /* ~Это всё притворство, что я рискую твоей жизнью и душой, ведь я никогда не позволю Триксу забрать тебя.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 105
  IF ~  Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39039 /* ~Это всё притворство, что я рискую твоей жизнью и душой, ведь я никогда не позволю Триксу забрать тебя.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 107
  IF ~  !Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39040 /* ~Сафана, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 106
  IF ~  Global("bd_thrix_mark_safana","global",1)
~ THEN REPLY #39040 /* ~Сафана, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",3)
~ GOTO 107
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #39041 /* ~Я прощаю тебя. Но не думаю, что скоро забуду этот маленький эпизод.~ [BD39041] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from: 103.2
  SAY #39042 /* ~Ты гораздо хитрее, чем я себе представляла. Прости, что засомневалась в этом.~ [BD39042] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from: 103.4
  SAY #39043 /* ~Понятно. Ну, если это то, что я от тебя могу ожидать в будущем, не жди от меня другого.~ [BD39043] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 107 // from: 103.1 103.3 103.5
  SAY #69990 /* ~Если этот дьявол думает, что может забрать мою душу без боя, его ждёт разочарование. И тебе лучше подготовиться, чтобы помочь мне, возлюбленный.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from:
  SAY #39281 /* ~Глупый, но благородный жест. Скорей всего правильный.~ [BD39281] */
  IF ~~ THEN EXTERN ~BDAUN~ 27
END

IF ~~ THEN BEGIN 109 // from:
  SAY #39283 /* ~Устраивайтесь поудобнее, похоже история только начинается.~ [BD39283] */
  IF ~~ THEN EXTERN ~BDAUN~ 20
END

IF ~~ THEN BEGIN 110 // from:
  SAY #39336 /* ~Прискорбно, что столь мрачный склеп одновременно привлекателен.~ [BD39336] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from:
  SAY #39404 /* ~Скажи мне, <CHARNAME>, ты окончательно потерял<PRO_HIMHER> рассудок, или его у тебя не было с самого начала, а я это не углядела?..~ [BD39404] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from:
  SAY #40687 /* ~Разве можно их винить?~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 124
END

IF ~~ THEN BEGIN 113 // from:
  SAY #40691 /* ~Они поняли всё правильно.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 209
END

IF ~~ THEN BEGIN 114 // from:
  SAY #40707 /* ~Тебя никак не угомонить, да?~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 51
END

IF ~~ THEN BEGIN 115 // from:
  SAY #40709 /* ~Если кто-нибудь из богов слышит меня, я молю вас, заберите меня...~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #40266 /* ~Ух. Это слишком похоже на добросовестный труд.~ [BD40266] */
  IF ~~ THEN EXTERN ~BDLADLE~ 26
END

IF ~~ THEN BEGIN 117 // from:
  SAY #40797 /* ~Пожалуй, тебе следует начать. У благочестивых припасены... интересные фокусы.~ [BD40797] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 221
END

IF ~~ THEN BEGIN 118 // from:
  SAY #66162 /* ~Сейчас это разумная реакция.~ [BD66162] */
  IF ~~ THEN EXTERN ~BDFIST64~ 2
END

IF WEIGHT #3 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance1","GLOBAL",1)
~ THEN BEGIN 119 // from:
  SAY #53504 /* ~Природа, тьфу. Кому она нужна? Веточки в моих волосах, мухи, летающие вокруг моего лица. Дай мне город каждый день.~ [BD53504] */
  IF ~~ THEN REPLY #53505 /* ~Я думаю точно так же.~ */ DO ~SetGlobal("bd_SafanaRomance1","GLOBAL",2)
~ GOTO 120
  IF ~~ THEN REPLY #53506 /* ~Иногда это может раздражать, но природа также может быть красивой.~ */ DO ~SetGlobal("bd_SafanaRomance1","GLOBAL",2)
~ GOTO 123
  IF ~~ THEN REPLY #53507 /* ~Перестань ныть и обрати внимание. За каждым деревом может быть засада.~ */ DO ~SetGlobal("bd_SafanaRomance1","GLOBAL",2)
~ GOTO 127
END

IF ~~ THEN BEGIN 120 // from: 119.0
  SAY #53508 /* ~Вот как? Скажи мне, о чём ты ещё думаешь?~ [BD53508] */
  IF ~~ THEN REPLY #53509 /* ~О своей миссии. Она глубоко сидит у меня в голове.~ */ GOTO 126
  IF ~~ THEN REPLY #53510 /* ~Ты, Сафана.~ */ GOTO 122
  IF ~~ THEN REPLY #53511 /* ~Как вы думаете, о чем я думаю?~ */ GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.2
  SAY #53512 /* ~Обо мне, конечно.~ [BD53512] */
  IF ~~ THEN GOTO 122
END

IF ~~ THEN BEGIN 122 // from: 120.1 121.0 126.0
  SAY #53513 /* ~Предположим, что ты действительно думаешь обо мне... что именно крутится в твоей голове?~ [BD53513] */
  IF ~~ THEN REPLY #53514 /* ~Твоя красота. Ты выглядишь ещё прекраснее, чем цветы, вылезающие из земли.~ */ GOTO 124
  IF ~~ THEN REPLY #53515 /* ~Твой шарм. Я нахожу тебя более опьяняющим, чем медовуха.~ */ GOTO 124
  IF ~~ THEN REPLY #53516 /* ~Твоё умение навязывать разговоры именно тогда, когда нам нужно быть спокойными и сосредоточенными.~ */ GOTO 127
END

IF ~~ THEN BEGIN 123 // from: 119.1
  SAY #53517 /* ~Ты думаешь, она красива, хм? Ещё что-нибудь есть в области, что бросается тебе в глаза?~ [BD53517] */
  IF ~~ THEN REPLY #53518 /* ~Ты. Ты выглядишь ещё прекраснее, чем цветы, вылезающие из земли.~ */ GOTO 124
  IF ~~ THEN REPLY #53519 /* ~Ты знаешь, что ты красивая женщина, Сафана. Мне не нужно тебе это говорить.~ */ GOTO 124
  IF ~~ THEN REPLY #53520 /* ~Нет.~ */ GOTO 127
END

IF ~~ THEN BEGIN 124 // from: 122.0 122.1 123.0 123.1
  SAY #53521 /* ~Это ВСЁ, на что ты способен? Я слышала комплименты гораздо с большой грацией и подлинностью. Твой комплимент такой заурядный, что он похож на оскорбление.~ [BD53521] */
  IF ~~ THEN REPLY #53522 /* ~Я сожалею?~ */ GOTO 125
  IF ~~ THEN REPLY #53523 /* ~Ты на самом деле собираешься критиковать мой комплимент?~ */ GOTO 125
  IF ~~ THEN REPLY #53524 /* ~Мне следовало хорошо подумать, прежде чем показывать тебе унцию доброты, гарпия.~ */ GOTO 127
END

IF ~~ THEN BEGIN 125 // from: 124.0 124.1
  SAY #53525 /* ~Возвращайся, когда придумаешь что-нибудь более лестное, и, может быть, я послушаю.~ [BD53525] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 126 // from: 120.0
  SAY #53526 /* ~Как утомительно. Разве больше не о чём подумать?~ [BD53526] */
  IF ~~ THEN REPLY #53527 /* ~О тебе, Сафана.~ */ GOTO 122
  IF ~~ THEN REPLY #53528 /* ~Напрашиваться на комплименты - это не твоё.~ */ GOTO 127
  IF ~~ THEN REPLY #53529 /* ~Не о чём. Я должен сосредоточиться на задаче, а не вести пустую беседу с такой, как ты.~ */ GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 119.2 122.2 123.2 124.2 126.1 126.2
  SAY #53530 /* ~Грубиян! Ты думаешь, что можешь так со мной говорить? Тебе лучше придумать что-нибудь льстивое обо мне или я заставлю тебя пожалеть о том, что ты присоединился ко мне!~ [BD53530] */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance2","GLOBAL",1)
~ THEN BEGIN 128 // from:
  SAY #53531 /* ~Ну? Ты думал о том, что ты мне сказал?~ [BD53531] */
  IF ~~ THEN REPLY #53532 /* ~Да, и я понял, что должен был сказать.~ */ DO ~SetGlobal("bd_SafanaRomance2","GLOBAL",2)
~ GOTO 129
  IF ~~ THEN REPLY #53533 /* ~Я вспоминал о тебе пару раз.~ */ DO ~SetGlobal("bd_SafanaRomance2","GLOBAL",2)
~ GOTO 129
  IF ~~ THEN REPLY #53534 /* ~Вообще-то, ты для меня ничего не значишь, так что нет. ~ */ DO ~SetGlobal("bd_SafanaRomance2","GLOBAL",2)
~ GOTO 130
END

IF ~~ THEN BEGIN 129 // from: 128.0 128.1
  SAY #53535 /* ~Ииииии...?~ [BD53535] */
  IF ~~ THEN REPLY #53536 /* ~Сафана, ты самая красивая женщина, которую я когда-либо видел. Твои волосы похожи на самый мягкий шёлк, и твои глаза сверкают, как драгоценные камни.~ */ GOTO 133
  IF ~~ THEN REPLY #53537 /* ~Ты - ценный компаньон, и твои навыки не имеют себе равных. Едва взглянув, ты можешь открыть замок и спрятаться в тени полурослика. Я не знаю, что бы я делал без тебя.~ */ GOTO 133
  IF ~~ THEN REPLY #53538 /* ~Я не могу выкинуть тебя из головы. Ты похожа на раздражающую мелодию, которая не исчезнет, пока, наконец, не сведёт тебя с ума.~ */ GOTO 130
  IF ~~ THEN REPLY #60205 /* ~А ты ведёшь себя как ребенок. Эти капризы ниже твоего достоинства.~ */ GOTO 138
END

IF ~~ THEN BEGIN 130 // from: 128.2 129.2
  SAY #53539 /* ~Я не могу поверить в это. Ты это серьёзно?~ [BD53539] */
  IF ~~ THEN REPLY #53540 /* ~Нет, я просто дразню тебя.~ */ GOTO 132
  IF ~~ THEN REPLY #53541 /* ~Серьёзней не бывает. Мне нет вообще никакого дела до тебя и я бы предпочёл, чтобы с этого момента наши разговоры были бы строго деловыми.~ */ GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.1
  SAY #53542 /* ~Дорогуша, ты даже не представляешь, чего лишаешься.~ [BD53542] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 132 // from: 130.0
  SAY #53543 /* ~Дразнишь меня, да? Я тоже могу тебя подразнить, и держу пари, что с гораздо большим умением.~ [BD53543] */
  IF ~~ THEN GOTO 134
END

IF ~~ THEN BEGIN 133 // from: 129.0 129.1
  SAY #53544 /* ~Это... не плохо. Я имею в виду, что слышала и лучше, но, думаю, у тебя просто не так много опыта.~ [BD53544] */
  IF ~~ THEN REPLY #53545 /* ~О чём ты говоришь? Это был потрясающий комплимент!~ */ GOTO 134
  IF ~~ THEN REPLY #53546 /* ~Я прекрасно справляюсь с дамами, спасибо тебе большое.~ */ GOTO 134
  IF ~~ THEN REPLY #53547 /* ~Ты и вправду невыносима.~ */ GOTO 137
END

IF ~~ THEN BEGIN 134 // from: 132.0 133.0 133.1 138.0
  SAY #53548 /* ~Я тебе вот что скажу. В следующий раз, когда мы будем говорить, я хочу подарок. Драгоценный камень, ювелирное изделие... что-то, что покажет мне, насколько я особенная. Что-то ценное. Ты можешь это сделать, не так ли?~ [BD53548] */
  IF ~~ THEN REPLY #53549 /* ~Я найду что-то, хотя это не будет и наполовину таким же красивым, как ты.~ */ GOTO 135
  IF ~~ THEN REPLY #53550 /* ~Нас ожидает война за горизонтом, а ты хочешь какой-то блестящий подарок?~ */ GOTO 136
  IF ~~ THEN REPLY #53551 /* ~Ты настоящая кровопийца, не так ли?~ */ GOTO 137
END

IF ~~ THEN BEGIN 135 // from: 134.0
  SAY #53552 /* ~Льстец. Иди же, найди что-нибудь стоящее для меня.~ [BD53552] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 136 // from: 134.1
  SAY #53553 /* ~Ты начинаешь получать представление, дорогуша. Теперь иди же, найди мне что-то блестящее, что соответствует моим глазам.~ [BD53553] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 137 // from: 133.2 134.2 138.1
  SAY #53554 /* ~А ты отвратительный слизняк! Если ты хочешь пойти этим путём, то, с этого момента у нас будут строго деловые отношения. Но ты даже не представляешь, чего лишаешься.~ [BD53554] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 138 // from: 129.3
  SAY #60206 /* ~Да ты ничего не знаешь ни обо мне, ни о том, что «ниже» моего достоинства. Я честно говорю, что я хочу и когда. В этом нет ничего постыдного.~ [BD60206] */
  IF ~~ THEN REPLY #60207 /* ~Ты прав. Моя критика была неуместной. Я могу сделать что-то, чтобы наладить наши отношения?~ */ GOTO 134
  IF ~~ THEN REPLY #60208 /* ~Да, у тебя нет ни капли стыда, это уж точно. Ты самый наглый и докучающий человек, которого я когда-либо встречал.~ */ GOTO 137
END

IF WEIGHT #5 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance3","GLOBAL",1)
~ THEN BEGIN 139 // from:
  SAY #53555 /* ~Привет, дорогуша. Как делишки?~ [BD53555] */
  IF ~~ THEN REPLY #53556 /* ~Всё... хорошо. На мои плечи много всякого легло, но я справлюсь.~ */ DO ~SetGlobal("bd_SafanaRomance3","GLOBAL",2)
~ GOTO 140
  IF ~~ THEN REPLY #53557 /* ~Неплохо, спасибо, что спросила.~ */ DO ~SetGlobal("bd_SafanaRomance3","GLOBAL",2)
~ GOTO 140
  IF ~~ THEN REPLY #53558 /* ~Тебя интересует моё благополучие. Очень подозрительно.~ */ DO ~SetGlobal("bd_SafanaRomance3","GLOBAL",2)
~ GOTO 140
END

IF ~~ THEN BEGIN 140 // from: 139.0 139.1 139.2
  SAY #53559 /* ~Поскольку ты ответил мне, я могу только предположить, что это означает, что у тебя есть для меня подарок!~ [BD53559] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #53560 /* ~Однако, прежде чем ты мне покажешь, мне нужно кое-что знать. Я однолюбка. Ты однолюб?~ [BD53560] */
  IF ~  OR(2)
Global("bd_neera_romanceactive","global",1)
Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #53561 /* ~Вообще-то, меня тянет к Нире.~ */ GOTO 156
  IF ~  Global("bd_corwin_romanceactive","global",1)
~ THEN REPLY #53562 /* ~Честно говоря, Корвин часто в моих мыслях.~ */ GOTO 156
  IF ~  Global("bd_glint_romanceactive","global",1)
~ THEN REPLY #53563 /* ~Мы с Глинтом теперь больше, чем друзья.~ */ GOTO 156
  IF ~  Global("bd_dorn_romanceactive","global",1)
~ THEN REPLY #53564 /* ~Дорн - единственный, кто претендует на моё сердце.~ */ GOTO 156
  IF ~  Global("bd_viconia_romanceactive","global",1)
~ THEN REPLY #53565 /* ~Я нахожу Виконию очень вызывающей.~ */ GOTO 156
  IF ~~ THEN REPLY #53566 /* ~Нет никого, кроме тебя, Сафана.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
~ GOTO 142
  IF ~~ THEN REPLY #53567 /* ~Я сейчас не могу думать о романтических отношениях с кем-то. Не сейчас, когда идёт война.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ GOTO 157
END

IF ~~ THEN BEGIN 142 // from: 141.5 157.0
  SAY #53568 /* ~Это я и хотела услышать, дорогуша. Ну и? Где мой подарок?~ [BD53568] */
  IF ~  PartyHasItem("amul13")
~ THEN REPLY #53569 /* ~Я принёс тебе этот амулет с кровавиком. Красный, как моё бьющееся сердце.~ */ DO ~TakePartyItem("amul13")
DestroyItem("amul13")
~ GOTO 143
  IF ~  PartyHasItem("ring16")
~ THEN REPLY #53570 /* ~Я принёс тебе кольцо из кожи ангела, хотя твоя кожа более светлее, чем любого ангела.~ */ DO ~TakePartyItem("ring16")
DestroyItem("ring16")
~ GOTO 143
  IF ~  PartyHasItem("misc37")
~ THEN REPLY #53571 /* ~Тебе нравится этот камень сфен? Он подходит к твоим глазам.~ */ DO ~TakePartyItem("misc37")
DestroyItem("misc37")
~ GOTO 143
  IF ~  PartyHasItem("misc38")
~ THEN REPLY #53572 /* ~Вот, возьми этот чёрный опал. Ты заслуживаешь что-то такого прекрасного.~ */ DO ~TakePartyItem("misc38")
DestroyItem("misc38")
~ GOTO 143
  IF ~  PartyHasItem("misc39")
~ THEN REPLY #53573 /* ~Этот водяной опал заслуживает владельца, который такой же ослепительный, как он сам.~ */ DO ~TakePartyItem("misc39")
DestroyItem("misc39")
~ GOTO 143
  IF ~  PartyHasItem("misc40")
~ THEN REPLY #53574 /* ~Возьми этот лунный камень с моей любовью.~ */ DO ~TakePartyItem("misc40")
DestroyItem("misc40")
~ GOTO 143
  IF ~  PartyHasItem("ring18")
~ THEN REPLY #53575 /* ~Это кольцо с огненным опалом заставило меня думать о тебе, поскольку ты полна огня и мужества.~ */ DO ~TakePartyItem("ring18")
DestroyItem("ring18")
~ GOTO 143
  IF ~~ THEN REPLY #53576 /* ~Ничто из того, что я нашёл, ещё не было достойно такой прекрасной женщины, как ты.~ */ GOTO 146
  IF ~~ THEN REPLY #53577 /* ~Ты тогда серьёзно об этом говорила? Я думал, что ты пошутила. У меня нет тебе подарка.~ */ GOTO 151
END

IF ~~ THEN BEGIN 143 // from: 142.0 142.1 142.2 142.3 142.4 142.5 142.6
  SAY #53578 /* ~Покажи-ка мне... ну и ну. Какая прекрасная безделушка. Ты потрудился на славу.~ [BD53578] */
  IF ~~ THEN REPLY #53579 /* ~Эту задачу было легко выполнить, когда мысли о тебе стимулировали меня.~ */ GOTO 144
  IF ~~ THEN REPLY #53580 /* ~Не ищи в этом скрытый смысл. Мне доставило удовольствие дать тебе подарок, вот и всё.~ */ GOTO 144
END

IF ~~ THEN BEGIN 144 // from: 143.0 143.1
  SAY #53581 /* ~Очаровашка. Подойди сюда на минутку... Позволь мне поблагодарить тебя должным образом.~ [BD53581] */
  IF ~~ THEN REPLY #53582 /* ~Да, Сафана. Это то, что я хотел. ~ */ GOTO 145
  IF ~~ THEN REPLY #53583 /* ~У тебя восхитительный вкус.~ */ GOTO 145
  IF ~~ THEN REPLY #53584 /* ~Ты что-то не так поняла. Я был мил с тобой, как с другом.~ */ GOTO 151
END

IF ~~ THEN BEGIN 145 // from: 144.0 144.1
  SAY #53585 /* ~М-м-м... сейчас, сейчас... этого достаточно. Если ты хочешь больше моих поцелуев, тебе придется сделать что-нибудь для меня...~ [BD53585] */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 146 // from: 142.7
  SAY #53586 /* ~Какое разочарование. Я думала, ты действительно хотел доставить мне удовольствие. Я бы сделала тебя счастливым в ответ.~ [BD53586] */
  IF ~~ THEN REPLY #53587 /* ~Ты серьезно? Или ты бы посмеялась надо мной и снова оттолкнула?~ */ GOTO 147
  IF ~~ THEN REPLY #53588 /* ~Позволь мне показать, насколько сильно мне хочется сделать тебе приятное.~ */ GOTO 153
  IF ~~ THEN REPLY #53589 /* ~Ты хороший человек, Сафана. Ты мне нравишься. Не нужно играть в эту игру со мной.~ */ GOTO 148
END

IF ~~ THEN BEGIN 147 // from: 146.0
  SAY #53590 /* ~Теперь ты никогда этого не узнаешь, верно?~ [BD53590] */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 148 // from: 146.2
  SAY #53591 /* ~Ты абсолютно не знаешь настоящую меня. Как я вообще могла тебе понравится?~ [BD53591] */
  IF ~~ THEN REPLY #53592 /* ~Я знаю достаточно. Какое-то время мы путешествовали вместе. Я уважаю твои умения и знаю, что могу рассчитывать на тебя. Это все, что мне нужно.~ */ GOTO 150
  IF ~~ THEN REPLY #53593 /* ~Ты самая сочная женщина, которую я когда-либо видел. Поверь, ты мне нравишься.~ */ GOTO 149
  IF ~~ THEN REPLY #53594 /* ~Ты права. Я тебя совсем не знаю. Не знаю, почему я даже задумываюсь о том, чтобы с тобой как-то связываться.~ */ GOTO 151
END

IF ~~ THEN BEGIN 149 // from: 148.1
  SAY #53595 /* ~О ... о, я понимаю, что ты имеешь в виду. Конечно, я ... я не могу поспорить с этим. Милашка.~ [BD53595] */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 150 // from: 148.0
  SAY #53596 /* ~Не надо кукситься. Я собиралась попросить тебя написать мне поэму, но теперь боюсь, что она будет настолько сладкой, что мои зубы от этого сгниют. Можешь писать, можешь нет. Мне все равно~ [BD53596] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 151 // from: 142.8 144.2 148.2
  SAY #53597 /* ~Ты же не серьезно. Тебе не захочется пропустить все то веселье, которое я могу показать тебе. Я дикая авантюристка, милашка.~ [BD53597] */
  IF ~~ THEN REPLY #53598 /* ~Я не хочу упустить и секунды с тобой. Что я должен сделать, чтобы доказать, что ты та, которую я хочу?~ */ GOTO 153
  IF ~~ THEN REPLY #53599 /* ~Я спрыгиваю с пути прямо сейчас.~ */ GOTO 152
END

IF ~~ THEN BEGIN 152 // from: 151.1 157.1
  SAY #53600 /* ~Твоя потеря, чемпион. Не приползай к моей постели посреди ночи, когда передумаешь.~ [BD53600] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 153 // from: 145.0 146.1 147.0 149.0 151.0
  SAY #53601 /* ~Тебе нужно ещё немножко поработать. Что я действительно хочу... поэму. Да, любовную поэму. Про МЕНЯ.~ [BD53601] */
  IF ~~ THEN REPLY #53602 /* ~У тебя будет такая, как только я смогу положить выложить своё сердце на бумаге.~ */ GOTO 155
  IF ~~ THEN REPLY #53603 /* ~Я не знаю, смогу ли я написать поэму, но я попробую.~ */ GOTO 154
  IF ~~ THEN REPLY #53604 /* ~Любовную поэму? Мы на войне!~ */ GOTO 154
END

IF ~~ THEN BEGIN 154 // from: 153.1 153.2
  SAY #53605 /* ~Приложи все свои усилия, милашка.~ [BD53605] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance3Voghiln","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 155 // from: 153.0
  SAY #53606 /* ~Мне уже не терпится прочесть её. Просто убедись, что поработаешь на славу.~ [BD53606] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance3Voghiln","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 156 // from: 141.0 141.1 141.2 141.3 141.4
  SAY #53607 /* ~И что, ты думал, что сможешь водить меня за нос? Не получится, чемпион. Я не девушка для тебя.~ [BD53607] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 157 // from: 141.6
  SAY #53608 /* ~Ты же не серьёзно. Тебе не захочется пропустить всё то веселье, которое я могу показать тебе. Я дикая авантюристка.~ [BD53608] */
  IF ~~ THEN REPLY #53609 /* ~То, что я пытаюсь сказать, я считаю, что война отвлекает. Но ты тоже отвлекаешь. Я не хочу, чтобы это заканчивалось.~ */ DO ~SetGlobal("bd_safana_romanceactive","global",1)
~ GOTO 142
  IF ~~ THEN REPLY #53610 /* ~Я спрыгиваю с пути прямо сейчас.~ */ GOTO 152
END

IF WEIGHT #6 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance4","GLOBAL",1)
~ THEN BEGIN 158 // from:
  SAY #53632 /* ~Ну, ещё раз привет, скальд моего сердца.~ [BD53632] */
  IF ~~ THEN REPLY #53633 /* ~Сафана. Ты выглядишь сегодня особенно потрясающе.~ */ DO ~SetGlobal("bd_SafanaRomance4","GLOBAL",2)
~ GOTO 160
  IF ~~ THEN REPLY #53634 /* ~Какой подходящий момент, чтобы представить эту любовную поэму, которую ты просила.~ */ DO ~SetGlobal("bd_SafanaRomance4","GLOBAL",2)
~ GOTO 160
  IF ~~ THEN REPLY #53635 /* ~Сейчас я немного занят, Сафана. Может ли это подождать?~ */ DO ~SetGlobal("bd_SafanaRomance4","GLOBAL",2)
~ GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.2
  SAY #53636 /* ~Дай подумать... нет. Не может.~ [BD53636] */
  IF ~~ THEN GOTO 160
END

IF ~~ THEN BEGIN 160 // from: 158.0 158.1 159.0
  SAY #53637 /* ~Знаешь, что у меня на уме. У тебя было достаточно времени, чтобы аранжировать свои чувства в форме стиха.~ [BD53637] */
  IF ~  PartyHasItem("BDMISC27")
~ THEN REPLY #53638 /* ~Я написал его вот на этом клочке пергамента.~ */ GOTO 165
  IF ~~ THEN REPLY #53639 /* ~Он не до конца законченный, но у меня есть пару строк на уме.~ */ GOTO 161
  IF ~~ THEN REPLY #53640 /* ~У меня нет времени говорить с тобой. Возвращайся на своё место и прекрати меня доставать.~ */ GOTO 174
END

IF ~~ THEN BEGIN 161 // from: 160.1
  SAY #53641 /* ~Давай послушаем!~ [BD53641] */
  IF ~~ THEN REPLY #53642 /* ~Наши глаза встретились, когда ты забрела в мою жизнь,~ */ GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0
  SAY #55002 /* ~...~ */
  IF ~~ THEN REPLY #53643 /* ~Твой взгляд такой же острый и пронзительный, как дротик.~ */ GOTO 163
END

IF ~~ THEN BEGIN 163 // from: 162.0
  SAY #55002 /* ~...~ */
  IF ~~ THEN REPLY #53644 /* ~От света твои глаза сияют, как драгоценные камни,~ */ GOTO 164
END

IF ~~ THEN BEGIN 164 // from: 163.0
  SAY #55002 /* ~...~ */
  IF ~~ THEN REPLY #53645 /* ~И одним лишь этим взглядом ты покорила моё сердце.~ */ GOTO 170
END

IF ~~ THEN BEGIN 165 // from: 160.0
  SAY #53646 /* ~Давай послушаем!~ [BD53641] */
  IF ~~ THEN REPLY #53647 /* ~Конечно. Я просто прочитаю его с этого пергамента... гм...~ */ GOTO 166
END

IF ~~ THEN BEGIN 166 // from: 165.0
  SAY #53648 /* ~О <CHARNAME>, это было красиво! Это совсем не похоже на тебя. Ты правда сам написал это?~ [BD53648] */
  IF ~~ THEN REPLY #53649 /* ~Да, и подпишусь под каждым словом.~ */ GOTO 168
  IF ~~ THEN REPLY #53650 /* ~Я должен признаться; Не я это писал. Я попросил Вогильна сделать это для меня.~ */ GOTO 167
END

IF ~~ THEN BEGIN 167 // from: 166.1
  SAY #53651 /* ~Вогильн? Бард, у которого всегда чаша в руке? Он более талантлив, чем я думала.~ [BD53651] */
  IF ~~ THEN REPLY #53652 /* ~Но я подписываюсь под каждым словом, Сафана. Я просто не хотел тебя разочаровать.~ */ GOTO 168
  IF ~~ THEN REPLY #53653 /* ~Он ничего так. Теперь, когда я увидел его работу, я бы, наверное, добился большего.~ */ GOTO 168
  IF ~~ THEN REPLY #53654 /* ~Ты не поняла главного, насколько я поразительно находчивый.~ */ GOTO 168
END

IF ~~ THEN BEGIN 168 // from: 166.0 167.0 167.1 167.2
  SAY #53655 /* ~Я не разочарована. Возможно, я поцелую тебя позже в знак благодарности.~ [BD53655] */
  IF ~~ THEN REPLY #53656 /* ~Почему не прямо сейчас? Безусловно, я заслужил один. Иди сюда.~ */ GOTO 169
  IF ~~ THEN REPLY #53657 /* ~Если это то, чего ты хочешь.~ */ DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ GOTO 173
  IF ~~ THEN REPLY #53658 /* ~Я только об этом и буду думать.~ */ DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ GOTO 173
END

IF ~~ THEN BEGIN 169 // from: 168.0 172.0
  SAY #53659 /* ~Ну, ну, не умоляй, милашка. Этого не будет.~ [BD53659] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 170 // from: 164.0
  SAY #53660 /* ~<CHARNAME>, я... я... я не ожидала такого.~ [BD53660] */
  IF ~~ THEN REPLY #53661 /* ~Тебе не понравилось?~ */ GOTO 171
  IF ~~ THEN REPLY #53662 /* ~Подпишусь под каждым словом.~ */ GOTO 171
  IF ~~ THEN REPLY #53663 /* ~Не говори мне. Ты разочаровалась во мне. Опять.~ */ GOTO 171
END

IF ~~ THEN BEGIN 171 // from: 170.0 170.1 170.2
  SAY #53664 /* ~Нет, я...! Я хочу сказать, что мне понравилось. В некотором роде. Это было привлекательно.~ */
  IF ~~ THEN GOTO 172
END

IF ~~ THEN BEGIN 172 // from: 171.0
  SAY #53665 /* ~Ты застал меня врасплох. Я не знала, что ты такой романтик. Возможно, я поцелую тебя позже в знак благодарности.~ [BD53665] */
  IF ~~ THEN REPLY #53666 /* ~Почему не прямо сейчас? Я заслужил это, не так ли? По крайней мере один, мне кажется. Иди сюда.~ */ GOTO 169
  IF ~~ THEN REPLY #53667 /* ~Если это то, чего ты хочешь.~ */ GOTO 173
  IF ~~ THEN REPLY #53668 /* ~Я только об этом и буду думать.~ */ GOTO 173
END

IF ~~ THEN BEGIN 173 // from: 168.1 168.2 172.1 172.2
  SAY #53669 /* ~Мы поговорим позже... милый.~ [BD53669] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 174 // from: 160.2
  SAY #53670 /* ~Хмм... я оставлю тебя в покое. Можешь рассчитывать на это.~ [BD53670] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance9","GLOBAL",1)
~ THEN BEGIN 175 // from:
  SAY #53671 /* ~Привет, <CHARNAME>. Я могу чем-то тебе помочь?~ [BD53671] */
  IF ~~ THEN REPLY #53672 /* ~Это миссия является сложной. Я хотел проверить, как у тебя дела.~ */ DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",3)
~ GOTO 176
  IF ~~ THEN REPLY #53673 /* ~Ты говорила что-то о поцелуе...~ */ DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",3)
~ GOTO 176
  IF ~~ THEN REPLY #53674 /* ~Ничем на данный момент. Я просто хотел побыть рядом с тобой.~ */ DO ~SetGlobal("bd_SafanaRomance9","GLOBAL",3)
~ GOTO 176
END

IF ~~ THEN BEGIN 176 // from: 175.0 175.1 175.2
  SAY #53675 /* ~Как мило.~ [BD53675] */
  IF ~~ THEN REPLY #53676 /* ~Что-то не так? Ты выглядишь... отстранённой.~ */ GOTO 177
  IF ~~ THEN REPLY #53677 /* ~Не так мило, как поцелуй.~ */ GOTO 177
  IF ~~ THEN REPLY #53678 /* ~Да. Я знаю.~ */ GOTO 177
END

IF ~~ THEN BEGIN 177 // from: 176.0 176.1 176.2
  SAY #53679 /* ~Есть кое-что, что тебе нужно знать. Убери это выражение со своего лица, это ещё не конец света.~ [BD53679] */
  IF ~~ THEN GOTO 178
END

IF ~~ THEN BEGIN 178 // from: 177.0
  SAY #53680 /* ~Дело в том, что ты целуешься хуже некуда.~ [BD53680] */
  IF ~~ THEN REPLY #53681 /* ~Что? Почему ты так говоришь?~ */ GOTO 179
  IF ~~ THEN REPLY #53682 /* ~Ты хочешь меня расстроить?~ */ GOTO 179
  IF ~~ THEN REPLY #53683 /* ~Да неужели? Я мог бы сказать то же самое о тебе.~ */ GOTO 179
END

IF ~~ THEN BEGIN 179 // from: 178.0 178.1 178.2
  SAY #53684 /* ~Нет ничего, что нельзя улучшить практикой, но я осталась к тебе холодна. Все эти разговоры и жалкие попытки любовных ухаживаний были... неловкими.~ [BD53684] */
  IF ~~ THEN REPLY #53685 /* ~Я не знаю, что сказать.~ */ GOTO 180
  IF ~~ THEN REPLY #53686 /* ~Ах. Понимаю. Я стал слишком близок к тебе. Вот почему ты набрасываешься.~ */ GOTO 180
  IF ~~ THEN REPLY #53687 /* ~Ты пытаешься меня унизить, гнусная проститутка? ТЫ?~ */ GOTO 180
END

IF ~~ THEN BEGIN 180 // from: 179.0 179.1 179.2
  SAY #53688 /* ~Ха! Ну, я думаю, я также могу сказать тебе, что в последний раз, когда мы были в лагере, я выпила чашу вина с Вогильном после того, как ты заснул.~ [BD53688] */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 181 // from: 180.0
  SAY #53689 /* ~Уж он то знал, как польстить женщине, это точно. Я отблагодарила его поцелуем... или двумя... или тремя. Нам пришлось вести себя тихо, так как ты был в соседней палатке.~ [BD53689] */
  IF ~~ THEN GOTO 182
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 63
END

IF ~~ THEN BEGIN 182 // from: 181.0
  SAY #53691 /* ~Итак, теперь, когда ты знаешь правду, ты перестанешь приставать ко мне.~ [BD53691] */
  IF ~~ THEN REPLY #53692 /* ~Ты от меня так легко не избавишься, Сафана. Мы не можем всё так закончить. Я этого не допущу.~ */ GOTO 183
  IF ~~ THEN REPLY #53693 /* ~Да, я перестану приставать к тебе. Я больше никогда с тобой не заговорю.~ */ GOTO 184
  IF ~~ THEN REPLY #53694 /* ~С нами покончено, хладнокровный гарпи. Пошла прочь! Я больше никогда не хочу видеть тебя!~ */ GOTO 185
END

IF ~~ THEN BEGIN 183 // from: 182.0
  SAY #53695 /* ~Вбей это в свою тупую башку, чемпион. Всё кончено.~ [BD53695] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 184 // from: 182.1
  SAY #53696 /* ~Меня устраивает. Я уверена, что Вогильн будет моим собеседником, когда мне захочется.~ [BD53696] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 185 // from: 182.2
  SAY #53697 /* ~Не обижайся так, чемпион. Я нужна тебе прямо сейчас. Если всё ещё будешь думать так чуть позже - ты можешь вышвырнуть меня на улицу. Уже не привыкать.~ [BD53697] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance5","GLOBAL",1)
~ THEN BEGIN 186 // from:
  SAY #53698 /* ~Я должно быть очень устала. Я вообще не услышала, как ты подошёл.~ [BD53698] */
  IF ~~ THEN REPLY #53699 /* ~Мы долгое время находимся на этом задание. Я могу чем-нибудь помочь?~ */ DO ~SetGlobal("bd_SafanaRomance5","GLOBAL",2)
~ GOTO 187
  IF ~~ THEN REPLY #53700 /* ~Я не удивлён... я тоже устал. Мы можем отдохнуть, если хочешь.~ */ DO ~SetGlobal("bd_SafanaRomance5","GLOBAL",2)
~ GOTO 187
  IF ~~ THEN REPLY #53701 /* ~Отоспишься, когда умрёшь, Сафана. Ты нужна мне в лучшей форме.~ */ DO ~SetGlobal("bd_SafanaRomance5","GLOBAL",2)
~ GOTO 192
END

IF ~~ THEN BEGIN 187 // from: 186.0 186.1
  SAY #53702 /* ~Нет, нет. Я в порядке. Ничто не сокрушит меня надолго.~ [BD53702] */
  IF ~~ THEN REPLY #53703 /* ~Если есть что-то, в чём я могу быть уверен, Сафана, так это то, что независимо от того, что жизнь бросает тебя в лицо, ты выходишь победителем.~ */ GOTO 188
  IF ~~ THEN REPLY #53704 /* ~Ты одна из самых сильных людей, что я когда-либо встречал. Я знаю, что с тобой всё хорошо.~ */ GOTO 188
  IF ~~ THEN REPLY #53705 /* ~Ничто не удерживает также тебя и молчать. Может, уже пойдём?~ */ GOTO 192
END

IF ~~ THEN BEGIN 188 // from: 187.0 187.1
  SAY #53706 /* ~Это очень приятный комплимент, <CHARNAME>. Спасибо тебе. Ты тоже крепкий орешек. Наверное, поэтому ты мне нравишься.~ [BD53706] */
  IF ~~ THEN REPLY #53707 /* ~Моя жизнь была нелёгкой, это правда. Трудные времена, кажется, стоят того, когда рядом с тобой находится кто-то похожий на тебя.~ */ GOTO 189
  IF ~~ THEN REPLY #53708 /* ~Неужели мой слух меня подводит? Ты настоящая Сафана или ты была подменена очень приятным доппельгангером?~ */ GOTO 193
  IF ~~ THEN REPLY #53709 /* ~Мы хорошо работаем вместе. И хорошо сочетаемся. Иди сюда, красивая леди.~ */ GOTO 190
END

IF ~~ THEN BEGIN 189 // from: 188.0
  SAY #53710 /* ~Ты мог бы очаровывать штаны... ну, МОИ, если будешь так продолжать говорить. Иди сюда.~ [BD53710] */
  IF ~~ THEN GOTO 190
END

IF ~~ THEN BEGIN 190 // from: 188.2 189.0
  SAY #53711 /* ~Нежные поцелуи, милый. Сегодня мне не хватает что-то сладкого и нежного. Вроде этого... и этого...~ [BD53711] */
  IF ~~ THEN GOTO 191
END

IF ~~ THEN BEGIN 191 // from: 190.0
  SAY #53712 /* ~Мы должны двигаться дальше. Я хочу, чтобы ты знал... то есть, я думаю, что... забудь. Спасибо тебе.~ [BD53712] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 192 // from: 186.2 187.2
  SAY #53713 /* ~Ты - босс.~ [BD53713] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",2)
SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 193 // from: 188.1
  SAY #53714 /* ~Очень смешно. Тебе стоит выступать в Вотердипе с таким тонко отточённым чувством юмора.~ [BD53714] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_romanceactive","global",2)
SetGlobal("bd_SafanaRomance9","GLOBAL",1)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 219 218 even though they appear after this state */
~  Global("bd_SafanaRomance6","GLOBAL",1)
~ THEN BEGIN 194 // from:
  SAY #53715 /* ~Больше трудности. Больше опасности. Какое удовольствие.~ [BD53715] */
  IF ~~ THEN REPLY #53716 /* ~По крайней мере, мы столкнёмся с опасностью вместе.~ */ DO ~SetGlobal("bd_SafanaRomance6","GLOBAL",2)
~ GOTO 195
  IF ~~ THEN REPLY #53717 /* ~Я знаю, что это был трудный путь, но скоро он закончится.~ */ DO ~SetGlobal("bd_SafanaRomance6","GLOBAL",2)
~ GOTO 195
  IF ~~ THEN REPLY #53718 /* ~Победа близка, Сафана.~ */ DO ~SetGlobal("bd_SafanaRomance6","GLOBAL",2)
~ GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 194.0 194.1 194.2
  SAY #53719 /* ~И что мне должно стать лучше от этого? Боги, ты иногда такой идиот.~ [BD53719] */
  IF ~~ THEN REPLY #53720 /* ~Всё нормально. Я тоже беспокоюсь. Но я обещаю, что мы справимся.~ */ GOTO 198
  IF ~~ THEN REPLY #53721 /* ~Это всё, что нужно, чтобы вытащить наружу твои когти?~ */ GOTO 196
  IF ~~ THEN REPLY #53722 /* ~Возможно, идиот за то, что связался с тобой.~ */ GOTO 197
END

IF ~~ THEN BEGIN 196 // from: 195.1
  SAY #53723 /* ~О, ты ещё не видел моих когтей. Не поворачивайся ко мне спиной, а то...~ [BD53723] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 197 // from: 195.2
  SAY #53724 /* ~Дьявол, с этим не поспоришь. Ну же, давай сделаем это.~ [BD53724] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance22","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 198 // from: 195.0
  SAY #53725 /* ~Я не беспокоюсь, я в ужасе. Это портал в Ад! Нам не выжить.~ [BD53725] */
  IF ~~ THEN REPLY #53726 /* ~Нет, выживем. Посмотри на меня. Я обещаю, что мы выберемся оттуда живыми.~ */ DO ~SetGlobal("bd_SafanaRomance22","GLOBAL",1)
~ GOTO 200
  IF ~~ THEN REPLY #53727 /* ~Я не виню тебя в том, что ты боишься, но мы справлялись со всеми остальными опасностями, с которыми сталкивались. Мы справимся и с этой.~ */ GOTO 200
  IF ~~ THEN REPLY #53728 /* ~Я не думал, что ты так легко сдашься, Сафана. Ты меня разочаровала.~ */ GOTO 199
END

IF ~~ THEN BEGIN 199 // from: 198.2
  SAY #53729 /* ~Возможно, я разочаровала сама себя. Ну же, давай сделаем это.~ [BD53729] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance22","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from: 198.0 198.1
  SAY #53730 /* ~Извини, не стоило мне так огрызаться. Я надеюсь, что это скоро всё закончится, чтобы мы с тобой смогли...~ [BD53730] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 201 // from:
  SAY #54086 /* ~У тебя была полностью ясная голова, скальд. Ты преследовал меня в течение несколько дней, высунув язык. В конце концов я решила немного повеселиться.~ [BD54086] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 115
END

IF ~~ THEN BEGIN 202 // from:
  SAY #54091 /* ~Не переживай. Нас всех время от времени обманывают.~ [BD54091] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 116
END

IF ~~ THEN BEGIN 203 // from:
  SAY #54092 /* ~Потаскушка? Потаскушка... мне это даже нравится.~ [BD54092] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 116
END

IF ~~ THEN BEGIN 204 // from:
  SAY #54095 /* ~Неблагодарный! Не приползай к моей постели посреди ночи, когда осознаешь, какую ошибку совершаешь.~ [BD54095] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 118
END

IF ~~ THEN BEGIN 205 // from:
  SAY #51720 /* ~Очаровательно...~ [BD51720] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 6
END

IF ~~ THEN BEGIN 206 // from:
  SAY #45895 /* ~Ему на самом деле не нужна дубинка, чтобы пугать «тощих людишек».~ [BD45895] */
  IF ~~ THEN EXTERN ~BDETTIN~ 9
END

IF ~~ THEN BEGIN 207 // from:
  SAY #51817 /* ~Ты вообще ВСТРЕЧАЛА наших союзников...?~ [BD51817] */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_sdd420_barrel","myarea",0)
~ THEN EXTERN ~BDBWOOSH~ 0
END

IF ~~ THEN BEGIN 208 // from:
  SAY #50304 /* ~Ты не убежал. Многие здравомыслящие сделали бы так.~ [BD50304] */
  IF ~~ THEN EXTERN ~BDHALAT~ 2
END

IF ~~ THEN BEGIN 209 // from:
  SAY #50313 /* ~После всего, что мы пережили, ты просто говоришь существу - иди? Нет, нет, нет. Она у нас в долгу, и долги нужно возвращать.~ [BD50313] */
  IF ~~ THEN EXTERN ~BDHALAT~ 17
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN EXTERN ~BDJAHEIJ~ 86
END

IF ~~ THEN BEGIN 210 // from:
  SAY #56657 /* ~«Там». Боги помогите нам всем. Или, если не всем, то, по крайней мере, мне.~ [BD56657] */
  IF ~~ THEN UNSOLVED_JOURNAL #59562 /* ~Зов Дикого Мага

Я должен найти портал в План Фуги.

Я должен найти План Фуги, чтобы дух дикого мага Адоя перестал отвлекать Ниру. Нира чувствует, что «гора» Непенф очень близко, где-то в этих пещерах.~ */ EXIT
END

IF ~~ THEN BEGIN 211 // from:
  SAY #49015 /* ~Не обязательно так усердно льстить ему, <CHARNAME>.~ [BD49015] */
  IF ~~ THEN EXTERN ~BDDENELD~ 24
END

IF ~~ THEN BEGIN 212 // from:
  SAY #49021 /* ~Осторожно, герой. Тебе стоит отвечать на вопросы, а не задавать их.~ [BD49021] */
  IF ~~ THEN EXTERN ~BDDENELD~ 26
END

IF ~~ THEN BEGIN 213 // from:
  SAY #49122 /* ~Не все могут проводить каждый миг бодрствования в мыслях о сражениях. У некоторых из нас более разнообразные вкусы.~ [BD49122] */
  IF ~~ THEN EXTERN ~BDZARE~ 4
END

IF ~~ THEN BEGIN 214 // from:
  SAY #58812 /* ~Эх. Я не вижу обращения ко мне.~ [BD58812] */
  IF ~~ THEN EXTERN ~BDZARE~ 3
END

IF ~~ THEN BEGIN 215 // from:
  SAY #52287 /* ~Я сразу вижу, когда кто-то пытается навесить лапши на уши, скальд. И это как раз сейчас происходит.~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 162
END

IF ~~ THEN BEGIN 216 // from:
  SAY #58797 /* ~Мужчины. Вы никогда не слушаете.~ [BD58797] */
  IF ~~ THEN EXTERN ~BDDENELD~ 42
END

IF ~~ THEN BEGIN 217 // from:
  SAY #47957 /* ~Если ты не возражаешь, я думаю, что смогу научить тебя некоторым тайным приёмам. Ты правильно мыслишь, но ты недостаточно глубоко воспринимаешь это.~ [BD47957] */
  IF ~~ THEN EXTERN ~BDDANINE~ 4
END

IF WEIGHT #0 ~  AreaCheck("BD3000")
Global("BD_DANINE_INTRO","BD3000",2)
Global("BD_TRAINED_DANINE","BD3000",0)
~ THEN BEGIN 218 // from:
  SAY #47959 /* ~Вот и всё. Оставь честь дворянам. Сражайся, чтобы победить.~ [BD47959] */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_danine_skill","global",2)
~ EXTERN ~BDDANINE~ 5
END

IF WEIGHT #1 ~  AreaCheck("BD3000")
Global("BD_THE_TRAITOR","BD3000",0)
GlobalLT("bd_plot","global",350)
~ THEN BEGIN 219 // from:
  SAY #48437 /* ~<CHARNAME>. При обычных обстоятельствах я бы никогда не сказала этого, но... мне может понадобиться помощь.~ [BD48437] */
  IF ~~ THEN REPLY #48438 /* ~Что случилось, Сафана?~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 221
  IF ~~ THEN REPLY #48439 /* ~Из твоих уст, это довольно удивительное признание.~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 220
  IF ~~ THEN REPLY #48440 /* ~Мне-то, что с этого?~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 221
END

IF ~~ THEN BEGIN 220 // from: 219.1
  SAY #48441 /* ~Это остроумие, которое делает меня такой счастливой во-время путешествия с тобой.~ [BD48441] */
  IF ~~ THEN GOTO 221
END

IF ~~ THEN BEGIN 221 // from: 219.0 219.2 220.0
  SAY #48449 /* ~За последние несколько дней я, эх, окунула свои пальцы в несколько карманов. У одного оказался мешочек с барахлом и эта записная книжка. Она содержит сведения о обороне лагеря, имена командиров и фрагменты разговора.~ [BD48449] */
  IF ~~ THEN GOTO 222
END

IF ~~ THEN BEGIN 222 // from: 221.0
  SAY #48458 /* ~Только шпион мог бы оставить такие заметки. Среди нас есть предатель.~ [BD48458] */
  IF ~~ THEN REPLY #48459 /* ~У кого ты стащила эту записную книжку?~ */ GOTO 223
  IF ~~ THEN REPLY #48460 /* ~Мм-хммм... кто предатель...?~ */ GOTO 223
  IF ~~ THEN REPLY #48461 /* ~Командиры должны знать об этом.~ */ GOTO 224
END

IF ~~ THEN BEGIN 223 // from: 222.0 222.1
  SAY #48462 /* ~В этом и проблема. Пока я была занята делом, я не обращала внимания на лица. Она может быть чей угодно.~ [BD48462] */
  IF ~~ THEN REPLY #48463 /* ~Какие предметы были в мешочке?~ */ GOTO 226
  IF ~~ THEN REPLY #48464 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 232
  IF ~~ THEN REPLY #48465 /* ~Мы должны сообщить об этом командирам.~ */ GOTO 224
END

IF ~~ THEN BEGIN 224 // from: 222.2 223.2
  SAY #48466 /* ~Чтобы надеть на меня кандалы? Я так НЕ думаю.~ [BD48466] */
  IF ~~ THEN REPLY #48467 /* ~Ладно, давай продолжим. Какие вещи были в мешочке?~ */ GOTO 226
  IF ~~ THEN REPLY #48468 /* ~Проклятие, ты раскрыла мой хитрый план.~ */ GOTO 225
  IF ~~ THEN REPLY #48469 /* ~Ладно, давай продолжим. Какие вещи были в мешочке?~ */ GOTO 226
  IF ~~ THEN REPLY #48470 /* ~Забудь, что я сказал. Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 232
END

IF ~~ THEN BEGIN 225 // from: 224.1
  SAY #48474 /* ~Продолжай шутить. Вряд ли предатель сможет подорвать все наши усилия, пока мы болтаем. Ой, постой, именно это он и делает.~ [BD48474] */
  IF ~~ THEN REPLY #48475 /* ~Намёк ясен. Что ещё было в мешочке с записной книжкой?~ */ GOTO 226
  IF ~~ THEN REPLY #48476 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 232
END

IF ~~ THEN BEGIN 226 // from: 223.0 224.0 224.2 225.0 227.0 229.0 231.0 232.0
  SAY #48477 /* ~Там была записная книжка, конечно. Зелье, свеча и этот лист бумаги, покрытый какими-то рунами.~ [BD48477] */
  IF ~~ THEN REPLY #48481 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 232
  IF ~~ THEN REPLY #48478 /* ~Что за зелье?~ */ GOTO 227
  IF ~~ THEN REPLY #48479 /* ~Опиши мне эту свечу.~ */ GOTO 228
  IF ~~ THEN REPLY #48480 /* ~Руны?~ */ GOTO 230
  IF ~~ THEN REPLY #70431 /* ~Это вся информация, которая мне нужна. Давайте поспрашиваем вокруг и попытаемся выяснить личность предателя.~ */ GOTO 233
END

IF ~~ THEN BEGIN 227 // from: 226.1
  SAY #48483 /* ~Я похожа на алхимика? Это может быть лечебное зелье, просто в странном флаконе. Может, предатель купил его в лагере.~ [BD48483] */
  IF ~~ THEN REPLY #48484 /* ~Ещё раз скажи мне, что было в мешочке.~ */ GOTO 226
  IF ~~ THEN REPLY #48485 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 232
  IF ~~ THEN REPLY #70431 /* ~Это вся информация, которая мне нужна. Давайте поспрашиваем вокруг и попытаемся выяснить личность предателя.~ */ GOTO 233
END

IF ~~ THEN BEGIN 228 // from: 226.2
  SAY #48487 /* ~Это тебе не просто сальная палочка. Золотой лист приклеплён сбоку, и он довольно тяжёлый.~ [BD48487] */
  IF ~~ THEN GOTO 229
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 216
END

IF ~~ THEN BEGIN 229 // from: 228.0
  SAY #48494 /* ~Больше ничего в ней особенного. Может быть, священник мог бы рассказать нам больше.~ [BD48494] */
  IF ~~ THEN REPLY #48495 /* ~Ещё раз скажи мне, что было в мешочке.~ */ GOTO 226
  IF ~~ THEN REPLY #48496 /* ~Ты помнишь что-нибудь о тех, кого ты ограбила? Хоть что-нибудь?~ */ GOTO 232
  IF ~~ THEN REPLY #70431 /* ~Это вся информация, которая мне нужна. Давайте поспрашиваем вокруг и попытаемся выяснить личность предателя.~ */ GOTO 233
END

IF ~~ THEN BEGIN 230 // from: 226.3
  SAY #48498 /* ~Похоже на то, что страница была вырвана из книги. Я НЕ могу разобраться в рунах.~ [BD48498] */
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48499 /* ~Значит, никаких следов книги, откуда она могла появиться?~ */ EXTERN ~BDKHALIJ~ 89
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48499 /* ~Значит, никаких следов книги, откуда она могла появиться?~ */ GOTO 231
  IF ~  OR(2)
Class(Player1,FIGHTER_ALL)
CheckStatGT(Player1,15,INT)
~ THEN REPLY #48500 /* ~Для меня это выглядит как военный кодекс. Может быть, один из высокопоставленных офицеров в лагере знает что-то об этом.~ */ GOTO 231
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48501 /* ~По-моему похоже на белиберду. Ты больше ничего не знаешь об этой странице?~ */ EXTERN ~BDKHALIJ~ 89
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48501 /* ~По-моему похоже на белиберду. Ты больше ничего не знаешь об этой странице?~ */ GOTO 231
END

IF ~~ THEN BEGIN 231 // from: 230.1 230.2 230.4
  SAY #48503 /* ~Всё, что я знаю, это то, что она появилась из чьего-то кармана.~ [BD48503] */
  IF ~~ THEN REPLY #48504 /* ~Ещё раз пройдись, что было в мешочке, Сафана.~ */ GOTO 226
  IF ~~ THEN REPLY #48505 /* ~Ты ничего не хочешь мне рассказать о тех, кого ограбила, Сафана?~ */ GOTO 232
  IF ~~ THEN REPLY #70431 /* ~Это вся информация, которая мне нужна. Давайте поспрашиваем вокруг и попытаемся выяснить личность предателя.~ */ GOTO 233
END

IF ~~ THEN BEGIN 232 // from: 223.1 224.3 225.1 226.0 227.1 229.1 231.1
  SAY #48507 /* ~«Ограбила» - это сильно сказано. Предпочитаю рассматривать это, как облегчение физической нагрузки друзей. Что касается вопроса, то они все были солдатами. Мне так кажется.~ [BD48507] */
  IF ~~ THEN REPLY #48509 /* ~Что именно было в этом мешочке?~ */ GOTO 226
  IF ~~ THEN REPLY #70431 /* ~Это вся информация, которая мне нужна. Давайте поспрашиваем вокруг и попытаемся выяснить личность предателя.~ */ GOTO 233
END

IF ~~ THEN BEGIN 233 // from: 226.4 227.2 229.2 231.2 232.1
  SAY #48515 /* ~Не подведи меня.~ [BD48515] */
  IF ~~ THEN DO ~SetGlobal("SDD303","GLOBAL",1)
SetGlobal("SDD303_PAPER","GLOBAL",1)
SetGlobal("SDD303_BOTTLE","GLOBAL",1)
SetGlobal("SDD303_CANDLE","GLOBAL",1)
AddJournalEntry(58633,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 234 // from:
  SAY #50881 /* ~Гильдия будет давить на солдат делать то, что они приказывают и проучит тех, кто не согласится. Не редкая практика.~ [BD50881] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 51
END

IF ~~ THEN BEGIN 235 // from:
  SAY #51026 /* ~Если только тебя волнует, чтобы остаться в живых. В этом случае, ВСЁ дело в том, как ты сражаешься.~ [BD51026] */
  IF ~~ THEN EXTERN ~BDHALASA~ 27
END

IF WEIGHT #10 ~  Global("bd_safana_reputation_warning","GLOBAL",1)
~ THEN BEGIN 236 // from:
  SAY #60556 /* ~Пожалуй, не таким способом я люблю привлекать внимание.~ [BD60556] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #60557 /* ~Мне жаль слышать это.~ */ DO ~SetGlobal("bd_safana_reputation_warning","GLOBAL",2)
~ GOTO 237
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #60557 /* ~Мне жаль слышать это.~ */ DO ~SetGlobal("bd_safana_reputation_warning","GLOBAL",2)
~ GOTO 238
  IF ~~ THEN REPLY #60558 /* ~Мне казалось, ты всегда любил внимание, как плохое, так и хорошее.~ */ DO ~SetGlobal("bd_safana_reputation_warning","GLOBAL",2)
~ GOTO 239
  IF ~~ THEN REPLY #60559 /* ~Серьёзно? Ты всегда казался мне человеком, которому нравится быть плохим.~ */ DO ~SetGlobal("bd_safana_reputation_warning","GLOBAL",2)
~ GOTO 240
  IF ~~ THEN REPLY #60561 /* ~Найди того, кого это волнует, и расскажи ему об этом.~ */ DO ~SetGlobal("bd_safana_reputation_warning","GLOBAL",2)
~ GOTO 241
END

IF ~~ THEN BEGIN 237 // from: 236.0
  SAY #60562 /* ~Так СДЕЛАЙ же что-нибудь с этим. Мне нравится ходить по краю, но не настолько, чтобы оказаться за решёткой у Пламенного Кулака. Возьми себя в руки или я найду другого компаньона.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 238 // from: 236.1
  SAY #60563 /* ~Ты говоришь определённые слова, но что ты сделаешь, чтобы последовать им? Скорее всего, ничего. Если ты продолжишь порочить моё имя, предупреждаю тебя, я не стану этого терпеть.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 239 // from: 236.2
  SAY #60564 /* ~Это ложь. В окружении своих компаньонов я должен выступать в более выгодном свете, как алмаз, который сияет ещё ярче в золотой оправе. Но взяв тебя в отряд я, наверное, совершил ошибку. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 240 // from: 236.3
  SAY #60565 /* ~Мне нравится быть плохим, но совсем не нравится, когда моё имя порочат. Я думал, ты понял меня, но теперь я уже начинаю в этом сомневаться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 241 // from: 236.4
  SAY #60566 /* ~А! Твой язык острее кинжала, а в твоих словах больше яда, чем в укусе змеи. Советую тебе быть со мной повежливее, да и со всеми остальными, а то я покину тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 242 // from:
  SAY #61024 /* ~А теперь? Посмотрим, как долго это продлится.~ [BD61024] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 195
END

IF ~~ THEN BEGIN 243 // from:
  SAY #61030 /* ~Хорошооо...~ [BD61030] */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_SAFANA_COMMENTS","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 244 // from:
  SAY #61141 /* ~Найти кошку. Понятно.~ [BD61141] */
  IF ~~ THEN EXTERN ~BDBYZON~ 6
END

IF ~~ THEN BEGIN 245 // from:
  SAY #61150 /* ~Такой умный человек, как вы, офицер, наверняка, что-то видели. Или может быть, это вы тот самый наёмник, который наживается на беззащитности этих людей?~ [BD61150] */
  IF ~~ THEN EXTERN ~BDRIGGS~ 15
END

IF ~~ THEN BEGIN 246 // from:
  SAY #63648 /* ~Тебе стоит знать, что герой Врат Балдура не говорит за всех нас.~ [BD63648] */
  IF ~~ THEN EXTERN ~BDDEEP~ 11
END

IF ~~ THEN BEGIN 247 // from:
  SAY #63886 /* ~Да? Неужели у нас нет занятия получше, чем шататься под землёй в поисках мёртвого карлика?~ [BD63886] */
  IF ~~ THEN EXTERN ~BDDEEP~ 31
END

IF ~~ THEN BEGIN 248 // from:
  SAY #63827 /* ~Ведьма из Рашемена права. Пусть сначала заплатит, прежде чем отдавать амулеты.~ [BD63827] */
  IF ~~ THEN EXTERN ~BDCOLDH~ 24
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 143
END

IF ~~ THEN BEGIN 249 // from:
  SAY #65836 /* ~Псих?~ */
  IF ~~ THEN EXTERN ~BDMINSC~ 66
END
