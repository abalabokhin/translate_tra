// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAQILUE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAQILUE~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #57464 /* ~How dare you enter my home! You shall die for your impertinence! Suffer!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
