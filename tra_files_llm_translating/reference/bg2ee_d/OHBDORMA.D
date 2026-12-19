// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBDORMA.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBDORMA~

IF ~  Global("ohb_finale","GLOBAL",8)
Global("OHB_NAJIM","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #100610 /* ~The time has come to shed this appalling disguise. I am Dormamus no more! Now come, <CHARNAME>, and let us win our freedom!~ [OH100610] */
  IF ~~ THEN DO ~SetGlobal("OHB_NAJIM","GLOBAL",5)
CreateVisualEffectObject("SPPOLYMP",Myself)
ChangeAnimation("ohbnajim")
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #90423 /* ~Is it really you?~ */
  IF ~~ THEN EXTERN ~OHBTHASS~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #90443 /* ~You should have stayed out of this, djinni. Guilty consciences are unhealthy.~ */
  IF ~~ THEN EXTERN ~OHBNAJIM~ 17
END

IF ~~ THEN BEGIN 3 // from:
  SAY #90446 /* ~No. I'm keeping this one for myself.~ */
  IF ~~ THEN EXTERN ~OHBTHASS~ 1
END
