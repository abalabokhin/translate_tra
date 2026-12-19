// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLYTHE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLYTHE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17030 /* ~Yes, I think I can. I've been known to deal with such things in the past.~ */
  IF ~~ THEN DO ~~ EXTERN ~KRYSTI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #17035 /* ~Well, I'll be here if you change your mind or if you need to ask any more questions. This is the first peace I've had since I left Trademeet. *sigh*~ */
  IF ~~ THEN DO ~~ EXTERN ~KRYSTI~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #17037 /* ~I do not have to answer your questions. You know so much about me already; why are you bothering with this?~ */
  IF ~~ THEN DO ~~ EXTERN ~KRYSTI~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #17321 /* ~What? No! I've done nothing wrong!~ [CSIMO04] */
  IF ~~ THEN EXTERN ~KRYSTI~ 3
END

IF WEIGHT #0 ~Dead("Krystin")
~ THEN BEGIN 4 // from:
  SAY #17998 /* ~And what is to stop me from using your body to enter the sphere myself?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
