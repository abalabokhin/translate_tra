// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8323 /* ~Я знаю, что в таверне «Игривый осетр» всё гораздо дешевле, чем в гостинице «Шлем и плащ», но это не значит, что я буду делить с тобой одну комнату! Убирайся отсюда! Я первый ее занял!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #8324 /* ~Можешь оставаться в моей комнате столько, сколько захочешь, я люблю большую компанию.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9178 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END
