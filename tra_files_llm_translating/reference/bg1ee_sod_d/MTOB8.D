// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB8~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8796 /* ~Привет, <GIRLBOY>. По крайней мере, я надеюсь, что твои намерения дружеские. Не хотелось бы, чтобы враги врывались ко мне в дом без приглашения.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8797 /* ~Как долго ты собираешься оставаться в моем доме? Могу поспорить, до тех пор, пока сюда не прибудет стража.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,0,GOLD)
~ THEN BEGIN 2 // from:
  SAY #8798 /* ~Я не часто выхожу из дома, поэтому мало знаю о том, что происходит в городе. Почему бы тебя не взять этот золотой и не пойти повеселиться на рыночной площади? Там можно найти себе занятие, это уж точно.~ */
  IF ~~ THEN DO ~GivePartyGold(1)
~ EXIT
END

IF WEIGHT #1 ~  ReputationLT(Player1,3)
~ THEN BEGIN 3 // from:
  SAY #9174 /* ~Оставь меня! Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
