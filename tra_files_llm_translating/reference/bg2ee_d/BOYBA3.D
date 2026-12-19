// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOYBA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOYBA3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8829 /* ~Spell cast normally~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8830 /* ~Spell cast, +4 save~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 2 // from:
  SAY #8831 /* ~The Cowled Wizards arrested the man responsible for my imprisonment and will know where to find him.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8832 /* ~If you are a mage and have a familiar, try talking to it. It might have something to say.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 4 // from:
  SAY #8946 /* ~Ahh, Fennecia, you are as I remember you. You look unsure? It is Cernd, your former employer. I hope you recall.~ [CERND75] */
  IF ~~ THEN EXIT
END
