// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AELOTUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AELOTUS~

IF ~~ THEN BEGIN 0 // from:
  SAY #42948 /* ~I am a simple merchant. I deal in spices and silks.~ */
  IF ~~ THEN EXTERN ~AESOLD~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42950 /* ~Now really, there is no cause for that. ~ */
  IF ~~ THEN EXTERN ~AESOLD~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #42952 /* ~Why yes, yes, they are... though if you were to think them suspect... would a few gold and a sample turn your eye?~ */
  IF ~~ THEN EXTERN ~AESOLD~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #42954 /* ~I think you will find my spices well worth it. It is especially difficult to acquire lotus petals of such a dark hue. Almost... black.~ */
  IF ~~ THEN EXTERN ~AESOLD~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #42956 /* ~Thank you very much, good sir.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
