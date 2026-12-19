// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DYXUNG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DYXUNG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 3 2 1 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11599 /* ~Sidereal translations spell out chaotic events in your future. Beware.~ [CYXU_01] */
  IF ~~ THEN REPLY #11610 /* ~Uh, that's great, little girl. Who are you?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #11609 /* ~Silence, cryptic harbinger of doom!~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #11611 /* ~What do you mean?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",1)
~ EXIT
END

IF WEIGHT #0 ~  Global("D5_Girl_Move_Loc","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #11600 /* ~The time is now. Turn back to avoid the tidal pull.~ [CYXU_02] */
  IF ~~ THEN REPLY #11612 /* ~Where did you come from?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #11613 /* ~Cease this malefic skullduggery!~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #11614 /* ~What are you talking about, little girl?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",2)
~ EXIT
END

IF WEIGHT #1 ~  Global("D5_Girl_Move_Loc","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #11601 /* ~Dark plants are growing in this garden. It is time for your kind to seek safer pastures.~ [CYXU_03] */
  IF ~~ THEN REPLY #11615 /* ~Yeah, I got it. I *got* it, okay?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",3)
~ EXIT
  IF ~~ THEN REPLY #11616 /* ~Begone, wicked deceiver!~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",3)
~ EXIT
  IF ~~ THEN REPLY #11617 /* ~Will you please tell me what you're talking about?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",3)
~ EXIT
END

IF WEIGHT #2 ~  Global("D5_Girl_Move_Loc","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #11607 /* ~Your moon is eclipsed. There are no more shadows, only a corona that illuminates forgotten promises to the black devotees.~ [CYXU_04] */
  IF ~~ THEN REPLY #11619 /* ~*sigh*~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",5)
~ EXIT
  IF ~~ THEN REPLY #11622 /* ~Enough, red-headed step-child of Acheron!~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",5)
~ EXIT
  IF ~~ THEN REPLY #11623 /* ~Won't you please tell me what's wrong?~ */ DO ~SetGlobal("D5_Girl_No_Talk","GLOBAL",1)
SetGlobal("D5_Girl_Move_Loc","GLOBAL",5)
~ EXIT
END
