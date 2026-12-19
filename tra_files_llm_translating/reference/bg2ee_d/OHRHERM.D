// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHERM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHERM~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #80199 /* ~...more than his share of our morning brassla, and convinced me to not tell anyone.~ */
  IF ~~ THEN EXTERN ~OHRCONF~ 0
END

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",2)
~ THEN BEGIN 1 // from:
  SAY #80247 /* ~...more than his share of our morning brassla and convinced me to not tell anyone.~ */
  IF ~~ THEN EXTERN ~OHRCONF~ 14
END
