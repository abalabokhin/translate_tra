// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBLPA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBLPA~

IF ~~ THEN BEGIN 0 // from:
  SAY #2302 /* ~Что с герцогом Эльтаном? Его состояние не улучшилось? Если он умрет, кто его заменит?~ [PNOBL01] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2303 /* ~Ходят слухи, что в Амне идет военная мобилизация. Почему мы тогда не готовимся к войне?~ [PNOBL02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #2304 /* ~Как мы защитим себя с такой нехваткой железа? Где нам его взять?~ [PNOBL03] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2305 /* ~Энтара убили Теневые Воры, агенты Амна! Если для остальных это не очевидно, то для меня предельно ясно, что Амн хочет войны!~ [PNOBL04] */
  IF ~~ THEN EXTERN ~LIIA~ 1
END

IF ~~ THEN BEGIN 4 // from: 7.0
  SAY #2306 /* ~Я считаю, что Эльтана отравили агенты Теневых Воров. Они явно пытаются лишить нас предводителей.~ [PNOBL05] */
  IF ~~ THEN EXTERN ~BELT~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2307 /* ~Похоже?! Это же смешно! Оставленные на теле метки и ЕСТЬ подпись Теневых Воров. Ты что, слепа и глупа, женщина?!~ [PNOBL06] */
  IF ~~ THEN EXTERN ~LIIA~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2308 /* ~Да кому нужно направлять нас по ложному следу?!~ [PNOBL07] */
  IF ~~ THEN EXTERN ~BELT~ 3
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #2309 /* ~Что насчет Зентарима? Я слышал, они могут иметь отношение ко всему этому.~ [PNOBL08] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2310 /* ~Заткнись! Пусть Саревок говорит.~ [PNOBL09] */
  IF ~~ THEN EXTERN ~SAREVO~ 7
END

IF ~~ THEN BEGIN 9 // from:
  SAY #2311 /* ~УБИЙЦЫ! Во дворце убийцы!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #2312 /* ~Белт и Лийя мертвы. Они оба мертвы!~ */
  IF ~~ THEN EXIT
END
