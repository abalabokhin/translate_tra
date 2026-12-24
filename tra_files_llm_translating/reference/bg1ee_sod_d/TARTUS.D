// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TARTUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TARTUS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18889 /* ~О, как же я хочу, чтобы закончился этот ужасный железный кризис! На днях я купил себе новое зеркало, и клянусь, рама растрескалась раньше, чем стекло! Честно говоря, я даже не знаю, как мы, дворяне, сможем жить в таких условиях.~ */
  IF ~~ THEN REPLY #18893 /* ~Этот железный кризис нанес ущерб не только твоему мелкому тщеславию.~ */ GOTO 1
  IF ~~ THEN REPLY #19050 /* ~Разбить зеркало... Семь лет удачи не будет, и еще десять лет металла...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19051 /* ~Нет, пока что нет. А теперь всего хорошего и до свидания!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19052 /* ~Еще десять? Металла? Да ведь тогда этот регион будет проклят на многие поколения!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
