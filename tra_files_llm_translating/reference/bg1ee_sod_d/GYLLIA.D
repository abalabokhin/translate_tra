// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GYLLIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GYLLIA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19515 /* ~О, привет! Присоединись ко мне на минутку, я настаиваю.~ */
  IF ~~ THEN REPLY #19516 /* ~Как же я могу отказаться, когда леди предлагает выпить?~ */ GOTO 1
  IF ~~ THEN REPLY #19517 /* ~Похоже, тебе здесь нравится...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19518 /* ~Ты просто душа компании, правда! Всё это напоминает мне время, когда Бетси и я всё еще были... О, я такая глупая... Я не знаю никакой Бетси! Хи-хи-хи... *икает*... Ух...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19519 /* ~Обожаю этот напиток, пила бы его каждый день! *икает* Еще не пришло время для лепешек, а?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
