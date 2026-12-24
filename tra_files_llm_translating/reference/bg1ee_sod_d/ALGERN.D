// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ALGERN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ALGERN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15114 /* ~Это моя комната, и я не жду гостей. А теперь оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15115 /* ~Тебя послала Фейркас, ведь так?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #15116 /* ~Ворюга!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15117 /* ~Хр-р-р... хр-р-р... хр-р-р...~ */
  IF ~~ THEN EXIT
END
