// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBGREST.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBGREST~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #102511 /* ~You there! If you need to rest, go to the bunks.~ */
  IF ~~ THEN REPLY #102513 /* ~I'm sorry, I seem to be lost. Can you escort me there?~ */ GOTO 1
  IF ~~ THEN REPLY #102514 /* ~All right. I'll be on my way then.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #102515 /* ~This way! Follow me.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHBCUT50")
~ EXIT
END
