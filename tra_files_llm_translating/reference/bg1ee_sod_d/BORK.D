// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BORK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BORK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8358 /* ~Приветствую тебя! Уверен, тебе уже доводилось слышать о таверне «Стыдливая русалка» ранее и в результате найти ее. Случайно сюда редко кто попадает. Порой, находиться здесь бывает опасно. По крайней мере, твой кошелек здесь не слишком-то хорошо защищен.~ */
  IF ~~ THEN REPLY #15319 /* ~Покажи, что ты можешь здесь предложить?~ */ DO ~StartStore("tav0114",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15320 /* ~До свидания.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8359 /* ~Добро пожаловать. Только постарайся не устраивать тут «беспорядки» слишком уж часто. Мы и так теряем много клиентов из-за их профессии, не хватало еще терять их, когда они отдыхают.~ */
  IF ~~ THEN REPLY #15321 /* ~Покажи, что ты можешь здесь предложить?~ */ DO ~StartStore("tav0114",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15322 /* ~Увидимся позже.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8360 /* ~Добро пожаловать. Здесь рады видеть, даже сволочь, типа тебя. И не смотри на меня так возмущенно, как будто не можешь принять столь незначительную правду, как то, что сегодня вечером ты наверняка покинешь это место, будучи уже трупом. Кроме того, тебе уже давно пора было бы к этому привыкнуть.~ */
  IF ~~ THEN REPLY #15324 /* ~Что ты можешь здесь предложить?~ */ DO ~StartStore("tav0114",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15325 /* ~Я не собираюсь просто стоять здесь и выслушивать подобные оскорбления в свой адрес. До свидания!~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8942 /* ~Не имеет значения, друзья мы или нет. Я ко всем отношусь одинаково. «Стыдливая русалка» приютит всех, кто не хочет, чтобы их делами интересовались.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8943 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END
