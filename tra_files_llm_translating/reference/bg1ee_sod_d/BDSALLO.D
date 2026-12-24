// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSALLO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSALLO~

IF ~  Global("bd_sallo_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #51408 /* ~Ухххххх...~ */
  IF ~~ THEN EXTERN ~BDNAN~ 0
END

IF ~  GlobalLT("bd_plot","global",400)
~ THEN BEGIN 1 // from:
  SAY #51408 /* ~Ухххххх...~ */
  IF ~~ THEN EXIT
END
