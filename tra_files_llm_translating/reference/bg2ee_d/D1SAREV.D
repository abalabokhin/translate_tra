// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : D1SAREV.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~D1SAREV~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #66213 /* ~But not all of us died. Some of us used the chaos to escape, to flee.~ [D1SARE01] */
  IF ~~ THEN EXTERN ~D1GORI~ 4
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66215 /* ~He could only save one; there was no time for more. But I was there as well.~ [D1SARE02] */
  IF ~~ THEN EXTERN ~D1GORI~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66217 /* ~He left *me* behind, saving you instead.~ [D1SARE03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #66219 /* ~And so I fled on my own, raised by foster parents in the Iron Throne.~ [D1SARE04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66221 /* ~It mattered not. I killed Gorion in the end.~ [D1SARE05] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut217e")~ EXIT
END
