// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CORANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CORANP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 4 3 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15453 /* ~Похоже, наши пути пересеклись снова. Должны ли мы вновь объединиться и путешествовать вместе?~ */
  IF ~~ THEN REPLY #15454 /* ~Мне очень не хватало тебя. Добро пожаловать обратно.~ */ GOTO 1
  IF ~~ THEN REPLY #15455 /* ~Мне пока не нужны твои услуги. Может быть, в будущем, но не сейчас.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15456 /* ~Ах, давние друзья снова вместе. Это союз, который невозможно разрушить.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #15457 /* ~Ну что ж, даже самое лучшее рано или поздно заканчивается. Твое общество было мне приятно, пока я имел возможность им наслаждаться. Может, еще встретимся.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #0 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 3 // from:
  SAY #15432 /* ~Ну что ж, даже самое лучшее рано или поздно заканчивается. Твое общество было мне приятно, пока я имел возможность им наслаждаться. Может, еще встретимся.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetDialogue("CoranP")
LeaveParty()
~ EXIT
END

IF WEIGHT #1 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 4 // from:
  SAY #15433 /* ~Непросто оставаться незаметным рядом с тобой. Я должен был сразу понять, что к тебе не следует присоединяться.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
LeaveParty()
~ EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16796 /* ~Что ты хочешь узнать от меня? Я могу рассказать тебе о великолепных лесах Тетира, или прекрасных девицах, которые не устояли перед моим очарованием. Кроме того, я изучал виверн, живущих в этой области. У них есть устрашающие шипы на хвосте, с помощью которых они отравляют свои жертвы. Виверны — жестокие твари, они любят истязать свою добычу. А больше мне нечего сказать.~ */
  IF ~~ THEN EXIT
END
