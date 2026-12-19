// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFUED09.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFUED09~

IF ~Global("talkedNow","LOCALS",1)
!Dead("trfued10")~ THEN BEGIN 0 // from:
  SAY #45216 /* ~Get away from me, Alibakkar scum! I'll not have your filthy hands upon me!~ */
  IF ~~ THEN EXTERN ~TRFUED10~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45218 /* ~Do not speak to me like that! I serve the first noble family of Trademeet!~ */
  IF ~~ THEN EXTERN ~TRFUED10~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45220 /* ~Laugh at me, eh? I'll show you who's the commoner, Alibakkar whoreson!~ */
  IF ~~ THEN DO ~SetGlobal("fight","LOCALS",1)~ EXIT
END

IF ~Dead("trfued10")~ THEN BEGIN 3 // from:
  SAY #45221 /* ~Hah! That shows him! The Lurraxols are the only true noble family in Trademeet and should be respected as such!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
