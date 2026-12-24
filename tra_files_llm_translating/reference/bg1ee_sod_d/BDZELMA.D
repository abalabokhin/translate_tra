// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDZELMA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDZELMA~

IF ~  NumTimesTalkedToGT(0)
Global("bd_zelma_charmed","BD0020",0)
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 0 // from:
  SAY #67420 /* ~Еще раз привет.~ */
  IF ~~ THEN REPLY #67421 /* ~Кажется, я что-то уронил минуту назад. Я не думаю, что вы случайно взяли это?~ */ GOTO 1
  IF ~~ THEN REPLY #67422 /* ~Ты только что залез в мой карман. Отдай всё назад, пока у тебя еще есть руки.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #67423 /* ~О, да. Теперь, когда вы упомянули об этом, я кое-что нашел.~ */
  IF ~~ THEN DO ~SetGlobal("bd_zelma_charmed","BD0020",1)
AddJournalEntry(67429,QUEST)
GivePartyGold(50)
~ EXIT
END

IF ~  Global("bd_zelma_charmed","BD0020",1)
!StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #67424 /* ~Подожди... Как же ... Ах ты, коварный дьявол.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #67425 /* ~Хорошо, достаточно справедливо. Я получил один от тебя, а ты вернул мне должок. Мы будем квиты?~ */
  IF ~~ THEN REPLY #67426 /* ~Давай.~ */ GOTO 4
  IF ~~ THEN REPLY #67427 /* ~Пока нет, мы не будем.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #67428 /* ~Достаточно хорошо. Тогда я оставлю тебя наслаждаться остальной частью твоего дня.~ */
  IF ~~ THEN DO ~SetGlobal("bd_zelma_charmed","BD0020",2)
EscapeArea()
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 5 // from:
  SAY #59906 /* ~Извини, я не местная. Подскажи, как пройти в «Колдовские припасы»?~ */
  IF ~~ THEN REPLY #59907 /* ~Это то большое здание с куполообразной крышей.~ */ GOTO 6
  IF ~  OR(2)
CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,12,WIS)
~ THEN REPLY #59908 /* ~Эй, вытащи свою руку из моего кармана!~ */ GOTO 7
  IF ~  OR(2)
Race(Player1,GNOME)
Race(Player1,HALFLING)
~ THEN REPLY #59910 /* ~Возможно, я груб, но я всё ещё вижу твою руку в моём кармане, воровка!~ */ GOTO 7
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #59911 /* ~Профессиональный совет: не пытайтесь забраться в карман другого вора.~ */ GOTO 7
  IF ~~ THEN REPLY #59912 /* ~Я не экскурсовод. Спроси кого-нибудь другого.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.4
  SAY #59913 /* ~Я поняла. Спасибо, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~TakePartyGold(50)
~ EXIT
  IF ~  !Global("BD_TEERA_DEPOSITED","GLOBAL",1)
~ THEN DO ~AddJournalEntry(61671,QUEST)
TakePartyGold(50)
SetGlobal("BD_ZELMA_PICKPOCKETED","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1 5.1 5.2 5.3
  SAY #59915 /* ~Глаз у тебя остёр. Как и мой клинок.~ */
  IF ~~ THEN DO ~AddJournalEntry(61672,QUEST)
Enemy()
~ EXIT
  IF ~  GlobalGT("bd_zelma_charmed","BD0020",0)
~ THEN DO ~Enemy()
~ EXIT
END
