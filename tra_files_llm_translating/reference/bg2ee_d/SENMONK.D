// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENMONK.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENMONK~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #67442 /* ~Your answer will not sit well with my master, Sendai.~ [SENMON07] */
  IF ~~ THEN EXTERN ~SENDAI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67444 /* ~Balthazar's army grows stronger with each passing day, Sendai. You know how this will end!~ [SENMON08] */
  IF ~~ THEN EXTERN ~SENDAI~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67446 /* ~So be it. Your fate is sealed, Sendai... you and all your kind.~ [SENMON09] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut236b")~ EXIT
END
