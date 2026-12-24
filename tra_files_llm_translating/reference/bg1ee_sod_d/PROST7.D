// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST7~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8307 /* ~Эй, тупица! Отойди назад! Ты толкаешь меня.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8308 /* ~Меня не будет волновать, приятно ли тебе глазеть на меня, пока я не увижу мешок с монетами.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8309 /* ~Не связывайся с этими подзаборными девками. Они ничего не умеют, в отличие от меня.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 3 // from:
  SAY #8310 /* ~Эй! Не распугивай моих клиентов, вонючка!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8311 /* ~Охрана! Вы, идиоты, позволили ворюге затесаться среди нас!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8312 /* ~Стража! Скорее! Убивают!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #8313 /* ~Могу лишь посоветовать тебе, быть поосторожнее со Слитом и Кристин, любовь моя. Они чокнутые.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9099 /* ~Только подойди ко мне еще раз, и я подам твои потроха на блюде!~ */
  IF ~~ THEN EXIT
END
