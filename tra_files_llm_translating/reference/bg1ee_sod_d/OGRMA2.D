// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OGRMA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OGRMA2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3803 /* ~Так значит, ты хочешь взглянуть на мою работу? Впечатляет, не правда ли? Парень слева от меня кричал довольно долго, пока, наконец, не сдох. Ха-ха-ха-ха!~ */
  IF ~~ THEN REPLY #3804 /* ~Ну, это действительно впечатляет, да. Мне пора идти.~ */ GOTO 1
  IF ~~ THEN REPLY #3805 /* ~Мне дали распоряжение, чтобы ты освободил пленников. Пожалуйста, сделай это сейчас же.~ */ GOTO 2
  IF ~~ THEN REPLY #3806 /* ~Мерзкое животное. В отличие от жалкого раба, которого ты замучил, я могу дать тебе отпор!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #3807 /* ~Конечно, хотя я весьма разочарован, что у тебя не оказалось времени оценить произведения моего искусства.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #3808 /* ~Не думаю, что у тебя было такое распоряжение. Более того, мне кажется, тебе вообще не положено здесь находиться.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #3809 /* ~Тогда покажи, что ты можешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6327 /* ~~ */
  IF ~~ THEN EXIT
END
