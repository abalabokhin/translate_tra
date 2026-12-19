// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCHALW.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCHALW~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27525 /* ~The mantle of true heroes is borne only by those who possess a mind as sharp as any blade. Answer me this riddle and you shall be one step closer to your destination...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 9.0
  SAY #27526 /* ~Of the elements I am born,
My gift brings both love and scorn.
My touch can feel either hot or cold,
Yet I am not meant for a man to hold.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #27527 /* ~Name me... and you shall have your prize.~ */
  IF ~  Global("Answer_Fire","GLOBAL",0)
~ THEN REPLY #27535 /* ~Fire.~ */ DO ~SetGlobal("Answer_Fire","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Answer_Earth","GLOBAL",0)
~ THEN REPLY #27536 /* ~Earth.~ */ DO ~SetGlobal("Answer_Earth","GLOBAL",1)
~ GOTO 4
  IF ~  Global("Answer_Ice","GLOBAL",0)
~ THEN REPLY #27537 /* ~Ice.~ */ DO ~SetGlobal("Answer_Ice","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #27538 /* ~Wind.~ */ GOTO 8
  IF ~  Global("Answer_Water","GLOBAL",0)
~ THEN REPLY #27539 /* ~Water.~ */ DO ~SetGlobal("Answer_Water","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Answer_Iron","GLOBAL",0)
~ THEN REPLY #27540 /* ~Iron.~ */ DO ~SetGlobal("Answer_Iron","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #27528 /* ~Wrong!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("swSpwnT3")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #27528 /* ~Wrong!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("swSpwnT2")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #27528 /* ~Wrong!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("swSpwnT5")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.4
  SAY #27528 /* ~Wrong!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("swSpwnT4")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.5
  SAY #27528 /* ~Wrong!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("swSpwnT1")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.3
  SAY #27533 /* ~You have answered correctly. The prize is yours.~ */
  IF ~~ THEN DO ~GiveItemCreate("Tale2",LastTalkedToBy,1,0,0)
AddXP2DA("Level_10_Hard")
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 9 // from:
  SAY #27534 /* ~Excellent. Shall we try again?~ */
  IF ~~ THEN GOTO 1
END
