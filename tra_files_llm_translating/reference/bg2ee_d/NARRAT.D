// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NARRAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NARRAT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20669 /* ~ 'Tis but a flesh wound, Mistress Mazzy.~ [VALYGA60] */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END
