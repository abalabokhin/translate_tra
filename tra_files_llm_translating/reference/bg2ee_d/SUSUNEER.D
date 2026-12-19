// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUSUNEER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUSUNEER~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #57742 /* ~What audacity, <CHARNAME>! You continue to surprise me.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57743 /* ~But it ends here. Irenicus must not be disturbed during his ritual.~ */
  IF ~~ THEN REPLY #57744 /* ~What ritual? What is he planning now?~ */ GOTO 2
  IF ~~ THEN REPLY #57745 /* ~You cannot stop me, slave. Your master does not realize what power I wield.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57746 /* ~What does is matter, <CHARNAME>? You'll soon be dead!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #57747 /* ~His curse is lifted. You are nothing next to Irenicus. He need not even be bothered, for I shall kill you myself.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
