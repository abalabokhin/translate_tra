// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : YESLIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~YESLIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 4 3 2 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15458 /* ~Итак, ты снова здесь, значит? Думаю, мы должны вновь объединить наши усилия. У нас еще много дел.~ */
  IF ~~ THEN REPLY #15459 /* ~Превосходная идея. Мне не хватало твоего общества и твоих мудрых советов.~ */ GOTO 1
  IF ~~ THEN REPLY #15460 /* ~Сейчас у меня другие планы. Может быть, в другой раз.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15461 /* ~Мудрое решение. Вместе мы непобедимы.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #0 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 2 // from: 0.1
  SAY #15427 /* ~Мы с тобой неплохо ладили, <GIRLBOY>. Отбей кое-кому головы ради меня, ладно?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #1 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 3 // from:
  SAY #15428 /* ~Прекрасно, тогда я оставлю тебя. Твое общество было для меня всего лишь очередной тюрьмой.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #16694 /* ~Я слишком долго просидел в тюрьме. И вообще не знаю, что в это время происходило на поверхности. Но я скажу тебе так, что бы ни задумали эти проходимцы из Железного Трона, это не к добру, совсем не к добру.~ */
  IF ~~ THEN EXIT
END
