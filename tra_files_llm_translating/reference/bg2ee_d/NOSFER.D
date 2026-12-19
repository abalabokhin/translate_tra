// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOSFER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOSFER~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18702 /* ~Wh-where am I? The force that possessed me is—is gone?~ [LAVOK10] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18706 /* ~The force is... gone. I thank you for releasing me from the burden of containing this creature. I have been a prisoner in my own mind longer than I can remember.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18711 /* ~What do you mean "fighting" the force? I saw no manner of demon, and I saw no fight.~ */
  IF ~~ THEN EXIT
END
