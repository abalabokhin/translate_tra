// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMVAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMVAI~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #19474 /* ~Офицер Вай вон там, в углу, она хочет поговорить с тобой.~ */
  IF ~~ THEN EXIT
END
