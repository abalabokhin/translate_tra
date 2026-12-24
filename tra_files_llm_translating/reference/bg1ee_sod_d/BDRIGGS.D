// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRIGGS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRIGGS~

IF ~  GlobalLT("BD_SHAKEDOWN_RIGGS","BD0050",3)
~ THEN BEGIN 0 // from:
  SAY #61108 /* ~Ты на что смотришь, а? ~ */
  IF ~~ THEN REPLY #61109 /* ~У вас всё в порядке? ~ */ GOTO 1
  IF ~~ THEN REPLY #61110 /* ~Я вполне уверен<PRO_HIMHER>, что смотрю на того, кто мне не нравится. Что здесь происходит? ~ */ GOTO 1
  IF ~~ THEN REPLY #61111 /* ~На того, кому будет дорого стоить его поведение, если он не исправится в скором времени. В очень скором. Похоже, тебя огорчает этот господин. Почему? ~ */ GOTO 1
  IF ~~ THEN REPLY #61112 /* ~На того, кому лучше просто уйти. Сейчас же. ~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #61117 /* ~Не стоит беспокоиться, правда, Байзон?~ [BD61117] */
  IF ~~ THEN EXTERN ~BDBYZON~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #61119 /* ~Верно. Я помогаю ему искать кошку. Увидимся, когда у тебя что-то появится, то есть, когда я найду твою кошку, Байзон. Это случится очень-очень скоро.~ [BD61119] */
  IF ~  CheckStatLT(Player1,9,WIS)
~ THEN DO ~SetGlobal("BD_MOVE_TO_THRONE","BD0050",1)
SetGlobal("BD_SHAKEDOWN_RIGGS","BD0050",3)
~ UNSOLVED_JOURNAL #61654 /* ~Вымогательство в трущобах

Мне надо поговорить с этим Байзоном о его проблемах.

В трущобах, которые возникли вокруг бывшего здания Железного Трона, я столкнулся с наёмником Пламенного Кулака, разговаривающим с беженцем, который потерял свою кошку в хаосе, заполнившим Врата Балдура после того, как Каэлар начала свой Освободительный поход.~ */ EXIT
  IF ~  CheckStatGT(Player1,8,WIS)
OR(2)
Alignment(Player1,MASK_GENEUTRAL)
Alignment(Player1,MASK_GOOD)
~ THEN DO ~SetGlobal("BD_MOVE_TO_THRONE","BD0050",1)
SetGlobal("BD_SHAKEDOWN_RIGGS","BD0050",3)
~ UNSOLVED_JOURNAL #61655 /* ~Вымогательство в трущобах

Мне надо поговорить с этим Байзоном о его проблемах.

В трущобах, которые возникли вокруг бывшего здания Железного Трона я столкнулся с наёмником Пламенного Кулака, разговаривающим с беженцем, который утверждал, что потерял свою кошку в хаосе, заполнившем Врата Балдура после того, как Каэлар начала свой Освободительный поход. Он явно лгал - здесь происходит что-то другое. Хотя выяснить, что именно, может оказаться трудным.~ */ EXIT
  IF ~  CheckStatGT(Player1,8,WIS)
Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("BD_MOVE_TO_THRONE","BD0050",1)
SetGlobal("BD_SHAKEDOWN_RIGGS","BD0050",3)
~ UNSOLVED_JOURNAL #61656 /* ~Вымогательство в трущобах

Я могу поговорить с Байзоном о его проблемах, если захочу.

В трущобах, которые возникли вокруг бывшего здания Железного Трона я столкнулся с наемником Пламенного Кулака, разговаривающим с беженцем, который утверждал, что потерял свою кошку в хаосе, заполнившем Врата Балдура после того, как Каэлар начала свой Освободительный поход. Он явно лгал про кошку, но меня мало интересуют чужие проблемы. Мне хватает своих.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #61120 /* ~Конечно, нет проблем, я ухожу. Но я вернусь, Байзон, вернусь очень скоро.~ [BD61120] */
  IF ~~ THEN DO ~AddJournalEntry(61654,QUEST)
~ EXTERN ~BDBYZON~ 2
  IF ~  CheckStatGT(Player1,8,WIS)
~ THEN DO ~AddJournalEntry(61655,QUEST)
~ EXTERN ~BDBYZON~ 2
  IF ~  CheckStatGT(Player1,8,WIS)
Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(61656,QUEST)
~ EXTERN ~BDBYZON~ 2
END

