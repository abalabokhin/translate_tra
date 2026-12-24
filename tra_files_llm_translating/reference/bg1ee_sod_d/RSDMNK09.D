// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK09.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK09~

IF ~~ THEN BEGIN 0 // from:
  SAY #28916 /* ~Вы умрете следующими, чужаки. Никто не остается в живых, после вторжения в тень богини.~ [RSK102] */
  IF ~~ THEN DO ~SetGlobal("APPLICANTS_CHARGE","GLOBAL",2)
Enemy()
~ EXIT
END
