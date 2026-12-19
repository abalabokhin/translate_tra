// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICONJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICONJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16650 /* ~Of course, my <LADYLORD>.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16651 /* ~A slave? Is such a thing allowed?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("ViconP")
~ EXIT
END
