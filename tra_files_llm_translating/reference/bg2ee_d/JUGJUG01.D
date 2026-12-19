// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JUGJUG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JUGJUG01~

IF ~NumTimesTalkedTo(0)
!Dead("jermien")
!StateCheck("jermien",STATE_SLEEPING)
Global("JuggernautAlive","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #33781 /* ~...mmm... mmmMMMWWaarrRR?~ */
  IF ~~ THEN EXTERN ~JUGJER01~ 27
END

IF ~~ THEN BEGIN 1 // from:
  SAY #33783 /* ~RRRAAAUUGH!~ */
  IF ~~ THEN DO ~Enemy()
~ EXTERN ~JUGJER01~ 28
END
