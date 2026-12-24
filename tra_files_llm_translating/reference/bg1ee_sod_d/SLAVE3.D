// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SLAVE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SLAVE3~

IF ~~ THEN BEGIN 0 // from:
  SAY #4416 /* ~Во имя всех богов, мы спасены! О, спасибо, спасибо тебе! Я всегда буду помнить это. Никогда не забуду твоего милосердия.~ */
  IF ~~ THEN REPLY #4417 /* ~Я здесь не для того, чтобы спасать вас, идиот! Вернись обратно в свою клетку.~ */ GOTO 1
  IF ~~ THEN REPLY #4418 /* ~Можешь идти, но будь осторожен, на верхних уровнях еще могли остаться стражники.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4419 /* ~Ты здесь не для того, чтобы спасти нас? Но я... я думал, что ты искате<SONDAUGHTER> приключений. Как жестока порой бывает судьба.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #6399 /* ~Я ничего не знаю, я просто раб.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9079 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
