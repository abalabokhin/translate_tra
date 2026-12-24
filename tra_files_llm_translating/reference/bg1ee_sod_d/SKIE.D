// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SKIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SKIE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 13 12 11 10 9 even though they appear after this state */
~  InParty("Eldoth")
Detect("Eldoth")
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1499 /* ~Элдот! Я думала, что никогда не увижу тебя снова. А ты еще кто? Что ты здесь делаешь?~ [SKIEE01] */
  IF ~~ THEN EXTERN ~ELDOTJ~ 7
END

IF WEIGHT #6 /* Triggers after states #: 13 12 11 10 9 even though they appear after this state */
~  !Detect("Eldoth")
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #1500 /* ~Кто ты? Что ты здесь делаешь?~ [SKIEE01A] */
  IF ~  InParty("Eldoth")
~ THEN REPLY #1508 /* ~Я здесь, чтобы спасти тебя из лап твоего злостного отца.~ */ DO ~SetGlobal("FindEldoth","GLOBAL",1)
SetNumTimesTalkedTo(0)
~ GOTO 3
  IF ~  !InParty("Eldoth")
~ THEN REPLY #1508 /* ~Я здесь, чтобы спасти тебя из лап твоего злостного отца.~ */ GOTO 2
  IF ~~ THEN REPLY #1510 /* ~Я здесь, чтобы убить тебя.~ */ GOTO 4
  IF ~~ THEN REPLY #1511 /* ~Я здесь, чтобы ограбить это поместье.~ */ GOTO 4
  IF ~~ THEN REPLY #1512 /* ~Я всего лишь убираю помещения.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #1501 /* ~Кто ты? На помощь! Помогите!~ */
  IF ~~ THEN DO ~SetGlobal("SkieGone","GLOBAL",1)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[665.1414],NE)
CreateCreature("GUARD",[663.1387],NE)
CreateCreature("GUARD",[614.1379],NE)
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #1502 /* ~Я не уйду, пока Элдот не придет за мной.~ */
  IF ~~ THEN REPLY #1515 /* ~Не глупи, пошли со мной.~ */ GOTO 4
  IF ~~ THEN REPLY #1516 /* ~Просто жди здесь, я приведу Элдота.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2 1.3 1.4 3.0
  SAY #1503 /* ~На помощь! На поместье напали! Помогите!~ */
  IF ~~ THEN DO ~SetGlobal("SkieGone","GLOBAL",1)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[665.1414],NE)
CreateCreature("GUARD",[663.1387],NE)
CreateCreature("GUARD",[614.1379],NE)
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #1504 /* ~Хорошо, но я не уйду, пока его здесь не будет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1505 /* ~Благодарю за помощь! Я так рада выбраться из этого ужасного места. Элдот говорил, что ты искате<PRO_SONDAUGHTER> приключений. Может, позволишь мне присоединиться к тебе?~ */
  IF ~~ THEN REPLY #1513 /* ~Я прекрасно обойдусь без сопливого ребенка, который будет тащиться за мной.~ */ GOTO 8
  IF ~~ THEN REPLY #1514 /* ~Конечно, помощь всегда приветствуется.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #1506 /* ~Спасибо, я буду лучшей искательницей приключений из всех, кого тебе доводилось видеть!~ */
  IF ~~ THEN DO ~SetGlobalTimer("fl#eldothransomtimer","GLOBAL",TWO_DAYS)
EraseJournalEntry(27035)
JoinParty()
~ SOLVED_JOURNAL #27435 /* ~Элдот и Ски
После освобождения Ски присоединилась ко мне.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #1507 /* ~Я не ребенок. Элдот, подтверди.~ */
  IF ~~ THEN EXTERN ~ELDOTJ~ 9
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #6396 /* ~Мой отец не позволял мне много гулять. Не думаю, что я знаю что-либо полезное для тебя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 10 // from:
  SAY #16143 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 11 // from:
  SAY #16144 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда? Элдот, ты ведь останешься со мной? Пожалуйста?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 12 // from:
  SAY #16145 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 13 // from:
  SAY #16146 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать. В любом случае, с Элдотом гораздо лучше, чем с тобой.~ */
  IF ~~ THEN EXIT
END
