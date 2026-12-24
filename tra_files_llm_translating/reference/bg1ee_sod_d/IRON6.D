// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON6~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3983 /* ~*фыркает* Эй. Ты здесь, чтобы насладиться чудом черного лотоса? Того, что у меня есть, хватит на всех... Погоди-ка, ты же не из моего подразделения!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #9214 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9215 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
