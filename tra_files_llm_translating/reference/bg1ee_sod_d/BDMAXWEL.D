// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMAXWEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMAXWEL~

IF ~  Global("BD_SDD116_Play","BD0108",0)
~ THEN BEGIN 0 // from:
  SAY #44452 /* ~В этом нет сомнений. Сейчас самое время устранить Совет Четверых и взять город под свой контроль...~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD116_Play","BD0108",1)
~ EXTERN ~BDARAYA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54874 /* ~Да? Что именно ты слышал?~ */
  IF ~~ THEN REPLY #54875 /* ~Об измене против правителей этого великого города.~ */ EXTERN ~BDARAYA~ 1
  IF ~~ THEN REPLY #54876 /* ~То, о чём вы не хотите, чтобы стало известно Великим Герцогам. Давайте поговорим вот о чём: сколько вы готовы заплатить, чтобы этого не произошло?~ */ EXTERN ~BDTHERTO~ 4
  IF ~~ THEN REPLY #54877 /* ~Ничего такого, чего я не слышал много раз после падения Саревока. Совет слаб. Он должен быть свергнут.~ */ EXTERN ~BDTHERTO~ 1
  IF ~~ THEN REPLY #54878 /* ~Я слышал, что трое дворян готовят заговор против правителей Врат Балдура. Заговор, в котором я очень хочу участвовать.~ */ EXTERN ~BDTHERTO~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54888 /* ~Хорошо сказано.~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54896 /* ~Забудь про Элдрика, идиот! Нам надо выбираться отсюда.~ */
  IF ~~ THEN DO ~ActionOverride("bdtherto",EscapeArea())
ActionOverride("bdaraya",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #44493 /* ~Ради всего святого, Терон, разве ты не видишь смерть в его глазах? Отдай ему всё, что у тебя есть! Вот, бери мой кинжал тоже!~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 8
END

IF ~~ THEN BEGIN 5 // from:
  SAY #44474 /* ~Ч-что? Откуда оно у тебя?~ */
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #44475 /* ~Важно то, что оно у меня есть. Сколько вы дадите мне за него?~ */ EXTERN ~BDTHERTO~ 8
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #44475 /* ~Важно то, что оно у меня есть. Сколько вы дадите мне за него?~ */ EXTERN ~BDTHERTO~ 6
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #44476 /* ~Это имеет значение? А теперь отдавайте мне все свои деньги, или я отнесу это письмо прямо к Пламенному Кулаку.~ */ EXTERN ~BDTHERTO~ 8
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #44476 /* ~Это имеет значение? А теперь отдавайте мне все свои деньги, или я отнесу это письмо прямо к Пламенному Кулаку.~ */ EXTERN ~BDTHERTO~ 6
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #44477 /* ~Из твоего кармана, естественно. Мне нравится твой стиль, но этот стиль не даст мне крышу над головой - я хочу получить плату за это письмо.~ */ EXTERN ~BDTHERTO~ 8
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #44477 /* ~Из твоего кармана, естественно. Мне нравится твой стиль, но этот стиль не даст мне крышу над головой - я хочу получить плату за это письмо.~ */ EXTERN ~BDTHERTO~ 6
  IF ~~ THEN REPLY #44478 /* ~Не люблю, когда меня шантажируют. Легче убить вас всех.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44493 /* ~Ради всего святого, Терон, разве ты не видишь смерть в его глазах? Отдай ему всё, что у тебя есть! Вот, бери мой кинжал тоже!~ */
  IF ~~ THEN EXTERN ~BDARAYA~ 12
END

IF ~~ THEN BEGIN 7 // from: 5.6
  SAY #44496 /* ~Если ты думаешь, что мы ляжем и умрём без боя, тебе стоит ещё раз подумать. Вот тебе!~ */
  IF ~~ THEN DO ~AddJournalEntry(61607,QUEST_DONE)
ActionOverride("bdtherto",Enemy())
ActionOverride("bdaraya",Enemy())
Enemy()
~ EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #44499 /* ~ЗАСЛУЖИВАЕТ ли <PRO_HESHE> нашего доверия? Существует ли опасность, что <PRO_HESHE> проболтается Совету?~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 12
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #44520 /* ~Нам нужно было прихватить с собой закуски.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #45184 /* ~С возвращением. Отлично.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 14
END

IF ~~ THEN BEGIN 11 // from:
  SAY #44557 /* ~Мы должны объединить наши ресурсы и подорвать торговый бизнес... вы знаете, кого. Это поставит нас в хорошее положение.~ */
  IF ~~ THEN REPLY #44558 /* ~А мне что делать?~ */ EXTERN ~BDARAYA~ 21
  IF ~~ THEN REPLY #44559 /* ~Если вы хотите нанести ущерб судоходным компаниям, то я знаю людей, которые могут это сделать.~ */ EXTERN ~BDARAYA~ 21
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #44560 /* ~«Вы знаете, кого»? Серьёзно?~ */ EXTERN ~BDTHERTO~ 16
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #44560 /* ~«Вы знаете, кого»? Серьёзно?~ */ EXTERN ~BDTHERTO~ 17
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #54915 /* ~В этих вопросах ясность имеет первостепенное значение. Говорите конкретно - или не говорите вовсе.~ */ EXTERN ~BDTHERTO~ 16
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #54915 /* ~В этих вопросах ясность имеет первостепенное значение. Говорите конкретно - или не говорите вовсе.~ */ EXTERN ~BDTHERTO~ 17
END

IF ~~ THEN BEGIN 12 // from:
  SAY #44566 /* ~Народ послушает героя Врат Балдура. Ты поможешь нам свергнуть Великих Герцогов один за другим. И мы возьмём бразды правления.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(1)
ActionOverride(Player1,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player2,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player3,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player4,LeaveAreaLUA("BD0108","",[520.246],S))
CreateCreature("bdschael",[645.342],SW)
CreateCreature("bdfistcc",[648.345],W)
CreateCreature("bdtyle",[583.402],N)
SetGlobal("bd_uncovered_seditious_plot","BD0108",1)
StartCutSceneEx("bdc116d",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #44576 /* ~Что? Ты знаешь кто я такой?~ */
  IF ~~ THEN EXTERN ~BDTYLE~ 0
END

IF ~  AreaCheck("bd0104")
~ THEN BEGIN 14 // from:
  SAY #55769 /* ~Это всё твоя вина!~ */
  IF ~~ THEN EXIT
END
