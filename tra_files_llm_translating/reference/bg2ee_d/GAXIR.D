// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAXIR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAXIR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("HelpGaxir","GLOBAL",0)
CheckStatLT(LastTalkedToBy,4,LEVEL)
~ THEN BEGIN 0 // from:
  SAY #15520 /* ~Yes, I am new to Athkatla. My name is <GABBER>, pleased to meet you.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #1 ~Global("HelpGaxir","GLOBAL",0)
CheckStatLT(LastTalkedToBy,6,LEVEL)
~ THEN BEGIN 1 // from:
  SAY #15521 /* ~I am new, yes, but my business is my own.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGaxir","GLOBAL",1)~ JOURNAL #15803 /* ~Helping Tiris in Trademeet

I went to the place Tiris described, but met only a man named Darsidian Moor who claimed to be hunting the skinless creature who is with Rejiek. He calls it a "skin dancer" and believes the creature to be at a walled-off area of the town just north of the east gate, in an orange pavilion... and has left to confront it. He asks that I meet him there as soon as possible.~ */ EXIT
END

IF WEIGHT #2 ~Global("HelpGaxir","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15522 /* ~No, I have been in the city for some time, actually.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGaxir","GLOBAL",1)~ JOURNAL #15803 /* ~Helping Tiris in Trademeet

I went to the place Tiris described, but met only a man named Darsidian Moor who claimed to be hunting the skinless creature who is with Rejiek. He calls it a "skin dancer" and believes the creature to be at a walled-off area of the town just north of the east gate, in an orange pavilion... and has left to confront it. He asks that I meet him there as soon as possible.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~Global("HelpGaxir","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #15523 /* ~Never mind, I'll be on my way.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #3 ~PartyHasItem("MISC37")
Global("HelpGaxir","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #15524 /* ~ 'Tis red ink for me, then, to have lost a customer. Good business to you, my <LADYLORD>.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGaxir","GLOBAL",2)
AddexperienceParty(1000)
TakePartyItem("MISC37")
~ EXIT
END

IF WEIGHT #4 ~false()~ THEN BEGIN 5 // from:
  SAY #15525 /* ~I am Mira, proprietor of this stall and its wares. You've been delivered by pearl to me, I think. Have a look at my stock and ask me whatever you wish.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #6 ~True()~ THEN BEGIN 6 // from:
  SAY #15526 /* ~No need to sell me on your need for privacy, good <LADYLORD>. I am Mira, proprietor of this stall and its wares. Look at the goods and ask whatever you wish.~ */
  IF ~~ THEN DO ~~ EXIT
END
