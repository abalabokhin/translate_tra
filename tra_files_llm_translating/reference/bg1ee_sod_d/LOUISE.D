// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LOUISE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LOUISE~

IF ~  NumberOfTimesTalkedTo(0)
Global("TalkedToLaerta","GLOBAL",0)
!Dead("Laerta")
~ THEN BEGIN 0 // from:
  SAY #15302 /* ~Привет! Я Луиза. А это моя сестра-близняшка Лаэрта. Нам девять лет.~ */
  IF ~~ THEN EXTERN ~LAERTA~ 0
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #11785 /* ~Ты веришь нам насчет страшилы?~ */
  IF ~~ THEN EXIT
END
