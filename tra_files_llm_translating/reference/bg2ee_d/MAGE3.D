// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAGE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAGE3~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #19335 /* ~Fool! You cannot betray the Cowled Wizards and expect to live!~ */
  IF ~~ THEN EXIT
END
