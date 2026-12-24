// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHERTO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHERTO~

IF ~~ THEN BEGIN 0 // from:
  SAY #44454 /* ~Эй ты! Это частная территория. Что ты... Ты <CHARNAME>, не так ли? Герой Врат Балдура? Что ты тут делаешь?~ */
  IF ~~ THEN REPLY #44455 /* ~Я просто не мог не подслушать.~ */ EXTERN ~BDMAXWEL~ 1
  IF ~~ THEN REPLY #44456 /* ~Вы хотите свергнуть Совет Четверых? Я хочу участвовать.~ */ GOTO 1
  IF ~~ THEN REPLY #44457 /* ~Куда интереснее, что ВЫ тут делаете.~ */ EXTERN ~BDMAXWEL~ 1
  IF ~  PartyHasItem("bdscrl01")
~ THEN REPLY #44458 /* ~Я нашел это письмо. Я подумал, что оно может вам пригодиться.~ */ EXTERN ~BDMAXWEL~ 5
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #54884 /* ~Ты говоришь, что присоединишься к нам в наших действиях по улучшению города? Герой Врат Балдура был бы нам ценным союзником.~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54889 /* ~Многие хотели бы бросить вызов Белту и остальным, но лишь немногие имеют наши возможности.~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54895 /* ~Что насчет Элдрика?~ */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #44485 /* ~Тебе нас не запугать. Я-я-я позову стражу.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44487 /* ~Пожалуйста. Стража будет даже к месту, когда я вас разоблачу, как предателей.~ */ EXTERN ~BDMAXWEL~ 4
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44487 /* ~Пожалуйста. Стража будет даже к месту, когда я вас разоблачу, как предателей.~ */ EXTERN ~BDARAYA~ 7
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44488 /* ~Не усложняй итак сложную ситуацию, хныкающий трус.~ */ EXTERN ~BDMAXWEL~ 4
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44488 /* ~Не усложняй итак сложную ситуацию, хныкающий трус.~ */ EXTERN ~BDARAYA~ 7
  IF ~~ THEN REPLY #54906 /* ~Вы мне надоели. Я думаю, пора убить вас, и тем самым покончить с этим.~ */ EXTERN ~BDMAXWEL~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #54904 /* ~Ох, ну ладно. Вот. Это всё, что у меня есть.~ */
  IF ~~ THEN DO ~GivePartyGold(200)
GiveItem("BDBOOT02",LastTalkedToBy)
~ GOTO 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44479 /* ~Это возмутительно! Сейчас же отдай его.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44480 /* ~Оплата вперёд.~ */ EXTERN ~BDARAYA~ 10
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44480 /* ~Оплата вперёд.~ */ EXTERN ~BDARAYA~ 9
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44481 /* ~Только после того, как ты отдашь мне этот толстый кошелёк, который у тебя на бедре.~ */ EXTERN ~BDARAYA~ 10
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44481 /* ~Только после того, как ты отдашь мне этот толстый кошелёк, который у тебя на бедре.~ */ EXTERN ~BDARAYA~ 9
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44482 /* ~Не заставляй меня сделать тебе больно.~ */ EXTERN ~BDARAYA~ 10
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44482 /* ~Не заставляй меня сделать тебе больно.~ */ EXTERN ~BDARAYA~ 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #44484 /* ~Ах, ладно. Вот. Это всё, что у меня есть..~ */
  IF ~~ THEN DO ~GivePartyGold(200)
GiveItem("BDBOOT02",LastTalkedToBy)
~ GOTO 10
END

IF ~~ THEN BEGIN 8 // from:
  SAY #44485 /* ~Тебе нас не запугать. Я-я-я позову стражу.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44486 /* ~Сделаешь это и твоё письмо будет обнародовано. Все о нём узнают.~ */ EXTERN ~BDMAXWEL~ 6
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44486 /* ~Сделаешь это и твоё письмо будет обнародовано. Все о нём узнают.~ */ EXTERN ~BDARAYA~ 10
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44487 /* ~Пожалуйста. Стража будет даже к месту, когда я вас разоблачу, как предателей.~ */ EXTERN ~BDMAXWEL~ 6
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44487 /* ~Пожалуйста. Стража будет даже к месту, когда я вас разоблачу, как предателей.~ */ EXTERN ~BDARAYA~ 10
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44488 /* ~Не усложняй итак сложную ситуацию, хныкающий трус.~ */ EXTERN ~BDMAXWEL~ 6
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44488 /* ~Не усложняй итак сложную ситуацию, хныкающий трус.~ */ EXTERN ~BDARAYA~ 10
  IF ~~ THEN REPLY #44489 /* ~Вы утомляете меня, сэр. Думаю, я убью вас и покончу с этим.~ */ EXTERN ~BDMAXWEL~ 7
