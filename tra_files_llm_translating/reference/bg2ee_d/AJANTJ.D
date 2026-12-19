// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AJANTJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AJANTJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16621 /* ~If that is true, then I shall do everything in my power to aid you and free these slaves.~ */
  IF ~~ THEN DO ~SetGlobal("AjantisLeave","GLOBAL",1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16623 /* ~That is terrible, but there is little I can do to help you at the moment.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("AjantP")
~ EXIT
END
