// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOPPSE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOPPSE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #972 /* ~Не так уж много млекопитающих осталось в живых. Мы почти закончили.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #973 /* ~Нам всё еще нужно остерегаться, некоторые из предводителей приматов начинают интересоваться странными действиями этой организации.~ */
  IF ~~ THEN JOURNAL #6588 /* ~Исходя из того, что мне удалось услышать, здание компании Семь Солнц наполнено монстрами, способными изменять свой облик.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 2 // from:
  SAY #974 /* ~Часть клана во главе с Джаседом перешла к следующей цели. Я почти сочувствую людям, ведь скоро их перебьют, как скот.~ */
  IF ~~ THEN JOURNAL #6588 /* ~Исходя из того, что мне удалось услышать, здание компании Семь Солнц наполнено монстрами, способными изменять свой облик.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #975 /* ~Примат Джассо опять плохо себя ведет. Он попытался сбежать из своей комнаты, так что мы перевели его в подвал. Не понимаю, почему бы нам просто не убить это мясо.~ */
  IF ~~ THEN JOURNAL #6589 /* ~Глава компании Семь Солнц заточен в подвале здания Семи Солнц.~ */ GOTO 4
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 4 // from: 3.0
  SAY #976 /* ~Нам нужны его сведения об организации, иначе нас быстро обнаружат.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #977 /* ~Наш клан мог бы справиться лучше, чем примат Риелтар. Он хорошо платит, но он слаб, в отличие от своего сына, который силен.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #978 /* ~Саревок очень силен, да-а-а.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 7 // from:
  SAY #979 /* ~Ты умрешь за это вторжение, мясо! С-с-с-с-с.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #980 /* ~Не думай, что тебе удастся спастись, мясо. Мы придем за тобой, и ты так и не узнаешь, кто мы. С-с-с-с-с.~ */
  IF ~~ THEN EXIT
END
