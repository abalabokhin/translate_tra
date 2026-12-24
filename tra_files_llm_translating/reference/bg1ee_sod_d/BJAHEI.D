// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BJAHEI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BJAHEI~

IF ~  InteractingWith("Khalid")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14445 /* ~Кхалид, мой дорогой, чтобы развязать тебе язык, нужен моряк, знающий толк в узлах.~ [JAHER27] */
  IF ~~ THEN EXTERN ~BKHALI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14446 /* ~Невыносимой?~ [JAHER28] */
  IF ~~ THEN EXTERN ~BKHALI~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14447 /* ~Прекрасной?~ [JAHER29] */
  IF ~~ THEN EXTERN ~BKHALI~ 2
END

IF ~  InteractingWith("Xzar")
RandomNum(2,1)
~ THEN BEGIN 3 // from:
  SAY #14448 /* ~Как ты можешь утверждать, что сражаешься со злом, когда ты сам его воплощение?~ [JAHER30] */
  IF ~~ THEN EXTERN ~BXZAR~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14449 /* ~Я не знаю твоих целей, но по духу ты напоминаешь зентийцев. Уф, это отвратительно.~ [JAHER31] */
  IF ~~ THEN EXTERN ~BXZAR~ 4
END

IF ~  InteractingWith("Khalid")
RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #14561 /* ~Кхалид, мой дорогой, чтобы развязать тебе язык, нужен моряк, знающий толк в узлах.~ [JAHER27] */
  IF ~~ THEN EXTERN ~BKHALI~ 5
END

IF ~  InteractingWith("Xzar")
~ THEN BEGIN 6 // from:
  SAY #14563 /* ~Как ты можешь утверждать, что сражаешься со злом, когда ты сам его воплощение?~ [JAHER30] */
  IF ~~ THEN EXTERN ~BXZAR~ 5
END

IF ~  InteractingWith("Khalid")
RandomNum(3,3)
~ THEN BEGIN 7 // from:
  SAY #16367 /* ~Разве у шиповника нет колючек? Разве крапива не умеет обжигать? Природа должна быть хорошо вооружена, как и ее слуги!~ [JAHER34] */
  IF ~~ THEN EXTERN ~BKHALI~ 6
END

IF ~  InteractingWith("Khalid")
~ THEN BEGIN 8 // from:
  SAY #16368 /* ~Разве у шиповника нет колючек? Разве крапива не умеет обжигать? Природа должна быть хорошо вооружена, как и ее слуги!~ [JAHER34] */
  IF ~~ THEN EXTERN ~BKHALI~ 7
END
