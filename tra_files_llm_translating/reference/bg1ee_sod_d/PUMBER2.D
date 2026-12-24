// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PUMBER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PUMBER2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #8532 /* ~Ступай осторожнее в доме Королевы-Стервы. Заканчивай свои дела и уходи, иначе она найдет способ утопить тебя даже в самой сухой пустыне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8533 /* ~Стой! Тебе нельзя здесь находиться! Тебе довелось навлечь на себя гнев Королевы Вод!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
