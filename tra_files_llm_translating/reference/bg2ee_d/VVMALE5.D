// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVMALE5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVMALE5~

IF ~Global("AranFleeVamp","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #41397 /* ~Yes, retreat like the cowardly fools you are! Your guild is doomed to wither and die!~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN GOTO 1
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN GOTO 2
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41398 /* ~Do you see, <CHARNAME>? Do you see the cowardice? Whatever the mistress is planning cannot help but succeed. The Shadow Thieves are weak. The hunt continues!~ */
  IF ~~ THEN DO ~SetGlobal("VampShad6Escape","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #41399 /* ~Look on, bystander, and see who is the stronger here today. Remember this should you ever be in a position to choose your path. Onward to the hunt!~ */
  IF ~~ THEN DO ~SetGlobal("VampShad6Escape","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #41400 /* ~You are alone to face us now! Fight, and know you die for our cause, not yours!~ */
  IF ~~ THEN DO ~SetGlobal("VampShad6Hostile","GLOBAL",1)~ EXIT
END
