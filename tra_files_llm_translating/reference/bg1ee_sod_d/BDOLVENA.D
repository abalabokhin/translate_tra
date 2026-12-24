// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDOLVENA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDOLVENA~

IF ~  AreaCheck("bd4300")
GlobalLT("bd_plot","global",365)
~ THEN BEGIN 0 // from:
  SAY #37850 /* ~Стража! СТРАЖА!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",365)
~ EXTERN ~BDHEPHER~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37854 /* ~Ты совершил<PRO_HIMHER> ошибку, придя сюда, <CHARNAME>. Она станет твоей последней!~ */
  IF ~~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
Enemy()
~ EXIT
END
