// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DFROSTBI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFROSTBI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8804 /* ~Hmm. What here? It not slave... it not giant... What it is? What it wants?~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #8809 /* ~It here again. What it wants?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 3.0 4.0 6.1 8.1 9.1
  SAY #8811 /* ~Questions it has. Ask...~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #8812 /* ~Just what kind of creature are you?~ */ GOTO 4
  IF ~~ THEN REPLY #8813 /* ~Your lair is littered with human bones. Why?~ */ GOTO 5
  IF ~  Global("Know_Sacrifices","GLOBAL",1)
~ THEN REPLY #8814 /* ~Joril Frostbeard says he sends you slaves as sacrifices. Is that true?~ */ GOTO 8
  IF ~  Global("Kill_Frost","GLOBAL",3)
~ THEN REPLY #17356 /* ~I am looking for the creature that the slaves are being sacrificed to. Is that you?~ */ GOTO 9
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #8818 /* ~I Frostbite. It not knows? Now it does...~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #8820 /* ~I Frostbite... Other names not have. No matter names other than Frostbite...~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #8822 /* ~Human... food. Frostbite eats. Clan eats.~ */
  IF ~~ THEN REPLY #8823 /* ~You eat humans?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8824 /* ~Human... elf... gnome... not matters. All food.~ */
  IF ~~ THEN REPLY #8825 /* ~Well, that must come to an end.~ */ GOTO 7
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0 9.0
  SAY #8827 /* ~End? Not tell Frostbite end! It want end? Frostbite gives it end! Die!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.3
  SAY #8829 /* ~Joril send. Yes... Food. Frostbite eats. Clan eats. Yes...~ */
  IF ~~ THEN REPLY #8825 /* ~Well, that must come to an end.~ */ GOTO 7
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
END

IF ~~ THEN BEGIN 9 // from: 2.4
  SAY #20 /* ~Yes... Joril send. Yes... Food. Frostbite eats. Clan eats. Yes...~ */
  IF ~~ THEN REPLY #8825 /* ~Well, that must come to an end.~ */ GOTO 7
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
END
