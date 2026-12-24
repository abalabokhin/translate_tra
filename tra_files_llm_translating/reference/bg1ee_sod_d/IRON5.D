// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3899 /* ~Лучше бы у тебя была веская причина находиться здесь.~ */
  IF ~~ THEN REPLY #3915 /* ~Ну, вообще-то у меня ее нет. Это ведь не проблема, правда?~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #3925 /* ~Я здесь, чтобы приобрести немного железной руды.~ */ GOTO 1
  IF ~~ THEN REPLY #3927 /* ~Мне нужно увидеть хозяина шахт.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3963 /* ~Даваэорн ничего не говорил мне об этом. Думаю, ты лжешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3964 /* ~Даваэорн не любит незваных гостей.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6267 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9216 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
