// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDHOKK.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDHOKK~

IF ~~ THEN BEGIN 0 // from:
  SAY #75068 /* ~Beware, Terpfen. Tyr's omen warned me of this vile half-orc's coming.~ [OH75068] */
  IF ~~ THEN EXTERN ~OHDHSEN~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #75070 /* ~Tyr will not suffer this monster to live. We but waited for the opportunity to end it for all time.~ [OH75070] */
  IF ~~ THEN EXTERN ~OHDHSEN~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #75077 /* ~Such casual blasphemy dishonors Tyr and Helm alike! Terpfen! Dispatch them all!~ [OH75077] */
  IF ~~ THEN EXTERN ~OHDTERP~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #75079 /* ~Unbelievable! You'd allow this abomination to escape justice?~ [OH75079] */
  IF ~~ THEN EXTERN ~OHDTERP~ 2
END
