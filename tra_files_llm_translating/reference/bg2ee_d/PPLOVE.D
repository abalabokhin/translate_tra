// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPLOVE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPLOVE~

IF ~~ THEN BEGIN 0 // from:
  SAY #45681 /* ~Must I go so early? The morning is far away.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45683 /* ~Aye, I know, but it was not I that made it so.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45686 /* ~It does if we are caught. Desharik is suspicious of you, ever since he caught you with that Saemon.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45693 /* ~You thought well enough of it to take him as a companion.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45695 /* ~That is what you said about me.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45697 /* ~I am not. I know where I stand. ~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #45700 /* ~You will anyway. Ah... forgive me, I... I did not mean to offend. ~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #45704 /* ~Then let us forget I brought it up. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #45724 /* ~Cayia?~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 8
END

IF ~~ THEN BEGIN 9 // from:
  SAY #45726 /* ~*sigh* Message received... sleep then...~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 10 // from:
  SAY #45734 /* ~What is this?! Men! To my side! Intruders!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #45735 /* ~He does seem to care for you though. Look at the guard he provides you with.~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 10
END
