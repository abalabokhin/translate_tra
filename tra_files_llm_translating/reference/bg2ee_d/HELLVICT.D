// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HELLVICT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HELLVICT~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #55118 /* ~Wha—?! What is this place?! Why am I here?!~ */
  IF ~~ THEN EXTERN ~HELLSELF~ 27
END
