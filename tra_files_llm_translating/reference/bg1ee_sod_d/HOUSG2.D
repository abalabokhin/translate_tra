// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG2~

IF ~~ THEN BEGIN 0 // from:
  SAY #8119 /* ~Ага, мы следим за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8120 /* ~Хе-хе, как форель.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8121 /* ~Тебе лучше его послушаться. Он больной на всю голову. Хе-хе.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8126 /* ~Я тут весь день стою и почти ничего не знаю. Есть бандиты, есть нехватка железа, но об этом и так всем известно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9249 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #112 /* ~Хе-хе.~ */
  IF ~~ THEN EXIT
END
