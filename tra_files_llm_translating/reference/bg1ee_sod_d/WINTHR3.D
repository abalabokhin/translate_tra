// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WINTHR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WINTHR3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20526 /* ~Пропало чувство юмора, да? Ага, я слышал, как ты рассказываешь всем своим ничтожным друзьям, что старый Винтроп время от времени страстно желает какую-нибудь маленькую эльфийскую задницу! Эй, иди-ка сюда, моя милашка, я уж сумею тебя переубедить...~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
