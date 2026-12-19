// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRAMB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRAMB01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #49382 /* ~Fools! The master will brook no incompetence! You are to clean his favorite golems, and you do the work too poorly! The master is furious! He values his golems more than a hundred of you!~ */
  IF ~~ THEN EXTERN ~FIRAMB02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #49393 /* ~You have it wrong, scum! The dog is the one who grovels, and that shall surely be you!~ */
  IF ~~ THEN DO ~SetGlobal("Firamb01Change","GLOBAL",1)
ReallyForceSpell(Myself,FIRAMB01_CHANGE)
~ EXIT
END

IF WEIGHT #0 ~Dead("firamb02")
OR(2)
Dead("firamb03")
Dead("firamb05")
~ THEN BEGIN 2 // from:
  SAY #49394 /* ~Grrr... whose blood shall soothe my throat next?~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
