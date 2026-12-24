// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FULLER3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FULLER3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20524 /* ~Принеси арбалетные стрелы, я сказал... Надо было приказать тебе начисто вылизать мои сапоги, куча мяса! Тс-с-с...~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
