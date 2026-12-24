// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOWN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOWN3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10060 /* ~Черный лотос... он расширяет твое сознание... Тебе стоит попробовать... как-нибудь.~ */
  IF ~~ THEN EXIT
END
