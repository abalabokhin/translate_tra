// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MINEC5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MINEC5~

IF ~~ THEN BEGIN 0 // from:
  SAY #4406 /* ~I no want fight! I want home! I smash fish! I smash YOU! RRRGG!~ */
  IF ~~ THEN REPLY #4394 /* ~Entrance to Lower Tombs~ */ EXIT
  IF ~~ THEN REPLY #4407 /* ~From soil to sea, grant me the bones of the slain to slay our enemies in turn!~ */ EXIT
  IF ~~ THEN REPLY #4408 /* ~Anguiliian~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #4409 /* ~Golem Slow~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #6306 /* ~The contents of the document are not your concern. Ask no questions you do not need to know answers to. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9156 /* ~Are they? It is strange that you have not mentioned them before this.~ */
  IF ~~ THEN EXIT
END
