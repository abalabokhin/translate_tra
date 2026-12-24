// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSNORGA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSNORGA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #64096 /* ~Ты убил клан! Мы убьем тебя!~ [BD64096] */
  IF ~~ THEN REPLY #64097 /* ~Я не хотел причинять вреда клану. Я искал старый храм, а они на меня напали.~ */ GOTO 1
  IF ~~ THEN REPLY #64098 /* ~Ты можешь попробовать меня убить, но я бы не советовал.~ */ GOTO 2
  IF ~~ THEN REPLY #64099 /* ~Умри, мерзкая тварь.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #64100 /* ~Жрецы храма дают Сноргашу пищу и оружие. Заставляют исчезать раны. Сказали нам убивать посторонних, и они не причиняют нам боли. Так что мы причиним боль ТЕБЕ!~ [BD64100] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #64101 /* ~Ты глуп и мал! Умри!~ [BD64101] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
