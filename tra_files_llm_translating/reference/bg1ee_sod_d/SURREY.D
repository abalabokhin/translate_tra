// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SURREY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SURREY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18638 /* ~А, новое лицо в этом глухом месте. Подходи, давай поболтаем немного.~ */
  IF ~~ THEN REPLY #18639 /* ~Что привело тебя сюда, путешественник?~ */ GOTO 1
  IF ~~ THEN REPLY #18640 /* ~Нет, спасибо, я сегодня не в настроении разговаривать.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18646 /* ~Я был подмастерьем у кузнеца Таэрома Фуйруима в Берегосте. А в связи с нынешней ситуацией с железом, я подумал, что мне лучше отправиться в другое место. Может быть, в Вотердип. У Таэрома и так теперь проблем хватает...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18654 /* ~Понимаю. На дорогах неспокойно, поэтому сейчас самое время выложить несколько монет за комнату.~ */
  IF ~~ THEN EXIT
END
