// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NANTRI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NANTRI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  Gender(LastTalkedToBy,FEMALE)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8397 /* ~Приветствую, миледи. Надеюсь, пребывание в таверне «Три старых бочонка» будет для вас таким же спокойным, как и в любом месте, которое вы когда-либо называли своим домом. Старый Нантрин позаботится об этом. Что вам угодно?~ */
  IF ~~ THEN REPLY #15311 /* ~Какая провизия у тебя есть?~ */ DO ~StartStore("Inn0119",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15312 /* ~На данный момент мне ничего не нужно.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  Gender(LastTalkedToBy,MALE)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8398 /* ~Приветствую, милорд. Надеюсь, пребывание в таверне «Три старых бочонка» будет для вас таким же спокойным, как и в любом месте, которое вы когда-либо называли своим домом. Старый Нантрин позаботится об этом. Что вам угодно?~ */
  IF ~~ THEN REPLY #15315 /* ~Какая провизия у тебя есть?~ */ DO ~StartStore("Inn0119",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15316 /* ~Прямо сейчас мне ничего не нужно.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 2 // from:
  SAY #8399 /* ~Ты выглядишь, будто спокойная жизнь — это не для тебя. Что ж, а здесь, в таверне «Три старых бочонка», всё как раз именно так. Если ты ищешь нечто иное, тебе лучше продолжить свой путь, потому что тут тебе этого не найти.~ */
  IF ~~ THEN REPLY #15317 /* ~Не мог бы ты показать, какая провизия у тебя есть?~ */ DO ~StartStore("Inn0119",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15318 /* ~Я просто пойду дальше.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #8400 /* ~Скажу тебе прямо и честно, чтобы всё было ясно сразу. Это ТИХОЕ место, и тех, кому это не по нраву, мы обычно «провожаем» до дверей. Если тебе повезет, после этого ты всё еще сможешь передвигаться самостоятельно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #9150 /* ~Можешь оставаться здесь, сколько захочешь, только, пожалуйста, веди себя тихо. Мы в таверне любим покой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9151 /* ~Тебе здесь больше не рады! Уходи!~ */
  IF ~~ THEN EXIT
END
