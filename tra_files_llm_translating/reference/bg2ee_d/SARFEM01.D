// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARFEM01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARFEM01~

IF ~~ THEN BEGIN 0 // from:
  SAY #63997 /* ~Our food is almost gone—our children cry out in hunger! Your master must hear our pleas!~ [SARFEM07] */
  IF ~~ THEN EXTERN ~GROMG01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #63998 /* ~No, Melissan! We will not be bullied this time! We will stay right here until they take us to Gromnir.~ [SARFEM08] */
  IF ~~ THEN EXTERN ~SARMAN01~ 1
END
