// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNVOGHI.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNVOGHI~

IF ~~ THEN BEGIN 0 // from:
  SAY #93085 /* ~When I heard we'd be fightin' snake people, I expected a trick or two! But NOT THIS. Hold on a moment, I recognize that one!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohncut14")
~ EXIT
  IF ~  !Dead("ohnfeldr")
~ THEN EXTERN ~OHNFELDR~ 0
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",13)
~ THEN BEGIN 1 // from:
  SAY #93430 /* ~You heard 'im. Get to the stagin' area!~ */
  IF ~~ THEN EXIT
END
