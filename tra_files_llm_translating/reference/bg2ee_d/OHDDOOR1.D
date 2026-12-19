// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDDOOR1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDDOOR1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #74677 /* ~Good day to you and welcome to the Most Noble Order of the Radiant Heart. Are you here for the wedding?~ */
  IF ~  !IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74678 /* ~Yes. Yes, we are.~ */ GOTO 1
  IF ~  IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74678 /* ~Yes. Yes, we are.~ */ EXTERN ~VICONIJ~ 408
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74678 /* ~Yes. Yes, we are.~ */ EXTERN ~NEERAJ~ 11
  IF ~~ THEN REPLY #74679 /* ~I suppose you could say we're here for part of it.~ */ GOTO 1
  IF ~~ THEN REPLY #74680 /* ~You don't really want to know what we're here for.~ */ EXTERN ~DORNJ~ 295
  IF ~~ THEN REPLY #74681 /* ~You said nothing of a wedding, Dorn. This changes things.~ */ EXTERN ~DORNJ~ 296
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.3
  SAY #74688 /* ~Are you with the bride or the groom?~ */
  IF ~~ THEN REPLY #74689 /* ~The bride.~ */ GOTO 2
  IF ~~ THEN REPLY #74690 /* ~The groom.~ */ GOTO 3
  IF ~  Global("OH5000_START","GLOBAL",11)
~ THEN REPLY #74691 /* ~Actually, I'm with this bloodthirsty blackguard!~ */ DO ~OpenDoor("DOOR09")
SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
SetGlobal("OHD_frontroomfight","OH5000",1)
~ EXIT
  IF ~  !Global("OH5000_START","GLOBAL",11)
~ THEN REPLY #74691 /* ~Actually, I'm with this bloodthirsty blackguard!~ */ DO ~OpenDoor("DOOR07")
SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
SetGlobal("OHD_frontroomfight","OH5000",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 250
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #74705 /* ~Go right on in. Sit anywhere.~ */
  IF ~~ THEN REPLY #74706 /* ~Thank you.~ */ DO ~OpenDoor("DOOR07")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #74707 /* ~Ah. That is... unfortunate. The bride's brother is here to prevent the groom's irritating friends from ruining the day. Boys!~ */
  IF ~  Global("OH5000_START","GLOBAL",11)
~ THEN DO ~OpenDoor("DOOR07")
SetGlobal("OHD_WEDDING_HOSTILE","OH5000",2)
SetGlobal("OHD_frontroomfight","OH5000",1)
~ EXIT
  IF ~  !Global("OH5000_START","GLOBAL",11)
~ THEN DO ~OpenDoor("DOOR07")
SetGlobal("OHD_WEDDING_HOSTILE","OH5000",2)
SetGlobal("OHD_frontroomfight","OH5000",1)
~ EXIT
END
