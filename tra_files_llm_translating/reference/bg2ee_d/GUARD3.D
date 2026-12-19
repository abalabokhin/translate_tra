// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GUARD3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GUARD3~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #16880 /* ~You! What are you doing down here?! This is a restricted area! Leave immediately or face the consequences!~ */
  IF ~~ THEN REPLY #16881 /* ~What's going on down here? What are all these cells?~ */ GOTO 1
  IF ~~ THEN REPLY #16882 /* ~Who are you, might I ask?~ */ GOTO 1
  IF ~~ THEN REPLY #16883 /* ~I'm allowed to be here. I'm one of Lehtinan's special guests.~ */ GOTO 1
  IF ~~ THEN REPLY #16884 /* ~I'll go where I like. Stand aside!~ */ GOTO 1
  IF ~~ THEN REPLY #16885 /* ~All right, all right, I'm leaving. No need to get violent.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #16886 /* ~I warned you, fool! Guards! Intruders!~ */
  IF ~~ THEN DO ~ChangeAIScript("",CLASS)
SetGlobal("CopperGuards","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.4
  SAY #16887 /* ~Leave immediately!~ */
  IF ~~ THEN DO ~StartTimer(1,5)
~ EXIT
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #16890 /* ~You have been warned! Guards! Intruders!~ */
  IF ~~ THEN DO ~ChangeAIScript("",CLASS)
SetGlobal("CopperGuards","GLOBAL",1)
Enemy()
~ EXIT
END
