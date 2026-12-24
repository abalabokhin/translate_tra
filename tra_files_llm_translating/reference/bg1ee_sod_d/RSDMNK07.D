// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK07~

IF ~~ THEN BEGIN 0 // from:
  SAY #28914 /* ~Так говорит большинство трусливых соискателей. Вам, как и всем остальным, не хватило смелости даже попытаться убежать. Меня тошнит от вашей трусости!~ [RSH105] */
  IF ~~ THEN EXTERN ~RSDMNK08~ 0
END
