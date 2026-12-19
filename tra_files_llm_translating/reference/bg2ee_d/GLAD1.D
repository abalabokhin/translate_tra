// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GLAD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GLAD1~

IF ~NumTimesTalkedTo(0)
!Dead("announcer")
!StateCheck("announcer",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #16962 /* ~I will not fight! This is inhuman! How can you suffer this to continue?! How can you—~ [GLAD101] */
  IF ~~ THEN EXTERN ~ANNO1~ 2
END
