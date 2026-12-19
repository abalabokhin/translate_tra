// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOCSOL02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOCSOL02~

IF ~~ THEN BEGIN 0 // from:
  SAY #58463 /* ~Yeah? An' then what?~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58465 /* ~Yeah! Get outta here before we arrest you! This is the barracks, not some tourist stop!~ */
  IF ~~ THEN DO ~SetGlobalTimer("GuardSeesAgain","GLOBAL",120)~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58467 /* ~What? What'd you see?~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58469 /* ~We told you to get lost! Beat it, <PRO_MANWOMAN>!~ */
  IF ~~ THEN DO ~SetGlobalTimer("GuardSeesAgain","GLOBAL",120)~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #58471 /* ~That noble shank? You talked to him?~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58473 /* ~You'll pay for it then, you little dirt monkey! Get lost or suffer the consequences!~ */
  IF ~~ THEN DO ~SetGlobalTimer("GuardSeesAgain","GLOBAL",180)~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #58475 /* ~Who? Not Brega!~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #58477 /* ~You've been warned, <PRO_GIRLBOY>! Now you're in for it!~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #58479 /* ~But...!~ */
  IF ~~ THEN EXTERN ~DOCSOL03~ 9
END

IF ~True()~ THEN BEGIN 9 // from:
  SAY #58482 /* ~On your way. This is no place for you.~ */
  IF ~~ THEN EXIT
END
