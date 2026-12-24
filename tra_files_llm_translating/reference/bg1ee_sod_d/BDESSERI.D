// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDESSERI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDESSERI~

IF ~  AreaCheck("bd4300")
GlobalLT("bd_plot","global",365)
~ THEN BEGIN 0 // from:
  SAY #37849 /* ~Лорд Хефернаан, смотрите! Мы не одни!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",365)
~ EXTERN ~BDHEPHER~ 9
  IF ~  !Dead("bdolvena")
~ THEN DO ~SetGlobal("bd_plot","global",365)
~ EXTERN ~BDOLVENA~ 0
END
