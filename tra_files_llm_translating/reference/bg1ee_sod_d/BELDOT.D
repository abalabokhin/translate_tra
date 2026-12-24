// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BELDOT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BELDOT~

IF ~~ THEN BEGIN 0 // from:
  SAY #14430 /* ~Ски, мой ангелочек, женщина должна знать свое место.~ [ELDOT27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14431 /* ~Ски, не доставай меня сейчас.~ [ELDOT28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14432 /* ~Помолчи, Ски! Твое мнение никого не интересует.~ [ELDOT29] */
  IF ~~ THEN EXTERN ~BSKIE~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14433 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14434 /* ~Прекрати ныть, баба.~ [ELDOT31] */
  IF ~~ THEN EXTERN ~BGARRI~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14546 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14547 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14548 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 3
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14549 /* ~Прекрати ныть, баба.~ [ELDOT31] */
  IF ~~ THEN EXTERN ~BSHART~ 4
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14550 /* ~Прекрати ныть, баба.~ [ELDOT31] */
  IF ~~ THEN EXTERN ~BSHART~ 5
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14559 /* ~Помолчи, Ски! Твое мнение никого не интересует.~ [ELDOT29] */
  IF ~~ THEN EXTERN ~BGARRI~ 3
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14560 /* ~Помолчи, Ски! Твое мнение никого не интересует.~ [ELDOT29] */
  IF ~~ THEN EXTERN ~BGARRI~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #14610 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 3
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14611 /* ~Шар-Тил, твой удел — печь пироги и рожать детей. А теперь заткнись.~ [ELDOT30] */
  IF ~~ THEN EXTERN ~BSHART~ 10
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14614 /* ~Прекрати ныть, баба.~ [ELDOT31] */
  IF ~~ THEN EXTERN ~BSHART~ 11
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14617 /* ~Помолчи, Ски! Твое мнение никого не интересует.~ [ELDOT29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #14618 /* ~Прекрати ныть, баба.~ [ELDOT31] */
  IF ~~ THEN EXTERN ~BSKIE~ 2
END

IF ~  InteractingWith("Sharteel")
RandomNum(3,1)
~ THEN BEGIN 17 // from:
  SAY #16373 /* ~Главное в жизни — искусно притворяться.~ [ELDOT26] */
  IF ~~ THEN EXTERN ~BSHART~ 6
END

IF ~  InteractingWith("Sharteel")
RandomNum(3,2)
~ THEN BEGIN 18 // from:
  SAY #16374 /* ~Только недалекие личности не судят по внешности.~ [ELDOT25] */
  IF ~~ THEN EXTERN ~BSHART~ 7
END

IF ~  InteractingWith("Sharteel")
RandomNum(3,3)
~ THEN BEGIN 19 // from:
  SAY #16375 /* ~Нет ни добра, ни зла. Есть только удовольствие и скука.~ [ELDOT24] */
  IF ~~ THEN EXTERN ~BSHART~ 8
END

IF ~  InteractingWith("Sharteel")
~ THEN BEGIN 20 // from:
  SAY #16376 /* ~Нет ни добра, ни зла. Есть только удовольствие и скука.~ [ELDOT24] */
  IF ~~ THEN EXTERN ~BSHART~ 9
END

IF ~  InteractingWith("Xan")
RandomNum(2,1)
~ THEN BEGIN 21 // from:
  SAY #16377 /* ~Главное в жизни — искусно притворяться.~ [ELDOT26] */
  IF ~~ THEN EXTERN ~BXANNN~ 0
END

IF ~  InteractingWith("Xan")
~ THEN BEGIN 22 // from:
  SAY #16378 /* ~Только недалекие личности не судят по внешности.~ [ELDOT25] */
  IF ~~ THEN EXTERN ~BXANNN~ 2
END
