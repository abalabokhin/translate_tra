// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHRANG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHRANG01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #41531 /* ~Uh... freedom from his domination... thank y...

(The ranger's words trail off. She is dead.)~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXIT
END
