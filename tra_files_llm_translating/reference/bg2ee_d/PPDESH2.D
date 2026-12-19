// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDESH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDESH2~

IF ~Global("AsylumPlot","GLOBAL",75)~ THEN BEGIN 0 // from:
  SAY #45829 /* ~Saemon Havarian! ~ [DESHAR08] */
  IF ~~ THEN EXTERN ~PPSAEM3~ 37
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45910 /* ~You'll stand where you are, Havarian! You've gone too far this time! ~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 38
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45912 /* ~Your pretty words are wasted on me, cur. I have seen your like a dozen times over and buried them all!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #45913 /* ~I am lord of this isle, and yet you have undermined my authority at every turn! Trading falsehoods, cuckoldry, and now my ship suffers your touch!~ */
  IF ~!Dead("ppgirl")~ THEN EXTERN ~PPGIRL~ 11
  IF ~Dead("ppgirl")~ THEN GOTO 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45915 /* ~Your mouth is no better! How else would he have got the gate horn if not by taking your company again?!~ */
  IF ~~ THEN EXTERN ~PPGIRL~ 12
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45917 /* ~Madam, you are a ravening ditch pig.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut41p")~ EXIT
END

IF ~Global("AsylumPlot","GLOBAL",76)~ THEN BEGIN 6 // from: 8.0
  SAY #45918 /* ~You have brought me to the brink of madness, Saemon Havarian, and now I will repay you!~ [DESHAR09] */
  IF ~~ THEN EXTERN ~PPSAEM3~ 39
END

IF ~~ THEN BEGIN 7 // from:
  SAY #45920 /* ~Your lackeys will not save you!~ */
  IF ~~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",77)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1
  SAY #45921 /* ~Even my woman suffered your scrutiny. My honor is thoroughly offended, ditch pig though she was.~ */
  IF ~~ THEN GOTO 6
END

IF ~!Dead("ppsaem3")
Global("AsylumPlot","GLOBAL",78)
Global("spoke","LOCALS",0)~ THEN BEGIN 9 // from:
  SAY #45923 /* ~Saemon! You will live to regret this!~ [DESHAR10] */
  IF ~~ THEN DO ~SetGlobal("spoke","LOCALS",1)
EscapeArea()~ EXTERN ~PPSAEM3~ 40
END

IF ~Dead("ppsaem3")
Global("AsylumPlot","GLOBAL",78)
Global("spoke","LOCALS",0)~ THEN BEGIN 10 // from:
  SAY #45929 /* ~Your captain is dead, and my ship is safely moored! Flee while you can! There will be no passage off this isle by any ship at my port!~ [DESHAR11] */
  IF ~~ THEN DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
SetGlobal("spoke","LOCALS",1)
EscapeArea()~ SOLVED_JOURNAL #7123 /* ~Leaving the island

I got the horn that Saemon needed, but Desharik caught us before we could cast off. In the ensuing battle with his men, Saemon was killed... and that means that I have no way off the island. I shall have to reenter the asylum and find the magic portal that Saemon mentioned. It is my only hope.~ */ EXIT
END
