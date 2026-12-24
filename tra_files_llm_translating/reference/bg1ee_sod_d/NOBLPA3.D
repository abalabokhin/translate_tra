// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBLPA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBLPA3~

IF ~~ THEN BEGIN 0 // from:
  SAY #11804 /* ~Как мы защитим себя с такой нехваткой железа? Где нам его взять?~ [PNOBL03] */
  IF ~~ THEN EXTERN ~NOBLPA2~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #11807 /* ~Похоже?! Это же смешно! Оставленные на теле метки и ЕСТЬ подпись Теневых Воров. Ты что, слепа и глупа, женщина?!~ [PNOBL06] */
  IF ~~ THEN EXTERN ~LIIA~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #11810 /* ~Заткнись! Пусть Саревок говорит.~ [PNOBL09] */
  IF ~~ THEN EXTERN ~SAREVO~ 7
END
