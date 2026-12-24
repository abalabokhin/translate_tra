// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAMBAL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAMBAL~

IF ~  Global("BD_URE13","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #70264 /* ~Мы в поиске!~ */
  IF ~~ THEN EXTERN ~BDGNALER~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #70266 /* ~Фарагрим послал нас искать свои собственные приключения и рассказывать свои собственные истории.~ */
  IF ~~ THEN EXTERN ~BDGNALER~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #70271 /* ~Настало время приключений! Вперед!~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE13","GLOBAL",1)
ActionOverride("bdgnaler",EscapeArea())
EscapeArea()
~ EXIT
END
