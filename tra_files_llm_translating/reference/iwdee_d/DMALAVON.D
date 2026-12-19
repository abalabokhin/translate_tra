// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMALAVON.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMALAVON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #7948 /* ~Ah, what an excellent job you did disposing of my simulacrum! It took me a long time to make him. The golems will be hard to replace, but money is no object when the suffering of others is the greatest reward. Ha ha ha!~ */
  IF ~~ THEN DO ~Enemy()
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #10505 /* ~Saablic Tan always thought *he* was the master of magic. Always turning me away, always sending his precious, stinking orogs after my little umber hulks, training them to kill my pets on sight! I had the last laugh, though, when I turned *him* into an umber hulk and placed him among his twisted creations.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #10507 /* ~And now, for meddling in my affairs, *you* will suffer a similar fate. You've butchered my servants and wrecked my home. The tide turns... NOW!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  GlobalLT("IRON_GOLEM_DEAD","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #40203 /* ~Ah, what an excellent job you did disposing of my simulacrum! It took me a long time to make him, but money is no object when the suffering of others is the greatest reward. Ha ha ha!~ */
  IF ~~ THEN DO ~Enemy()
~ GOTO 1
END
