// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DRUID2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DRUID2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #341 /* ~Что ты делаешь в нашей священной обители? Твое посягательство не допустимо. Я архидруид этого леса, а таких, как ты, следует изгнать отсюда, чтобы уберечь Клоаквуд от еще большего вреда.~ */
  IF ~~ THEN REPLY #10096 /* ~Такие, как я? О чём ты говоришь?~ */ GOTO 3
  IF ~~ THEN REPLY #10097 /* ~Архидруид?! Ха! Не смеши меня.~ */ GOTO 4
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6125 /* ~Я друид леса Клоаквуда. Мой вышестоящий — друид Сенияд. Могу сообщить тебе лишь то, что недавно какие-то люди построили форт в северо-восточной части леса.~ */
  IF ~~ THEN JOURNAL #6590 /* ~Друиды сказали мне, что у Железного Трона есть база на северо-востоке Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8980 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #10098 /* ~Не пытайся обмануть меня, только те из Железного Трона бродят сейчас по этому лесу.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #10099 /* ~Ты пожалеешь о своих словах!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