IF ~  Global("BD_SHAKEDOWN_RIGGS","BD0050",3)
~ THEN BEGIN 4 // from:
  SAY #61190 /* ~О боги, похоже, вы никогда не угомонитесь. Что вам теперь нужно?~ [BD61190] */
  IF ~~ THEN REPLY #61191 /* ~Это здание Железного Трона? ~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61192 /* ~Да сущие пустяки. И уж, конечно, ничего такого, что могло бы спровоцировать подобный язвительный тон. ~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61192 /* ~Да сущие пустяки. И уж, конечно, ничего такого, что могло бы спровоцировать подобный язвительный тон. ~ */ GOTO 7
  IF ~  OR(4)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Kit(Player1,BARBARIAN)
~ THEN REPLY #61193 /* ~Не говори со мной таким тоном, наёмник. ~ */ GOTO 8
  IF ~  !Class(Player1,FIGHTER_ALL)
!Class(Player1,RANGER_ALL)
!Class(Player1,PALADIN_ALL)
!Kit(Player1,BARBARIAN)
~ THEN REPLY #61193 /* ~Не говори со мной таким тоном, наёмник. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #61194 /* ~Это БЫЛО зданием Железного Трона, а теперь здесь живёт никчёмный сброд, заполонивший город. ~ */
  IF ~~ THEN REPLY #61195 /* ~Попытайся встать на их место, друг. Не делай поспешных выводов. ~ */ GOTO 6
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #61196 /* ~В отличие от сброда, заполонившего город? ~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #61196 /* ~В отличие от сброда, заполонившего город? ~ */ GOTO 9
  IF ~~ THEN REPLY #61197 /* ~Нельзя сказать, что они абсолютно бесполезны. Слабые всегда нуждаются в сильных, а мудрые сильные личности могут извлечь из этого знатную выгоду. ~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #61198 /* ~Да у половины из них даже своего места нет. Совет Четверых вообще не должен был пускать их сюда. Они разрушат город, помяни моё слово.~ [BD61198] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2 4.4
  SAY #61199 /* ~Я служу Пламенному Кулаку и буду говорить таким тоном, каким захочу. Ступай своей дорогой, пока я не потерял терпение.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1 4.3 5.1
  SAY #61200 /* ~Прошу прощения, милорд. Я сказал, не подумав. Последнее время приходится не сладко.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #61201 /* ~Лучше прояви уважение, приятель. Я служу Пламенному Кулаку. Ступай своей дорогой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3
  SAY #61202 /* ~Да, думаю, ты прав. Хорошего дня. ~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SPOKE_TO_RIGGS","BD0050",1)
~ THEN BEGIN 11 // from:
  SAY #61189 /* ~Просто оставь меня. Для одного дня мне хватило общения с тобой. Даже более чем.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SHAKEDOWN_RIGGS","BD0050",4)
~ THEN BEGIN 12 // from:
  SAY #61144 /* ~И чего ты теперь хочешь?~ [BD61144] */
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61145 /* ~Ты воровал у людей, которых должен был защищать. Ты за это ответишь. ~ */ GOTO 13
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61145 /* ~Ты воровал у людей, которых должен был защищать. Ты за это ответишь. ~ */ GOTO 15
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61145 /* ~Ты воровал у людей, которых должен был защищать. Ты за это ответишь. ~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #61146 /* ~Давай поговорим о коррумпированных офицерах Пламенного Кулака, которые должны были следить за этими беженцами.~ */ EXTERN ~BDMINSCJ~ 134
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #61146 /* ~Давай поговорим о коррумпированных офицерах Пламенного Кулака, которые должны были следить за этими беженцами.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #61147 /* ~Я слышал<PRO_HIMHER>, что какой-то офицер Пламенного Кулака набивает свои карманы золотом беженцев. Ты об этом что-нибудь знаешь?~ */ EXTERN ~BDSAFANJ~ 245
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #61147 /* ~Я слышал<PRO_HIMHER>, что какой-то офицер Пламенного Кулака набивает свои карманы золотом беженцев. Ты об этом что-нибудь знаешь?~ */ GOTO 15
  IF ~~ THEN REPLY #61148 /* ~Ты ничего мне не сделаешь, ничтожество. ~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.7
  SAY #61151 /* ~Лучше бы ты проявил уважение, приятель. Я служу Пламенному Кулаку. Убирайся отсюда, пока я не потерял терпение.~ [BD61151] */
  IF ~~ THEN EXIT
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN EXTERN ~BDSCHAEL~ 275
END

