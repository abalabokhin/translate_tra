// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BANDCT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BANDCT~

IF ~  NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #1882 /* ~Проклятье, Тевен, о чём ты только думал, приводя сюда пленника?! Нам негде его держать, да и следить за ним некому!~ */
  IF ~~ THEN DO ~SetGlobal("TazokSays","GLOBAL",1)
~ EXTERN ~TEVEN~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1883 /* ~Ладно, посадим <PRO_HISHER> в пещеру позади лагеря. Но чтобы я ни звука от н<PRO_HISHER> не слышал, пока не придет Тазок, ясно?! Насчет пленников мы не договаривались. Это слишком рискованно.~ */
  IF ~~ THEN EXTERN ~TAZOK~ 33
END

IF ~  NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #1884 /* ~Тевен! Что это за бродяга, бес тебя раздери?! Ты рехнулся, что ли, кого-то сюда приводить?~ */
  IF ~~ THEN DO ~SetGlobal("TazokSays","GLOBAL",1)
~ EXTERN ~TEVEN~ 14
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1885 /* ~Ладно, только позаботься о том, чтобы от н<PRO_HISHER> не было проблем, пока не прибудет Тазок, и сам не убедится, что <PRO_HESHE> нам подходит. Когда ты предстанешь перед полуогром, твоя истинная сущность разом наружу вылезет!~ */
  IF ~~ THEN JOURNAL #26856 /* ~Тазок и бандиты
Некто по имени Тазок, по-видимому, главарь бандитов.~ */ EXTERN ~TAZOK~ 17
END

IF ~  NumberOfTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #1888 /* ~Лазутчики! Лазутчики в лагере! К оружию! Подымайте свои сраные задницы, дьявол вас побери!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1889 /* ~Глупо с твоей стороны было приходить сюда! Сдавайся и, быть может, ты умрешь быстро... после тщательного допроса, конечно же!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1890 /* ~Ну что, парни, пора нам поразмяться! Убить <HISHER>!~ */
  IF ~~ THEN DO ~Enemy()
Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #1891 /* ~Что, во имя Девяти Кругов Ада, ты делаешь?!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #5772 /* ~Я капитан отряда наемников, известных как Черные Когти. Нас наняли, чтобы срывать поставки железа по всему Прибрежному Пути. Нам было сказано, что за это платит Зентарим, но я подозреваю, что на самом деле тут замешан кто-то еще.~ */
  IF ~~ THEN JOURNAL #26857 /* ~Тазок и бандиты
Рядовые наемники Черных Когтей считают, что их нанял Зентарим, чтобы устраивать беспорядки вдоль Прибрежного Пути.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #8929 /* ~Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
