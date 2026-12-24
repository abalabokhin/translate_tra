// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPREMAT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPREMAT~

IF ~~ THEN BEGIN 0 // from:
  SAY #38874 /* ~Э-э, что?~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut51",FALSE)
~ EXIT
END
