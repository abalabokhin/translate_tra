// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DCOWL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCOWL1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22298 /* ~Hold! How dare you intrude on my studies!~ */
  IF ~~ THEN REPLY #22299 /* ~I am here to end your life, Cowled Wizard!~ */ GOTO 1
  IF ~~ THEN REPLY #22300 /* ~Oh? Pardon me, then, I'll be on my way.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22301 /* ~Bah! I'll not suffer such insolence!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22302 /* ~Out, then! Out you go or you shall suffer the wrath of my great magic!~ */
  IF ~~ THEN DO ~SetGlobal("RayicWaits","GLOBAL",1)
~ EXIT
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #22304 /* ~You were warned! Now I, Rayic Gethras, shall deal with you as the ignorant peasant that you are!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Enemy()
~ EXIT
END
