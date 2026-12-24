// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BALORA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BALORA~

IF ~  InteractingWith("Edwin")
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #14403 /* ~Так значит, ты маг? Знавала я одного мага, но он был большим занудой. Ты совсем не такой.~ [ALORA27] */
  IF ~~ THEN EXTERN ~BEDWIN~ 3
END

IF ~  InteractingWith("Edwin")
~ THEN BEGIN 1 // from:
  SAY #14404 /* ~Улыбайся почаще, Эдвин. Тебе это идет.~ [ALORA28] */
  IF ~~ THEN EXTERN ~BEDWIN~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14405 /* ~Во всех есть что-то хорошее, просто нужно почаще улыбаться.~ [ALORA29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Garrick")
See("Eldoth")
~ THEN BEGIN 3 // from:
  SAY #14406 /* ~Сыграй еще раз, Гаррик. Мою любимую. Пожалуйста?~ [ALORA30] */
  IF ~~ THEN EXTERN ~BELDOT~ 4
END

IF ~  InteractingWith("Minsc")
~ THEN BEGIN 4 // from:
  SAY #14407 /* ~О-о! Это же умненький хомячок-толстячок! Кто это у нас тут пушистик Бу?~ [ALORA31] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14542 /* ~Во всех есть что-то хорошее, просто нужно почаще улыбаться.~ [ALORA29] */
  IF ~~ THEN EXTERN ~BEDWIN~ 13
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14544 /* ~Улыбайся почаще, Эдвин. Тебе это идет.~ [ALORA28] */
  IF ~~ THEN EXTERN ~BEDWIN~ 15
END
