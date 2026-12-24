// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #23634 /* ~Стой, где стоишь, незнаком<MALEFEMALE>! У меня есть к тебе вопросы, и ты ответишь на них быстро и точно или умрешь. Сразу предупреждаю, я владею сильной магией и смогу различить любую ложь, которую ты попытаешься сказать.~ */
  IF ~~ THEN REPLY #23639 /* ~Кто ты, собственно, такой и что ты делаешь на ледяном острове посреди океана?~ */ GOTO 1
  IF ~~ THEN REPLY #23642 /* ~Мое имя <CHARNAME>, и я здесь, чтобы найти плащ, украденный у Шандалара.~ */ GOTO 2
  IF ~~ THEN REPLY #23646 /* ~Я Динклемус Литлог, и я ищу здесь священного сурка.~ */ GOTO 3
  IF ~~ THEN REPLY #23648 /* ~Я здесь в ловушке так же, как и ты. Один могущественный маг разгневался на меня и перенес сюда в качестве наказания.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23651 /* ~Я Гаран, я оказался в ловушке на этом проклятом острове, когда пытался телепортироваться из Мазтики в Вотердип. Но не ты здесь задаешь вопросы. И я еще не услышал ответа на свой вопрос. Отвечай немедленно, или пострадаешь от последствий.~ */
  IF ~~ THEN REPLY #23652 /* ~Мое имя <CHARNAME>, и я здесь, чтобы найти плащ, украденный у Шандалара.~ */ GOTO 2
  IF ~~ THEN REPLY #23653 /* ~Я Динклемус Литлог, и я ищу здесь священного сурка.~ */ GOTO 3
  IF ~~ THEN REPLY #23654 /* ~Я здесь в ловушке так же, как и ты. Один могущественный маг разгневался на меня и перенес сюда в качестве наказания.~ */ GOTO 4
  IF ~~ THEN REPLY #23655 /* ~Что ты делал в Мазтике?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #23658 /* ~Так ты здесь, чтобы забрать плащ Шандалара, да? Что ж, должно быть, он дал тебе кое-что, что поможет тебе выбраться с этого острова, и я собираюсь это кое-что у тебя забрать. Приготовься к смерти, тупица!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("ankheg",[912.1057],S)
CreateCreature("ankheg",[822.1029],S)
CreateCreature("ankheg",[1198.1011],S)
CreateCreature("ankheg",[1220.1172],S)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #23660 /* ~Эта шутка станет последней в твоей жизни. А теперь УМРИ!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("ankheg",[912.1057],S)
CreateCreature("ankheg",[822.1029],S)
CreateCreature("ankheg",[1198.1011],S)
CreateCreature("ankheg",[1220.1172],S)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2
  SAY #23661 /* ~Тьфу! От тебя нет никакого проку... разве что стать пищей для моих зверушек. Вперед, мои питомцы, можете полакомиться, вы же любите всяких жалких искателей приключений.~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("ankheg",[912.1057],S)
CreateCreature("ankheg",[822.1029],S)
CreateCreature("ankheg",[1198.1011],S)
CreateCreature("ankheg",[1220.1172],S)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #23663 /* ~Я же сказал тебе, что я здесь задаю вопросы! Твоя глупость очень дорого тебе обойдется!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("ankheg",[912.1057],S)
CreateCreature("ankheg",[822.1029],S)
CreateCreature("ankheg",[1198.1011],S)
CreateCreature("ankheg",[1220.1172],S)
~ EXIT
END
