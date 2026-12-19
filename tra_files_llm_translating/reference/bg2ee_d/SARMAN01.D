// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARMAN01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARMAN01~

IF ~~ THEN BEGIN 0 // from:
  SAY #63995 /* ~The army outside the city will surely kill us all! Your master cannot just turn his back on us! ~ [SARMAN07] */
  IF ~~ THEN EXTERN ~GROMG02~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #63996 /* ~We demand to see Gromnir—take us to Il-Khan!~ [SARMAN08] */
  IF ~~ THEN EXTERN ~GROMG01~ 3
END
