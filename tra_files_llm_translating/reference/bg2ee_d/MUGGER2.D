// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUGGER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUGGER2~

IF ~NumTimesTalkedTo(0)
!Dead("SlumsMugger4")
!StateCheck("SlumsMugger4",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #19525 /* ~Get 'im, Hugo! I wants 'is purse, I does!~ */
  IF ~~ THEN EXTERN ~MUGGER4~ 0
END

IF ~Dead("SlumsVictim")
!Dead("SlumsMugger4")
!StateCheck("SlumsMugger4",STATE_SLEEPING)
CombatCounter(0)~ THEN BEGIN 1 // from:
  SAY #19741 /* ~Does ye got it? Aye?~ */
  IF ~~ THEN EXTERN ~MUGGER4~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #19743 /* ~Then let's begone! Come, Hugo, run!~ */
  IF ~~ THEN DO ~SetGlobal("SlumsMugging","AR0400",0)
EscapeArea()
~ EXTERN ~MUGGER4~ 2
END
