// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WASLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WASLEEP~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #10167 /* ~<CHARNAME>, я вынужден попросить тебя не осквернять территорию крепости, отдыхая под открытым небом. Винтроп с радостью предоставит тебе комнату по разумной цене.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #10168 /* ~<CHARNAME>, неужели тебе обязательно спать под открытым небом? Пожалуйста, зайди в гостиницу к Винтропу, если тебе нужно место для отдыха.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
