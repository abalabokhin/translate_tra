// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDQUILA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDQUILA~

IF ~~ THEN BEGIN 0 // from:
  SAY #59902 /* ~Это будет нечто! Только представь себе героя Врат Балдура, разносящего твою выручку!~ */
  IF ~~ THEN EXTERN ~BDTEERA~ 4
END

IF ~  Global("BD_TO_THE_BANK","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #59960 /* ~Ты оказался героем.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_TO_THE_BANK","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #59959 /* ~Привет, герой!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #59958 /* ~Не <DAYNIGHTALL>, а сказка, не так ли?~ */
  IF ~~ THEN EXIT
END
