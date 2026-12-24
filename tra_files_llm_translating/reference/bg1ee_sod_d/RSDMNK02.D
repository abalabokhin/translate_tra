// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK02~

IF ~~ THEN BEGIN 0 // from:
  SAY #28906 /* ~Наша Владычица будет довольна, а Соррем получит свою мантию.~ [RS_28906] */
  IF ~~ THEN EXTERN ~RSDMNK03~ 0
END
