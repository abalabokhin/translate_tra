// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PNASHK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PNASHK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 4 even though they appear after this state */
~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #357 /* ~Странно, что скульптор Призм пропускает праздник, хотя он всегда был помешан на работе. Он пропадает уже целый месяц, но мне казалось, он всё же тут появится.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27367 /* ~Скульптор Призм
О скульпторе из Нашкеля по имени Призм толкует весь город. Говорят, он всегда был помешан на своей работе. Его никто не видел уже около месяца.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 4 even though they appear after this state */
~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #358 /* ~Местный скульптор сильно изменился после своей поездки в Эвереску.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27368 /* ~Скульптор Призм
Похоже, Призм сильно изменился после своей поездки в Эвереску.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 3 4 even though they appear after this state */
~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #359 /* ~Призм работает неестественно быстро, наверняка, это очень вредно для здоровья.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27369 /* ~Скульптор Призм
Призм чрезвычайно талантлив, он, как никто другой, создает свои произведения искусства с невероятной быстротой.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #360 /* ~Мою музу не привлекают такие, как ты.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #6359 /* ~Мне бы хотелось устроить для тебя частное представление, но, кажется, это не то, что тебе нужно. Мне жаль, что я не знаю интересных историй, из которых можно было бы почерпнуть что-нибудь полезное, но я ведь артист, а не бард.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9114 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
