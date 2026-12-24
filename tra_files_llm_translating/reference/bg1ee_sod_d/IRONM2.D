// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRONM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRONM2~

IF ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,24,GOLD)
~ THEN BEGIN 0 // from:
  SAY #7657 /* ~Эй, <GIRLBOY>, почему бы тебе не взять эти 25 золотых и не уйти? Желаю приятно провести время.~ */
  IF ~~ THEN DO ~GivePartyGold(25)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #7654 /* ~Что тебе может быть нужно в обеденных комнатах? Немедленно уходи, пока я не вышвырнул тебя отсюда.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 2 // from:
  SAY #7655 /* ~Не понимаю, почему тебе так хочется, чтобы эта комната насквозь провоняла. Тебе нужно пойти и помыться.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 3 // from:
  SAY #9206 /* ~Отвали! Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #7656 /* ~Хватит доставать меня, невоспитанная деревенщина.~ */
  IF ~~ THEN EXIT
END
