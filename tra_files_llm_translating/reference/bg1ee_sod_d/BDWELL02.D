// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWELL02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWELL02~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50822 /* ~АУЧ!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50823 /* ~ТЫ КИНУЛ В МЕНЯ ОРУЖИЕ? ЭТО ВЫЗОВ?~ */
  IF ~~ THEN REPLY #50824 /* ~Уверяю тебя, это вышло случайно! Я только хотел посмотреть, что произойдёт.~ */ GOTO 2
  IF ~~ THEN REPLY #50825 /* ~Жить в колодце? Это безопасно? Что если кто-то опустошит тебя?~ */ GOTO 2
  IF ~~ THEN REPLY #50826 /* ~Именно. Готовься к смерти!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #50827 /* ~НИ СЛОВА БОЛЬШЕ! ТВОЁ ВТОРЖЕНИЕ ДОЛЖНО БЫТЬ НАКАЗАНО!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
