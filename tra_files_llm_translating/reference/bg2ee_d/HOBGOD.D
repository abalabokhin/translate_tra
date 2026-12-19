// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOBGOD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOBGOD~

IF ~~ THEN BEGIN 0 // from:
  SAY #3372 /* ~To Upper Levels~ */
  IF ~~ THEN EXTERN ~KROTAN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3374 /* ~The final battle with Bodhi

Bodhi has turned Viconia into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */
  IF ~~ THEN EXTERN ~KROTAN~ 8
END
