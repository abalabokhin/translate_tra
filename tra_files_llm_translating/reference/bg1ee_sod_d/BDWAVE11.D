// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWAVE11.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWAVE11~

IF ~~ THEN BEGIN 0 // from:
  SAY #60376 /* ~Стреляйте по врагам!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #60377 /* ~Маги? Люблю магов. У них нежное мясо и отменный вкус. (Урчание).~ */
  IF ~~ THEN EXIT
END
