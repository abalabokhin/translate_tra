// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOOBER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOOBER~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18494 /* ~Привет, я Нубер. Хорошее местечко, да?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #18497 /* ~Ну что, уже удалось убить каких-нибудь монстров?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #18498 /* ~Тебе доводилось бывать во Вратах Балдура? Вот я был там.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #18502 /* ~Фу, кажется, я во что-то наступил.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(4)
~ THEN BEGIN 4 // from:
  SAY #18507 /* ~Все в городе бросают в меня камни и говорят, что я их раздражаю.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(5)
~ THEN BEGIN 5 // from:
  SAY #18508 /* ~Сколько сейчас времени?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(6)
~ THEN BEGIN 6 // from:
  SAY #18509 /* ~Я уже так давно ни с кем не разговаривал, то есть... никогда!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(7)
~ THEN BEGIN 7 // from:
  SAY #18512 /* ~Для чего это большое оружие?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(8)
~ THEN BEGIN 8 // from:
  SAY #18514 /* ~Ты выглядишь очень глупо с такой расцветкой...~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(9)
~ THEN BEGIN 9 // from:
  SAY #18518 /* ~Я знавал одного парня по имени Дилби. Он тоже кидался в меня камнями. А ты будешь кидать в меня камни?~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToLT(31)
~ THEN BEGIN 10 // from:
  SAY #18521 /* ~И что теперь?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(31)
~ THEN BEGIN 11 // from:
  SAY #18522 /* ~Ну и терпение у тебя. Даже не знаю, что еще тебе сказать.~ */
  IF ~~ THEN DO ~AddexperienceParty(400)
EscapeArea()
~ EXIT
END
