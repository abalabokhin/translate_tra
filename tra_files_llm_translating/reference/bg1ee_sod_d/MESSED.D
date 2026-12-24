// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MESSED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MESSED~

IF ~~ THEN BEGIN 0 // from:
  SAY #9267 /* ~Приветствую! Я ищу кое-кого, чтобы доставить подарок. Рог, если конкретней.~ */
  IF ~~ THEN EXTERN ~VOICE~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9268 /* ~Я ищу Первого Чтеца великой библиотеки. Может, ты знаешь, где он? Эта вещь его по праву, и я не могу отдать ее никому другому.~ */
  IF ~~ THEN EXTERN ~VOICE~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9269 /* ~Ты утверждаешь, что исполняешь обязанности Первого Чтеца?~ */
  IF ~~ THEN REPLY #9272 /* ~Да, это меня ты ищешь.~ */ GOTO 3
  IF ~~ THEN REPLY #9273 /* ~Нет, и я не знаю, где он.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #9270 /* ~Тогда у меня есть для тебя послание.~ */
  IF ~~ THEN DO ~Kill(Myself)
~ EXTERN ~VOICE~ 7
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #9271 /* ~Дар, что я несу, тебе не нужен. Я ухожу.~ */
  IF ~~ THEN EXTERN ~VOICE~ 8
END