IF ~~ THEN BEGIN 14 // from:
  SAY #61153 /* ~Прошу прощения, капитан. Но вы же знаете, каково это - быть здесь. ~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.1 12.4 12.6 14.0
  SAY #61154 /* ~Мы из кожи вон лезли, чтобы защитить этих выродков. И что с того, что я беру за это небольшой бонус? Я заработал эти деньги.~ [BD61154] */
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61155 /* ~Ты мне противен, Риггс. Дай мне, что ты взял у этих людей, и я отпущу тебя. Не сделаешь этого, и у тебя будут проблемы. Со мной.~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #61155 /* ~Ты мне противен, Риггс. Дай мне, что ты взял у этих людей, и я отпущу тебя. Не сделаешь этого, и у тебя будут проблемы. Со мной.~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #61155 /* ~Ты мне противен, Риггс. Дай мне, что ты взял у этих людей, и я отпущу тебя. Не сделаешь этого, и у тебя будут проблемы. Со мной.~ */ GOTO 23
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #61156 /* ~Высшая сила видит тебя и все твои грехи. Ещё не поздно измениться. Верни то, что ты украл. Преклонись перед теми, кого ты обидел. Покайся пред ликом божьим, или заплати за всё!~ */ GOTO 22
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #61156 /* ~Высшая сила видит тебя и все твои грехи. Ещё не поздно измениться. Верни то, что ты украл. Преклонись перед теми, кого ты обидел. Покайся пред ликом божьим, или заплати за всё!~ */ GOTO 17
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #61157 /* ~Вокруг тебя творятся благие дела, Риггс. Проблема в том, что за ними стоишь НЕ ТЫ. ~ */ GOTO 17
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61158 /* ~Я восхищаюсь твоим энтузиазмом, друг. Действительно восхищаюсь. Ты вдохновил меня последовать твоему примеру. Давай свой кошелёк. ~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #61158 /* ~Я восхищаюсь твоим энтузиазмом, друг. Действительно восхищаюсь. Ты вдохновил меня последовать твоему примеру. Давай свой кошелёк. ~ */ GOTO 20
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #61158 /* ~Я восхищаюсь твоим энтузиазмом, друг. Действительно восхищаюсь. Ты вдохновил меня последовать твоему примеру. Давай свой кошелёк. ~ */ GOTO 24
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61159 /* ~По твоей логике я заработаю то, что заберу у тебя. Что лучше для тебя: быть мёртвым глупцом или живым мудрецом?~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
OR(3)
CheckStatGT(Player1,16,STR)
Kit(Player1,Blackguard)
Kit(Player1,BARBARIAN)
~ THEN REPLY #61159 /* ~По твоей логике я заработаю то, что заберу у тебя. Что лучше для тебя: быть мёртвым глупцом или живым мудрецом?~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,17,STR)
!Kit(Player1,Blackguard)
!Kit(Player1,BARBARIAN)
~ THEN REPLY #61159 /* ~По твоей логике я заработаю то, что заберу у тебя. Что лучше для тебя: быть мёртвым глупцом или живым мудрецом?~ */ GOTO 24
END

IF ~~ THEN BEGIN 16 // from: 12.2
  SAY #61160 /* ~Чтобы заправлять всеми делами в городе, Кулаку нужен каждый трудоспособный мужчина. И даже если бы я брал себе небольшой бонус, герцог Эльтан не смог бы позволить себе уволить верного бойца с пятнадцатилетней выслугой.~ [BD61160] */
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #61161 /* ~Такие негодяи, как ты, не приносят пользы Пламенному Кулаку. Верни то, что украл, или заплати за это. ~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #61161 /* ~Такие негодяи, как ты, не приносят пользы Пламенному Кулаку. Верни то, что украл, или заплати за это. ~ */ GOTO 24
  IF ~  CheckStatGT(Player1,9,STR)
~ THEN REPLY #61162 /* ~Может ты и прав, но, к несчастью для тебя, герцога Эльтана здесь нет. ~ */ GOTO 17
  IF ~  CheckStatLT(Player1,10,STR)
