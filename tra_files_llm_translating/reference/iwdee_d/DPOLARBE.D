// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPOLARBE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPOLARBE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21504 /* ~Trespassers! Trespassers!~ */
  IF ~~ THEN REPLY #21505 /* ~"Trespassers"?~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21507 /* ~Fine. I'll leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21508 /* ~You are foreigners. Not dead, and tainted by evil. Leave now. You make the spirits angry.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21509 /* ~"Tainted by evil"? What do you mean?~ */ GOTO 3
  IF ~~ THEN REPLY #21510 /* ~I'm not going to leave.~ */ GOTO 4
  IF ~~ THEN REPLY #21511 /* ~I will leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21512 /* ~I am a guardian spirit. My body was burned so I could protect this isle from your kind. I was the strongest of my family, so I am the leader of the spirits. Go now, or I will kill you.~ */
  IF ~~ THEN REPLY #21513 /* ~Why do you want to destroy us?~ */ GOTO 3
  IF ~~ THEN REPLY #21510 /* ~I'm not going to leave.~ */ GOTO 4
  IF ~~ THEN REPLY #21515 /* ~Very well. I will go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #21516 /* ~Your souls are diseased. Your presence on this island angers the dead. Leave now or I will tear you apart.~ */
  IF ~~ THEN REPLY #21517 /* ~Is there anything we can do to make things right?~ */ GOTO 5
  IF ~~ THEN REPLY #21518 /* ~I'll leave when I want to, and not a moment sooner.~ */ GOTO 4
  IF ~~ THEN REPLY #21519 /* ~I will take my leave, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.1 3.1 5.0
  SAY #21520 /* ~If you will not leave, you will join the dead.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #21521 /* ~I do not know. I am a beast, gifted with speech to honor my strength. I protect this island from trespassers. Leave now.~ */
  IF ~~ THEN REPLY #21522 /* ~I have business on this island. I will not leave until I have finished it.~ */ GOTO 4
  IF ~~ THEN REPLY #21384 /* ~Very well. I will leave. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 6 // from:
  SAY #21524 /* ~You have not left the island. For this, you must be killed.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
