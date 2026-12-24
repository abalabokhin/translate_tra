// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL05.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL05~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62703 /* ~Не могу поверить! Ты действительно герой Врат Балдура!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62704 /* ~У Саревока никогда не было шанса против кого-то, подобного вам! ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62705 /* ~Мы все в безопасности, когда вы в нашем городе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62706 /* ~Вы поцелуете моё дитя? Он дома, но если подождёте здесь я приведу его.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62707 /* ~С того момента, как я увидел вас, я знал, что вы настоящий герой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62708 /* ~Хорошо знать, что люди, подобные вам, есть ещё в мире.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62709 /* ~Ты в момент разберёшься с Каэлар! «Сияющую леди» мне в зад!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62710 /* ~Когда мой ребёнок вырастет, я надеюсь он станет таким, как ты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62711 /* ~Я знаю, что вы сделали для Нашкеля. Спасибо вам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62712 /* ~Вы не так высоки, как я представлял. Но зато шире.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62713 /* ~Ваше имя будет вписано в историю. Вы великий мужчина.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62714 /* ~Ты одиночка? Ха! Я знал это.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62715 /* ~Нам пригодится парочка таких как вы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62716 /* ~Вы спасли наш город! Тройное ура в честь героя Врат!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62717 /* ~Благодаря тебе, город все еще держится, и лучше, чем когда-либо.~ */
  IF ~~ THEN EXIT
END
