// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8348 /* ~Отвали от меня, тупица! Нечего совать нос в мои дела!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8349 /* ~Сомневаюсь, что поговорив с кем-то, ты сможешь узнать много нового, ведь Леди не поет. Если ее голос не вернется, некоторые обитатели глубин уже никогда не будут прежними.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8350 /* ~Заткните этого долбаного барда, пока я не засунул ему в глотку свой сапог!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 3 // from:
  SAY #8351 /* ~Я с большим удовольствием послушаю долбаную тишину, которой мы обязаны исчезновением Леди, чем твой кошачий концерт! Не заставляй меня повторять это!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8373 /* ~Эй, <GIRLBOY>, нам надо заглянуть в Нижний Погреб и снять классных девочек. Как насчет этого?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9177 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END
