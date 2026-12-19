// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR05~

IF ~Global("SleepingPotionPlot","GLOBAL",6)~ THEN BEGIN 0 // from:
  SAY #54606 /* ~What is the meaning of this intrusion? You know that you are forbidden to enter the Lady's room, girl.~ */
  IF ~~ THEN EXTERN ~PIRCOR06~ 11
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54607 /* ~Did she? It is high time that my loyal service was recognized. Very well, let's have it. ~ */
  IF ~~ THEN EXTERN ~PIRCOR06~ 12
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54611 /* ~Who are those behind you? They should not be here. Get rid of them now!~ */
  IF ~~ THEN EXTERN ~PIRCOR06~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54612 /* ~All right, I suppose that you'll need the tankard back. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54613 /* ~It's good, but I...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54614 /* ~I... well this is...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #54615 /* ~...erghhh...~ */
  IF ~~ THEN DO ~SetGlobal("CaptainSleep","GLOBAL",1)
ChangeAnimationNoEffect("pirmur13")
~ EXIT
END

IF ~!Global("SleepingPotionPlot","GLOBAL",6)~ THEN BEGIN 7 // from:
  SAY #54617 /* ~By the gods! You have disgraced the Lady's room with your intrusion! Die!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
