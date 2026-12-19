// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHALDO.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHALDO~

IF ~  Global("OHR_Azmadi_Talk","LOCALS",0)
Global("ohr_haralt_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #83001 /* ~Considering the fact you just killed some folks in dire need of killing, I hope you won't think me rude when I ask: Who the hell are you?~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #83002 /* ~A friend. My name's <CHARNAME>. I'm here to scrub Deepstone clean of the Sharran slime that's overrun it.~ */ DO ~SetGlobal("OHR_Azmadi_Talk","LOCALS",1)
~ EXTERN ~RASAA25J~ 211
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #83002 /* ~A friend. My name's <CHARNAME>. I'm here to scrub Deepstone clean of the Sharran slime that's overrun it.~ */ DO ~SetGlobal("OHR_Azmadi_Talk","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #83003 /* ~I'm <CHARNAME>. Were I in your boots—well, first, I'd be terribly uncomfortable, because our feet aren't the same size. But second and more importantly, I'd be keen to wreak a little terrible vengeance upon those that wronged me.~ */ DO ~SetGlobal("OHR_Azmadi_Talk","LOCALS",1)
~ GOTO 3
  IF ~~ THEN REPLY #83004 /* ~<CHARNAME>. I'm working on taking care of your Sharran problem. Wait here and stay quiet.~ */ DO ~SetGlobal("OHR_Azmadi_Talk","LOCALS",1)
~ GOTO 6
  IF ~~ THEN REPLY #83005 /* ~<CHARNAME>. See that you remember it. When this is all over, I'll expect to see my efforts well rewarded.~ */ DO ~SetGlobal("OHR_Azmadi_Talk","LOCALS",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #83007 /* ~I like the sound of that.~ */
  IF ~~ THEN REPLY #83008 /* ~Where can I find Alorgoth?~ */ GOTO 2
  IF ~~ THEN REPLY #83009 /* ~I thought you might.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #83010 /* ~I've not seen him myself, you understand, but the word gets 'round. If it's Alorgoth you're wanting, you'll need to go to the end of the line.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_HALDOR_LEAVES","OH4220",1)
AddJournalEntry(93973,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #83011 /* ~My feet feel just fine, but beyond that you've accurately summed up my general position. FOLLOW ME, BOYS! It's time Deepstone struck back!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_HALDOR_LEAVES","OH4220",1)
AddJournalEntry(93973,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 5.0
  SAY #83012 /* ~FOLLOW ME, BOYS! It's time Deepstone struck back!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_HALDOR_LEAVES","OH4220",1)
AddJournalEntry(93973,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #83013 /* ~I'll make sure of it.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 0.3
  SAY #83014 /* ~I'd rather the Sharrans feel my wrath than yours, but we'll play it your way—for now.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_HALDOR_LEAVES","OH4220",1)
AddJournalEntry(93973,INFO)
~ EXIT
END
