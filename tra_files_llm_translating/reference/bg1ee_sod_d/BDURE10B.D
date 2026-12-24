// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE10B.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE10B~

IF ~~ THEN BEGIN 0 // from:
  SAY #69922 /* ~Подожди секундочку, Штумфель. Я видел этого путешественника раньше... Я видел его, когда выполнял кое-какую работу для Железного Трона.... О боги, это он! Герой Врат, убийца Саревока!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69923 /* ~Я НЕ ХОЧУ УМЕРЕТЬ КАК САРЕВОК.~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE10","GLOBAL",2)
~ EXIT
END
