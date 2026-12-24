// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BARUK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BARUK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18239 /* ~Твоя на земле Ба'рука! Ба'рук говорить: «Убирайся!» Так что убирайся!~ */
  IF ~~ THEN REPLY #18240 /* ~Кто такой этот Ба'рук и что он собирается сделать?~ */ GOTO 1
  IF ~~ THEN REPLY #18241 /* ~Я просто прохожу мимо и никого не побеспокою. Даю тебе слово.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18242 /* ~Моя Ба'рук, и твоя заставлять моя злиться! Нападайте!~ */
  IF ~~ THEN DO ~CreateCreature("KOBCOMM",[766.988],S)
CreateCreature("KOBCOMM",[776.998],S)
CreateCreature("KOBCOMM",[756.978],S)
CreateCreature("KOBCOMM",[746.988],S)
CreateCreature("KOBCOMM",[736.988],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18245 /* ~Твое слово ничего не значить для Ба'рука! Умри!~ */
  IF ~~ THEN DO ~CreateCreature("KOBCOMM",[766.988],S)
CreateCreature("KOBCOMM",[776.998],S)
CreateCreature("KOBCOMM",[756.978],S)
CreateCreature("KOBCOMM",[746.988],S)
CreateCreature("KOBCOMM",[736.988],S)
Enemy()
~ EXIT
END
