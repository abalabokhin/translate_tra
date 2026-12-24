// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDEPHRIK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDEPHRIK~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #70078 /* ~Эй там! Вы тоже ищете Освободительный поход?~ */
  IF ~~ THEN REPLY #70079 /* ~Да.~ */ GOTO 1
  IF ~~ THEN REPLY #70080 /* ~ИСКАТЬ освободителей? Ты считаешь меня чокнутым?~ */ GOTO 1
  IF ~~ THEN REPLY #70081 /* ~Не разговаривай со мной, наёмник.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #70082 /* ~Они говорят, что Сияющая Леди платит... Эй, я знаю тебя! Ты <CHARNAME>! Ты убил Саревока и выкурил Корлаз из склепа. Ты заплатишь мне за всё!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #70084 /* ~Ах, я имел в виду... это же всего лишь работа. Ничего страшного, я найду другую. Не хочу никаких проблем. Занимайтесь своими делами, только оставьте меня в покое. Договорились?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #70083 /* ~О, простите меня, Ваше Высочество. Я не знал, что мы имеем дело с царственной персоной.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
