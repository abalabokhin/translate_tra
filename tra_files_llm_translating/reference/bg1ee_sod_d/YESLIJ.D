// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : YESLIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~YESLIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16695 /* ~Прекрасно, тогда я оставлю тебя. Твое общество было для меня всего лишь очередной тюрьмой.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16696 /* ~Мы с тобой неплохо ладили, <PRO_GIRLBOY>. Отбей кое-кому головы ради меня, ладно?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("YesliP")
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Yeslick","GLOBAL")
Global("MineFlood","GLOBAL",0)
Global("FLOODED","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #17208 /* ~Если ты собираешься слоняться здесь бесцельно, лучше уж я вернусь в свою камеру. Мы должны затопить шахты, чтобы сорвать планы Железного Трона!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Yeslick","GLOBAL",FIVE_DAYS)
SetGlobal("MineFlood","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Yeslick","GLOBAL")
Global("MineFlood","GLOBAL",1)
Global("FLOODED","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #17210 /* ~Я больше не могу тратить время на твои бессмысленные хождения. Если ты не собираешься уничтожать шахты Железного Трона, мне придется сделать это самому.~ */
  IF ~~ THEN DO ~SetGlobal("MineFlood","GLOBAL",2)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28314 /* ~Эй, <CHARNAME>, не нравится мне, как он выглядит. По дороге мы кого-нибудь и получше встретим.~ */
  IF ~~ THEN EXTERN ~DORN~ 12
END

IF WEIGHT #4 ~  Global("YesLikeNotDorn","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #28315 /* ~Да уж, мне придется уйти, если ты примешь к себе этого тирана. В свое время я достаточно натерпелся от таких, как он, и терпеть его общество я не собираюсь.~ */
  IF ~~ THEN REPLY #28316 /* ~Мне нужен Дорн, Йеслик. Он может оказаться ценным союзником.~ */ DO ~SetGlobal("YesLikeNotDorn","GLOBAL",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #28317 /* ~А я тебе нужен, или нет? Решай, <CHARNAME>!~ */
  IF ~~ THEN REPLY #28318 /* ~Йеслик, я остаюсь при своем решении, Дорн будет сопровождать меня.~ */ GOTO 7
  IF ~~ THEN REPLY #28319 /* ~Может, ты и прав. Дорн, мое решение изменилось.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #28320 /* ~Ну что ж, кажется, мои услуги больше не нужны. Если захочешь, чтобы я вернулся, я буду попивать эль в гостинице «Дружеская рука».~ */
  IF ~  InParty("AJANTIS")
~ THEN DO ~ChangeAIScript("",DEFAULT)
SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
EscapeAreaMove("AR2301",697,923,S)
~ EXTERN ~AJANTJ~ 3
  IF ~  !InParty("AJANTIS")
~ THEN DO ~ChangeAIScript("",DEFAULT)
SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
EscapeAreaMove("AR2301",697,923,S)
~ EXTERN ~DORN~ 16
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #28321 /* ~Мудрое решение. Давай попрощаемся с этим парнем.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 268
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32162 /* ~Пытаешься поставить по сомнение меня, когда именно к тебе никто из нас не решается повернуться спиной?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 266
END

IF ~~ THEN BEGIN 10 // from:
  SAY #32769 /* ~Риелтар, ты трижды... проклятый сын паршивой дворняги!~ */
  IF ~~ THEN EXTERN ~RIELTA~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #32771 /* ~Подружись с моей задницей! Что за друг запирает и мучает другого? Что за друг занимается рабством и воровством?~ */
  IF ~~ THEN EXTERN ~RIELTA~ 11
END

IF ~~ THEN BEGIN 12 // from:
  SAY #32773 /* ~Ты заплатишь кровью за свое вероломство, Риелтар!~ */
  IF ~~ THEN REPLY #32836 /* ~Йеслик! Остановись. Я могу лишь представить, каким ужасам этот монстр подверг тебя, но не стоит этого делать. Особенно здесь в Кендлкипе.~ */ GOTO 14
  IF ~~ THEN REPLY #32837 /* ~Ты поплатишься за всё, что сделал!~ */ EXTERN ~RIELTA~ 12
END

IF ~~ THEN BEGIN 13 // from:
  SAY #32775 /* ~В этом и заключается разумность!~ */
  IF ~~ THEN EXTERN ~BRUNO~ 1
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #32838 /* ~Да... Да, конечно же, ты верно говоришь. Насилием можно решить только самые простые проблемы. Нужно обдумывать каждый свой шаг, чтобы не уподобляться всяким мерзавцам... Спасибо, <CHARNAME>. Спасибо тебе за то, что я успел вовремя остановиться.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #32839 /* ~Еще увидимся, «друг».~ */
  IF ~~ THEN EXTERN ~RIELTA~ 8
END
