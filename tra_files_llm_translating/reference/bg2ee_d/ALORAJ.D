// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ALORAJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ALORAJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16626 /* ~A pitiful story. I would still prefer to spend the night here, however. Here is my 50 gold pieces.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16627 /* ~Excuse me, I think I must be going.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("AloraP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16628 /* ~I doubt you can do anything, my lord. If anyone were able to free us, it would be a miracle. Did you still wish to spend the evening here, my lord?~ */
  IF ~~ THEN DO ~~ EXIT
END
