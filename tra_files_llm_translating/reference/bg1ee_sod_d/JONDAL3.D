// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JONDAL3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JONDAL3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20522 /* ~Думаешь, сможешь одолеть меня, да? Попробуй взять меня сейчас, ничтожество, посмотрим, кто из нас лучше!~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
