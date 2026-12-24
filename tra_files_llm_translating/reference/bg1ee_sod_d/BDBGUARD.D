// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBGUARD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBGUARD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #59916 /* ~Делай своё дело или уходи.~ */
  IF ~~ THEN EXIT
END
