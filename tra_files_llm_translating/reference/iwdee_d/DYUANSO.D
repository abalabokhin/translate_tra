// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DYUANSO.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DYUANSO~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #26431 /* ~Silence, warm-blood! The High Ritualist is about to begin our dinnertime prayer.~ */
  IF ~~ THEN DO ~Enemy()
~ EXTERN ~DHIGHRIT~ 0
END
