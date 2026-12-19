// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHSPI01.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHSPI01~

IF ~~ THEN BEGIN 0 // from:
  SAY #84260 /* ~It will not do, mistress. It cannot be.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84289 /* ~The fly has truly done it now.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84326 /* ~Raffiyah made the Shroud and everything you see.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84352 /* ~It wants nothing more than to see the Unproved shroud.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84365 /* ~Will you allow Jabira's distress?~ */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN EXTERN ~OHHRAFFI~ 17
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN EXTERN ~OHHRAFFI~ 18
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84370 /* ~They express an interest in the mistress.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #84382 /* ~It insults your work, O gentle mistress!~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84452 /* ~Sweet and charming, so says she.~ */
  IF ~~ THEN EXTERN ~OHHSPI02~ 7
END
