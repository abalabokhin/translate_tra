// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DWATCHER.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DWATCHER~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17004 /* ~Huh? What you want?~ */
  IF ~~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ GOTO 2
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #17005 /* ~Huh? You again. What you want now?~ */
  IF ~  !Global("Whale_Watching","GLOBAL",1)
~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ GOTO 2
  IF ~  Global("Whale_Watching","GLOBAL",1)
~ THEN REPLY #18507 /* ~Still watching the whale, I see.~ */ GOTO 6
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #17009 /* ~I... I never see such a creature. It beautiful... Looking at it make me feel... I not know how feel...~ */
  IF ~~ THEN REPLY #17010 /* ~It is a whale, by the way.~ */ DO ~SetGlobal("Whale_Watching","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #17012 /* ~It... A whale?~ */
  IF ~~ THEN REPLY #17013 /* ~Yes. They live in the unfrozen waters of the ocean.~ */ GOTO 4
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18500 /* ~Unfrozen... Life for me always frozen... If not for this place, I never know of such creatures...~ */
  IF ~~ THEN REPLY #18501 /* ~Have you looked at the other displays?~ */ GOTO 5
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #18503 /* ~Yes... I look. They not make me feel way this one do... I always come back to this one... You go now. Leave me be...~ */
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #18505 /* ~Yes... I look still. I always come back to this one... You go now. Leave me be...~ */
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ EXIT
END
