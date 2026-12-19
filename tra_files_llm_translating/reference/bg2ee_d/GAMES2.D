// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMES2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMES2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8362 /* ~I'll hurt you if I have to!~ [AERIE11] */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8363 /* ~I... I won't let my friends be hurt!~ [AERIE12] */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #8364 /* ~Dominated~ */
  IF ~~ THEN EXIT
END
