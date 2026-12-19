// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGASPAR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGASPAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 17 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18068 /* ~Well met, stranger. The name's Gaspar, Gaspar the fishmonger. What can I do for you this fine day?~ */
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18069 /* ~Gaspar, eh? Have you ever heard of someone named Ilmus Gallaway?~ */ GOTO 6
  IF ~~ THEN REPLY #18070 /* ~Fishmonger? This doesn't look much like a fish shop.~ */ GOTO 1
  IF ~~ THEN REPLY #18071 /* ~Just stopping by. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #18072 /* ~That's because it isn't, my friend. This is my home. I may be a fishmonger, but that doesn't mean I hawk fish like some street vendor. I deal in large quantities of dried knucklehead and scrimshaw, the bulk of which I keep stored in my warehouse down on the shore.~ */
  IF ~~ THEN REPLY #18073 /* ~Dried what?~ */ GOTO 2
  IF ~~ THEN REPLY #18074 /* ~What exactly is scrimshaw?~ */ GOTO 3
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18075 /* ~Interesting. Have you ever heard of someone named Ilmus Gallaway?~ */ GOTO 6
  IF ~~ THEN REPLY #18076 /* ~I see. Well, I must be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 15.0
  SAY #18077 /* ~Knucklehead trout. It's a rare fish found only in the lakes of the Ten Towns. Their bones are used to produce valuable scrimshaw.~ */
  IF ~~ THEN REPLY #18078 /* ~You must make a decent amount of coin selling these fish.~ */ GOTO 4
  IF ~~ THEN REPLY #18074 /* ~What exactly is scrimshaw?~ */ GOTO 3
  IF ~~ THEN REPLY #18076 /* ~I see. Well, I must be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 15.1
  SAY #18090 /* ~Scrimshaw's simply a fancy name for carved bone. Since knucklehead trout are so rare, scrimshaw carvings made from their bones are particularly valuable. Scrimshaw from Easthaven is prized by fine artists and craftsmen throughout the realms.~ */
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18075 /* ~Interesting. Have you ever heard of someone named Ilmus Gallaway?~ */ GOTO 6
  IF ~~ THEN REPLY #18078 /* ~You must make a decent amount of coin selling these fish.~ */ GOTO 4
  IF ~~ THEN REPLY #18076 /* ~I see. Well, I must be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.1
  SAY #18096 /* ~It's an honest living. I make most of my profit from trade, though. As a matter of fact, I've an important transaction in the works as we speak.~ */
  IF ~~ THEN REPLY #18097 /* ~What sort of transaction?~ */ GOTO 5
  IF ~~ THEN REPLY #18099 /* ~Well, best of luck to you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #18100 /* ~The town's food stores are running dangerously low. My warehouse foreman, Churin, tells me that there may not be enough food to last through the coming winter. I've arranged a trade with ol' Gallaway up in Caer-Dineval that will keep our stomachs full well into next year. The caravan's due to arrive any day now.~ */
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18101 /* ~Gallaway, you say? Ilmus Gallaway of Caer-Dineval?~ */ GOTO 6
  IF ~  Global("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18102 /* ~Interesting. Hrothgar told us the caravan is overdue. He asked us to go search for it and to see it safely to Easthaven.~ */ DO ~AddJournalEntry(34183,QUEST)
~ GOTO 8
  IF ~  GlobalGT("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18103 /* ~Bad news, Gaspar. The caravan from Caer-Dineval never made it. We found the abandoned wagons outside of town.~ */ GOTO 9
  IF ~~ THEN REPLY #18104 /* ~Well, best of luck to you. Farewell.~ */ DO ~AddJournalEntry(34182,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.2 3.0 5.0 15.2
  SAY #18105 /* ~Why, yes. You know him?~ */
  IF ~~ THEN REPLY #18106 /* ~We found this contract on the body of an ogre in a cave outside of town. I'm afraid the caravan from Caer-Dineval never made it.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~~ THEN REPLY #18107 /* ~No, never heard of him. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 9.0 11.1 12.1 14.1 16.1
  SAY #18108 /* ~This is terrible news. I must send word to Ilmus up at Caer-Dineval at once. A new contract will have to be negotiated immediately so another caravan can be sent before the snows hit. Thank you for bringing this to my attention. Here is something for your troubles.~ */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ DO ~GivePartyGold(25)
SetGlobal("Gaspar_Quest","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #18110 /* ~Well then, by all means, go to it. Though, I'm sure there's nothing to worry about. Caravans always run late this time of year.~ */
  IF ~~ THEN REPLY #18111 /* ~I hope you're right. Farewell.~ */ DO ~SetGlobal("Gaspar_Quest","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.2 11.0 12.0 14.0 16.0
  SAY #18139 /* ~What? Are you certain it was the caravan from Caer-Dineval?~ */
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18142 /* ~We found this contract on the body of an ogre in a cave near the abandoned wagons.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~~ THEN REPLY #18163 /* ~It's hard to say for sure. There was no sign of the caravan members, and the wagons were empty.~ */ DO ~SetGlobal("Gaspar_Quest","GLOBAL",2)
AddJournalEntry(16535,QUEST)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #18165 /* ~Then it is possible that the wagons you found belonged to another caravan. Damn! I hate being kept in the dark like this. I can't negotiate a new contract until I know for certain what happened to Gallaway's caravan.~ */
  IF ~~ THEN REPLY #18168 /* ~Sorry. I wish we could be of more help. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #18173 /* ~Tough luck. See you around, fishmonger.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 17 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Damien_Quest","GLOBAL",0)
~ THEN BEGIN 11 // from:
  SAY #18181 /* ~Well met again. What brings you to my home this time?~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",1)
GlobalGT("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18103 /* ~Bad news, Gaspar. The caravan from Caer-Dineval never made it. We found the abandoned wagons outside of town.~ */ GOTO 9
  IF ~  Global("Gaspar_Quest","GLOBAL",2)
PartyHasItem("Contract")
~ THEN REPLY #18106 /* ~We found this contract on the body of an ogre in a cave outside of town. I'm afraid the caravan from Caer-Dineval never made it.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~  Global("Gaspar_Quest","GLOBAL",0)
~ THEN REPLY #18199 /* ~Your home? I thought this was a fishmonger's shop.~ */ GOTO 15
  IF ~~ THEN REPLY #18071 /* ~Just stopping by. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 17 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Damien_Quest","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #18201 /* ~If it isn't the "heroes" that steal fish from little boys. My son, Damien, told me all about you. What business do you have coming into my home?~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",1)
GlobalGT("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18103 /* ~Bad news, Gaspar. The caravan from Caer-Dineval never made it. We found the abandoned wagons outside of town.~ */ GOTO 9
  IF ~  Global("Gaspar_Quest","GLOBAL",2)
PartyHasItem("Contract")
~ THEN REPLY #18106 /* ~We found this contract on the body of an ogre in a cave outside of town. I'm afraid the caravan from Caer-Dineval never made it.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~  Global("Gaspar_Quest","GLOBAL",0)
~ THEN REPLY #18199 /* ~Your home? I thought this was a fishmonger's shop.~ */ GOTO 15
  IF ~~ THEN REPLY #18071 /* ~Just stopping by. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 17 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Damien_Quest","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #18205 /* ~Ah, hello again, my friends. I wanted to thank you for looking out for my boy, Damien. He told me all about you and the monsters.~ */
  IF ~~ THEN REPLY #18232 /* ~It was nothing, really.~ */ GOTO 14
  IF ~~ THEN REPLY #18233 /* ~You're lucky we happened to be nearby. You really ought to keep that little brat on a shorter leash.~ */ GOTO 16
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #18235 /* ~You are too modest. Now, what brings you to my home today?~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",1)
GlobalGT("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18103 /* ~Bad news, Gaspar. The caravan from Caer-Dineval never made it. We found the abandoned wagons outside of town.~ */ GOTO 9
  IF ~  Global("Gaspar_Quest","GLOBAL",2)
PartyHasItem("Contract")
~ THEN REPLY #18106 /* ~We found this contract on the body of an ogre in a cave outside of town. I'm afraid the caravan from Caer-Dineval never made it.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~  Global("Gaspar_Quest","GLOBAL",0)
~ THEN REPLY #18199 /* ~Your home? I thought this was a fishmonger's shop.~ */ GOTO 15
  IF ~~ THEN REPLY #18071 /* ~Just stopping by. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.2 12.2 14.2 16.2
  SAY #18239 /* ~Sorry to disappoint you, but this is in fact my home. I may be a fishmonger, but that doesn't mean I hawk fish like some street vendor. I deal in large quantities of dried knucklehead and scrimshaw, the bulk of which I keep stored in my warehouse down on the shore.~ */
  IF ~~ THEN REPLY #18073 /* ~Dried what?~ */ GOTO 2
  IF ~~ THEN REPLY #18074 /* ~What exactly is scrimshaw?~ */ GOTO 3
  IF ~  PartyHasItem("Contract")
~ THEN REPLY #18075 /* ~Interesting. Have you ever heard of someone named Ilmus Gallaway?~ */ GOTO 6
  IF ~~ THEN REPLY #18076 /* ~I see. Well, I must be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #18243 /* ~Yes... well, I keep telling him not to fish the far shores, but you know how impetuous boys can be. In any case... what brings you to my home today?~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",1)
GlobalGT("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #18103 /* ~Bad news, Gaspar. The caravan from Caer-Dineval never made it. We found the abandoned wagons outside of town.~ */ GOTO 9
  IF ~  Global("Gaspar_Quest","GLOBAL",2)
PartyHasItem("Contract")
~ THEN REPLY #18106 /* ~We found this contract on the body of an ogre in a cave outside of town. I'm afraid the caravan from Caer-Dineval never made it.~ */ DO ~TakePartyItem("Contract")
AddJournalEntry(34172,QUEST_DONE)
EraseJournalEntry(34183)
EraseJournalEntry(16535)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17344)
~ GOTO 7
  IF ~  Global("Gaspar_Quest","GLOBAL",0)
~ THEN REPLY #18199 /* ~Your home? I thought this was a fishmonger's shop.~ */ GOTO 15
  IF ~~ THEN REPLY #18071 /* ~Just stopping by. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Know_Balance","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #18247 /* ~I can't tell you how glad I am to see you again. I thought for sure we would end up as food for those one-eyed brutes sooner or later. Watch yourself... there may still be more of them about town.~ */
  IF ~~ THEN REPLY #18248 /* ~We'll keep an eye out for them. Farewell.~ */ EXIT
END
