// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SURAYAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SURAYAH~

IF ~~ THEN BEGIN 0 // from:
  SAY #25514 /* ~F-father? I heard some noise...?~ [SURAYX01] */
  IF ~~ THEN EXTERN ~ANOMENJ~ 123
END

IF ~NumTimesTalkedTo(0)
!Dead("Yusef")
!StateCheck("Yusef",STATE_SLEEPING)~ THEN BEGIN 1 // from:
  SAY #25534 /* ~Father! Help me!~ */
  IF ~~ THEN EXTERN ~YUSUF~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #25541 /* ~Aiiyeee!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut05c")
~ EXIT
END
