// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FATESP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FATESP~

IF ~  Global("TalkedToFatesp","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #64947 /* ~Greetings to you, child of Bhaal. I am an aspect of your fate, the thread that leads you unerringly along your destiny. In a way, I am a part of you.~ */
  IF ~~ THEN REPLY #64949 /* ~An aspect of my fate? Can you tell me of the future?~ */ DO ~SetGlobal("TalkedToFatesp","GLOBAL",1)
SetGlobalTimer("FateSpiritTimer","AR4500",1)
~ GOTO 1
  IF ~~ THEN REPLY #64952 /* ~Do you know anything of my powers?~ */ DO ~SetGlobal("TalkedToFatesp","GLOBAL",1)
SetGlobalTimer("FateSpiritTimer","AR4500",1)
~ GOTO 1
  IF ~  GlobalLT("SarevokAlive","GLOBAL",2)
~ THEN REPLY #64954 /* ~Do you know how I leave this place?~ */ DO ~SetGlobal("TalkedToFatesp","GLOBAL",1)
SetGlobalTimer("FateSpiritTimer","AR4500",1)
~ GOTO 1
  IF ~~ THEN REPLY #64958 /* ~I don't understand. What are you, exactly?~ */ DO ~SetGlobal("TalkedToFatesp","GLOBAL",1)
SetGlobalTimer("FateSpiritTimer","AR4500",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #64960 /* ~I only follow the strands of fate that you weave with others, child. You tug at the entire pattern of the tapestry—such is the strength of your own destiny.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #64964 /* ~You also end the threads of many. Threads that touch you and get woven around you are cut short, dead, their future ended. Such is also your fate.~ */
  IF ~~ THEN REPLY #64996 /* ~So can you help me or not?~ */ GOTO 3
  IF ~~ THEN REPLY #64997 /* ~I don't need more riddles. I need answers!~ */ GOTO 3
  IF ~~ THEN REPLY #64999 /* ~Either say something useful or I will show you just why death follows me!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #65002 /* ~I cannot touch your own thread, child... nor can I tell where it leads. I can, however, alter the threads of those whose lives are intertwined closely with your own, those whose destinies are tied to yours.~ */
  IF ~~ THEN REPLY #65004 /* ~Meaning what, exactly?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #65005 /* ~There are those who are tied to your fate and your future, whether they know of it or not. If their threads are within my reach, I can bring them to this place.~ */
  IF ~~ THEN REPLY #65007 /* ~You can bring people here?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #65008 /* ~If they are meant to be part of your future, yes. They will fall into your wake because their fates are tied to yours. ~ */
  IF ~~ THEN GOTO 6
END

IF ~  Global("TalkedToFatesp","GLOBAL",1)
~ THEN BEGIN 6 // from: 5.0 7.0 10.0
  SAY #65009 /* ~Is there a thread you wish me to search for, child of Bhaal? I will bring them to this place, if I can.~ */
  IF ~  !Dead("Aerie")
Global("AerieSummoned","GLOBAL",0)
~ THEN REPLY #65010 /* ~Bring me Aerie, the elven cleric/mage.~ */ DO ~SetGlobal("AerieSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Anomen")
Global("AnomenSummoned","GLOBAL",0)
~ THEN REPLY #65018 /* ~Bring me Anomen, the fighter/cleric.~ */ DO ~SetGlobal("AnomenSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Cernd")
Global("CerndSummoned","GLOBAL",0)
~ THEN REPLY #65020 /* ~Bring me Cernd, the shapeshifter druid.~ */ DO ~SetGlobal("CerndSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  HasDLC("Dorn")
!Dead("Dorn")
!InMyArea("Dorn")
Global("OHD_DornSummoned","GLOBAL",0)
~ THEN REPLY #91784 /* ~Bring me Dorn, the half-orc blackguard.~ */ DO ~SetGlobal("OHD_DornSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Edwin")
Global("EdwinSummoned","GLOBAL",0)
~ THEN REPLY #65026 /* ~Bring me Edwin, the magic-user.~ */ DO ~SetGlobal("EdwinSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("HaerDalis")
Global("HaerDalisSummoned","GLOBAL",0)
~ THEN REPLY #65021 /* ~Bring me Haer'Dalis, the tiefling blade.~ */ DO ~SetGlobal("HaerDalisSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  HasDLC("hexxat")
!Dead("hexxat")
!InMyArea("hexxat")
Global("OHH_HexxatSummoned","GLOBAL",0)
~ THEN REPLY #86589 /* ~Bring me Hexxat, the mysterious thief.~ */ DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Imoen2")
Global("ImoenSummoned","GLOBAL",0)
~ THEN REPLY #65017 /* ~Bring me Imoen, the thief/mage.~ */ DO ~SetGlobal("ImoenSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Jaheira")
Global("JaheiraSummoned","GLOBAL",0)
~ THEN REPLY #65014 /* ~Bring me Jaheira, the half-elven fighter/druid.~ */ DO ~SetGlobal("JaheiraSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Jan")
Global("JanSummoned","GLOBAL",0)
~ THEN REPLY #65016 /* ~Bring me Jan, the gnome thief/mage.~ */ DO ~SetGlobal("JanSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Keldorn")
Global("KeldornSummoned","GLOBAL",0)
~ THEN REPLY #65013 /* ~Bring me Keldorn, the inquisitor paladin.~ */ DO ~SetGlobal("KeldornSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Korgan")
Global("KorganSummoned","GLOBAL",0)
~ THEN REPLY #65012 /* ~Bring me Korgan, the dwarven fighter.~ */ DO ~SetGlobal("KorganSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Mazzy")
Global("MazzySummoned","GLOBAL",0)
~ THEN REPLY #65024 /* ~Bring me Mazzy, the halfling fighter.~ */ DO ~SetGlobal("MazzySummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Minsc")
Global("MinscSummoned","GLOBAL",0)
~ THEN REPLY #65011 /* ~Bring me Minsc, the ranger.~ */ DO ~SetGlobal("MinscSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Nalia")
Global("NaliaSummoned","GLOBAL",0)
~ THEN REPLY #65019 /* ~Bring me Nalia, the thief/mage.~ */ DO ~SetGlobal("NaliaSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  HasDLC("Neera")
!Dead("Neera")
!InMyArea("Neera")
Global("OHN_NeeraSummoned","GLOBAL",0)
~ THEN REPLY #89602 /* ~Bring me Neera, the half-elven wild mage.~ */ DO ~SetGlobal("OHN_NeeraSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  HasDLC("Rasaad")
!Dead("RASAAD")
!InMyArea("RASAAD")
Global("OHR_RasaadSummoned","GLOBAL",0)
~ THEN REPLY #83364 /* ~Bring me Rasaad, the monk.~ */ DO ~SetGlobal("OHR_RasaadSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Valygar")
Global("ValygarSummoned","GLOBAL",0)
~ THEN REPLY #65022 /* ~Bring me Valygar, the stalker.~ */ DO ~SetGlobal("ValygarSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  !Dead("Viconia")
Global("ViconiaSummoned","GLOBAL",0)
~ THEN REPLY #65023 /* ~Bring me Viconia, the drow cleric.~ */ DO ~SetGlobal("ViconiaSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  HasDLC("Rasaad")
!Dead("wilson")
!InMyArea("wilson")
Global("OHR_WilsonSummoned","GLOBAL",0)
GlobalGT("ohr_wilson_plot","global",0)
~ THEN REPLY #87156 /* ~Bring me Wilson, the bear paragon.~ */ DO ~SetGlobal("OHR_WilsonSummoned","GLOBAL",1)
~ GOTO 8
  IF ~  Global("YoshimoSummoned","GLOBAL",0)
~ THEN REPLY #65027 /* ~Bring me Yoshimo, the bounty hunter.~ */ DO ~SetGlobal("YoshimoSummoned","GLOBAL",2)
~ GOTO 10
  IF ~~ THEN REPLY #65029 /* ~Never mind. I can't think of anyone else.~ */ DO ~SetGlobalTimer("FateSpiritTimer","AR4500",1)
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #65035 /* ~I cannot do as you ask, child of Bhaal. The thread of the one you speak is beyond my sight, as it no longer touches yours.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 6.10 6.11 6.12 6.13 6.14 6.15 6.16 6.17 6.18 6.19
  SAY #65037 /* ~As you wish. ~ */
  IF ~~ THEN DO ~AddXP2DA("SMNPAR")
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.21
  SAY #65048 /* ~As you wish. Continue on your course, child of Bhaal.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.20
  SAY #73956 /* ~I cannot do as you ask, child of Bhaal. The one you seek is dead and thus forever beyond my reach. His thread no longer connects with yours.~ */
  IF ~~ THEN GOTO 6
END
