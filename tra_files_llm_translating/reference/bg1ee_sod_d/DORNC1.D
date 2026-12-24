// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DORNC1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DORNC1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #28353 /* ~Хм. Ты как раз вовремя, прислужн<MANWOMAN>. Принеси мне еще кувшин эля.~ [DN1] */
  IF ~~ THEN EXTERN ~KRYLL~ 2
END
