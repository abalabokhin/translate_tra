// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAHRK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAHRK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18432 /* ~No Edwin in our midst I'm most sorry to say. Only Celisa Aleconnor. You'd best be off to capture this Edwin. He sounds like a formidable foe.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
