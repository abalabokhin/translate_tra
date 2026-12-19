// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNFGT04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNFGT04~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #35079 /* ~Talk fast if you got stuff to say, and best you be polite. I bounce the troublemakers, and I bounce 'em hard.~ */
  IF ~~ THEN EXIT
END
