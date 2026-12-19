// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DALPHEUS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DALPHEUS~

IF ~  Global("Kieran_Protected","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #26475 /* ~They are lying. It seems they lack the proper motivation for telling the truth. Perhaps if I killed one of them...~ */
  IF ~~ THEN EXTERN ~DVAARGLN~ 6
END

IF ~  Global("Kieran_Protected","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #26476 /* ~You're wasting your time, Vaarglan. It's obvious these buffoons know nothing of Alacander. I say we burn down this pathetic excuse for a town and slaughter its inhabitants. If the traitor *is* here, such a display would surely draw him out.~ */
  IF ~~ THEN EXTERN ~DVAARGLN~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26477 /* ~Difficult suits me fine. Shall we kill them now?~ */
  IF ~~ THEN DO ~Enemy()
~ EXTERN ~DVAARGLN~ 10
END
