// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BANDCR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BANDCR~

IF ~  NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",5)
~ THEN BEGIN 0 // from:
  SAY #1871 /* ~Проклятье, Райкен, о чём ты только думал, приводя сюда пленника?! Нам негде его держать, да и следить за ним некому!~ */
  IF ~~ THEN DO ~SetGlobal("TazokSays","GLOBAL",1)
~ EXTERN ~RAIKEN~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1872 /* ~Ладно, посадим <PRO_HISHER> в пещеру позади лагеря. Но чтобы я ни звука от н<PRO_HISHER> не слышал, пока не придет Тазок, ясно?! Насчет пленников мы не договаривались. Это слишком рискованно.~ */
  IF ~~ THEN EXTERN ~TAZOK~ 0
END

IF ~  NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #1873 /* ~Райкен! Что это за бродяга, бес тебя раздери?! Ты рехнулся, что ли, кого-то сюда приводить?~ */
  IF ~~ THEN DO ~SetGlobal("TazokSays","GLOBAL",1)
~ EXTERN ~RAIKEN~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1874 /* ~Ладно, только позаботься о том, чтобы от н<PRO_HISHER> не было проблем, пока не прибудет Тазок, и сам не убедится, что <PRO_HESHE> нам подходит. Когда ты предстанешь перед полуогром, твоя истинная сущность разом наружу вылезет!~ */
  IF ~~ THEN JOURNAL #26856 /* ~Тазок и бандиты
Некто по имени Тазок, по-видимому, главарь бандитов.~ */ EXTERN ~TAZOK~ 3
END

IF ~  False()
NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #1877 /* ~Лазутчики! Лазутчики в лагере! К оружию! Подымайте свои сраные задницы, дьявол вас побери!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #1878 /* ~Глупо с твоей стороны было приходить сюда! Сдавайся и, быть может, ты умрешь быстро... после тщательного допроса, конечно же!~ */
  IF ~~ THEN REPLY #1964 /* ~Опусти свой клинок! Я сдаюсь!~ */ EXIT
  IF ~~ THEN REPLY #1965 /* ~Я не собираюсь молить о пощаде! Умрете вы все!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #1879 /* ~Ну что, парни, пора нам поразмяться! Убить <HISHER>!~ */
  IF ~~ THEN DO ~Enemy()
Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #1880 /* ~Что, во имя Девяти Кругов Ада, ты делаешь?!~ */
  IF ~~ THEN EXIT
END
