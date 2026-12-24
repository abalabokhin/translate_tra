// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DREPPI3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DREPPI3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20521 /* ~Отравить Нессу, да? А я еще собирался оставить эту крепость, чтобы путешествовать с тобой! Р-рар-р, плотская тварь...~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
