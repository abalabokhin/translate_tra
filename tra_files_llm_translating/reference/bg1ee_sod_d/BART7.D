// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART7~

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8320 /* ~Привет и добро пожаловать. Бар и кухня в твоем распоряжении, но если выпьешь лишнего, будь осторожнее с мебелью. Мы только на прошлой неделе всё заменили, после того как у нас тут произошла неудачная встреча головы одного клиента с кое-какими элементами обстановки. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15326 /* ~Да.~ */ DO ~StartStore("inn0103",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15067 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8321 /* ~Хм? Здравствуй. Постарайся следить за порядком в комнатах, мы не слишком-то часто в них убираемся. Не то чтобы по тебе было видно, что... в смысле... я хотел сказать, что... Эх, да пошло оно всё к планам! Просто постарайся не создавать проблем, пока ты здесь. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15068 /* ~Да.~ */ DO ~StartStore("inn0103",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15069 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8322 /* ~Надеюсь, у тебя есть золото, раз ты беспокоишь меня? Хорошо, можешь оставаться. Но не сомневайся, если пропадет хоть один столовый прибор, я тебя четвертую, пока ты будешь спать. Это не то место, где следует воровать вилки и ложки, знаешь ли. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15070 /* ~Да.~ */ DO ~StartStore("inn0103",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15071 /* ~Нет.~ */ EXIT
END
