// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARJAI01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARJAI01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #64980 /* ~Can't you see I'm busy guarding the jail? I don't have time for your yammering!~ */
  IF ~Global("InformerPlot","GLOBAL",1)
Global("UnlockDoor","LOCALS",0)
~ THEN REPLY #64981 /* ~Captain Samand said I should speak to the prisoner, Mateo.~ */ GOTO 3
  IF ~~ THEN REPLY #64984 /* ~I'd like to ask you some questions about Melissan.~ */ GOTO 1
  IF ~!Dead("gromnir")
~ THEN REPLY #64985 /* ~Do you know some way I can get into the castle to speak to Gromnir?~ */ GOTO 1
  IF ~~ THEN REPLY #64987 /* ~I'll be going.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #64988 /* ~You must have me confused with the Saradush information center. I'm not here to answer your questions; I just guard the jail.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0
  SAY #64989 /* ~Just move along now, and we don't have a problem.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #64990 /* ~Captain Samand—why didn't you say so? I'll unlock the door for you, and you can come and go as you please.~ */
  IF ~~ THEN DO ~SetGlobal("UnlockDoor","LOCALS",1)
Unlock("Door03")
OpenDoor("Door03")~ EXIT
END
