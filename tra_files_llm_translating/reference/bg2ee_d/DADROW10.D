// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW10~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57358 /* ~You may wish to tempt the wrath of my overseer, but I do not. Leave me be.~ */
  IF ~~ THEN EXIT
END
