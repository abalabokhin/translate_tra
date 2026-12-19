// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RASAA25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RASAA25A~

IF ~  Global("OHR_RasaadSummoned","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #85001 /* ~<CHARNAME>! It is so good to see a friendly face again, though I can scarcely believe it. What is this place?~ [OH85001] */
  IF ~  GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN REPLY #85007 /* ~It's been too long, Rasaad. How have you been?~ */ DO ~SetGlobal("OHR_RasaadSummoned","GLOBAL",2)
~ GOTO 1
  IF ~  Global("OHR_PLOT","GLOBAL",6)
Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #85007 /* ~It's been too long, Rasaad. How have you been?~ */ DO ~SetGlobal("OHR_RasaadSummoned","GLOBAL",2)
~ GOTO 2
  IF ~  Global("OHR_PLOT","GLOBAL",6)
Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN REPLY #85007 /* ~It's been too long, Rasaad. How have you been?~ */ DO ~SetGlobal("OHR_RasaadSummoned","GLOBAL",2)
~ GOTO 4
  IF ~~ THEN REPLY #85008 /* ~My heart soars to see you too, Rasaad. But there are matters that I must attend to—alone.~ */ DO ~SetGlobal("OHR_RasaadSummoned","GLOBAL",2)
MoveToPointNoInterrupt([2260.1239])
Face(SWW)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #85002 /* ~After we parted ways, I continued hunting Alorgoth, but the Sharran scum always manages to slip through my fingers.~ [OH85002] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #85003 /* ~Not well, <CHARNAME>. As you know, after Alorgoth was revealed as the man behind the Twofold Trust, I joined the order, hoping to lead its followers to Selûne's light. To pay Alorgoth back for the lives lost at the Twofold temple, I led an assault on a house of Shar.~ [OH85003] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #86674 /* ~Unfortunately, the Sharrans were prepared for the attack. The Trust was all but wiped out. Shamed by my failure, I left the order to continue pursuing Alorgoth.~ [OH86674] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #85004 /* ~After the fall of the Twofold temple, I returned to Athkatla, seeking to redeem myself in the eyes of the Sun Soul order. Unfortunately, I was unable to convince them I had no part in the Sun Soul temple massacre and was forced to flee.~ [OH85004] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #86675 /* ~Since then, I've continued to hunt Alorgoth, seeking vengeance for my brother's death.~ [OH86675] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.0 3.0 5.0
  SAY #85005 /* ~I heard he had been sighted in Tethyr and was seeking him there when you reached out to me.~ [OH85005] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #85006 /* ~What would you have me do now?~ [OH85006] */
  IF ~~ THEN REPLY #85009 /* ~Join me.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #85010 /* ~Remain here. I shall attend to you soon.~ */ DO ~MoveToPointNoInterrupt([2260.1239])
Face(SWW)
~ EXIT
END

IF ~  Global("OHR_RasaadSummoned","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #84998 /* ~Ho there! Is there any way I can assist you, my friend?~ [OH84998] */
  IF ~~ THEN REPLY #84999 /* ~Let's find out.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #85000 /* ~None that I can think of.~ */ EXIT
END
