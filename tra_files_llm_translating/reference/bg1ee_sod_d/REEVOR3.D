// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REEVOR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REEVOR3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20525 /* ~Лазутч<MANWOMAN>! Предате<SONDAUGHTER>! Воюешь за крыс, да? Изменчивость у тебя в крови, непостоянство ветра, это про тебя... У нас есть название для таких, как ты — крысомерзав<MALEFEMALE>, вот ты кто. Да, крысомерзав<MALEFEMALE>, и нет среди них таких, кого бы я не повесил собственными руками!~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
