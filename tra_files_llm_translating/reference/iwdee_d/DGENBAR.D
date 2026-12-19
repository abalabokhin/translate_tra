// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGENBAR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGENBAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 16 even though they appear after this state */
~  RandomNum(5,1)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #24160 /* ~You honor the tribes with your deeds. How may I help you?~ */
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ GOTO 1
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24164 /* ~Then seek out Jorn. He will be able to aid you.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #24166 /* ~I did not see the coward flee the field of battle. Had I, I would have slain it.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 16 even though they appear after this state */
~  RandomNum(5,2)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #24168 /* ~Hail and well met. What would you have of me?~ */
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ GOTO 4
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 5
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #24172 /* ~I am no shaman, friend. You must seek healing elsewhere.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #24174 /* ~Back to the Hells from which it spawned I hope! Other than that, I know not what to tell you.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 16 even though they appear after this state */
~  RandomNum(5,3)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 6 // from:
  SAY #24176 /* ~Hmm. Our outlander savior calls upon me. What do you want?~ */
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ GOTO 7
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 8
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #24180 /* ~Then find a shaman and ask him to heal you. In the meantime, leave me be.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #24182 /* ~I know not. Trouble someone else with your questions.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 16 even though they appear after this state */
~  RandomNum(5,4)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 9 // from:
  SAY #24184 /* ~Yes? What is it you want of me?~ */
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ GOTO 10
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 11
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #24188 /* ~Healing is not a skill that I'm versed in. Seek elsewhere, outlander.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #24190 /* ~I have no idea. I was caught up in battle and did not see it flee.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 16 even though they appear after this state */
~  RandomNumLT(5,6)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 12 // from:
  SAY #24192 /* ~Yes, adventurer?~ */
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ GOTO 13
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 14
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #24196 /* ~Then find a healer. There should be a shaman around here somewhere.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #24198 /* ~I don't care where it went. It's gone, and I can get back to a normal life.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 16 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 15 // from:
  SAY #24200 /* ~There is nothing more I can tell you. Farewell.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("AR9600_Visited","GLOBAL",1)
~ THEN BEGIN 16 // from:
  SAY #25806 /* ~The warrior nods at you but says nothing. He seems intent on guarding the camp.~ */
  IF ~~ THEN EXIT
END
