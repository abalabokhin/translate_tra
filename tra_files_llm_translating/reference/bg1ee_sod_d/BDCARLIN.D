// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCARLIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCARLIN~

IF ~  Global("bd_menhir_plot","global",6)
~ THEN BEGIN 0 // from:
  SAY #43225 /* ~Что это? Где я? Кто?.. Ты! Я помню тебя... Артифеон! Бесчестный! Я уничтожу тебя! УНИЧТОЖУ ВСЕХ ВАС!~ [BD43225] */
  IF ~~ THEN EXTERN ~BDCROMMU~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56083 /* ~Ты больше не будешь мучить меня, Артифеон! Твой конец близок!~ [BD56083] */
  IF ~~ THEN EXTERN ~BDCROMMU~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #56085 /* ~Я... Я помню. Кроммус... это ты? Я тебя вижу! О, Кроммус, моя любовь!~ [BD56085] */
  IF ~~ THEN EXTERN ~BDCROMMU~ 15
END
