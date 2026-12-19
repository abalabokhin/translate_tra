// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PTHRAL05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PTHRAL05~

IF ~~ THEN BEGIN 0 // from:
  SAY #37027 /* ~We must protect the warden's pet!~ */
  IF ~~ THEN EXTERN ~PTHRAL04~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37029 /* ~Away with you, prisoners! Return to your cells or the warden will be most displeased!~ */
  IF ~~ THEN DO ~ActionOverride("pthral04",MoveToPointNoInterrupt([3423.1368]))
MoveToPointNoInterrupt([3503.1385])
~ EXIT
END
