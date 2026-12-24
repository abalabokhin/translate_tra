// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SPRAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SPRAT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17932 /* ~Времени нет, времени нет! Бегу с донесением! Спешу в Амн сообщить об ужасных обстоятельствах! Набеги бандитов учащаются, запасы руды уменьшаются, и все готовы взяться за оружие из-за нехватки оружия. Неудивительно, что отношения между странами накалены до предела. Я спешу в Амн!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
