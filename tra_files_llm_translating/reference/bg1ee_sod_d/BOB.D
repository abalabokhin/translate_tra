// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BOB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BOB~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18628 /* ~Наконец-то! Хоть кто-то пришел спасти нас.~ */
  IF ~~ THEN REPLY #18629 /* ~Тебе известно что-нибудь о том, что здесь происходит?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18630 /* ~Конечно, мне известно, что тут происходит. Что ты хочешь узнать?~ */
  IF ~~ THEN REPLY #18632 /* ~Что насчет пропавших шахтеров?~ */ GOTO 2
  IF ~~ THEN REPLY #18633 /* ~Ты слышал о каких-нибудь существах в этих шахтах?~ */ GOTO 3
  IF ~~ THEN REPLY #18634 /* ~Что насчет руды?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18635 /* ~А, ты про этих. Я предупреждал их прежде, чем они отправились туда. По крайней мере, попытался. Наверное, там внизу живет дракон, который всех убивает. Наверное, ему не нравится, что мы добываем руду под его холмом. Вот бедолага.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26885 /* ~Исследование шахт Нашкеля
Дракон в шахтах? Не может такого быть!~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18636 /* ~Только про дракона. Вообще-то я его не видел, но что еще могло убить этих шахтеров?~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26885 /* ~Исследование шахт Нашкеля
Дракон в шахтах? Не может такого быть!~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #18637 /* ~О, мы больше не отправляем так много, как раньше. Хотя, учитывая нехватку рабочих, наши дела идут не совсем плохо.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26886 /* ~Исследование шахт Нашкеля
Добыча руды в шахтах снизилась на порядок, всё из-за недостатка рабочих.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END
