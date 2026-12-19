// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TIAXJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TIAXJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16681 /* ~I doubt you can do anything, my lord. If anyone were to free us, it would be a miracle. Did you still wish to spend the evening here, my lord?~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16682 /* ~I do need the rest, actually, so I will stay. Here is the 50 gold pieces so your mistress will not be angry with you.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("TiaxP")
~ EXIT
END
