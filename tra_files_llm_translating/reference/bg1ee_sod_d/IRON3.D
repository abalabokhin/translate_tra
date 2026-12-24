// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON3~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #912 /* ~По какому поводу ты здесь? Надеюсь, у тебя веская причина, чтобы беспокоить меня!~ */
  IF ~~ THEN REPLY #913 /* ~Я здесь по делу. Хочу приобрести немного вашего железа.~ */ GOTO 1
  IF ~~ THEN REPLY #914 /* ~На самом деле, мне не нужен повод. Я здесь, чтобы убить тебя.~ */ GOTO 3
  IF ~~ THEN REPLY #3798 /* ~Я здесь, чтобы записаться в наемники.~ */ GOTO 1
  IF ~~ THEN REPLY #3799 /* ~Я здесь по особому заданию из Врат Балдура.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #3800 /* ~Вот еще. Сдавайся сейчас же.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #3801 /* ~Хорошо, проходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #3802 /* ~Мы еще посмотрим, кто сегодня умрет!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #6265 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9218 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