~ THEN REPLY #61162 /* ~Может ты и прав, но, к несчастью для тебя, герцога Эльтана здесь нет. ~ */ GOTO 24
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #61163 /* ~Но он может позволить себе уволить цыплёнка. ~ */ GOTO 17
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #61164 /* ~Я знаю герцога Эльтана, и, поверь мне, он с лёгкостью сможет уволить труп. Неужто плоды твоих преступлений стоят смерти?~ */ GOTO 19
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #61164 /* ~Я знаю герцога Эльтана, и, поверь мне, он с лёгкостью сможет уволить труп. Неужто плоды твоих преступлений стоят смерти?~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 15.4 15.5 16.2 16.4
  SAY #61165 /* ~Что, чёрт возьми, это значит? ~ */
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61166 /* ~Это значит, что у тебя есть выбор. Верни то, что украл, или заплати за это. ~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #61166 /* ~Это значит, что у тебя есть выбор. Верни то, что украл, или заплати за это. ~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #61166 /* ~Это значит, что у тебя есть выбор. Верни то, что украл, или заплати за это. ~ */ GOTO 24
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61167 /* ~Дай мне то, что ты украл у этих людей, и никто никогда не узнает о том, что ты сделал. ~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #61167 /* ~Дай мне то, что ты украл у этих людей, и никто никогда не узнает о том, что ты сделал. ~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #61167 /* ~Дай мне то, что ты украл у этих людей, и никто никогда не узнает о том, что ты сделал. ~ */ GOTO 24
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #61168 /* ~Черти будут ждать тебя в аду, грешник! Покайся, иначе остаток жизни ты проведёшь в бесконечных невообразимых страданиях! Сколько стоит твоя жизнь?~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #61168 /* ~Черти будут ждать тебя в аду, грешник! Покайся, иначе остаток жизни ты проведёшь в бесконечных невообразимых страданиях! Сколько стоит твоя жизнь?~ */ GOTO 22
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #61168 /* ~Черти будут ждать тебя в аду, грешник! Покайся, иначе остаток жизни ты проведёшь в бесконечных невообразимых страданиях! Сколько стоит твоя жизнь?~ */ GOTO 21
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
Class(Player1,THIEF_ALL)
~ THEN REPLY #61169 /* ~Это значит, что теперь этой территорией заправляют Пять Пальцев. Давай сюда кошелёк и делай свою работу, будь хорошим мальчиком, ясно?~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
Class(Player1,THIEF_ALL)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #61169 /* ~Это значит, что теперь этой территорией заправляют Пять Пальцев. Давай сюда кошелёк и делай свою работу, будь хорошим мальчиком, ясно?~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
Class(Player1,THIEF_ALL)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #61169 /* ~Это значит, что теперь этой территорией заправляют Пять Пальцев. Давай сюда кошелёк и делай свою работу, будь хорошим мальчиком, ясно?~ */ GOTO 20
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
Class(Player1,MAGE_ALL)
~ THEN REPLY #61170 /* ~Это значит, что ты должен вернуть то, что украл, или провести остаток жизни в теле цыплёнка. Учитывая, что люди голодают, не думаю, что твоя жизнь будет очень долгой. ~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
Class(Player1,MAGE_ALL)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61170 /* ~Это значит, что ты должен вернуть то, что украл, или провести остаток жизни в теле цыплёнка. Учитывая, что люди голодают, не думаю, что твоя жизнь будет очень долгой. ~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
Class(Player1,MAGE_ALL)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61170 /* ~Это значит, что ты должен вернуть то, что украл, или провести остаток жизни в теле цыплёнка. Учитывая, что люди голодают, не думаю, что твоя жизнь будет очень долгой. ~ */ GOTO 20
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61171 /* ~Есть вопросы, на которые вы на самом деле не хотите получить ответ, офицер Риггс.~ */ GOTO 18
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatGT(Player1,16,CHR)
~ THEN REPLY #61171 /* ~Есть вопросы, на которые вы на самом деле не хотите получить ответ, офицер Риггс.~ */ GOTO 19
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
CheckStatLT(Player1,17,CHR)
~ THEN REPLY #61171 /* ~Есть вопросы, на которые вы на самом деле не хотите получить ответ, офицер Риггс.~ */ GOTO 24
END

IF ~~ THEN BEGIN 18 // from: 15.0 15.6 15.9 17.0 17.3 17.6 17.9 17.12 17.15
  SAY #61172 /* ~Вы не можете так со мной поступить! Я служу Пламенному Кулаку!~ [BD61178] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 276
END

IF ~~ THEN BEGIN 19 // from: 15.1 15.10 16.0 16.5 17.1 17.4 17.10 17.13 17.16 20.1 20.2 20.4
  SAY #61174 /* ~Дьявол... Вот, вот всё, что я у них украл. Возьмите. Только не трогайте меня. У меня семья: жена и две дочки. Мне нужно заботиться о них .~ */
  IF ~~ THEN REPLY #61175 /* ~И о беженцах тебе также нужно заботиться. Не подведи их второй раз.~ */ DO ~GivePartyGold(150)
