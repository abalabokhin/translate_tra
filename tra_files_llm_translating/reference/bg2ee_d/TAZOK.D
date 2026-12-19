// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TAZOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TAZOK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #58597 /* ~Ahh, you did come! He said you would, but I thought you too much a coward. My swaddling kin will have your flesh after all!~ */
  IF ~~ THEN REPLY #58599 /* ~Tazok? Weren't you at my battle with Sarevok beneath Baldur's Gate? Aren't you dead?~ */ GOTO 1
  IF ~~ THEN REPLY #58600 /* ~And who might you be? More fodder to be brushed aside, most likely.~ */ GOTO 4
  IF ~~ THEN REPLY #58601 /* ~Just another nameless creature. I pity you your brief life and meaningless goals.~ */ GOTO 5
  IF ~~ THEN REPLY #58602 /* ~Couldn't we talk about this? You're obviously an intelligent creature. ~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #58603 /* ~Sarevok took too much for his plate, left us in a bad position. You'll find my new master much smarter, and me much harder to kill!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0 5.0 6.0
  SAY #58604 /* ~Seems Firkraag has a special treat in store, brought me here just for you. Got a special bug in his craw about seeing you perform.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #58605 /* ~Who am I to disagree if it means I get to put my foot to you once more?! Fight! And know that behind Tazok is a power greater than you have ever seen!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 48
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #58606 /* ~No, not fodder! An old enemy, come to take his due even if you don't remember! I fell with Sarevok, but not again!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #58607 /* ~Pity! Save your pity for yourself! You are amusement for Firkraag, and you will fall at Tazok's resurrected hand!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 0.3
  SAY #58608 /* ~And you use words when your strength fails you! I will speak, but it shall be the last you hear! I am brought back for revenge and the amusement of the new master!~ */
  IF ~~ THEN GOTO 2
END
