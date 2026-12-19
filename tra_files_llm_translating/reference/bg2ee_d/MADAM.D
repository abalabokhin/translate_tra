// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MADAM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MADAM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 18 even though they appear after this state */
~NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
Global("MadamUpset","GLOBAL",0)
!Dead("escort1")
!StateCheck("escort1",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #16440 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~!Name("Aerie",LastTalkedToBy)
!Name("Nalia",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #16441 /* ~No, thank you. I am not interested in such activities at the moment.~ */ GOTO 2
  IF ~!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Aerie",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Nalia",LastTalkedToBy)
!Name("Jan",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #16442 /* ~Well, that depends. How much does this companionship cost me?~ */ GOTO 3
  IF ~Gender(LastTalkedToBy,MALE)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #16443 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 4
  IF ~Gender(LastTalkedToBy,MALE)
OR(3)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
!Name("Jan",LastTalkedToBy)~ THEN REPLY #16444 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 5
  IF ~Gender(LastTalkedToBy,FEMALE)
PartyGoldGT(49)
!Name("Aerie",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Nalia",LastTalkedToBy)~ THEN REPLY #16445 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 6
  IF ~!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Jan",LastTalkedToBy)~ THEN REPLY #16446 /* ~Um... perhaps I had best be on my way. Please excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.5 3.4 7.4 12.5
  SAY #16448 /* ~There is no need to be bashful here, my <LADYLORD>. Come again, or not, as you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 3.0 7.0 12.0
  SAY #16455 /* ~As you wish, my <LADYLORD>. If you change your mind, Madame Nin will still be here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 12.1
  SAY #16479 /* ~A modest fee only, my <LADYLORD>. 50 gold pieces acquires a room for the evening, as well as a companion. Shall I call out one of the escorts for you?~ */
  IF ~~ THEN REPLY #16578 /* ~No, I am not interested.~ */ GOTO 2
  IF ~Gender(LastTalkedToBy,MALE)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
~ THEN REPLY #16581 /* ~Certainly, you've piqued my interest.~ */ GOTO 4
  IF ~Gender(LastTalkedToBy,MALE)
OR(3)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
~ THEN REPLY #16582 /* ~Certainly, you've piqued my interest.~ */ GOTO 5
  IF ~Gender(LastTalkedToBy,FEMALE)
PartyGoldGT(49)
~ THEN REPLY #16584 /* ~Certainly, you've piqued my interest.~ */ GOTO 6
  IF ~~ THEN REPLY #16585 /* ~Oh, ah, no. Perhaps I should be leaving.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.2 3.1 7.1 12.2
  SAY #16588 /* ~Excellent. This is Cominda, and she will accompany you to your room, my lord. You may speak with her further there, as you wish.~ */
  IF ~True()~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",1)
CreateCreature("ESCORT1",[1483.513],0)
~ EXIT
  IF ~InPartySlot(LastTalkedToBy,0)
IsValidForPartyDialog("Viconia")
~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",1)
CreateCreature("ESCORT1",[1483.513],0)~ EXTERN ~VICONIJ~ 30
  IF ~InPartySlot(LastTalkedToBy,0)
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Anomen")
~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",1)
CreateCreature("ESCORT1",[1483.513],0)~ EXTERN ~ANOMENJ~ 167
END

IF ~~ THEN BEGIN 5 // from: 0.3 3.2 7.2 12.3
  SAY #16591 /* ~Excellent. This is Kerstia, and she will accompany you to your room, my lord. You may speak with her further there, as you wish.~ */
  IF ~True()~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",2)
CreateCreature("ESCORT2",[1483.513],0)
~ EXIT
  IF ~InPartySlot(LastTalkedToBy,0)
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",2)
CreateCreature("ESCORT2",[1483.513],0)~ EXTERN ~VICONIJ~ 30
  IF ~InPartySlot(LastTalkedToBy,0)
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",2)
CreateCreature("ESCORT2",[1483.513],0)~ EXTERN ~ANOMENJ~ 167
END

IF ~~ THEN BEGIN 6 // from: 0.4 3.3 7.3 12.4
  SAY #16592 /* ~Excellent. This is Jenthan, and he will accompany you to your room, my lady. You may speak with him further there, as you wish.~ */
  IF ~True()~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",3)
CreateCreature("ESCORT3",[1483.513],0)
~ EXIT
  IF ~InPartySlot(LastTalkedToBy,0)
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",3)
CreateCreature("ESCORT3",[1483.513],0)~ EXTERN ~VICONIJ~ 30
  IF ~InPartySlot(LastTalkedToBy,0)
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("EscortBusy","AR0406",1)
SetGlobal("Escort","AR0406",3)
CreateCreature("ESCORT3",[1483.513],0)~ EXTERN ~ANOMENJ~ 167
END

IF WEIGHT #2 /* Triggers after states #: 18 even though they appear after this state */
~Global("MadamUpset","GLOBAL",0)
!InPartySlot(LastTalkedToBy,0)
!Dead("escort1")
!StateCheck("escort1",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)
~ THEN BEGIN 7 // from: 13.1 14.1 15.1 16.1
  SAY #16593 /* ~So... do you wish a companion for the evening, then?~ */
  IF ~!Name("Aerie",LastTalkedToBy)
!Name("Nalia",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #16594 /* ~Actually, no. Please excuse me.~ */ GOTO 2
  IF ~Gender(LastTalkedToBy,MALE)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Minsc",LastTalkedToBy)~ THEN REPLY #16595 /* ~Yes, actually I think I would.~ */ GOTO 4
  IF ~Gender(LastTalkedToBy,MALE)
OR(3)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)
!Name("Jan",LastTalkedToBy)~ THEN REPLY #16596 /* ~Yes, actually I think I would.~ */ GOTO 5
  IF ~Gender(LastTalkedToBy,FEMALE)
PartyGoldGT(49)
!Name("Aerie",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Nalia",LastTalkedToBy)~ THEN REPLY #16597 /* ~Yes, actually I think I would.~ */ GOTO 6
  IF ~!Name("Anomen",LastTalkedToBy)
!Name("Keldorn",LastTalkedToBy)
!Name("Jaheira",LastTalkedToBy)
!Name("Mazzy",LastTalkedToBy)
!Name("Cernd",LastTalkedToBy)
!Name("Jan",LastTalkedToBy)~ THEN REPLY #16598 /* ~Er, no. I will be on my way.~ */ GOTO 1
END

IF WEIGHT #3 /* Triggers after states #: 18 even though they appear after this state */
~Global("MadamUpset","GLOBAL",1)
!Dead("escort1")
!StateCheck("escort1",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)~ THEN BEGIN 8 // from:
  SAY #16599 /* ~You all have been far too much trouble, my <LADYLORD>! Begone, before I call the guards!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #16647 /* ~Silence! You are not to speak! And as for you, my <LADYLORD>, if you wish to deal with my escorts, you must speak to me first. Is that clear?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #16705 /* ~Silence! You are not to speak! And as for you, my <LADYLORD>, if you wish to deal with my escorts, you must speak to me first. Is that clear?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #16745 /* ~Silence! You are not to speak! And as for you, my <LADYLORD>, if you wish to deal with my escorts, you must speak to me first. Is that clear?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 18 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
!Global("AerieRomanceActive","GLOBAL",2)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("ViconiaRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("AerieRomanceActive","GLOBAL",1)
!Global("JaheiraRomanceActive","GLOBAL",1)
!Global("ViconiaRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",1)
Global("MadamUpset","GLOBAL",0)
!Dead("escort1")
!StateCheck("escort1",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)~ THEN BEGIN 12 // from:
  SAY #39384 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~~ THEN REPLY #39385 /* ~No, thank you. I am not interested in such activities at the moment.~ */ GOTO 2
  IF ~~ THEN REPLY #39386 /* ~Well, that depends. How much does this companionship cost me?~ */ GOTO 3
  IF ~Gender(LastTalkedToBy,MALE)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)~ THEN REPLY #39387 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 4
  IF ~Gender(LastTalkedToBy,MALE)
OR(3)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,GNOME)
PartyGoldGT(49)~ THEN REPLY #39388 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 5
  IF ~Gender(LastTalkedToBy,FEMALE)
PartyGoldGT(49)~ THEN REPLY #39389 /* ~I suppose I am. How does one go about arranging this?~ */ GOTO 6
  IF ~~ THEN REPLY #39390 /* ~Um... perhaps I had best be on my way. Please excuse me.~ */ GOTO 1
END

IF WEIGHT #5 /* Triggers after states #: 18 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
GlobalGT("AerieRomanceActive","GLOBAL",0)
GlobalLT("AerieRomanceActive","GLOBAL",3)~ THEN BEGIN 13 // from:
  SAY #39391 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 45
  IF ~!IsValidForPartyDialog("Aerie")~ THEN GOTO 7
END

IF WEIGHT #6 /* Triggers after states #: 18 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
GlobalGT("AnomenRomanceActive","GLOBAL",0)
GlobalLT("AnomenRomanceActive","GLOBAL",3)~ THEN BEGIN 14 // from:
  SAY #39392 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 168
  IF ~!IsValidForPartyDialog("Anomen")~ THEN GOTO 7
END

IF WEIGHT #7 /* Triggers after states #: 18 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
GlobalGT("ViconiaRomanceActive","GLOBAL",0)
GlobalLT("ViconiaRomanceActive","GLOBAL",3)~ THEN BEGIN 15 // from:
  SAY #39393 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 31
  IF ~!IsValidForPartyDialog("Viconia")~ THEN GOTO 7
END

IF WEIGHT #8 /* Triggers after states #: 18 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
GlobalGT("JaheiraRomanceActive","GLOBAL",0)
GlobalLT("JaheiraRomanceActive","GLOBAL",3)~ THEN BEGIN 16 // from:
  SAY #39394 /* ~Greetings, my <LADYLORD>. I am Madame Nin, and I am here to ensure you are pleasantly accompanied. Are you interested in companionship, my <LADYLORD>?~ */
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 325
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN GOTO 7
END

IF ~~ THEN BEGIN 17 // from:
  SAY #39396 /* ~I see. Perhaps you should reconsider where you are then... and remember not to bother other customers with your puerile attitude.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("EscortBusy","AR0406",1)
~ THEN BEGIN 18 // from:
  SAY #60561 /* ~I am sorry, we are busy right now. You will have to come back later.~ */
  IF ~~ THEN EXIT
END
