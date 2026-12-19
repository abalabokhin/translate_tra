// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QUAYLJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QUAYLJ~

IF ~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16640 /* ~Farewell, my lord. Thank you for your kindness.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16641 /* ~Er, yes? I—I am not supposed to speak to customers, my <PRO_LADYLORD>.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("QuaylP")
~ EXIT
END
