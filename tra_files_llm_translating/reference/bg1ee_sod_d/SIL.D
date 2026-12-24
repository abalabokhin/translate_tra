// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SIL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SIL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2011 /* ~Тебе здесь не место. Это дом племени Сил! Ты заплатишь за свое вторжение, сухопутная крыса!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #2013 /* ~Ты игнорируешь наши предупреждения, но, возможно, ты просто сомневаешься в их серьезности. Говорю тебе, это наши земли, и тебе здесь не рады! Возвращайся туда, откуда держишь путь, пока еще можешь!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2014 /* ~Ты не понимаешь, что тебе лучше уйти отсюда?~ */
  IF ~~ THEN EXTERN ~CHARMC~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2015 /* ~Пойми, тебе лучше уйти прямо сейчас.~ */
  IF ~~ THEN EXTERN ~CHARMC~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2016 /* ~Твои друзья всё никак не уходят, так что стоит поторопить их. Ты же не хочешь, чтобы они пострадали.~ */
  IF ~~ THEN EXTERN ~CHARMC~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2017 /* ~Если они не позволят тебе уйти, значит, их не волнует твоя безопасность.~ */
  IF ~~ THEN EXTERN ~CHARMC~ 3
END

IF ~~ THEN BEGIN 6 // from: 8.2
  SAY #2018 /* ~У меня есть предложение, если у тебя, конечно, хватит ума, чтобы принять его. Уходи, и мы возродим твоих товарищей. Останешься — разделишь их судьбу!~ */
  IF ~~ THEN REPLY #2019 /* ~Извиняюсь за вторжение на вашу территорию. Я немедленно ухожу и не побеспокою вас снова.~ */ EXIT
  IF ~~ THEN REPLY #2020 /* ~Нет! Я буду драться до последнего!~ */ EXIT
  IF ~~ THEN REPLY #2021 /* ~Я лучше умру, чем сдамся!~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2023 /* ~А теперь иди!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2024 /* ~С твоей стороны глупо вернуться сюда! Это нарушило наше уединение, и ты за это заплатишь!~ */
  IF ~~ THEN REPLY #2025 /* ~Уступи, иначе проиграете бой и расстанетесь с жизнями!~ */ GOTO 9
  IF ~~ THEN REPLY #2027 /* ~Уступи, иначе проиграете бой и расстанетесь с жизнями!~ */ GOTO 11
  IF ~~ THEN REPLY #2026 /* ~Победа за вами! Не добивайте, я сдаюсь!~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #2028 /* ~Тебе удалось одолеть нас. Можешь пройти, но с этих пор я буду плевать тебе под ноги и порочить твое имя!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #2029 /* ~Мы сражаемся без причины. Проходи и убирайся отсюда, если тебе нужно только это!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #2030 /* ~Твое присутствие оскверняет наш дом! Ты не пройдешь!~ */
  IF ~~ THEN EXIT
END
