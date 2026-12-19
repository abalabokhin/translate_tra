// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHDEEP.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHDEEP~

IF ~  Global("ohr_haralt_plot","global",0)
Global("ohr_dellan_dead","oh4220",1)
~ THEN BEGIN 0 // from:
  SAY #82941 /* ~You're killing us, Sharran. You know that, don't you? We've barely had an hour's rest in the last two days.~ */
  IF ~  Global("ohr_fooled_dellan","oh4220",1)
~ THEN REPLY #82942 /* ~I'm no Sharran. I just played the role to get you out of the pens. You're free now. Do what you will.~ */ GOTO 3
  IF ~~ THEN REPLY #82943 /* ~You can rest when the Sharrans have been driven from Deepstone.~ */ GOTO 2
  IF ~~ THEN REPLY #82944 /* ~You're the ones who'll be doing the killing now, dwarf.~ */ GOTO 2
END

IF ~  Global("ohr_haralt_plot","global",0)
Global("ohr_dellan_dead","oh4220",0)
~ THEN BEGIN 1 // from:
  SAY #82941 /* ~You're killing us, Sharran. You know that, don't you? We've barely had an hour's rest in the last two days.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #82945 /* ~What's this you say?~ */
  IF ~~ THEN REPLY #82946 /* ~You're free to do as you will. For my part, I plan to kill the Sharrans' leader.~ */ GOTO 3
  IF ~  Global("ohr_fooled_dellan","oh4220",1)
~ THEN REPLY #82947 /* ~It made my skin crawl to pretend at being a Sharran, but the deception was necessary to see you freed.~ */ GOTO 6
  IF ~~ THEN REPLY #82948 /* ~Let me paint you a picture, dwarf: an abstract piece, all crimson and red, the exact color of the blood and guts of those who've held your captive these past weeks.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0 2.2 6.0
  SAY #82949 /* ~What's your name, <PRO_GIRLBOY>?~ */
  IF ~~ THEN REPLY #82950 /* ~<CHARNAME>.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #82951 /* ~I am Haralt Deepstone, lord of this clanhold. I and my kin are in your debt. Should we both survive the day, I'll see you rewarded for your efforts.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #82952 /* ~ALL RIGHT, BOYS! I know you're tired of breaking rocks, but I hope you've still got it in you to break some heads! Let's show these Shar-licking mongrels what Deepstone's made of!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_haralt_plot","global",1)
AddJournalEntry(85101,INFO)
Unlock("cage")
OpenDoor("cage")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #82953 /* ~Freed, you say?~ */
  IF ~~ THEN GOTO 3
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(5,1)
~ THEN BEGIN 7 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(5,2)
~ THEN BEGIN 8 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(5,3)
~ THEN BEGIN 9 // from:
  SAY #84594 /* ~Please, <PRO_SIRMAAM>. You've freed us; now do the same for our clansmen.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(5,4)
~ THEN BEGIN 10 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(5,5)
~ THEN BEGIN 11 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,1)
~ THEN BEGIN 12 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,2)
~ THEN BEGIN 13 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,3)
~ THEN BEGIN 14 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,4)
~ THEN BEGIN 15 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,5)
~ THEN BEGIN 16 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,6)
~ THEN BEGIN 17 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
