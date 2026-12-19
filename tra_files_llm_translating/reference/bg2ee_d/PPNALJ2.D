// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPNALJ2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPNALJ2~

IF ~~ THEN BEGIN 0 // from:
  SAY #45110 /* ~No... y-you speak too much of what can be seen. I wish to see only my pretties again. I won't look too far... I promise.~ [PPNALJ10] */
  IF ~~ THEN EXTERN ~PPTIAX2~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45118 /* ~*shudder* To look at him is to see too far... I cannot look to him!~ [PPNALJ11] */
  IF ~~ THEN EXTERN ~PPAPH2~ 2
END
