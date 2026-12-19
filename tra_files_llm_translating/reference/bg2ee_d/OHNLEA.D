// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNLEA.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNLEA~

IF ~~ THEN BEGIN 0 // from:
  SAY #93084 /* ~It wasn't the autharch! Jinga did it! I just know it!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohncut14")
~ EXIT
  IF ~  !Dead("ohnfeldr")
~ THEN EXTERN ~OHNFELDR~ 0
  IF ~  !Dead("ohnvoghi")
~ THEN EXTERN ~OHNVOGHI~ 0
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
