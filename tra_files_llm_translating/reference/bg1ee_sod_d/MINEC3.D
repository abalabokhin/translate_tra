// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINEC3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINEC3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #4372 /* ~Кажется, я не видел тебя раньше, ты из новых наемников Даваэорна?~ */
  IF ~~ THEN REPLY #4378 /* ~Да, так и есть, я из новеньких. Может, подскажешь, где я могу найти Даваэорна?~ */ GOTO 1
  IF ~~ THEN REPLY #4382 /* ~На самом деле, я странствую в поисках приключений. Я здесь, чтобы освободить вас всех от рабства Железного Трона. Скажи, где я могу найти хозяина шахт.~ */ GOTO 2
  IF ~~ THEN REPLY #4386 /* ~Отвали. Нет, нет, нет, не-е-ет, нет!~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4388 /* ~Почему ты задаешь мне такой вопрос? Я ничего не знаю. Просто оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4389 /* ~Эй, это отличные новости. Если тебе нужен Даваэорн, то лучше посмотреть на четвертом уровне. Это секретный уровень, так что найти его будет непросто.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27270 /* ~Затопление шахт Клоаквуда
Один из шахтеров сообщил мне, что хозяин шахт обитает на четвертом уровне.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #6304 /* ~Я всего лишь бедный несчастный шахтер и почти ничего не знаю. Мне очень жаль.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9158 /* ~Отвали! Рядом с тобой я чувствую себя не лучше, чем со своими поработителями!~ */
  IF ~~ THEN EXIT
END
