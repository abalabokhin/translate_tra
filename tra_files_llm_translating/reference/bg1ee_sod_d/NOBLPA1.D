// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBLPA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBLPA1~

IF ~~ THEN BEGIN 0 // from:
  SAY #11802 /* ~Что с герцогом Эльтаном? Его состояние не улучшилось? Если он умрет, кто его заменит?~ [PNOBL01] */
  IF ~~ THEN EXTERN ~NOBLPA2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #11805 /* ~Энтара убили Теневые Воры, агенты Амна! Если для остальных это не очевидно, то для меня предельно ясно, что Амн хочет войны!~ [PNOBL04] */
  IF ~~ THEN EXTERN ~LIIA~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #11808 /* ~Да кому нужно направлять нас по ложному следу?!~ [PNOBL07] */
  IF ~~ THEN EXTERN ~BELT~ 3
END
