// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE8~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8138 /* ~Что ты здесь делаешь?! Это мой дом... был мой... Думаю, уже не имеет значения, войдешь ты сюда или нет. Моя семья уже уехала во Врата Балдура к родственникам, и я скоро к ним присоединюсь. Я не буду чувствовать себя в безопасности, пока мы все не окажемся за стенами Врат Балдура. Заходи, если хочешь, красть всё равно нечего.~ */
  IF ~~ THEN JOURNAL #27281 /* ~Неприятности в регионе
Набеги бандитов действительно создали панику среди жителей Берегоста.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",3)
~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8139 /* ~Не мешай мне, я собираю вещи.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8141 /* ~Было очень приятно так по-дружески пообщаться, но мне скоро нужно будет уходить. Если хочешь пойти со мной, собирайся побыстрее.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9049 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
