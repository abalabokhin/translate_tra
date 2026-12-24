// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POISOD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POISOD~

IF ~~ THEN BEGIN 0 // from:
  SAY #9283 /* ~Пожалуйста... та стая гноллов, они... отравили меня. Не было ли у них склянки? В ней должно быть противоядие. Пожалуйста...~ */
  IF ~~ THEN EXTERN ~VOICE~ 21
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9284 /* ~Прошу тебя... прояви милосердие... Иначе я умру.~ */
  IF ~~ THEN REPLY #9286 /* ~Моя судьба важнее, чем твоя жалкая жизнь. Пока.~ */ EXTERN ~VOICE~ 22
  IF ~~ THEN REPLY #9287 /* ~Я не могу отказать этому умирающему! Ему зелье нужнее, чем мне!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #9285 /* ~Благодарю. Твой поступок и есть мое противоядие. Пусть кровь отца не испортит его дитя!~ */
  IF ~~ THEN EXTERN ~VOICE~ 23
END
