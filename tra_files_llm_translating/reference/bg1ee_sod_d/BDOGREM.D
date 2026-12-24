// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDOGREM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDOGREM~

IF ~  AreaCheck("bd5000")
~ THEN BEGIN 0 // from:
  SAY #60131 /* ~Начальник запретил разговаривать с тобой.~ */
  IF ~~ THEN EXIT
END
