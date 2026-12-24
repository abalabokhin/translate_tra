// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBLPA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBLPA2~

IF ~~ THEN BEGIN 0 // from:
  SAY #11803 /* ~А как насчет слухов о том, что в Амне идет военная мобилизация? Почему мы тогда не готовимся к войне?~ [PNOBL02] */
  IF ~~ THEN EXTERN ~NOBLPA3~ 0
END

IF ~~ THEN BEGIN 1 // from: 2.0
  SAY #11806 /* ~Я считаю, что Эльтана отравили агенты Теневых Воров. Они явно пытаются лишить нас предводителей.~ [PNOBL05] */
  IF ~~ THEN EXTERN ~BELT~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #11809 /* ~Что насчет Зентарима? Я слышал, они могут иметь отношение ко всему этому.~ [PNOBL08] */
  IF ~~ THEN GOTO 1
END
