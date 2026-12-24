// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MCOOK6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MCOOK6~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #8318 /* ~Вон с моей кухни! Если я поздно подам на стол, мне несдобровать! Должен настать очень холодный день, чтобы я согласился напоить пуншем прощелыгу, типа тебя!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8319 /* ~Эй, <GIRLBOY>, ты же не думаешь, что у меня слишком большой зад, правда? Моя жена постоянно твердит, что мне надо перестать пробовать еду, когда готовлю, но я не понимаю почему.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9182 /* ~Мои двери отныне закрыты для таких, как ты!~ */
  IF ~~ THEN EXIT
END
