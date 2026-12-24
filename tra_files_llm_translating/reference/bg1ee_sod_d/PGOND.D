// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PGOND.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PGOND~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7478 /* ~Добро пожаловать в Высший Зал Чудес. Надеюсь, ты здесь, чтобы почтить Гонда, Божество Вдохновения! Если тебе требуется что-нибудь от меня, только попроси. Если нет, можешь поклоняться Чудотворцу, сколько тебе будет угодно.~ */
  IF ~~ THEN REPLY #15345 /* ~Какие услуги здесь предоставляются?~ */ DO ~StartStore("tem0131",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15347 /* ~На данный момент мне ничего не нужно.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7479 /* ~Пусть Чудотворец направляет тебя на твоем пути!~ */
  IF ~~ THEN EXIT
END