SetGlobal("BD_RIGGS_CASH","BD0050",1)
~ GOTO 26
  IF ~~ THEN REPLY #61176 /* ~Позаботься о них, Риггс. И о себе тоже - я не хочу делать этого снова, ясно?~ */ DO ~GivePartyGold(150)
SetGlobal("BD_RIGGS_CASH","BD0050",1)
~ GOTO 26
  IF ~~ THEN REPLY #61177 /* ~Хорошего дня, офицер. ~ */ DO ~GivePartyGold(150)
SetGlobal("BD_RIGGS_CASH","BD0050",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 20 // from: 15.7 17.11 17.14
  SAY #61178 /* ~Вы не можете так со мной поступить! Я служу Пламенному Кулаку!~ [BD61178] */
  IF ~~ THEN REPLY #61179 /* ~И ты ещё смеешь так говорить после того, что сделал? Ты служишь своей собственной алчности, и я не стану этого поощрять. ~ */ GOTO 24
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #61180 /* ~Подумай хорошенько, Риггс. Ты ведь знаешь, что сейчас творится во Вратах Балдура. Никто даже не заметит твоего исчезновения...~ */ GOTO 19
  IF ~  CheckStatGT(Player1,12,STR)
~ THEN REPLY #61181 /* ~Я не могу так с тобой поступить, и все же поступаю. Давай-ка сюда деньги. ~ */ GOTO 19
  IF ~  CheckStatLT(Player1,13,STR)
~ THEN REPLY #61181 /* ~Я не могу так с тобой поступить, и все же поступаю. Давай-ка сюда деньги. ~ */ GOTO 24
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #61182 /* ~Да, не могу. А насколько вы цените свою жизнь, офицер Риггс?~ */ GOTO 19
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #61182 /* ~Да, не могу. А насколько вы цените свою жизнь, офицер Риггс?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 16.6 17.8 20.5
  SAY #61183 /* ~Настолько, что готов драться за неё! ~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
ChangeSpecifics(Myself,NORMAL)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 15.3 17.7
  SAY #61184 /* ~Довольно! Ты победил. Вот, вот всё, что я украл у этих вшивых попрошаек. Делай с этим, что захочешь, только избавь меня от своего божества. У меня и без божественного вмешательства в жизни хватает проблем...~ */
  IF ~~ THEN DO ~GivePartyGold(150)
SetGlobal("BD_RIGGS_CASH","BD0050",1)
SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61658 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

Я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
  IF ~  Global("BD_CORWIN_RIGGS_ASSISTANCE","BD0050",1)
~ THEN DO ~GivePartyGold(150)
SetGlobal("BD_RIGGS_CASH","BD0050",1)
SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61659 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

С помощью капитана Корвин я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 15.2
  SAY #61185 /* ~Тогда, похоже, у нас проблема. Но не думаю, что её решение займёт много времени! ~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
ChangeSpecifics(Myself,NORMAL)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 15.8 15.11 16.1 16.3 17.2 17.5 17.17 20.0 20.3
  SAY #61186 /* ~Я упорно работал, чтобы получить то, что я имею. Хочешь забрать это? Попробуй отними! ~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
ChangeSpecifics(Myself,NORMAL)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 19.2
  SAY #61187 /* ~Да, верно. Сейчас шансов уже не так много... ~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61658 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

Я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
  IF ~  Global("BD_CORWIN_RIGGS_ASSISTANCE","BD0050",1)
~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61659 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

С помощью капитана Корвин я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 19.0 19.1
  SAY #61188 /* ~Да, да. Я понял. Теперь я на праведном пути, <PRO_SIRMAAM>. Ты помог мне в этом, клянусь. А теперь просто оставь меня в покое, ладно?~ [BD61188] */
  IF ~~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61658 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

Я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
  IF ~  Global("BD_CORWIN_RIGGS_ASSISTANCE","BD0050",1)
~ THEN DO ~SetGlobal("BD_SPOKE_TO_RIGGS","BD0050",1)
~ UNSOLVED_JOURNAL #61659 /* ~Вымогательство в трущобах

Теперь я могу вернуть золото Байзону.

С помощью капитана Корвин я получил золото, которое наёмник Риггс забрал у беженцев около здания Железного Трона. Если я отдам золото Байзону, он сможет вернуть его другим жертвам Риггса.~ */ EXIT
END
