// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SENJACK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SENJACK~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #28564 /* ~Приветствую и рад встрече, незнаком<MALEFEMALE>.~ [DN7] */
  IF ~~ THEN REPLY #28565 /* ~Приятная встреча, путник.~ */ GOTO 1
  IF ~  CheckStatGT(Player1,15,INT)
~ THEN REPLY #28566 /* ~Не подходи, путник. Что тебе надо?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #28567 /* ~Путник! Ха... что ж, это самое приятное слово, которым меня называли за последние несколько недель.~ [DN7A] */
  IF ~~ THEN EXTERN ~DOROTEA~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #28568 /* ~Эй, полегче, можно обойтись и без насилия. Отдавай свои вещи и будешь жить дальше.~ [DN9] */
  IF ~  NumInPartyGT(4)
~ THEN REPLY #28569 /* ~Тебе стоило бы быть поубедительнее, разбойник. Всего пятеро ваших против моей группы? Кажется, преимущество не на вашей стороне.~ */ EXTERN ~DOROTEA~ 1
  IF ~  NumInPartyLT(5)
~ THEN REPLY #28570 /* ~Только суньтесь, разбойники!~ */ EXTERN ~DOROTEA~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28571 /* ~Дорн! Ты ведь должен быть мертв, ну или гнить в тюрьме Лускана. Как ты нашел нас?~ [DN12] */
  IF ~~ THEN EXTERN ~DOROTEA~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28572 /* ~Что еще за ухаживания? Она бы никогда не стала связываться с полуорком, особенно когда у нее был я. Ты совсем не изменился, Дорн. Так же глуп, как и уродлив. Скажи ему, Доротея.~ [DN15] */
  IF ~~ THEN EXTERN ~DOROTEA~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #31189 /* ~Доротея, что ты такое говоришь?.. А! Уловка, ну конечно. Но грубый полукровка слишком глуп, чтобы сообразить, что к чему. Парни! Разберитесь тут!~ [DN17] */
  IF ~~ THEN EXTERN ~DORN~ 5
END
