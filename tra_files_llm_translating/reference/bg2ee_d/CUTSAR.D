// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CUTSAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CUTSAR~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #13822 /* ~The rustle of leaves sends mine own heart to fluttering. Can there be anything more beautiful than wild nature? ~ [CERND83] */
  IF ~~ THEN DO ~~ EXTERN ~CUTGOR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #13823 /* ~Me cousin just traveled from Nashkel to see me new wife, and wot does happen, eh? He gets himself mugged in th' bloody slums, that's wot! Th' garrison should march in there an' burn the whole bloody mess down!~ */
  IF ~~ THEN DO ~StartCutsceneMode()
StartCutScene("ch1cut04")
~ EXIT
END
