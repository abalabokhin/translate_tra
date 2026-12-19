// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVTANOV.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVTANOV~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41348 /* ~You! Stand and declare your allegiance! Are you Shadow Thief?~ */
  IF ~~ THEN REPLY #41350 /* ~What? Why are you asking?~ */ GOTO 1
  IF ~~ THEN REPLY #41351 /* ~Out of my way. I have no time for this.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #41352 /* ~A yes or no is all that is required! Declare your allegiance! Are you Shadow Thief?~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN REPLY #41354 /* ~Yes, I currently work for the Shadow Thieves.~ */ GOTO 2
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN REPLY #41355 /* ~Yes, I currently work for the Shadow Thieves.~ */ GOTO 3
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN REPLY #41356 /* ~Yes, I currently work for the Shadow Thieves.~ */ GOTO 3
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN REPLY #41358 /* ~I do not have allegiance to any such guild.~ */ GOTO 4
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN REPLY #41359 /* ~I do not have allegiance to any such guild.~ */ GOTO 5
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN REPLY #41360 /* ~I do not have allegiance to any such guild.~ */ GOTO 7
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN REPLY #41361 /* ~I work for Mistress Bodhi. Are you threatening me?~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #41364 /* ~Then you are to renounce your guild and join with us, or you will die! Is that... wait... I know you. You are <CHARNAME>, and you serve the mistress.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2 7.0
  SAY #41365 /* ~You will die for your association! We would recruit you, but our last have not been shipped yet. Let havoc serve as well as defecting members. Die and feed us!~ */
  IF ~~ THEN DO ~ActionOverride("vvmale3",Enemy())
ActionOverride("vvmale4",Enemy())
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.3
  SAY #41366 /* ~Then flee this place. Our hunt continues, and if we do not find what we wish, we may take it out upon those that stand by. Wait, I know you. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.4
  SAY #41367 /* ~Then run, and do not turn back. If we do not find the prey we seek, we may have to turn upon those standing by.~ */
  IF ~~ THEN DO ~ActionOverride("vvmale3",EscapeArea())
ActionOverride("vvmale4",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0 4.0
  SAY #41373 /* ~You are wise to keep your link to her secret, but now is not the time. We would have had to kill you for certain. Go. We will continue our hunt elsewhere.~ */
  IF ~~ THEN DO ~ActionOverride("vvmale3",EscapeArea())
ActionOverride("vvmale4",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.5
  SAY #41381 /* ~Lies. We have observed all that come and go from the guild of shadow. The question was to allow you honor in death. It is wasted, I see.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 1.6
  SAY #41382 /* ~Certainly not, but such tactics serve to spook even the most stalwart Shadow Thief. The hunt has been good tonight. Go, and see the mistress's will be done.~ */
  IF ~~ THEN DO ~ActionOverride("vvmale3",EscapeArea())
ActionOverride("vvmale4",EscapeArea())
EscapeArea()~ EXIT
END
