// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HAIRTO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HAIRTO~

IF ~~ THEN BEGIN 0 // from:
  SAY #688 /* ~Ага, твоя платить... 200 за все головы или терять головы!~ */
  IF ~  PartyGoldGT(199)
~ THEN REPLY #6979 /* ~Да! Я заплачу! Только дайте мне идти своей дорогой!~ */ DO ~TakePartyGold(200)
~ GOTO 2
  IF ~~ THEN REPLY #6980 /* ~200 золотых — не слишком ли это много? Я хочу сказать, по мне разве видно, что у меня может быть столько денег?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #689 /* ~Хорошо, может 200 золота это много. Тогда твоя платить... 100 золота!~ */
  IF ~~ THEN EXTERN ~GNARL~ 1
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #690 /* ~Хорошо, твоя проходить, да?~ */
  IF ~~ THEN EXTERN ~GNARL~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #691 /* ~Теперь уходи, умная голова, пока мы не взять плату за стоять здесь!~ */
  IF ~~ THEN DO ~ActionOverride("Gnarl",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #692 /* ~Ага! Мы твоя убивать, забирать вещи и всё равно получать золото! Тупая голова!~ */
  IF ~~ THEN DO ~ActionOverride("Gnarl",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #693 /* ~Ага, твоя умный! Мы всё равно забирать голова и получать много золота!~ */
  IF ~~ THEN DO ~ActionOverride("Gnarl",Enemy())
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #6988 /* ~Твоя надо было бежать, пока мы давать шанс, а теперь мы забирать твои деньги и твоя голова!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
