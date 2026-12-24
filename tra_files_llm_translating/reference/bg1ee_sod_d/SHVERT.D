// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHVERT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHVERT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19878 /* ~Ос-становись, бледное дитя.~ */
  IF ~~ THEN REPLY #19886 /* ~Твоя плоть! Она зеленая, живая и... и копошащаяся! Что сделало тебя таким?~ */ GOTO 1
  IF ~~ THEN REPLY #19894 /* ~Отойди в сторону и дай мне пройти... Я не боюсь тебя.~ */ GOTO 2
  IF ~~ THEN REPLY #19904 /* ~Мне доводилось слышать, что среди испарений канализации водятся мерзкие твари, и теперь я вижу это собственными глазами. Позволь избавить тебя от страданий, кем бы ты ни был.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19913 /* ~Глупое соз-здание, ты путаешь... *хлюпает* благос-словение с-с проклятием... *хлюпает* Что ес-сть чахлая плоть перед лицом такой ос-слепительной крас-соты? Это Шлюмпша с-сделал меня таким, и ты получишь благос-словение, ес-сли он одарит тебя тем же...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19914 /* ~Да, тогда так тому и быть. Так и быть... Тебе будут рады здес-сь, с-среди жителей канализ-зации. Эх, так и быть...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19915 /* ~Ха, ничтожес-ство с поверхнос-сти! Мы, дети Шлюмпши, ос-свободилис-сь от приторного с-страха с-смерти. Ха-ха, хи-хи-хи...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
