// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AJANTJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AJANTJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16621 /* ~Связаться с тобой было ниже моего достоинства. И теперь я должен положить конец твоим злодеяниям!~ */
  IF ~~ THEN DO ~SetGlobal("AjantisLeave","GLOBAL",1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16623 /* ~Но... но... мы же были одной командой... мы были связаны... честью! *вздыхает* Почему всегда всё так сложно?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("AjantP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28322 /* ~Что ты делаешь, <CHARNAME>? Он явно служит злу. Предупреждаю, не связывайся с ним.~ */
  IF ~  !InParty("YESLICK")
~ THEN EXTERN ~DORN~ 12
  IF ~  InParty("YESLICK")
~ THEN EXTERN ~YESLIJ~ 4
END

IF ~  Global("AjantisLikeNotDorn","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #28323 /* ~<CHARNAME>, ты позволишь этому преступнику присоединиться к нам? Он разбойник и к тому же убийца! Черному стражу не место среди нас!~ */
  IF ~~ THEN REPLY #28324 /* ~Успокойся, Аянтис. Дорн — могучий воин и станет ценным союзником.~ */ DO ~SetGlobal("AjantisLikeNotDorn","GLOBAL",2)
~ EXTERN ~DORNJ~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28325 /* ~Нет! Я не намерен это терпеть! <CHARNAME>, я не останусь с тобой, если ты примешь предложение этого... этого... чудовища!~ */
  IF ~~ THEN REPLY #28326 /* ~Твои идеалы настолько ослепили тебя, что ты даже не видишь потрясающую возможность, когда она предоставляется?~ */ GOTO 5
  IF ~~ THEN REPLY #28327 /* ~Не сомневаюсь, мы сможем прийти к какому-нибудь компромиссу.~ */ GOTO 6
  IF ~~ THEN REPLY #28328 /* ~Хорошо. Уходи.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #28329 /* ~Мои идеалы? Возможно, я и ослеплен. Но я ослеплен своими обязательствами перед Хелмом, искать и уничтожать зло, где бы оно ни находилось. Стойте на месте!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #28330 /* ~Я не пойду на компромисс с таким злом! Я не смогу переступить через свои моральные принципы, чтобы смириться с присутствием подобной личности. Нет, это зашло уже слишком далеко. Я уничтожу тебя, Дорн, и покончу с твоим злом!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #28331 /* ~Ясно. Если хочешь, чтобы всё было именно так, я последую твоему решению. Ты больше не увидишь меня, <CHARNAME>. Надеюсь, ты не опустишься на самое дно этого злого пути.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #31476 /* ~Хорошо сказано, брат Расаад.~ */
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 8
  IF ~  !InParty("KHALID")
~ THEN EXTERN ~RASAADJ~ 15
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32164 /* ~За меня поручатся все, кто меня знает. Я выше твоих осуждений, полуорк.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 267
END
