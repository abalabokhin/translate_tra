// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FCOOK3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FCOOK3~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7638 /* ~Я должна извиниться за своего парня, Джона. Он быстро выходит из себя. Лучше не попадаться ему на глаза, когда он в таком настроении.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7639 /* ~Извини, но сейчас у меня нет для тебя еды.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7640 /* ~Я простая повариха, что я могу знать?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8992 /* ~Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
