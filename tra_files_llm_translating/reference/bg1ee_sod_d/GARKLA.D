// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARKLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARKLA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19949 /* ~Ты здесь, чтобы издеваться над Гарклаксом! Клан Гарклакса в этой пещере уже слишком давно. Дай нам выйти или умри!~ */
  IF ~~ THEN REPLY #19951 /* ~Извини, уродливый гнолл, но сегодня вы отсюда не выйдете.~ */ GOTO 1
  IF ~~ THEN REPLY #19953 /* ~И почему же вы здесь?~ */ GOTO 2
  IF ~~ THEN REPLY #19954 /* ~Конечно, можете идти, и я тоже пойду.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19955 /* ~Тогда и ты отсюда не выйдешь!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19956 /* ~Мы здесь из-за беспорядка, который устроили в лагере! Большая драка две ночи назад. Тебе об этом должно быть известно... если только ты не из Черных Когтей. Ты неправильно пахнешь. Ты умрешь!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19958 /* ~Ты неправильно пахнешь. Ты пахнешь страхом. Ты не из Черных Когтей, ты из чужих!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
