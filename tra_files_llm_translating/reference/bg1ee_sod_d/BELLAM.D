// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BELLAM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BELLAM~

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,11)
~ THEN BEGIN 0 // from:
  SAY #15247 /* ~Меня послали предупредить тебя о Фандалине. Это могущественный паладин нашего города, он представляет для тебя серьезную опасность. Советую тебе избегать его.~ */
  IF ~~ THEN REPLY #15253 /* ~Спасибо за предупреждение, но прежде чем принять это к сведению, скажи, кто ты?~ */ GOTO 2
  IF ~~ THEN REPLY #15250 /* ~Спасибо за предупреждение, но я могу о себе позаботиться.~ */ GOTO 3
  IF ~~ THEN REPLY #15254 /* ~И где этот Фандалин, о котором ты говоришь?~ */ GOTO 4
END

IF ~  ReputationGT(Player1,10)
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #15255 /* ~Хорошего дня тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #15256 /* ~Просто друг.~ */
  IF ~~ THEN REPLY #15258 /* ~Что ж, спасибо, «друг», но я могу о себе позаботиться.~ */ GOTO 3
  IF ~~ THEN REPLY #15257 /* ~Ну, и где этот Фандалин, о котором ты говоришь?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #15261 /* ~Твое дело, но не говори, что тебя не предупреждали.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.1
  SAY #15262 /* ~Его обычно можно найти в какой-нибудь таверне рядом с доками, но я не рекомендую тебе этого делать. Если у тебя там дела, советую заняться ими после захода солнца.~ */
  IF ~~ THEN JOURNAL #26870 /* ~Фандалин
Беллами, весьма загадочный полурослик-бард, предупредил меня держаться подальше от паладина, который околачивается в одной из таверн у доков Врат Балдура. Его зовут Фандалин, и, судя по всему, моя репутация уже опередила меня.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15263 /* ~Будь осторожнее там.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #15264 /* ~Будь внимательнее там.~ */
  IF ~~ THEN EXIT
END
