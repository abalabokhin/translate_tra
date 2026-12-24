// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EDWINP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EDWINP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15463 /* ~Ты как раз вовремя! Прожди я еще хоть одну минуту, тебе пришлось бы пожалеть об этом! В путь!~ */
  IF ~~ THEN REPLY #15464 /* ~Ты весьма самоуверен. У меня пока нет желания брать тебя с собой.~ */ GOTO 2
  IF ~~ THEN REPLY #15465 /* ~Хоть я и не в восторге от твоих манер, но мне нужны твои таланты. Добро пожаловать обратно.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #15466 /* ~Не нужно любезностей. (Я буду терпеть <HISHER> общество лишь потому, что от н<HISHER> есть польза.)~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #15467 /* ~Снова прогоняешь меня? Не нужно испытывать мое терпение! Я буду ждать здесь, но не мешкай!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 3 // from:
  SAY #15434 /* ~Ты хочешь, чтобы я ушел? Я сделаю это, но только потому, что сейчас это совпадает с моими целями. (Я буду ждать здесь, но терпением я не отличаюсь.)~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 4 // from:
  SAY #15435 /* ~Ты собираешься выгнать меня, будто какого-то слугу? (Кое-кто заплатит потом за свою наглость!)~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END
