// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3895 /* ~Что ты делаешь в моей комнате?! Тебе нельзя здесь находиться!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6266 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9217 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
