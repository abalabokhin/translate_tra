// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNFELDR.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNFELDR~

IF ~~ THEN BEGIN 0 // from:
  SAY #93086 /* ~I'll bake bread from their bonemeal!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohncut14")
~ EXIT
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",13)
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #93430 /* ~You heard 'im. Get to the stagin' area!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",13)
RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #93431 /* ~Why are you talking to me? Dennaton said report to the staging area.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",13)
RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #93432 /* ~Out of my face. ~ */
  IF ~~ THEN EXIT
END
