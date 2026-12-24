// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDINFECT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDINFECT~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #48126 /* ~А-а-а! Я весь горю!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #48127 /* ~Боль... я больше не выдержу!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #48128 /* ~Если я умру, сообщи моим детям, что я буду присматривать за ними.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #48129 /* ~Воды, прошу... воды...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #48130 /* ~Просто дай мне умереть. Я готов.~ */
  IF ~~ THEN EXIT
END
