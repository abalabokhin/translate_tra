// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PHLYDI2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PHLYDI2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16842 /* ~О! Привет. Тебе не попадалась моя книга? Постой. Нет, тебе ведь уже удалось найти ее, так ведь? Ох, ничего не понимаю. Тебя здесь уже давно не было, да?~ */
  IF ~~ THEN REPLY #16843 /* ~Да, меня не было здесь с тех пор, как умер Горион...~ */ GOTO 1
  IF ~~ THEN REPLY #16844 /* ~Никогда не меняйся, Флидия. Тебя любят такой, какая ты есть.~ */ GOTO 2
  IF ~~ THEN REPLY #16845 /* ~Нет, меня здесь не было, мне пришлось расследовать причины железного кризиса.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16846 /* ~Горион! Ну да, конечно! Прости, я опять проявила свое невежество... Горион был добрым и очень мудрым, и он воспитал тебя гораздо лучше, чем могла бы сделать это я.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16847 /* ~Этого достаточно, чтобы вогнать в краску даже такую старуху, как я. Горион научил тебя обаянию.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16848 /* ~Железный кризис? У нас железный кризис? Быстрее, кто-то должен предупредить об этом Смотрителя Врат!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #16851 /* ~Моя книга... Она у меня или нет?~ */
  IF ~~ THEN EXIT
END
