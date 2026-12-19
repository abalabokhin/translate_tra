// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : XANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~XANJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16679 /* ~I should not speak but... Slavery is illegal, but the trade goes on. There is a terrible compound here in the slums, and many come through it, as did I.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16680 /* ~If that is true, then I shall do everything in my power to aid you and free these slaves.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("XanP")
~ EXIT
END
