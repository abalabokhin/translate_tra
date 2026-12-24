// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMGG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMGG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #965 /* ~Плата за вход составляет шесть золотых с каждой группы путников. Пожалуйста, сообщи, откуда ты.~ */
  IF ~~ THEN REPLY #967 /* ~Из Берегоста.~ */ DO ~TakePartyGold(6)
~ GOTO 1
  IF ~~ THEN REPLY #968 /* ~Из Амна.~ */ DO ~TakePartyGold(6)
~ GOTO 1
  IF ~~ THEN REPLY #969 /* ~Из Нашкеля.~ */ DO ~TakePartyGold(6)
~ GOTO 1
  IF ~~ THEN REPLY #970 /* ~Из загадочной страны шаловливых обнаженных нимф, где каждое твое желание исполняют лысые плачущие багбеары. Хе! Хе!~ */ DO ~TakePartyGold(6)
~ GOTO 2
  IF ~~ THEN REPLY #19352 /* ~Из Кендлкипа.~ */ DO ~TakePartyGold(6)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.4
  SAY #966 /* ~Подожди здесь, мой командир хочет поговорить с тобой.~ */
  IF ~~ THEN DO ~CreateCreature("SCAR",[1212.1150],S)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #971 /* ~Мне не нравится твой сарказм. Если не будешь сотрудничать, мне придется задержать тебя для разговора с моим командиром.~ */
  IF ~~ THEN DO ~CreateCreature("SCAR",[1212.1150],S)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6930 /* ~Я гордый представитель Пламенного Кулака. Наша штаб-квартира находится во Вратах Балдура, хотя мы также действуем в Берегосте и на территории при гостинице «Дружеская рука». Мы весьма обеспокоены внезапной нехваткой железа. Многие полагают, что Амн замышляет войну против нашего великого города. Если это действительно так, даже не могу представить, как мы справимся без такого важного ресурса, как железо.~ */
  IF ~~ THEN JOURNAL #6934 /* ~Под воздействием очарования солдат Пламенного Кулака сказал мне, что между Вратами Балдура и Амном растет напряжение. Кроме того, он отметил, что Пламенный Кулак отчаянно нуждается в железе.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9006 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
