// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBCONCO.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBCONCO~

IF ~  Global("OHB_TALKED_BELLOWGULP","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #90724 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 0
END

IF ~  Global("OHB_TALKED_BELLOWGULP","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 12
END

IF ~~ THEN BEGIN 3 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 18
END

IF ~~ THEN BEGIN 4 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 23
END

IF ~~ THEN BEGIN 6 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 26
END

IF ~~ THEN BEGIN 7 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 27
END

IF ~~ THEN BEGIN 8 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 29
END

IF ~~ THEN BEGIN 9 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 31
END

IF ~~ THEN BEGIN 10 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 33
END

IF ~~ THEN BEGIN 11 // from:
  SAY #90875 /* ~...~ */
  IF ~~ THEN EXTERN ~OHBBELLO~ 34
END
