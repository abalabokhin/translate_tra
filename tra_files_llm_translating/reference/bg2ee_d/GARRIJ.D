// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GARRIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GARRIJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16697 /* ~I have no interest in hiring a slave, whether it for the purpose of companionship or anything else.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16698 /* ~Very well, then. Here is my 50 gold pieces. I would like to spend the night, I suppose.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("GarriP")
~ EXIT
END
