// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SORCED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SORCED~

IF ~~ THEN BEGIN 0 // from:
  SAY #9274 /* ~Юное создание! Пожалуйста, остановись ненадолго. Мне нужна твоя помощь. Я стар и умираю... у меня осталась лишь одна надежда. В моей комнате... есть зачарованная свеча. В ней сохранилось одно заклинание исполнения желания. Я сам слишком слаб, чтобы за ней сходить, а ты можешь.~ */
  IF ~~ THEN EXTERN ~VOICE~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9275 /* ~Эта свеча — моя последняя надежда, дитя. Пожалуйста, принеси ее мне.~ */
  IF ~~ THEN EXTERN ~VOICE~ 10
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9276 /* ~Благодарю тебя. Я словно возродился. Тебе удалось воспротивиться великому искушению ради незнакомца. Редкое проявление сострадания для того, чья судьба предначертана.~ */
  IF ~~ THEN EXTERN ~VOICE~ 13
END
