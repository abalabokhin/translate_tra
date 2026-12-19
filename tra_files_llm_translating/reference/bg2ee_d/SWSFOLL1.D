// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL1~

IF ~~ THEN BEGIN 0 // from:
  SAY #9910 /* ~RRarp! Grrrr...~ */
  IF ~~ THEN EXTERN ~SWSFOLL2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27311 /* ~RRaagh! Rrget yourr traitorrrr! ~ */
  IF ~~ THEN DO ~SetGlobal("SWKobold","GLOBAL",1)
~ EXIT
END