END

IF ~~ THEN BEGIN 9 // from:
  SAY #44491 /* ~Тогда ТЫ отдаешь ему свой плащ, Арая.~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 11
END

IF ~~ THEN BEGIN 10 // from: 5.0 7.0
  SAY #44495 /* ~Теперь мы пойдём своей дорогой. И больше никогда не увидим тебя!~ */
  IF ~~ THEN DO ~AddJournalEntry(61606,QUEST_DONE)
AddexperienceParty(300)
SetGlobal("bd_heard_seditious_talk","GLOBAL",0)
TakePartyItem("BDSCRL01")
ActionOverride("bdmaxwel",EscapeArea())
ActionOverride("bdaraya",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 11 // from:
  SAY #55767 /* ~Элдрику лучше прийти поскорее.~ */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #44500 /* ~Можем. Даже если <PRO_HESHE> предаст нас, герцоги настолько коррумпированы и некомпетентны, что, вероятно всего, проигнорируют эти слухи.~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 14
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #44518 /* ~Я надеюсь, что Элдрик вскоре вернётся.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #44545 /* ~Хорошо, что ты здесь. Что-нибудь слышно от Элдрика?~ */
  IF ~~ THEN REPLY #44546 /* ~Ещё нет, милорд.~ */ DO ~SetGlobal("bd_alerted_corwin","GLOBAL",2)
~ EXTERN ~BDARAYA~ 19
  IF ~~ THEN REPLY #44547 /* ~Я его не видел. Вам, пожалуй, стоит продолжать встречу без него.~ */ DO ~SetGlobal("bd_alerted_corwin","GLOBAL",2)
~ EXTERN ~BDARAYA~ 19
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #44548 /* ~Он прислал гонца. Кажется, он болен и не сможет прийти, но сообщил, что вы должны действовать без него.~ */ DO ~SetGlobal("bd_alerted_corwin","GLOBAL",2)
~ EXTERN ~BDARAYA~ 19
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #44548 /* ~Он прислал гонца. Кажется, он болен и не сможет прийти, но сообщил, что вы должны действовать без него.~ */ DO ~SetGlobal("bd_alerted_corwin","GLOBAL",2)
~ EXTERN ~BDARAYA~ 22
END

IF ~~ THEN BEGIN 15 // from:
  SAY #44555 /* ~У нас может не быть такой возможности снова в ближайшее время...~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 20
END

IF ~~ THEN BEGIN 16 // from:
  SAY #44561 /* ~Мы говорим об одном из герцогов Врат Балдура. Подрыв его ресурсной базы - это один пункт из нашего плана.~ */
  IF ~~ THEN REPLY #44562 /* ~И какова моя роль во всём этом?~ */ EXTERN ~BDARAYA~ 21
  IF ~~ THEN REPLY #44563 /* ~Если это судоходные компании, которым вы хотите нанести ущерб, то я знаю людей, которые могут это сделать.~ */ EXTERN ~BDARAYA~ 23
  IF ~~ THEN REPLY #44564 /* ~Понятно. Если у вас есть деньги, то у меня есть люди, которые могли бы вам помочь.~ */ EXTERN ~BDARAYA~ 23
END

IF ~~ THEN BEGIN 17 // from:
  SAY #44569 /* ~Как ты смеешь обращаться к нам таким образом? Ты считаешь нас детьми? Как ты смеешь?~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 22
END

IF ~~ THEN BEGIN 18 // from:
  SAY #44579 /* ~Это всё из-за Араи! Она заставила нас сделать это!~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 24
END

IF ~  AreaCheck("bd0104")
~ THEN BEGIN 19 // from:
  SAY #55771 /* ~Когда в последний раз они чистили эту камеру? Здесь же ужасный запах! И вообще я не люблю тюрьму.~ */
  IF ~~ THEN EXIT
END
