// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLAYER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLAYER1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("SelfTalk","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #49236 /* ~Your step falters, your vision spins, and you feel something is very wrong. For an instant, you are conscious of nothing but the rushing of your blood.~ */
  IF ~~ THEN GOTO 3
END

IF WEIGHT #1 ~Global("SelfTalk","GLOBAL",2)
Global("speakWhenLonkDead","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #49284 /* ~Your blood cools, and mind and body are reunited under your control. Your will had faltered, and the essence of Bhaal was there to take advantage. ~ */
  IF ~~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",3)~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #49595 /* ~The void where your soul once was overflowed with murderous fury, the mark of a deity that no longer exists. It was mindless and horrible to behold.~ */
  IF ~
~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #49596 /* ~The feeling passes, but far too slowly for your liking.~ */
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("EDWIN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXIT
  IF ~IsValidForPartyDialogue("IMOEN2")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~IMOEN2J~ 0
  IF ~!IsValidForPartyDialogue("IMOEN2")
IsValidForPartyDialogue("JAHEIRA")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~JAHEIRAJ~ 421
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("VICONIA")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~VICONIJ~ 67
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("AERIE")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~AERIEJ~ 102
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
IsValidForPartyDialogue("ANOMEN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)~ EXTERN ~ANOMENJ~ 233
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~MINSCJ~ 196
  IF ~IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~CERNDJ~ 126
  IF ~IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~HAERDAJ~ 137
  IF ~IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~MAZZYJ~ 190
  IF ~IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~NALIAJ~ 304
  IF ~IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~JANJ~ 176
  IF ~IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("JAN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~KORGANJ~ 173
  IF ~IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("KORGAN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~KELDORJ~ 239
  IF ~IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("KELDORN")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)~ EXTERN ~VALYGARJ~ 99
  IF ~IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("VALYGAR")~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)~ EXTERN ~EDWINJ~ 145
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #49603 /* ~The taint of Bhaal has affected you differently than Imoen, reacting with your strength of will. You will eventually lose yourself unless your stolen soul is restored.~ */
  IF ~NumInPartyGT(1)
~ THEN UNSOLVED_JOURNAL #15720 /* ~Escaping the asylum

Bodhi showed up before I could leave the dungeon, obviously watching me the whole time. During the battle, however, the pains I have been feeling inside welled to the surface and I became... something else. A monster? Bhaal incarnate? I don't know.

Bodhi fled to inform Irenicus, and we are free to continue on, but I do not know if this... this power will overtake me again.~ */ GOTO 5
  IF ~!NumInPartyGT(1)
~ THEN JOURNAL #15720 /* ~Escaping the asylum

Bodhi showed up before I could leave the dungeon, obviously watching me the whole time. During the battle, however, the pains I have been feeling inside welled to the surface and I became... something else. A monster? Bhaal incarnate? I don't know.

Bodhi fled to inform Irenicus, and we are free to continue on, but I do not know if this... this power will overtake me again.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #49604 /* ~A fate, as they say, worse than death, and one that has not gone unnoticed by your comrades. ~ */
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("MINSC")~ THEN EXIT
  IF ~IsValidForPartyDialogue("IMOEN2")
~ THEN EXTERN ~IMOEN2J~ 1
  IF ~IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("IMOEN2")~ THEN EXTERN ~JAHEIRAJ~ 432
  IF ~IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~VICONIJ~ 87
  IF ~IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~AERIEJ~ 116
  IF ~IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
~ THEN EXTERN ~ANOMENJ~ 250
  IF ~IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~EDWINJ~ 149
  IF ~IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~VALYGARJ~ 103
  IF ~IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")~ THEN EXTERN ~KELDORJ~ 243
  IF ~IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KORGANJ~ 177
  IF ~IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~JANJ~ 178
  IF ~IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")~ THEN EXTERN ~NALIAJ~ 308
  IF ~IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("NALIA")~ THEN EXTERN ~MAZZYJ~ 194
  IF ~IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MAZZY")~ THEN EXTERN ~HAERDAJ~ 141
  IF ~IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("HAERDALIS")~ THEN EXTERN ~CERNDJ~ 130
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("CERND")~ THEN EXTERN ~MINSCJ~ 202
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~RASAADJ~ 325
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 325
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~DORNJ~ 33
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORNJ~ 33
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~HEXXATJ~ 287
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 287
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN DO ~SetGlobal("SelfTalk","GLOBAL",2)
~ EXTERN ~NEERAJ~ 461
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 461
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #49605 /* ~A fate, as they say, that is worse than death, unless you find Irenicus and take back what is yours. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 30 28 27 21 18 16 15 13 10 even though they appear after this state */
~Global("drowTalk","GLOBAL",2)~ THEN BEGIN 7 // from:
  SAY #49908 /* ~You wake suddenly, a pounding in your ears. A shock of pain passes through your body, and you feel your mind slipping away, forced aside by the darkness within.~ */
  IF ~!Global("JaheiraRomanceActive","GLOBAL",1)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("AerieRomanceActive","GLOBAL",1)
!Global("AerieRomanceActive","GLOBAL",2)
!Global("ViconiaRomanceActive","GLOBAL",1)
!Global("ViconiaRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
NumInPartyGT(1)~ THEN GOTO 8
  IF ~!Global("JaheiraRomanceActive","GLOBAL",1)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("AerieRomanceActive","GLOBAL",1)
!Global("AerieRomanceActive","GLOBAL",2)
!Global("ViconiaRomanceActive","GLOBAL",1)
!Global("ViconiaRomanceActive","GLOBAL",2)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!NumInPartyGT(1)~ THEN GOTO 9
  IF ~OR(8)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
Global("AerieRomanceActive","GLOBAL",1)
Global("AerieRomanceActive","GLOBAL",2)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
Global("AnomenRomanceActive","GLOBAL",1)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 54
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 412
  IF ~OR(2)
Global("AerieRomanceActive","GLOBAL",1)
Global("AerieRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("AERIE")~ THEN EXTERN ~AERIEJ~ 97
  IF ~OR(2)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("VICONIA")~ THEN EXTERN ~VICONIJ~ 62
  IF ~OR(2)
Global("AnomenRomanceActive","GLOBAL",1)
Global("AnomenRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~ANOMENJ~ 225
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 327
  IF ~  OR(2)
Global("DornRomanceActive","GLOBAL",1)
Global("DornRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORNJ~ 35
  IF ~  OR(2)
Global("hexxatRomanceActive","GLOBAL",1)
Global("hexxatRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 288
  IF ~  OR(2)
Global("NeeraRomanceActive","GLOBAL",1)
Global("NeeraRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 466
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #49914 /* ~Your distress wakes your companions, but they can only watch as your pain grows more intense. ~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,SLAYER_CHANGE)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #49915 /* ~With no comrades to see your distress, you can only hope the madness passes quickly, as it has done so before.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,SLAYER_CHANGE)~ EXIT
END

IF WEIGHT #2 ~Global("DrowTalk","GLOBAL",4)~ THEN BEGIN 10 // from:
  SAY #49951 /* ~The madness fades, and the essence within retreats, but if this continues, you will lose not only yourself, but also everything you hold dear.~ */
  IF ~Global("EndangerLovedOne","GLOBAL",0)
NumInPartyGT(1)
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ GOTO 11
  IF ~Global("EndangerLovedOne","GLOBAL",0)
!NumInPartyGT(1)
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXIT
  IF ~Global("EndangerLovedOne","GLOBAL",4)
!IsValidForPartyDialogue("ANOMEN")~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ GOTO 12
  IF ~Global("EndangerLovedOne","GLOBAL",2)
!IsValidForPartyDialogue("AERIE")~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ GOTO 12
  IF ~Global("EndangerLovedOne","GLOBAL",3)
!IsValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ GOTO 12
  IF ~Global("EndangerLovedOne","GLOBAL",1)
!IsValidForPartyDialogue("JAHEIRA")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ GOTO 12
  IF ~Global("EndangerLovedOne","GLOBAL",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXTERN ~JAHEIRAJ~ 416
  IF ~Global("EndangerLovedOne","GLOBAL",2)
IsValidForPartyDialogue("AERIE")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXTERN ~AERIEJ~ 100
  IF ~Global("EndangerLovedOne","GLOBAL",3)
IsValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXTERN ~VICONIJ~ 64
  IF ~Global("EndangerLovedOne","GLOBAL",4)
IsValidForPartyDialogue("ANOMEN")
~ THEN DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXTERN ~ANOMENJ~ 229
  IF ~  Global("EndangerLovedOne","GLOBAL",90)
IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 329
  IF ~  Global("EndangerLovedOne","GLOBAL",93)
IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORNJ~ 37
  IF ~  Global("EndangerLovedOne","GLOBAL",92)
IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 290
  IF ~  Global("EndangerLovedOne","GLOBAL",91)
IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 470
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #49957 /* ~The uncertainty of your condition has obviously worried those you travel with. The quest is treacherous enough without having to worry about what you might do.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.2 10.3 10.4 10.5
  SAY #49967 /* ~The danger of your condition is terrifyingly clear, written in the blood of those you care about. This must be resolved or you are certainly lost.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("drowTalk","GLOBAL",1)~ THEN BEGIN 13 // from:
  SAY #49984 /* ~The pain comes in an instant, forcing you to double over. A quick check reveals no obvious injury or attacker, and with dread, you realize the cause is within.~ */
  IF ~~ THEN DO ~SetGlobal("drowTalk","GLOBAL",0)~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #49985 /* ~It passes quickly and you remain in control, but the dread of what could happen next time remains in your mind. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("playerTalk","AR1515",1)~ THEN BEGIN 15 // from:
  SAY #50656 /* ~Lonk is dead, and there are whispers and ravings as the inmates realize they are free. You hope you have done the right thing...~ */
  IF ~!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("CERND")~ THEN DO ~SetGlobal("playerTalk","AR1515",2)
SetGlobal("AsylumPlot","GLOBAL",54)
StartCutSceneMode()
StartCutScene("Cut41m")
~ EXIT
  IF ~IsValidForPartyDialogue("IMOEN2")
~ THEN EXTERN ~IMOEN2J~ 8
  IF ~IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("IMOEN2")~ THEN EXTERN ~JAHEIRAJ~ 434
  IF ~IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~VICONIJ~ 89
  IF ~IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~ANOMENJ~ 252
  IF ~IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~AERIEJ~ 118
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
~ THEN EXTERN ~MINSCJ~ 148
  IF ~IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~EDWINJ~ 93
  IF ~IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~KORGANJ~ 109
  IF ~IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~JANJ~ 142
  IF ~IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("IMOEN2")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAN")
~ THEN EXTERN ~CERNDJ~ 98
END

IF WEIGHT #5 ~Global("IrenicusBeat","AR2806",1)
AreaCheck("AR2806")
~ THEN BEGIN 16 // from:
  SAY #54727 /* ~Irenicus crumples, his words dying on his lips, and a strange quiet envelopes the scene. You begin to wonder if you have finally won, if it is all truly over.~ */
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("HaerDalis")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
~ GOTO 17
  IF ~IsValidForPartyDialog("Imoen2")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~IMOEN2J~ 9
  IF ~!IsValidForPartyDialog("Imoen2")
IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~JAHEIRAJ~ 449
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~VICONIJ~ 116
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~AERIEJ~ 130
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~ANOMENJ~ 257
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~KELDORJ~ 188
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Edwin")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~EDWINJ~ 94
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~KORGANJ~ 114
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Nalia")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~NALIAJ~ 267
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~MINSCJ~ 154
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Cernd")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~CERNDJ~ 99
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Cernd")
IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~VALYGARJ~ 76
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Jan")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~JANJ~ 146
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Mazzy")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~MAZZYJ~ 165
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("HaerDalis")~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)~ EXTERN ~HAERDAJ~ 99
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)
~ EXTERN ~RASAADJ~ 323
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)
~ EXTERN ~DORNJ~ 27
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)
~ EXTERN ~HEXXATJ~ 282
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN DO ~SetGlobal("IrenicusBeat","AR2806",2)
SetGlobal("HadPeopleBeforeHell","LOCALS",1)
~ EXTERN ~NEERAJ~ 454
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #54739 /* ~If this is victory, there is a question burning in the back of your mind: What about what he stole from you? What of your soul?~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut57b")
~ EXIT
END

IF WEIGHT #6 ~Global("IrenicusBeat","AR2806",2)
AreaCheck("AR2806")
~ THEN BEGIN 18 // from:
  SAY #54746 /* ~You feel a small tug inside yourself, a pull that seems to come from the apparition that rose from Irenicus. It is gentle at first, but quickly becomes urgent.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #54822 /* ~Within seconds, you cannot breathe, drawn inexorably to where Irenicus fell. You are still connected to your stolen soul, but it is no longer among the living.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #54823 /* ~Released in death, your stolen soul does not return to you. It is falling away from the mortal world, and you are being dragged along with it.~ */
  IF ~~ THEN DO ~SetGlobal("KillPartySlowly","AR2806",1)
~ EXIT
END

IF WEIGHT #7 ~Global("PlayerIntro","AR2900",1)~ THEN BEGIN 21 // from:
  SAY #55190 /* ~The pain subsides, and you open your eyes to horror beyond imagining. It is an assault on your senses, a collection of nightmare sensations. This, surely, is Hell.~ */
  IF ~!NumInPartyGT(1)
Global("HadPeopleBeforeHell","LOCALS",1)~ THEN DO ~SetGlobal("PlayerIntro","AR2900",2)~ JOURNAL #5743 /* ~Chapter 7: Part 2

Irenicus had attempted to walk amongst the gods, taking the power of the elven Tree of Life for himself. I stopped him... and while he was still weakened from Queen Ellesime's severing of his connection to the Tree, I managed to kill him.

But it isn't over. He still has my soul, and perhaps that was reason enough for me to be dragged into Hell after him. Perhaps it was the power of the Tree, or something else; I don't know. But I am in Hell now, with one last chance to track down Irenicus and take my soul back.

Here it will have to end. One way or another.~ */ GOTO 22
  IF ~NumInPartyGT(1)~ THEN DO ~SetGlobal("PlayerIntro","AR2900",2)~ JOURNAL #5743 /* ~Chapter 7: Part 2

Irenicus had attempted to walk amongst the gods, taking the power of the elven Tree of Life for himself. I stopped him... and while he was still weakened from Queen Ellesime's severing of his connection to the Tree, I managed to kill him.

But it isn't over. He still has my soul, and perhaps that was reason enough for me to be dragged into Hell after him. Perhaps it was the power of the Tree, or something else; I don't know. But I am in Hell now, with one last chance to track down Irenicus and take my soul back.

Here it will have to end. One way or another.~ */ GOTO 24
  IF ~!NumInPartyGT(1)
!Global("HadPeopleBeforeHell","LOCALS",1)
~ THEN DO ~SetGlobal("PlayerIntro","AR2900",2)~ JOURNAL #5743 /* ~Chapter 7: Part 2

Irenicus had attempted to walk amongst the gods, taking the power of the elven Tree of Life for himself. I stopped him... and while he was still weakened from Queen Ellesime's severing of his connection to the Tree, I managed to kill him.

But it isn't over. He still has my soul, and perhaps that was reason enough for me to be dragged into Hell after him. Perhaps it was the power of the Tree, or something else; I don't know. But I am in Hell now, with one last chance to track down Irenicus and take my soul back.

Here it will have to end. One way or another.~ */ GOTO 26
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #55204 /* ~It would seem you are alone; those fighting Irenicus with you did not follow your descent. You felt their pain, but they remained in the land of the living.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #55206 /* ~Had they been closer to death, they might have succumbed to the energies unleashed, but they were not. Now you are alone, unsure as to why you are here at all.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #23346 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and myself inexorably behind. My party was left behind, though the energy was such that they might have been pulled with me if they had been weaker.

I am now alone in what must be the Nine Hells, but I am certain Irenicus is here somewhere... and somehow, in this, I must find the mage and battle him once and for all to get my soul back.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1
  SAY #55209 /* ~You slowly realize that you are not alone, that others were apparently so wounded in the battle with Irenicus that their souls were dragged to a similar fate as yours.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #55219 /* ~You doubt they will be pleased with their present circumstance when you don't even know why you are here yourself.~ */
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Edwin")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXIT
  IF ~IsValidForPartyDialog("Imoen2")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~IMOEN2J~ 10
  IF ~!IsValidForPartyDialog("Imoen2")
IsValidForPartyDialog("Aerie")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~AERIEJ~ 131
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Minsc")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~MINSCJ~ 155
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~VALYGARJ~ 77
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Korgan")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~KORGANJ~ 115
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Jan")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~JANJ~ 147
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Viconia")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~VICONIJ~ 117
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Yoshimo")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~YOSHJ~ 90
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~JAHEIRAJ~ 450
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Cernd")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~CERNDJ~ 100
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
IsValidForPartyDialog("Mazzy")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~MAZZYJ~ 166
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Anomen")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~ANOMENJ~ 258
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~HAERDAJ~ 100
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~KELDORJ~ 189
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Nalia")~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~NALIAJ~ 268
  IF ~!IsValidForPartyDialog("Imoen2")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Edwin")~ THEN JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~EDWINJ~ 95
  IF ~Global("OHR_rinthell","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rinthell","GLOBAL",1)~ EXTERN ~RASAADJ~ 313
  IF ~Global("OHD_dinthell","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dinthell","GLOBAL",1)~ EXTERN ~DORNJ~ 17
  IF ~Global("OHH_hinthell","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hinthell","GLOBAL",1)~ EXTERN ~HEXXATJ~ 270
  IF ~Global("OHN_nint_hell","GLOBAL",0)
InParty("Neera")
IfValidForPartyDialogue("Neera")
~ THEN DO ~SetGlobal("OHN_nint_hell","GLOBAL",1)~ EXTERN ~NEERAJ~ 438
END

IF ~~ THEN BEGIN 26 // from: 21.2
  SAY #55220 /* ~There was a grasping when you fell, and those damaged enough in the battle with Irenicus might have been dragged down with you, but no one was there. You are alone, unsure why you are even here.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #23346 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and myself inexorably behind. My party was left behind, though the energy was such that they might have been pulled with me if they had been weaker.

I am now alone in what must be the Nine Hells, but I am certain Irenicus is here somewhere... and somehow, in this, I must find the mage and battle him once and for all to get my soul back.~ */ EXIT
END

IF WEIGHT #8 ~Global("Slayer10","GLOBAL",1)~ THEN BEGIN 27 // from:
  SAY #55324 /* ~In the depths of your being stirs a familiar evil, reaching out of the darkness. It offers power... for a price. Do you accept and sacrifice part of yourself?~ */
  IF ~False()~ THEN REPLY #55325 /* ~I accept, despite the risks.~ */ DO ~IncrementGlobal("SlayerDeath","GLOBAL",1)
SetGlobal("Slayer10","GLOBAL",2)
SetGlobal("bd_SlayerAchieved","GLOBAL",1)
SetGlobalTimer("TheSlayerTimer","GLOBAL",TEN_ROUNDS)
ApplySpell(Player1,SLAYER_CHANGE_TWO)
ApplySpell(Player2,DRAIN_PARTY)
ApplySpell(Player3,DRAIN_PARTY)
ApplySpell(Player4,DRAIN_PARTY)
ApplySpell(Player5,DRAIN_PARTY)
ApplySpell(Player6,DRAIN_PARTY)
ForceSpell(Player1,SLAYER_FEAR)
~ EXIT
  IF ~~ THEN REPLY #55326 /* ~No, it will not have me. I will not give in.~ */ DO ~SetGlobal("Slayer10","GLOBAL",0)~ EXIT
  IF ~True()~ THEN REPLY #55325 /* ~I accept, despite the risks.~ */ DO ~IncrementGlobal("SlayerDeath","GLOBAL",1)
SetGlobal("Slayer10","GLOBAL",2)
SetGlobal("bd_SlayerAchieved","GLOBAL",1)
SetGlobalTimer("TheSlayerTimer","GLOBAL",TEN_ROUNDS)
ReputationInc(-2)
ApplySpell(Player1,SLAYER_CHANGE_TWO)
~ EXIT
END

IF WEIGHT #9 ~Global("PlayerSelfTalk","GLOBAL",1)~ THEN BEGIN 28 // from:
  SAY #55349 /* ~The Slayer has surrendered control, but you are weaker in will and closer to losing yourself. You might not be able to withstand the transformation again.~ */
  IF ~~ THEN DO ~SetGlobal("PlayerSelfTalk","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #56674 /* ~It searches your mortality for a piece not so tightly secured, and you realize that you can give it what it wants. It offers power for a price. Do you accept?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~Global("TreeLifeTalk","AR2805",1)
~ THEN BEGIN 30 // from:
  SAY #58023 /* ~You feel a tingling as you approach the stairs, a familiar touch which you instinctively recognize as your own soul. Irenicus is near, in the next room.~ */
  IF ~~ THEN DO ~SetGlobal("TreeLifeTalk","AR2805",2)
TriggerActivation("Tran2806",TRUE)
~ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #58024 /* ~You pause, knowing that you may not survive the battle to come. You have little choice, however; without your soul, your fate is a grim and certain one.~ */
  IF ~!NumInPartyGT(1)~ THEN GOTO 32
  IF ~NumInPartyGT(1)~ THEN GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #58025 /* ~Fortunately, you arrive at this battle alone. Whether that means you have the power to win or not, you are unsure, but the risk is yours alone, as it should be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.1
  SAY #58026 /* ~You turn and regard those who remain in your party. You feel a need, perhaps, to ascertain their loyalty, their friendship, or to offer a chance to reconsider.~ */
  IF ~True()~ THEN GOTO 53
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 52
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN GOTO 51
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN GOTO 50
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN GOTO 49
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 48
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN GOTO 47
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN GOTO 46
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN GOTO 45
  IF ~IsValidForPartyDialog("Cernd")~ THEN GOTO 44
  IF ~IsValidForPartyDialog("Nalia")~ THEN GOTO 43
  IF ~IsValidForPartyDialog("Korgan")~ THEN GOTO 42
  IF ~IsValidForPartyDialog("Keldorn")~ THEN GOTO 41
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN GOTO 40
  IF ~IsValidForPartyDialog("Edwin")~ THEN GOTO 39
  IF ~IsValidForPartyDialog("Jan")~ THEN GOTO 38
  IF ~IsValidForPartyDialog("Mazzy")~ THEN GOTO 37
  IF ~IsValidForPartyDialog("Valygar")~ THEN GOTO 36
  IF ~IsValidForPartyDialog("Minsc")~ THEN GOTO 35
  IF ~IsValidForPartyDialog("Imoen2")~ THEN GOTO 34
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN GOTO 55
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN GOTO 56
  IF ~  InParty("wilson")
IfValidForPartyDialogue("wilson")
InMyArea("wilson")
Global("OHR_WilsonTreeofLife","GLOBAL",0)
~ THEN GOTO 57
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN GOTO 58
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN GOTO 59
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
!Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN GOTO 60
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN GOTO 61
  IF ~  InParty("Neera")
IfValidForPartyDialogue("Neera")
InMyArea("Neera")
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_TreeofLife","GLOBAL",0)
~ THEN GOTO 62
  IF ~  InParty("Neera")
IfValidForPartyDialogue("Neera")
InMyArea("Neera")
Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_TreeofLife","GLOBAL",0)
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 34 // from: 33.19
  SAY #58027 /* ~Imoen, your sister and steadfast friend, who has changed so much in the time you have known her. Shadows circle her eyes, but she smiles as she notices your gaze.~ */
  IF ~~ THEN REPLY #58028 /* ~Imoen... you have your soul back. There's no need for you to endanger yourself anymore. This is my fight now.~ */ EXTERN ~IMOEN2J~ 38
  IF ~~ THEN REPLY #58029 /* ~Imoen, you're my sister and my best friend. I'm going to face Irenicus now... you don't need to come if you don't want to.~ */ EXTERN ~IMOEN2J~ 38
  IF ~~ THEN REPLY #58030 /* ~This is it, Imoen... you're not going to back out on me now, are you?~ */ EXTERN ~IMOEN2J~ 38
END

IF ~~ THEN BEGIN 35 // from: 33.18
  SAY #58032 /* ~Minsc, the scarred and loyal ranger, always ready to leap into battle with Boo ever at his side. You wonder if he truly understands the struggle to come.~ */
  IF ~~ THEN REPLY #58033 /* ~Minsc, you are a valiant warrior... but there's no need for you to risk your life in this battle. This is my fight.~ */ EXTERN ~MINSCJ~ 209
  IF ~~ THEN REPLY #58034 /* ~You are strong, Minsc, but Irenicus is extremely powerful. There's no need to endanger yourself if you don't want to.~ */ EXTERN ~MINSCJ~ 209
  IF ~~ THEN REPLY #58035 /* ~This is it, Minsc. Are you sure you are up to this?~ */ EXTERN ~MINSCJ~ 209
END

IF ~~ THEN BEGIN 36 // from: 33.17
  SAY #58036 /* ~Valygar... the intense and noble ranger whom you saved from the predations of the Cowled Wizards and who has been your companion ever since.~ */
  IF ~OR(2)
Dead("lavok02")
Dead("lavok")
~ THEN REPLY #58037 /* ~Valygar... Lavok is dead. You could return to your life now if you wish. This is my fight.~ */ EXTERN ~VALYGARJ~ 106
  IF ~!Dead("lavok")
!Dead("lavok02")
~ THEN REPLY #58038 /* ~Valygar... Lavok is still alive. Your own quest is unfinished, but mine ends here. This is my fight.~ */ EXTERN ~VALYGARJ~ 106
  IF ~~ THEN REPLY #58039 /* ~Irenicus is a powerful wizard, Valygar. I know how you hate magic users; you do not have to endanger yourself for me.~ */ EXTERN ~VALYGARJ~ 106
  IF ~~ THEN REPLY #58040 /* ~This is it, Valygar. I need to know that you are ready, that you are willing to commit yourself to the battle ahead.~ */ EXTERN ~VALYGARJ~ 106
END

IF ~~ THEN BEGIN 37 // from: 33.16
  SAY #58041 /* ~Mazzy, determined and valiant, who yearns to be a true paladin of Arvoreen and has accompanied you since you freed her from the Shade Lord.~ */
  IF ~~ THEN REPLY #58042 /* ~Mazzy, this isn't your battle. You have a life to return to. There is no need for you to continue.~ */ EXTERN ~MAZZYJ~ 199
  IF ~~ THEN REPLY #58043 /* ~Irenicus is powerful, Mazzy. We may not win, and there is no need for you to endanger yourself.~ */ EXTERN ~MAZZYJ~ 199
  IF ~~ THEN REPLY #58044 /* ~Are you ready for this fight, Mazzy? I need to know that you are willing to continue.~ */ EXTERN ~MAZZYJ~ 199
END

IF ~~ THEN BEGIN 38 // from: 33.15
  SAY #58045 /* ~Jan, ever the irreverent jester. You wonder if he is serious this time... if he has considered fully what may come of the next battle.~ */
  IF ~~ THEN REPLY #58046 /* ~Jan, you have family to return to. You don't need to go any further; this isn't your fight.~ */ EXTERN ~JANJ~ 181
  IF ~~ THEN REPLY #58047 /* ~Jan... you do know how powerful Irenicus is, right? This might not end well. There is no need to endanger yourself.~ */ EXTERN ~JANJ~ 181
  IF ~~ THEN REPLY #58048 /* ~I need you to be serious and committed here, Jan. Can you do that?~ */ EXTERN ~JANJ~ 181
END

IF ~~ THEN BEGIN 39 // from: 33.14
  SAY #58051 /* ~Edwin, who once promised a year of service but isn't the sort to keep his word. Yet the Red Wizard remains, keeping his own counsel and motivations secret.~ */
  IF ~~ THEN REPLY #58054 /* ~Edwin, I'm sure you have your own interests and goals. You don't have to continue with me... this isn't your fight.~ */ EXTERN ~EDWINJ~ 160
  IF ~~ THEN REPLY #58055 /* ~Edwin... you know Irenicus's power. There's no need to endanger yourself here if you don't need to.~ */ EXTERN ~EDWINJ~ 160
  IF ~~ THEN REPLY #58057 /* ~Are you prepared for this fight, Edwin? I need to know that you're ready and willing to stand by me.~ */ EXTERN ~EDWINJ~ 160
END

IF ~~ THEN BEGIN 40 // from: 33.13
  SAY #58058 /* ~Haer'Dalis, the tiefling bard who has been a unique companion, always enigmatic and obsessed with entropy. Why he continues to follow you, you don't really know.~ */
  IF ~~ THEN REPLY #58061 /* ~Haer'Dalis... you don't need to accompany me any further if you don't wish to. This isn't your fight.~ */ EXTERN ~HAERDAJ~ 149
  IF ~~ THEN REPLY #58062 /* ~You know the power of Irenicus, Haer'Dalis. Death may await us, but there is no need to endanger yourself if you don't wish to.~ */ EXTERN ~HAERDAJ~ 149
  IF ~~ THEN REPLY #58063 /* ~I need to know that you are committed to continuing, Haer'Dalis. Are you prepared? I need you strong and ready.~ */ EXTERN ~HAERDAJ~ 149
END

IF ~~ THEN BEGIN 41 // from: 33.12
  SAY #58064 /* ~Keldorn, the wise paladin and venerable member of the Most Noble Order of the Radiant Heart. He has sworn to accompany you, but he has a family as well.~ */
  IF ~!Global("KeldornLeave","GLOBAL",2)
!Global("KeldornLeave","GLOBAL",3)
!Dead("Maria")~ THEN REPLY #58065 /* ~Keldorn, you have a wife and family who need you. You don't have to continue... this isn't your fight.~ */ EXTERN ~KELDORJ~ 248
  IF ~OR(3)
Global("KeldornLeave","GLOBAL",2)
Global("KeldornLeave","GLOBAL",3)
Dead("Maria")~ THEN REPLY #58066 /* ~Keldorn, you have children who already have no mother. They need you. You don't need to continue; this isn't your fight.~ */ EXTERN ~KELDORJ~ 248
  IF ~~ THEN REPLY #58067 /* ~Keldorn, you know what comes. Don't let your vow bind you; there's no need to endanger yourself.~ */ EXTERN ~KELDORJ~ 248
  IF ~~ THEN REPLY #58068 /* ~Are you ready, Keldorn? I need you committed and ready to die, if necessary. This is important.~ */ EXTERN ~KELDORJ~ 248
END

IF ~~ THEN BEGIN 42 // from: 33.11
  SAY #58069 /* ~Korgan, the vicious and self-interested dwarf, but a seasoned adventurer who also happens to be one of the most effective fighters you have encountered.~ */
  IF ~~ THEN REPLY #58070 /* ~Korgan, you don't need to stay in the group. There's a big fight ahead, and it's mine to fight, not yours.~ */ EXTERN ~KORGANJ~ 187
  IF ~~ THEN REPLY #58071 /* ~Korgan, you've seen Irenicus's power. There's no need to endanger yourself if you don't need to.~ */ EXTERN ~KORGANJ~ 187
  IF ~~ THEN REPLY #58072 /* ~Are you ready for this fight, Korgan? I need to know if you're going to stick around and not run.~ */ EXTERN ~KORGANJ~ 187
END

IF ~~ THEN BEGIN 43 // from: 33.10
  SAY #58073 /* ~Nalia, young and naive. Yet she has come a long way since you first met her. She keeps a generous spirit and youthful attitude, and you wonder if she belongs here.~ */
  IF ~~ THEN REPLY #58074 /* ~Nalia... you've got a life to return to. You're young yet... This isn't your battle. It's mine.~ */ EXTERN ~NALIAJ~ 315
  IF ~~ THEN REPLY #58075 /* ~Nalia... you've seen Irenicus, and you know his power. There's no need to endanger yourself further.~ */ EXTERN ~NALIAJ~ 315
  IF ~~ THEN REPLY #58076 /* ~Are you ready for this, Nalia? I need you focused and committed if you're to come along.~ */ EXTERN ~NALIAJ~ 315
END

IF ~~ THEN BEGIN 44 // from: 33.9
  SAY #58077 /* ~Cernd, steadfast and wise. He has proven himself time again since he joined your ranks, but he has duties and loyalties elsewhere.~ */
  IF ~~ THEN REPLY #58078 /* ~Cernd... you have your own grove that you're responsible for. You know this isn't your battle.~ */ EXTERN ~CERNDJ~ 136
  IF ~~ THEN REPLY #58079 /* ~Cernd, this will be very dangerous... There's no need to place yourself in harm's way without need.~ */ EXTERN ~CERNDJ~ 136
  IF ~~ THEN REPLY #58080 /* ~I need to know that you're with me, Cernd... that you're willing to see this through to the end.~ */ EXTERN ~CERNDJ~ 136
END

IF ~~ THEN BEGIN 45 // from: 33.8
  SAY #58081 /* ~Jaheira, proud and resolute; she has been with you since the beginning, practically. She knows you well and has suffered loss at the hands of Irenicus as well.~ */
  IF ~~ THEN REPLY #58082 /* ~Jaheira... I have to get my soul back, you know that. This is not necessarily your fight.~ */ EXTERN ~JAHEIRAJ~ 519
  IF ~~ THEN REPLY #58083 /* ~Jaheira, I know you want vengeance, but you know the danger. There is no need to endanger yourself.~ */ EXTERN ~JAHEIRAJ~ 519
  IF ~~ THEN REPLY #58084 /* ~Are you ready to face Irenicus, Jaheira? I need you by my side, unwavering and ready to die, if necessary.~ */ EXTERN ~JAHEIRAJ~ 519
END

IF ~~ THEN BEGIN 46 // from: 33.7
  SAY #58085 /* ~Viconia, the brooding dark elf cleric of Shar who has remained since her rescue from the fanatics in Athkatla; in the end, however, you are sure she serves herself.~ */
  IF ~~ THEN REPLY #58086 /* ~Viconia, you don't have to continue with me. I have to regain my soul, but this isn't your fight.~ */ EXTERN ~VICONIJ~ 177
  IF ~~ THEN REPLY #58087 /* ~Viconia, we're heading for a fight, and there's no need to endanger yourself without need.~ */ EXTERN ~VICONIJ~ 177
  IF ~~ THEN REPLY #58088 /* ~Are you ready for this, Viconia? I must know if you're committed, because I need you to give everything you have.~ */ EXTERN ~VICONIJ~ 177
END

IF ~~ THEN BEGIN 47 // from: 33.6
  SAY #58089 /* ~Aerie, at times innocent, at times determined. The young elf has come far since you took her from the circus in Athkatla. Is she ready for what is to come?~ */
  IF ~~ THEN REPLY #58090 /* ~Aerie... you don't have to continue past here. This isn't your fight.~ */ EXTERN ~AERIEJ~ 185
  IF ~~ THEN REPLY #58091 /* ~You know how powerful Irenicus is, Aerie, and how dangerous. You don't have to come.~ */ EXTERN ~AERIEJ~ 185
  IF ~~ THEN REPLY #58092 /* ~Aerie, can you handle the battle to come? If we're going to win, I'll need you ready to give everything you've got.~ */ EXTERN ~AERIEJ~ 185
END

IF ~~ THEN BEGIN 48 // from: 33.5
  SAY #58093 /* ~Anomen, cleric of the Helm and hearty warrior. He has been tested perhaps the most of all your companions. He began seeking fame; why does he remain?~ */
  IF ~~ THEN REPLY #58094 /* ~Anomen... you don't need to continue with me. I have to get my soul back... this is my fight, not yours.~ */ EXTERN ~ANOMENJ~ 299
  IF ~~ THEN REPLY #58095 /* ~Anomen... you know the danger. There's no need to put your life at risk further if you don't have to.~ */ EXTERN ~ANOMENJ~ 299
  IF ~~ THEN REPLY #58096 /* ~I need to know that you're willing to fight this all the way through, Anomen. Are you committed to this?~ */ EXTERN ~ANOMENJ~ 299
END

IF ~~ THEN BEGIN 49 // from: 33.4
  SAY #58097 /* ~Jaheira: You and she have grown close and been through much. Her eyes meet yours instantly and grow pensive, sensing what you are going to ask.~ */
  IF ~~ THEN REPLY #58098 /* ~Jaheira... I—~ */ EXTERN ~JAHEIRAJ~ 520
END

IF ~~ THEN BEGIN 50 // from: 33.3
  SAY #58100 /* ~Viconia: She has stayed though your relationship could not work, despite moments when it seemed otherwise. Her dark eyes regard you oddly as you speak.~ */
  IF ~~ THEN REPLY #58101 /* ~Viconia... I—~ */ EXTERN ~VICONIJ~ 178
END

IF ~~ THEN BEGIN 51 // from: 33.2
  SAY #58103 /* ~Aerie: She has stayed with you, even though not ready for a serious relationship, but there have been times when both of you have forgotten this. Her eyes are wide as you address her.~ */
  IF ~~ THEN REPLY #58105 /* ~Aerie... I—~ */ EXTERN ~AERIEJ~ 186
END

IF ~~ THEN BEGIN 52 // from: 33.1
  SAY #58106 /* ~Anomen: He has been severely tested during his time with you. It has brought you closer, and he is steadfast in his devotion. He is pensive, as if he senses what you are about to say.~ */
  IF ~~ THEN REPLY #58107 /* ~Anomen... I—~ */ EXTERN ~ANOMENJ~ 300
END

IF ~~ THEN BEGIN 53 // from: 33.0
  SAY #58109 /* ~There is nothing more to be said. Without a further word, you turn grimly back to the stairs before you. Your soul awaits.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from: 7.2
  SAY #61181 /* ~You wake, fearful of the madness that is consuming you.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,SLAYER_CHANGE)~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 33.20
  SAY #98374 /* ~The monk, Rasaad, is haunted by more demons than any man should have to endure. Will he help you face yours?~ */
  IF ~~ THEN REPLY #98375 /* ~Rasaad... You know I have to do this. You don't.~ */ DO ~SetGlobal("OHR_TreeofLife","GLOBAL",1)
~ EXTERN ~RASAADJ~ 318
  IF ~~ THEN REPLY #98376 /* ~What do you say, Rasaad? Ready to charge in where solars fear to tread?~ */ DO ~SetGlobal("OHR_TreeofLife","GLOBAL",1)
~ EXTERN ~RASAADJ~ 318
  IF ~~ THEN REPLY #98377 /* ~Well, monk? Your uncertainty has practically been your defining characteristic of late, but I cannot afford uncertainty now. Will you stand beside me?~ */ DO ~SetGlobal("OHR_TreeofLife","GLOBAL",1)
~ EXTERN ~RASAADJ~ 318
END

IF ~~ THEN BEGIN 56 // from: 33.21
  SAY #98369 /* ~The monk Rasaad has faced his demons with you at his side, and in doing so his fate has become entwined with your own. He has proven his devotion to you beyond any doubt, yet in this moment your heart is full of nothing but doubts.~ */
  IF ~~ THEN REPLY #98368 /* ~Rasaad...~ */ DO ~SetGlobal("OHR_TreeofLife","GLOBAL",1)
~ EXTERN ~RASAADJ~ 319
END

IF ~~ THEN BEGIN 57 // from: 33.22
  SAY #102285 /* ~Since you saved him from a life of captivity, the bear Wilson has ambled by your side. Will you now ask him to sacrifice his freedom?~ */
  IF ~~ THEN REPLY #102282 /* ~This is my fight, Wilson. Not yours.~ */ DO ~SetGlobal("OHR_WilsonTreeofLife","GLOBAL",1)
~ EXTERN ~WILSONJ~ 1
  IF ~~ THEN REPLY #102283 /* ~Are you absolutely certain about this, my beary good friend?~ */ DO ~SetGlobal("OHR_WilsonTreeofLife","GLOBAL",1)
~ EXTERN ~WILSONJ~ 1
  IF ~~ THEN REPLY #102284 /* ~It's likely we won't survive this. Are you with me, still?~ */ DO ~SetGlobal("OHR_WilsonTreeofLife","GLOBAL",1)
~ EXTERN ~WILSONJ~ 1
END

IF ~~ THEN BEGIN 58 // from: 33.23
  SAY #98508 /* ~The half-orc Dorn has come far since joining you in Athkatla. You have done much for him—but have you done enough? Dare you ask for one final boon? ~ */
  IF ~~ THEN REPLY #98509 /* ~This isn't your fight, Dorn.~ */ DO ~SetGlobal("OHD_TreeofLife","GLOBAL",1)
~ EXTERN ~DORNJ~ 22
  IF ~~ THEN REPLY #98510 /* ~You aren't accustomed to fighting to SAVE souls, Dorn. Are you sure you want to do this?~ */ DO ~SetGlobal("OHD_TreeofLife","GLOBAL",1)
~ EXTERN ~DORNJ~ 22
  IF ~~ THEN REPLY #98511 /* ~The challenge ahead is great—indeed, it may be insurmountable. Can I trust you to stand beside me, half-orc?~ */ DO ~SetGlobal("OHD_TreeofLife","GLOBAL",1)
~ EXTERN ~DORNJ~ 23
END

IF ~~ THEN BEGIN 59 // from: 33.24
  SAY #98503 /* ~The half-orc Dorn has faced difficult decisions of late, and become stronger for it. Along the way something has developed between you, something dark and passionate. But will he face this last challenge by your side?~ */
  IF ~~ THEN REPLY #98504 /* ~Dorn...~ */ DO ~SetGlobal("OHD_TreeofLife","GLOBAL",1)
~ EXTERN ~DORNJ~ 24
END

IF ~~ THEN BEGIN 60 // from: 33.25
  SAY #98226 /* ~Hexxat the vampire has stood with you since you rescued her from Dragomir's Tomb, but her motives are her own. Will she stand with you now?~ */
  IF ~~ THEN REPLY #98230 /* ~You know I must regain my soul, Hexxat. That's no reason for you to sacrifice your life.~ */ DO ~SetGlobal("OHH_TreeofLife","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 275
  IF ~~ THEN REPLY #98231 /* ~So Hexxat—I'm going to get my soul back. You're welcome to come, but just so we're clear: It's MY soul. I don't want you trying to walk away with it.~ */ DO ~SetGlobal("OHH_TreeofLife","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 276
  IF ~~ THEN REPLY #98232 /* ~I wouldn't see you die on my account, Hexxat. Leave now, while you're still able.~ */ DO ~SetGlobal("OHH_TreeofLife","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 275
END

IF ~~ THEN BEGIN 61 // from: 33.26
  SAY #98497 /* ~Hexxat, the enigmatic vampiress, has stood by your side through all manner of trials. Her motives are her own, but she has begun to mean more to you than you had thought possible. Will you ask her to stand by your side now?~ */
  IF ~~ THEN REPLY #98498 /* ~Hexxat...~ */ DO ~SetGlobal("OHH_TreeofLife","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 278
END

IF ~~ THEN BEGIN 62 // from: 33.27
  SAY #98446 /* ~You have seen Neera grow from a free-spirited girl to a mature young woman. She has dealt with much; is she prepared to stand by your side one final time?~ */
  IF ~~ THEN REPLY #98471 /* ~Neera... I have to get my soul back, whatever the price. But that's a price you don't need to pay, not on my account.~ */ DO ~SetGlobal("OHN_TreeofLife","GLOBAL",1)
~ EXTERN ~NEERAJ~ 443
  IF ~~ THEN REPLY #98472 /* ~Get out of here, Neera. This isn't your fight.~ */ DO ~SetGlobal("OHN_TreeofLife","GLOBAL",1)
~ EXTERN ~NEERAJ~ 444
  IF ~~ THEN REPLY #98473 /* ~We go to face Irenicus, Neera. We may not return. Are you sure this is what you want?~ */ DO ~SetGlobal("OHN_TreeofLife","GLOBAL",1)
~ EXTERN ~NEERAJ~ 445
END

IF ~~ THEN BEGIN 63 // from: 33.28
  SAY #98445 /* ~You have seen Neera grow from a free-spirited girl to a mature young woman. Your mutual affection has grown to become something more to each of you. Your eyes meet, and her expression grows pensive. She knows what you are about to say. ~ */
  IF ~~ THEN REPLY #98437 /* ~Neera... I...~ */ DO ~SetGlobal("OHN_TreeofLife","GLOBAL",1)
~ EXTERN ~NEERAJ~ 447
END
