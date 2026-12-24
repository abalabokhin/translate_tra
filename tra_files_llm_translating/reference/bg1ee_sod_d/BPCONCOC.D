// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPCONCOC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPCONCOC~

IF ~  OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN EXTERN ~BPBELLOW~ 0
  IF ~  Global("BellowSpokenTo","GLOBAL",1)
~ THEN EXTERN ~BPBELLOW~ 29
END

IF ~  Global("TIER","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN EXTERN ~BPBELLOW~ 10
END

IF ~  Global("TIER","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN EXTERN ~BPBELLOW~ 18
END

IF ~  Global("LAST_BATTLE","GLOBAL",304)
Global("BELLOW_REWARD","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN EXTERN ~BPBELLOW~ 21
END

IF ~  Global("LAST_BATTLE","GLOBAL",304)
Global("BELLOW_REWARD","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN EXTERN ~BPBELLOW~ 24
END
