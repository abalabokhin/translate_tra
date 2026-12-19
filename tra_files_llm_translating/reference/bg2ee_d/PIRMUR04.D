// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR04~

IF ~~ THEN BEGIN 0 // from:
  SAY #54550 /* ~Nor I. To be safe, I suppose we should just kill <PRO_HIMHER>.~ */
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #54553 /* ~Ha! Fools! You know as well as I that the Lady does not tell you of all of her affairs. Stand down!~ */ GOTO 2
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #54554 /* ~Ha! Fools! You know as well as I that the Lady does not tell you of all of her affairs. Stand down!~ */ GOTO 9
  IF ~~ THEN REPLY #54555 /* ~Don't you think that you're overreacting?~ */ GOTO 7
  IF ~~ THEN REPLY #54556 /* ~Perhaps a bit of gold would change your mind.~ */ GOTO 8
  IF ~~ THEN REPLY #54558 /* ~Then die and Galvena with you!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.4
  SAY #54559 /* ~Captain Rerdes! Intruders!~ */
  IF ~~ THEN DO ~OpenDoor("Door01")
CreateCreature("pirmur05",[323.262],2)
SetGlobal("SpawnCaptain","GLOBAL",1)
SetGlobal("GalvenaHostile","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #54561 /* ~Well, I... uh... I guess not.~ */
  IF ~~ THEN REPLY #54562 /* ~Exactly, now stand aside. I wish to use the door that you are blocking.~ */ GOTO 4
  IF ~~ THEN REPLY #54563 /* ~Good. Now leave me be, or I'll have the Lady punish you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #54565 /* ~Yes, uh... <PRO_SIRMAAM>?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #54567 /* ~Hey! Employee or not, no one but the Lady may enter either her chambers or the prison cells! Get lost!~ */
  IF ~~ THEN REPLY #54570 /* ~I'm looking for a girl named Claire. Do you know where she is?~ */ GOTO 6
  IF ~~ THEN REPLY #54572 /* ~Fine. I'll leave.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #54573 /* ~Good, I've got better things to do than babysit newbies.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #54574 /* ~The Lady's taking care of her in the prison. You're not allowed in. Now get lost; we're busy.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #54579 /* ~Just doing our jobs! Captain Rerdes! Intruders!~ */
  IF ~~ THEN DO ~CreateCreature("pirmur05",[323.262],2)
SetGlobal("SpawnCaptain","GLOBAL",1)
OpenDoor("Door01")
SetGlobal("GalvenaHostile","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.3
  SAY #54582 /* ~You can't bribe us. The Lady would flay us alive. Let's kill this fool and get it over with. Captain Rerdes! Intruders!~ */
  IF ~~ THEN DO ~CreateCreature("pirmur05",[323.262],2)
SetGlobal("SpawnCaptain","GLOBAL",1)
OpenDoor("Door01")
SetGlobal("GalvenaHostile","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #54584 /* ~Nice try, idiot. Captain Rerdes! Intruders!~ */
  IF ~~ THEN DO ~CreateCreature("pirmur05",[323.262],2)
SetGlobal("SpawnCaptain","GLOBAL",1)
OpenDoor("Door01")
SetGlobal("GalvenaHostile","GLOBAL",1)~ EXIT
END

IF ~OR(2)
Global("GalvenaDoor","GLOBAL",1)
Global("GalvenaHostile","GLOBAL",1)
Global("SpawnCaptain","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #54589 /* ~What in the Hells are you doing?! Captain Rerdes! Intruders!~ */
  IF ~~ THEN DO ~CreateCreature("pirmur05",[323.262],2)
SetGlobal("SpawnCaptain","GLOBAL",1)
OpenDoor("Door01")
SetGlobal("GalvenaHostile","GLOBAL",1)~ EXIT
END

IF ~True()~ THEN BEGIN 11 // from:
  SAY #54596 /* ~Can't you see that I'm working? Get away before I give you a beating.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #54599 /* ~We'll show you the good time that your drunken clients can't, eh?~ */
  IF ~~ THEN EXTERN ~PIRCOR06~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #54601 /* ~Well, that's more like it! Give me one o' those mugs!~ */
  IF ~~ THEN EXTERN ~PIRMUR08~ 7
END

IF ~~ THEN BEGIN 14 // from:
  SAY #54603 /* ~Yes... pleasant... 'tis a bit hot in here... I just need to sit down for a moment...~ */
  IF ~~ THEN EXTERN ~PIRMUR08~ 8
END
