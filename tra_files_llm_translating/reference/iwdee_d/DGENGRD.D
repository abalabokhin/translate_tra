// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGENGRD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGENGRD~

IF ~  Global("Kerish_Look","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #16883 /* ~Me not know you. Who you? Why you wander here?~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ GOTO 3
END

IF ~  Global("Kerish_Look","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #16886 /* ~Kerish let you walk. He not let me speak to you. Go now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #16887 /* ~Hmmph. You in wrong place to see Kerish. You come with me now. No more wander here. I take to Kerish.~ */
  IF ~~ THEN REPLY #16890 /* ~Yes, take me to see Kerish.~ */ DO ~StartCutSceneMode()
StartCutScene("wtgcut2")
~ EXIT
  IF ~~ THEN REPLY #16891 /* ~No, I have changed my mind. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.1
  SAY #16892 /* ~Then you leave. Go now!~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("wtgcut1")
~ EXIT
END
